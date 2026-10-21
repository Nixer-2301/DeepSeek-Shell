package com.local.deepseekshell;
import android.app.Activity;
import java.util.*;
/** Deliberate user choice only; volatile and bound to owner, login epoch and active conversation. */
final class ToolSessionAuthorization {
    private static final Map<Activity,State> STATES=new WeakHashMap<>();
    static final class State {String conversation;Object epoch;boolean granted;State(String c,Object e){conversation=c;epoch=e;}}
    static synchronized boolean context(Activity a,String conversation)throws Exception {
        if(conversation==null||conversation.length()>256)throw new IllegalArgumentException("对话标识无效");
        Object epoch=LegacyBackupMigration.field(a,"epoch");State s=STATES.get(a);boolean changed=s!=null&&(!s.conversation.equals(conversation)||!s.epoch.equals(epoch));
        if(s==null||changed)STATES.put(a,new State(conversation,epoch));return changed;
    }
    static synchronized String current(Activity a){State s=STATES.get(a);return s==null?"":s.conversation;}
    static synchronized boolean allowed(LocalToolBridge.Job job){try{job.check();}catch(Exception e){return false;}State s=STATES.get(job.owner);return s!=null&&s.granted&&!job.conversation.isEmpty()&&s.conversation.equals(job.conversation)&&s.epoch.equals(job.epoch);}
    static synchronized void grant(LocalToolBridge.Job job)throws Exception{job.check();if(job.conversation.isEmpty())throw new Exception("当前对话尚未就绪，仅可执行一次");State s=STATES.get(job.owner);if(s==null||!s.conversation.equals(job.conversation)||!s.epoch.equals(job.epoch))throw new Exception("对话已改变，未授权");s.granted=true;}
    static synchronized void revoke(Activity a){State s=STATES.get(a);if(s!=null)s.granted=false;}
    static synchronized void revokeAll(){for(State s:STATES.values())s.granted=false;}
}
