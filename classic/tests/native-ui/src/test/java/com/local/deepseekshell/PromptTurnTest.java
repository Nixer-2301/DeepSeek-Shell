package com.local.deepseekshell;
import android.content.Context;
import android.widget.*;
import org.json.*;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.*;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;
import static com.local.deepseekshell.MarketLayoutTest.trace;

@RunWith(RobolectricTestRunner.class) @Config(manifest=Config.NONE,sdk=28)
public class PromptTurnTest {
  public static class PromptActivity extends android.app.Activity {
    public JSONObject config;
    public String dataScope="fixture-scope";
    public Vault vault=new Vault();
  }
  public static class Vault {
    String key,value;
    public void f(String key,String value){this.key=key;this.value=value;}
  }
  @Test public void successfulCompletionWritesConfigButNeverOverwritesNewerChoice() throws Exception {
    PromptActivity a=Robolectric.buildActivity(PromptActivity.class).setup().get();
    try {
      JSONObject old=PromptTurnState.emptySelection().put("key","fixture-only-not-logged");
      a.config=PromptTurnState.copy(old).put("promptEnabled",true).put("promptSource","server").put("promptId",PromptTurnState.QUALITY);
      PromptTurnState.prepareSave(old,a.config);
      String token=a.config.getJSONObject(PromptTurnState.TICKET).getString("token");
      assertFalse(a.config.getJSONObject(PromptTurnState.TICKET).getJSONObject("restore").has("key"));
      PromptTurnState.complete(a,token);
      assertEquals("config-fixture-scope",a.vault.key);
      assertFalse(new JSONObject(a.vault.value).getBoolean("promptEnabled"));
      assertEquals("fixture-only-not-logged",a.config.getString("key"));
      a.config.put("promptId","newer").put("promptEnabled",true);
      String persisted=a.vault.value;PromptTurnState.complete(a,token);
      assertEquals("newer",a.config.getString("promptId"));assertEquals(persisted,a.vault.value);
    } finally {a.finish();}
  }
  @Test public void onlyActiveSelectorControlsEmptyAndChoiceEnables() throws Exception {
    Context c=RuntimeEnvironment.getApplication();
    Spinner built=new Spinner(c),local=new Spinner(c);Switch enabled=new Switch(c);
    RadioButton localSource=new RadioButton(c);JSONObject draft=new JSONObject();
    for(Spinner spinner:new Spinner[]{built,local})spinner.setAdapter(new ArrayAdapter<String>(c,android.R.layout.simple_spinner_item,new String[]{"空","自定义"}));
    built.setSelection(0);local.setSelection(0);
    PromptSelectionBinding.bind(built,local,enabled,localSource,draft);
    built.getOnItemSelectedListener().onItemSelected(built,null,0,0);assertFalse(enabled.isChecked());
    built.getOnItemSelectedListener().onItemSelected(built,null,1,1);assertTrue(enabled.isChecked());
    // Manual disable is not overridden by a repeated callback/reopening.
    enabled.setChecked(false);built.getOnItemSelectedListener().onItemSelected(built,null,1,1);assertFalse(enabled.isChecked());
    assertTrue(PromptSelectionBinding.hasSelection(false,"custom",""));
    assertTrue(PromptSelectionBinding.hasSelection(true,"","local"));
    assertFalse(PromptSelectionBinding.hasSelection(false,"","local"));
    assertFalse(PromptSelectionBinding.hasSelection(true,"custom",""));
    trace("H1","active-source-selection", "\"runId\":\"post-fix\",\"inactiveEmptyIgnored\":true,\"manualDisablePreserved\":true");
  }
  @Test public void qualityOnceRestoresExactSelectionAndDoesNotRearmOnOrdinarySave() throws Exception {
    JSONObject old=PromptTurnState.emptySelection();
    old.put("customPrompt","keep edited text");
    JSONObject next=PromptTurnState.copy(old).put("promptEnabled",true).put("promptSource","server")
      .put("promptId",PromptTurnState.QUALITY).put("promptTitle","持久化质量");
    PromptTurnState.prepareSave(old,next);String token=next.getJSONObject(PromptTurnState.TICKET).getString("token");
    assertFalse(PromptTurnState.baseConfig(next).getBoolean("promptEnabled"));
    JSONObject saved=PromptTurnState.copy(next);PromptTurnState.prepareSave(next,saved);
    assertEquals(token,saved.getJSONObject(PromptTurnState.TICKET).getString("token"));
    assertFalse(PromptTurnState.restore(saved,"stale"));
    assertTrue(PromptTurnState.restore(saved,token));
    assertEquals("",saved.getString("promptId"));assertFalse(saved.getBoolean("promptEnabled"));
    assertEquals("keep edited text",saved.getString("customPrompt"));assertFalse(saved.has(PromptTurnState.TICKET));
    assertFalse(PromptTurnState.restore(saved,token));
    trace("H3","quality-restoration", "\"runId\":\"post-fix\",\"emptyRestored\":true,\"staleTokenIgnored\":true");
  }
  @Test public void everyMessageQualityAndNewerSelectionCannotBeUndone() throws Exception {
    JSONObject old=new JSONObject().put("promptId","custom").put("promptSource","server").put("promptEnabled",true).put("promptEveryMessage",false);
    JSONObject next=PromptTurnState.copy(old).put("promptId",PromptTurnState.QUALITY);
    PromptTurnState.prepareSave(old,next);String token=next.getJSONObject(PromptTurnState.TICKET).getString("token");
    JSONObject ongoing=PromptTurnState.copy(next).put("promptEveryMessage",true);
    PromptTurnState.prepareSave(next,ongoing);assertFalse(ongoing.has(PromptTurnState.TICKET));
    assertFalse(PromptTurnState.restore(ongoing,token));assertEquals(PromptTurnState.QUALITY,ongoing.getString("promptId"));
    JSONObject manual=PromptTurnState.copy(next).put("promptId","new choice");
    assertFalse(PromptTurnState.restore(manual,token));assertEquals("new choice",manual.getString("promptId"));
    assertTrue(PromptTurnState.restore(next,token));assertEquals("custom",next.getString("promptId"));
  }
  @Test public void compositionRetainsCustomAndPersona() throws Exception {
    JSONObject merged=PersonaData.compose(new JSONObject().put("content","fixture custom"),new JSONObject().put("id","ABCDE2").put("prompt","fixture persona").put("title","fixture"));
    assertTrue(merged.getString("content").contains("fixture custom"));assertTrue(merged.getString("content").contains("fixture persona"));
    trace("H1","composed-prompt", "\"runId\":\"post-fix\",\"bothPresent\":true");
  }
}
