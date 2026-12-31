import java.io.File;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Enumeration;
import java.util.Set;
import java.util.zip.Adler32;
import java.util.zip.CRC32;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/** Read-only ZIP/DEX/asset sanity checks. No key/password access or extraction. */
class ApkDevReleaseCheck {
    static final String[] UNUSED_PQC_RESOURCES = {
        "org/bouncycastle/pqc/crypto/picnic/lowmc.properties",
        "org/bouncycastle/pqc/crypto/sike/p434.properties",
        "org/bouncycastle/pqc/crypto/sike/p503.properties",
        "org/bouncycastle/pqc/crypto/sike/p610.properties",
        "org/bouncycastle/pqc/crypto/sike/p751.properties"
    };
    static void require(boolean ok,String message) { if(!ok) throw new IllegalStateException(message); }
    static void checkLauncher(ZipFile zip, File artwork) throws Exception {
        // aapt can recompress PNG data; compare actual pixels, including transparency.
        ZipEntry entry=zip.getEntry("res/drawable/icon_shell_new.png");
        require(entry!=null,"Missing launcher icon");
        try (var in=zip.getInputStream(entry)) {
            var expected=javax.imageio.ImageIO.read(artwork);
            var actual=javax.imageio.ImageIO.read(in);
            require(expected!=null && actual!=null,"Unreadable launcher artwork");
            int w=expected.getWidth(),h=expected.getHeight();
            require(actual.getWidth()==w && actual.getHeight()==h,"Wrong launcher dimensions");
            for(int y=0;y<h;y++)
                require(Arrays.equals(expected.getRGB(0,y,w,1,null,0,w),actual.getRGB(0,y,w,1,null,0,w)),
                        "Launcher pixels differ from "+artwork.getName()+" at row "+y);
            System.out.println("Verified launcher pixels: "+artwork.getName()+" ("+w+"x"+h+")");
        }
    }
    static int u16(byte[] b,int n) { return (b[n]&255)|((b[n+1]&255)<<8); }
    static long u32(byte[] b,int n) { return Integer.toUnsignedLong(u16(b,n)|(u16(b,n+2)<<16)); }
    static Set<String> dexClasses(byte[] dex) {
        int strings=(int)u32(dex,56), stringsOff=(int)u32(dex,60);
        int types=(int)u32(dex,64), typesOff=(int)u32(dex,68);
        int classes=(int)u32(dex,96), classesOff=(int)u32(dex,100);
        require(strings>=0 && types>=0 && classes>=0,"Invalid DEX ID table sizes");
        Set<String> result=new HashSet<>();
        for(int i=0;i<classes;i++) {
            long classIndex=u32(dex,classesOff+i*32);
            require(classIndex<types,"Invalid class type index");
            long descriptorIndex=u32(dex,typesOff+(int)classIndex*4);
            require(descriptorIndex<strings,"Invalid type descriptor index");
            int at=(int)u32(dex,stringsOff+(int)descriptorIndex*4);
            int value;
            do { require(at<dex.length,"Invalid DEX string data"); value=dex[at++]&255; } while((value&0x80)!=0);
            int start=at;
            while(at<dex.length && dex[at]!=0)at++;
            require(at<dex.length,"Unterminated DEX class descriptor");
            result.add(new String(dex,start,at-start,StandardCharsets.US_ASCII));
        }
        return result;
    }
    static void requirePqcUnused(byte[] dex,String name) {
        String strings=new String(dex,StandardCharsets.ISO_8859_1);
        for(String algorithm:new String[]{"picnic","sike"}) {
            for(String prefix:new String[]{"org/bouncycastle/pqc/crypto/","org/bouncycastle/pqc/legacy/crypto/",
                    "org.bouncycastle.pqc.crypto.","org.bouncycastle.pqc.legacy.crypto."})
                require(!strings.contains(prefix+algorithm),"Cannot remove referenced PQC algorithm from "+name+": "+algorithm);
        }
        for(String path:UNUSED_PQC_RESOURCES) {
            String basename=path.substring(path.lastIndexOf('/')+1);
            require(!strings.contains(path) && !strings.contains(basename),"Cannot remove referenced PQC resource from "+name+": "+path);
        }
    }
    static void requirePqcPackaging(ZipFile zip) {
        for(String path:UNUSED_PQC_RESOURCES)
            require(zip.getEntry(path)==null,"Unused PQC resource still packaged: "+path);
        for(String path:new String[]{"org/bouncycastle/x509/CertPathReviewerMessages.properties",
                "org/bouncycastle/x509/CertPathReviewerMessages_de.properties",
                "META-INF/androidx/annotation/annotation/LICENSE.txt",
                "META-INF/androidx/collection/collection/LICENSE.txt",
                "META-INF/androidx/lifecycle/lifecycle-common/LICENSE.txt","assets/licenses/Shizuku-API-MIT.txt"})
            require(zip.getEntry(path)!=null,"Required retained resource missing: "+path);
    }
    public static void main(String[] args) throws Exception {
        if(args.length==2 && args[0].equals("--pqc-precheck")) {
            File[] dexes=new File(args[1]).listFiles((dir,name)->name.matches("classes[0-9]*\\.dex"));
            require(dexes!=null && dexes.length>=2,"PQC precheck DEX files missing");
            for(File dex:dexes) {
                String name=dex.getName();
                require(dex.isFile(),"PQC precheck DEX missing: "+name);
                requirePqcUnused(Files.readAllBytes(dex.toPath()),name);
            }
            System.out.println("PQC precheck: "+dexes.length+" DEX files have no algorithm or resource references");
            return;
        }
        File file=new File(args[0]); int entries=0,dexFiles=0;
        Set<String> definedClasses=new HashSet<>();
        try(ZipFile zip=new ZipFile(file)) {
            if(args.length==2) checkLauncher(zip,new File(args[1]));
            Enumeration<? extends ZipEntry> all=zip.entries();
            byte[] buffer=new byte[65536];
            while(all.hasMoreElements()) {
                ZipEntry entry=all.nextElement(); String name=entry.getName();
                require(!name.matches("(?i).*(\\.keystore|\\.jks|\\.pass|\\.pem|\\.php|\\.log|baseline\\.profm?|\\.dm)$")
                    && !name.contains("server-handoff/") && !name.startsWith("tests/") && !name.contains(".git/"),"Forbidden packaging entry: "+name);
                CRC32 crc=new CRC32(); long size=0;
                try(java.io.InputStream in=zip.getInputStream(entry)) { int n; while((n=in.read(buffer))!=-1) { crc.update(buffer,0,n); size+=n; } }
                require(size==entry.getSize() && crc.getValue()==entry.getCrc(),"CRC/size mismatch: "+name);
                if(name.matches("classes[0-9]*\\.dex")) {
                    byte[] dex;
                    try(java.io.InputStream in=zip.getInputStream(entry)) { dex=in.readAllBytes(); }
                    require(dex.length>=112 && dex[0]=='d' && dex[1]=='e' && dex[2]=='x',"Bad DEX header");
                    byte[] actual=MessageDigest.getInstance("SHA-1").digest(Arrays.copyOfRange(dex,32,dex.length));
                    require(Arrays.equals(actual,Arrays.copyOfRange(dex,12,32)),"DEX SHA-1 mismatch: "+name);
                    Adler32 adler=new Adler32(); adler.update(dex,12,dex.length-12);
                    require(adler.getValue()==u32(dex,8),"DEX checksum mismatch: "+name);
                    require(u32(dex,32)==dex.length,"DEX file size mismatch: "+name);
                    requirePqcUnused(dex,name);
                    Set<String> currentClasses=dexClasses(dex);
                    for(String descriptor:currentClasses)
                        require(definedClasses.add(descriptor),"Duplicate DEX class definition: "+descriptor);
                    if(name.equals("classes2.dex")) {
                        String strings=new String(dex,StandardCharsets.ISO_8859_1);
                        for(String type:new String[]{"LegacyBackupArchive","LegacyBackupMigration","StickerLibraryStore"})
                            require(currentClasses.contains("Lcom/local/deepseekshell/"+type+";"),"Missing backup importer class: "+type);
                        for(String method:new String[]{"validateStickers","restorePreferences","restoreContinuations","importArchive","restorePersonas","pendingRestore","reviewTools"})
                            require(strings.contains(method),"Outdated schema 1 migration importer: "+method);
                        for(String klass:new String[]{"MarketRefreshGate","MarketVerification","PersonaMarketActivity$VerificationForm","MarketUi$Icon","ApkUpdateManager","LegacyBackupArchive","LegacyBackupMigration","PromptTurnState","PromptSelectionBinding","BuiltinPromptResources","AgentApiRequest","MemoryRetrievalProvider","BeautyAssets","ToolRunService","LocalToolImages","InformationStore","InformationSettingsActivity$AvatarPreview","AvatarCropActivity$CropView","SettingsRetention","ToolSessionAuthorization","ApiHttpErrors","AboutActivity","DataManagementActivity","AppFeedback","FeedbackApi","OnboardingLoginActivity","OnboardingLoginEligibility"})
                            require(strings.contains(klass),"New runtime class missing: "+klass);
                        require(!strings.contains("shell-market-align-auth-b2356b") && !strings.contains("shell-prompts-transient-stream-567612") && !strings.contains("shell-market-icons-list-141-aed001") && !strings.contains("localhost:8787"),"JVM instrumentation shipped");
                        require(!strings.contains("setWebContentsDebuggingEnabled"),"Temporary WebView debugger shipped");
                    }
                    if(name.equals("classes3.dex")) {
                        for(String klass:new String[]{"Ltemp/shell/nixer/OnboardingOverlay;","Ltemp/shell/nixer/OnboardingBackend;",
                                "Ltemp/shell/nixer/R$drawable;","Landroidx/core/view/ViewCompat;",
                                "Landroidx/core/R$id;",
                                "Landroidx/core/view/WindowInsetsCompat;","Lkotlinx/coroutines/CoroutineScope;",
                                "Lkotlinx/coroutines/Dispatchers;"})
                            require(currentClasses.contains(klass),"Onboarding library/runtime class missing: "+klass);
                    }
                    dexFiles++;
                }
                if(name.startsWith("assets/") && name.endsWith(".js")) {
                    try(java.io.InputStream in=zip.getInputStream(entry)) {
                        String text=new String(in.readAllBytes(),StandardCharsets.UTF_8);
                        require(!text.contains("shell-market-align-auth-b2356b") && !text.contains("shell-prompts-transient-stream-567612"),"Debug session shipped");
                    }
                }
                entries++;
            }
            require(dexFiles==3,"Expected three DEX files");
            requirePqcPackaging(zip);
            require(zip.getEntry("lib/x86_64/libxul.so")==null,"Emulator-only Gecko ABI shipped");
            require(zip.getEntry("resources.arsc").getMethod()==ZipEntry.STORED,"Compressed resource table");
        }
        try(RandomAccessFile apk=new RandomAccessFile(file,"r")) {
            byte[] tail=new byte[(int)Math.min(apk.length(),65557)]; apk.seek(apk.length()-tail.length); apk.readFully(tail);
            int end=-1; for(int i=tail.length-22;i>=0;i--) if(u32(tail,i)==0x06054b50L) { end=i; break; }
            require(end>=0,"Missing ZIP EOCD");
            apk.seek(u32(tail,end+16));
            int count=u16(tail,end+10); boolean found=false;
            for(int i=0;i<count;i++) {
                byte[] head=new byte[46]; apk.readFully(head); require(u32(head,0)==0x02014b50L,"Bad central directory");
                byte[] name=new byte[u16(head,28)]; apk.readFully(name);
                if(new String(name,StandardCharsets.UTF_8).equals("resources.arsc")) {
                    apk.seek(u32(head,42)); byte[] local=new byte[30]; apk.readFully(local);
                    long offset=u32(head,42)+30+u16(local,26)+u16(local,28);
                    require(offset%4==0,"resources.arsc data is not 4-byte aligned");
                    require(u16(local,8)==0,"Local resource table is compressed"); found=true; break;
                }
                apk.skipBytes(u16(head,30)+u16(head,32));
            }
            require(found,"Resource table not found");
        }
        System.out.println("APK: "+entries+" ZIP entries CRC checked; "+dexFiles+" DEX checksums valid; resource table stored/aligned; new classes present; no signing/handoff/test residue");
    }
}
