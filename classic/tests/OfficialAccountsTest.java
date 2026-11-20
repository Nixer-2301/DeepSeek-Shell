package com.local.deepseekshell;
import org.json.JSONObject;

public final class OfficialAccountsTest {
    static void eq(String expected,String actual){if(!expected.equals(actual))throw new AssertionError("Expected "+expected+", got "+actual);}
    public static void main(String[] args) throws Exception {
        String id="0123456789abcdef0123456789abcdef", base="local";
        eq(base,OfficialAccounts.partition(base,"primary",false));
        eq(base,OfficialAccounts.partition(base,id,true));
        eq(base,OfficialAccounts.partition(base,"../bad",false));
        eq(base+"-official-"+id,OfficialAccounts.partition(base,id,false));
        eq(base+"-official-"+id,OfficialAccounts.archivePartition(base,new JSONObject().put("_shellOfficialPartition",id)));
        eq(base,OfficialAccounts.archivePartition(base,new JSONObject().put("_shellOfficialPartition","../bad")));
        eq("ready",OfficialAccounts.probeStatus("{\"state\":\"checked\",\"authenticated\":true}"));
        eq("restricted",OfficialAccounts.probeStatus("{\"state\":\"checked\",\"authenticated\":true,\"muted\":true}"));
        eq("restricted",OfficialAccounts.probeStatus("{\"notice\":\"当前账号无法发言\"}"));
        eq("sign-in",OfficialAccounts.probeStatus("{\"state\":\"waiting\"}"));
        eq("unknown",OfficialAccounts.probeStatus("{\"state\":\"unavailable\"}"));
        eq("unknown",OfficialAccounts.probeStatus(null));
        System.out.println("Official accounts: existing scope, API isolation, tagged archives and read-only status passed");
    }
}
