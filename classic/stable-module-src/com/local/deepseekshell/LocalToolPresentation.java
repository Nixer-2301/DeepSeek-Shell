package com.local.deepseekshell;

import java.util.LinkedHashMap;
import java.util.Map;

/** Human-facing copy only. Protocol identifiers remain in LocalToolCatalog. */
final class LocalToolPresentation {
    private static final Map<String,String[]> COPY=new LinkedHashMap<>();
    private static void put(String id,String title,String detail){COPY.put(id,new String[]{title,detail});}
    static {
        put("get_device_info","设备信息","了解手机型号、系统版本、语言与屏幕尺寸");
        put("get_device_status","电池与内存","查看电量、充电状态和可用内存");
        put("get_storage_info","存储空间","查看设备容量与剩余空间");
        put("get_network_info","网络状态","查看当前连接类型与网络可用情况");
        put("get_audio_state","声音状态","查看音量与铃声模式");
        put("list_installed_apps","查找应用","按名称查找系统允许查看的已安装应用");
        put("get_app_details","应用详情","查看指定应用的版本与声明权限");
        put("get_app_activity","近期应用活动","查看最近的前台活动与可见进程");
        put("get_screen_time","应用使用时长","按应用汇总最近几天的使用时间");
        put("query_contacts","查找联系人","按姓名或号码查询电话与邮箱");
        put("contact_create","新建联系人","将姓名、电话与邮箱保存到通讯录");
        put("contact_update","修改联系人","更新指定联系人的姓名与联系方式");
        put("contact_delete","删除联系人","从通讯录中删除指定联系人");
        put("get_device_location","最近位置","读取系统已有的位置，并标注时间与精度");
        put("get_current_notifications","查看当前通知","读取当前通知；验证码正文会被遮蔽");
        put("notification_dismiss","移除通知","关闭指定的当前通知，不保存通知历史");
        put("get_current_media","正在播放","查看当前媒体与播放状态");
        put("media_play","继续播放","继续当前媒体的播放");
        put("media_pause","暂停播放","暂停当前正在播放的媒体");
        put("media_next","下一首","切换到下一项媒体");
        put("media_previous","上一首","切换到上一项媒体");
        put("media_stop","停止播放","停止当前媒体的播放");
        put("calendar_list","查看日历","列出设备上可访问的日历");
        put("calendar_query","查找日程","查看指定时间范围内的日程");
        put("calendar_create","新建日程","将标题、时间与地点添加到日历");
        put("calendar_update","修改日程","更新指定日程的标题与时间");
        put("calendar_delete","删除日程","从日历中删除指定日程");
        put("clipboard_read","读取剪贴板","读取应用在前台时可访问的文字");
        put("clipboard_write","复制文字","将文字写入系统剪贴板");
        put("query_media_library","查找媒体文件","查看已授权照片、视频或音频的信息，不上传文件");
        put("file_roots","已授权文件夹","查看你通过系统选择器授权的文件夹");
        put("file_list","浏览文件夹","列出已授权文件夹中的文件");
        put("file_info","文件信息","查看文件的名称、大小与修改时间");
        put("file_read","读取文本文件","读取已授权文件夹中的文本，最多 16 KB");
        put("file_write","写入文本文件","新建或覆盖已授权文件夹中的文本文件");
        put("file_mkdir","新建文件夹","在已授权目录中创建一个子文件夹");
        put("file_rename","重命名文件","修改已授权文件或文件夹的名称");
        put("file_delete","删除文件","删除单个文件或空文件夹，不递归删除");
        put("list_sensors","查看传感器","了解设备具备哪些传感器");
        put("read_device_sensor","读取传感器","短时读取光照、气压、运动等设备支持的数据");
        put("get_time_info","时间与时区","获取当前本地时间、时区与时间戳");
        put("calculate","数学计算","计算四则运算、乘方、取余与括号表达式");
        put("hash_text","文字摘要校验","计算文字的校验摘要；这不是加密");
        put("encode_text","文字编解码","进行 Base64 或网址编码与解码");
        put("eval_javascript","运行计算脚本","在隔离环境计算，无法访问文件或网络，限时 2 秒");
        put("text_to_speech","朗读文字","使用系统语音引擎；部分引擎可能联网");
        put("stop_speech","停止朗读","停止本应用发起的文字朗读");
        put("ask_user","向你提问","弹出问题并等待你的回复，随时可以取消");
        put("send_sticker","发送表情包","从本地表情包库发送已导入的图片");
        put("open_url","打开网页","通过系统浏览器打开网页链接");
        put("open_app","打开应用","启动设备上的指定应用");
        put("share_text","分享文字","打开系统分享面板，由你选择接收方");
        put("dial_phone","打开拨号盘","填入号码，由你点击拨打");
        put("compose_sms","撰写短信","填入号码与正文，由你点击发送");
        put("compose_email","撰写邮件","填入收件人、主题与正文，由你点击发送");
        put("set_alarm","设置闹钟","打开系统闹钟创建页面");
        put("set_timer","设置倒计时","打开系统倒计时创建页面");
        put("open_camera","打开相机","打开系统相机，由你完成拍摄");
        put("open_settings","打开系统设置","进入网络、显示、声音等指定设置页面");
        put("sms_query","查找短信","读取最近的匹配短信，内容会发送给当前模型");
        put("sms_send","直接发送短信","确认号码、正文与 SIM 卡后发送，可能产生费用");
        put("phone_call","直接拨打电话","确认号码后发起呼叫，可能产生费用");
        put("device_control_status","控制服务状态","查看你选择的 Root 或 Shizuku 服务状态");
        put("device_screen_snapshot","屏幕截图","截图仅保存到本机，不会自动发送图片给模型");
        put("device_ui_hierarchy","读取屏幕内容","读取当前界面的文字与控件位置，可能含隐私");
        put("device_tap","点击屏幕","根据刚读取的界面位置，点击指定坐标");
        put("device_swipe","滑动屏幕","在指定位置之间滑动屏幕");
        put("device_input_text","键入文字","在当前输入框写入中文、换行和符号，随后恢复原输入法；不会自动发送");
        put("device_keyevent","模拟按键","执行返回、主页等系统按键操作");
        put("device_shell","执行系统命令","使用已选的控制服务执行命令，可能影响系统与数据");
        put("device_force_stop","停止应用","强制停止指定应用的运行");
        put("device_install_apk","安装应用","安装设备上已有的安装包，系统仍可能要求确认");
        put("device_uninstall_app","卸载应用","卸载指定应用及其数据，不允许卸载 Shell 自身");
        put("device_setting_read","读取系统选项","读取指定的系统设置值");
        put("device_setting_write","修改系统选项","写入指定系统设置，可能改变设备行为");
        put("device_set_volume","调整媒体音量","设置设备的媒体播放音量");
        put("device_set_brightness","调整屏幕亮度","设置屏幕亮度，并关闭自动亮度");
        put("device_wifi","切换无线网络","打开或关闭 Wi-Fi 连接");
        put("device_bluetooth","切换蓝牙","打开或关闭设备的蓝牙功能");
    }
    static boolean contains(String id){return COPY.containsKey(id);}
    static String title(String id){String[] copy=COPY.get(id);return copy==null?"本地工具":copy[0];}
    static String detail(String id){String[] copy=COPY.get(id);return copy==null?"由你决定是否允许模型使用此功能":copy[1];}
    /** Only labels are translated; every exact value remains visible before approval. */
    static String arguments(org.json.JSONObject args) throws org.json.JSONException {
        Map<String,String> labels=new LinkedHashMap<>();
        String[][] pairs={{"query","搜索内容"},{"offset","起始位置"},{"limit","数量上限"},{"package","应用包名"},{"hours","小时数"},{"days","天数"},{"name","名称"},{"phone","电话号码"},{"email","邮箱"},{"raw_contact_id","联系人编号"},{"key","目标标识"},{"start_ms","开始时间（毫秒时间戳）"},{"end_ms","结束时间（毫秒时间戳）"},{"calendar_id","日历编号"},{"title","标题"},{"description","说明"},{"location","地点"},{"event_id","日程编号"},{"text","文字内容"},{"kind","类型"},{"root","已授权的目录"},{"path","文件路径"},{"expression","计算式"},{"algorithm","摘要算法"},{"mode","处理方式"},{"code","代码或按键值"},{"question","问题"},{"url","网页地址"},{"number","电话号码"},{"to","收件人"},{"subject","主题"},{"hour","小时"},{"minute","分钟"},{"label","备注"},{"seconds","秒数"},{"page","设置页面"},{"subscription_id","SIM 卡订阅编号"},{"x","横向坐标"},{"y","纵向坐标"},{"x1","起点横坐标"},{"y1","起点纵坐标"},{"x2","终点横坐标"},{"y2","终点纵坐标"},{"duration_ms","持续时间（毫秒）"},{"command","系统命令"},{"namespace","系统设置范围"},{"value","设置值"},{"enabled","是否开启"}};
        for(String[] pair:pairs)labels.put(pair[0],pair[1]);
        StringBuilder out=new StringBuilder();java.util.Iterator<String> keys=args.keys();
        while(keys.hasNext()){String key=keys.next();Object value=args.get(key);out.append(labels.containsKey(key)?labels.get(key):key).append("：\n").append(value instanceof String?org.json.JSONObject.quote((String)value):String.valueOf(value)).append("\n\n");}
        return out.length()==0?"本次操作没有额外参数":out.toString().trim();
    }
}
