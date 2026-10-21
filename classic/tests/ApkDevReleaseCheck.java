import java.io.File;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.Enumeration;
import java.util.zip.Adler32;
import java.util.zip.CRC32;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/** Read-only ZIP/DEX/asset sanity checks. No key/password access or extraction. */
class ApkDevReleaseCheck {
    static void require(boolean ok,String message) { if(!ok) throw new IllegalStateException(message); }
    static int u16(byte[] b,int n) { return (b[n]&255)|((b[n+1]&255)<<8); }
    static long u32(byte[] b,int n) { return Integer.toUnsignedLong(u16(b,n)|(u16(b,n+2)<<16)); }
    public static void main(String[] args) throws Exception {
        File file=new File(args[0]); int entries=0,dexFiles=0;
        try(ZipFile zip=new ZipFile(file)) {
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
                    if(name.equals("classes2.dex")) {
                        String strings=new String(dex,StandardCharsets.ISO_8859_1);
                        for(String klass:new String[]{"MarketRefreshGate","MarketVerification","PersonaMarketActivity$VerificationForm","MarketUi$Icon","ApkUpdateManager","LegacyBackupArchive","LegacyBackupMigration","PromptTurnState","PromptSelectionBinding","BuiltinPromptResources","AgentApiRequest","MemoryRetrievalProvider","BeautyAssets","ToolRunService","LocalToolImages","InformationStore","InformationSettingsActivity$AvatarPreview","AvatarCropActivity$CropView","SettingsRetention","ToolSessionAuthorization"})
                            require(strings.contains(klass),"New runtime class missing: "+klass);
                        require(!strings.contains("shell-market-align-auth-b2356b") && !strings.contains("shell-prompts-transient-stream-567612") && !strings.contains("shell-market-icons-list-141-aed001") && !strings.contains("localhost:8787"),"JVM instrumentation shipped");
                        require(!strings.contains("setWebContentsDebuggingEnabled"),"Temporary WebView debugger shipped");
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
            require(dexFiles==2,"Expected two DEX files");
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
        System.out.println("Dev APK: "+entries+" ZIP entries CRC checked; 2 DEX checksums valid; resource table stored/aligned; new classes present; no signing/handoff/test residue");
    }
}
