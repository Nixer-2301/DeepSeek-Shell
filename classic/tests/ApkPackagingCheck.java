import java.io.File;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/** Android 11+ rejects a compressed resources.arsc for target SDK 30+. */
class ApkPackagingCheck {
    public static void main(String[] args) throws Exception {
        if (args.length != 1) throw new IllegalArgumentException("Expected APK path");
        try (ZipFile apk = new ZipFile(new File(args[0]))) {
            ZipEntry resources = apk.getEntry("resources.arsc");
            if (resources == null || resources.getMethod() != ZipEntry.STORED)
                throw new IllegalStateException("resources.arsc must be stored without compression");
            System.out.println("APK resource table: stored, " + resources.getSize() + " bytes");
        }
    }
}
