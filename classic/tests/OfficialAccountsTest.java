package com.local.deepseekshell;
import android.content.SharedPreferences;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONArray;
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
        String other="fedcba9876543210fedcba9876543210";
        Map<String,String> data=new HashMap<>();
        data.put("slots",new JSONArray().put(new JSONObject().put("id",id).put("label","未登录"))
            .put(new JSONObject().put("id",other).put("label","保留")).toString());
        data.put("active",id);data.put("status."+id,"sign-in");data.put("quota."+id,"1");
        SharedPreferences stored=preferences(data);
        if(!OfficialAccounts.removeSlot(stored,id))throw new AssertionError("Unlogged slot was not deleted");
        eq("primary",data.get("active"));
        eq(other,new JSONArray(data.get("slots")).getJSONObject(0).getString("id"));
        if(data.containsKey("status."+id)||data.containsKey("quota."+id))throw new AssertionError("Removed status was kept");
        if(OfficialAccounts.removeSlot(stored,"primary")||OfficialAccounts.removeSlot(stored,id))
            throw new AssertionError("Primary or already removed slot accepted");
        if(!OfficialAccounts.removeSlot(stored,other))throw new AssertionError("Inactive slot was not deleted");
        eq("primary",data.get("active"));eq("[]",data.get("slots"));
        System.out.println("Official accounts: scope isolation, status, unlogged deletion and primary fallback passed");
    }

    private static SharedPreferences preferences(Map<String,String> values){
        ClassLoader loader=OfficialAccountsTest.class.getClassLoader();
        return (SharedPreferences)Proxy.newProxyInstance(loader,new Class<?>[]{SharedPreferences.class},(proxy,method,args)->{
            if("getString".equals(method.getName()))return values.getOrDefault((String)args[0],(String)args[1]);
            if(!"edit".equals(method.getName()))throw new AssertionError(method.getName());
            Map<String,String> next=new HashMap<>(values);
            return Proxy.newProxyInstance(loader,new Class<?>[]{SharedPreferences.Editor.class},(editor,action,params)->{
                switch(action.getName()){
                    case "putString": next.put((String)params[0],(String)params[1]);return editor;
                    case "remove": next.remove(params[0]);return editor;
                    case "commit": values.clear();values.putAll(next);return true;
                    default: throw new AssertionError(action.getName());
                }
            });
        });
    }
}
