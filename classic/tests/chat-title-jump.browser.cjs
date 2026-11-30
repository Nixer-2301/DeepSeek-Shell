const assert=require('node:assert/strict');
const fs=require('node:fs/promises'),path=require('node:path');
const asset=path.join(__dirname,'../stable-src-1.1.9/assets/appearance.js');
const html=`<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<style>.ds-virtual-list{height:220px;overflow:auto}.ds-virtual-list-items{position:relative;height:6000px}
[data-virtual-list-item-key]{position:absolute}</style>
<div id="root"><aside><div class="ds-virtual-list"><div style="height:1000px"></div></div></aside>
<div class="the-header"><div id="title"><span>长对话标题</span></div><button onclick="window.menuClicks++">菜单</button></div>
<div id="messages" class="ds-virtual-list"><div class="ds-virtual-list-items">
<div data-virtual-list-item-key="80" style="top:5800px"><div class="ds-message">最后一条</div></div>
</div></div><textarea></textarea></div>`;

module.exports.run=async(page,touch=false)=>{
  const script=await fs.readFile(asset,'utf8');
  for(const [url,selector] of [
    ['https://chat.deepseek.com/a/chat/s/fixture','d00ed9c9'],
    ['http://localhost/a/chat/s/fixture','_05e9ed8'],
    ['https://chat.deepseek.com/a/chat/s/desktop','afa34042 e0a1edb7']
  ]){
    await page.route(url,route=>route.fulfill({contentType:'text/html',body:html}),{times:1});
    await page.goto(url);
    await page.evaluate(selector=>{
      window.ShellHost={load:async()=>({})};window.menuClicks=0;window.renameClicks=0;
      const list=document.querySelector('#messages'),title=document.querySelector('#title');
      title.className=selector;
      if(title.matches('.afa34042')){
        title.tabIndex=0;
        for(const event of ['click','focus'])title.addEventListener(event,()=>window.renameClicks++);
      }
      list.scrollTop=list.scrollHeight;document.querySelector('aside .ds-virtual-list').scrollTop=600;
      list.addEventListener('scroll',()=>{
        if(list.scrollTop===0&&!list.querySelector('[data-virtual-list-item-key="1"]'))
          list.firstElementChild.insertAdjacentHTML('afterbegin','<div data-virtual-list-item-key="1"><div class="ds-message">第一条</div></div>');
      });
    },selector);
    await page.addScriptTag({content:script});
    const title=page.locator('#title span'),click=el=>touch?el.tap():el.click();
    const list=page.locator('#messages'),first=list.getByText('第一条');
    assert.equal(await first.count(),0);
    await click(title);
    assert.ok(await list.evaluate(el=>el.scrollTop>0));
    await click(title);
    await first.waitFor();
    assert.equal(await list.evaluate(el=>el.scrollTop),0);
    assert.equal(await page.locator('aside .ds-virtual-list').evaluate(el=>el.scrollTop),600);
    assert.equal(await page.evaluate(()=>renameClicks),0);
    await click(page.getByRole('button',{name:'菜单'}));
    assert.equal(await page.evaluate(()=>menuClicks),1);
    if(selector.startsWith('afa')){
      await click(title);
      await page.waitForFunction(()=>renameClicks===1);
    }
  }
};
