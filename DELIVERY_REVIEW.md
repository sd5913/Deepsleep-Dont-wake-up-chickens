# 最终交付检查 · 2026-12-06（香港时间）

基线：main e41f939d1d7807af1f94fd43a1771b5f59002372。修复通过 PR #11 提交；2026-12-06 已通过 Sites 发布修复试玩版（版本25），网页实际帧率与听感仍待真人复测。

## 课程要求核对

| 要求 | 已有证据与缺口 | 下一步 |
| --- | --- | --- |
| sd5913 共享公开仓库 | 使用 sd5913/Deepsleep-Dont-wake-up-chickens；多人提交和合并记录可查 | 管理员核实全体组员写权限，按 Canvas 小组规则提交仓库 URL |
| 创意、受众与交互 | 四图十六关短局收集、风险和升级；README 有操作说明 | 目标受众为喜欢短局像素收集与躲避的电脑玩家 |
| 可运行源码与访问 | Godot 4.5.1 Standard，主入口 scenes/arcade/game.tscn；README 链接网页 | 网页已收到严重卡顿反馈，性能修复后必须重新试玩 |
| 进度、分工与反馈 | README 有11月15日至19日记录；Git历史有音频、标题画面、大地图等多人贡献 | 小组补实际11月5/12/26日、12月3日导师交付记录、反馈与负责人的后续行动；不要补造经历 |
| 共享规划 | README 链接开发计划和试玩待办，可作为共享记录 | 若已有 GitHub Project，请补真实看板链接；目前待办负责人仍多处未指定 |
| 素材、工具与 AI | 字体许可已在 assets/fonts；图集说明为参考生成 | 图片制作者已确认使用GPT生成并经多轮修改，见 CREDITS.md；音频提供者仍需补音乐与音效来源 |
| 密钥配置 | 本地玩法不要求玩家配置外部服务密钥 | 发布使用平台凭据；不得把令牌、密码写入源码或交付文档 |
| 他人试玩 | 当前用户报告网页画面和BGM严重卡顿 | 修复后邀请另一人记录浏览器版本、设备、关卡、反馈；自动测试不能替代真人观察 |

## 已定位与最小修复

- 动物每个物理帧遍历全图障碍并生成扇形射线。后期39只动物时，原生诊断一次采样约4996条射线/物理帧。改为跳过屏幕外扇形绘制、排除视距外障碍；实际玩家侦测、遮挡、巡逻与难度保持原规则。
- BGM使用压缩字节数推算循环终点，导致58～71秒音乐实际只循环约12～14秒。改用真实时长×采样率，新增完整曲目循环断言。
- DEVELOPMENT_PLAN 标记为历史计划，避免旧手动拾取与现行自动吸收说明冲突。

## 仍须真人浏览器验收

老师11月15日要求仍适用：干净浏览器完成一局→购买升级→刷新，核对金币、记录、增益；用独立关闭自由选关的构建验证解锁；模拟无法读写存档并检查警告。隐私窗口不一定禁止存储，应记录实际行为。

让未玩过的人在无旁白下识别拾取范围、保护结束、农夫警报、掩体逃脱、连击中断；记录点击是否重复、被抓是否公平、升级是否改变路线、大地图是否增加选择。记录匿名反馈，不上传个人隐私。

网页性能需记录浏览器、电脑型号、窗口大小、关卡、帧率和BGM听感。原生无头计时不等同于浏览器FPS；原测试退出时仍有资源未释放警告，应单独记录，不能据此认定游戏运行中泄漏。

## 本次自动验证

Godot 4.5.1：资源导入、Web 导出通过；audio_integration、collection_escape、patrol_recovery、auto_absorb、map_progression、powerups、snake_playtest 七项断言通过。部分既有测试退出时仍报告资源未释放。固定种子7、菜园第四关的原生无头微基准中，全体视野重建均值从约6.19ms降到2.41ms；这是单一环境的计算耗时，不是浏览器帧率。网页和Mac实际听感仍待复测。


## 提交前待补清单（2026-12-06追加）

本轮已在中英文README补上首页快速开始、目标受众、交互说明、平台限制、仓库提交入口和共享记录导航；Credits补上起始代码基线、发布变量与音频资料填写范围。已有同伴贡献和历史验证文字保留。

| 优先级 | 需要实际补充的资料 | 最小可交付记录 | 由谁确认／当前状态 |
| --- | --- | --- | --- |
| 提交前 | Canvas小组提交及仓库访问 | 提交 `https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens`，保留提交回执；确认sd5913所有、公开、评阅可访问 | 提交人／管理员确认；本轮公开页面可访问，Canvas与全体写权限未核实 |
| 提交前 | 全体成员Write权限 | 管理员逐一检查成员账号对应的仓库权限；无需公开邮箱或邀请链接 | 仓库管理员确认 |
| 提交前 | 至少一名其他人的真实试玩 | 日期、构建／部署版本、设备与浏览器、关卡、实际操作、匿名反馈原话、发现的问题、修改或保留决定与负责人 | 小组安排实际试玩；不能用六局脚本自动路线代替 |
| 提交前 | 音乐和音效来源 | 按Credits表补原创／AI／第三方、作者／工具、来源与许可；原型基础音效另列 | 音频实际提供者确认；来源资料待补 |
| 提交前 | 实际周交付与导师反馈 | 对照下表五次课填写展示内容、真实反馈／阻碍、据此调整及负责人；没有记录就注明缺失 | 实际参会者确认；现有提交日期不能证明导师会面 |
| 提交前 | 共享规划的可访问入口 | 已有计划、进度表和任务归属可用作共享记录；如有真实Project／Issues则补链接，明确当前待办负责人及状态 | 小组指定负责人；GitHub Project属于推荐工具 |
| 交付核实 | 最终网页与源码版本对应 | 固定最终SHA、部署编号／时间或构建文件；从干净浏览器打开，确认加载并能开始一局 | 发布维护者确认；源码推送不代表站点已发布 |
| 交付核实 | 最新构建结果 | 附最终SHA对应的Actions运行链接及实际结论；本地导出失败时保留模板缺失记录 | 本轮GitHub API限流，最新CI结论未确认；本机缺4.5.1 Web模板 |
| 验收证据 | 浏览器存档和规则 | 完成一局→升级→刷新，记录金币／最高分／同图增益；换图后增益重置；独立关闭自由选关验证正常解锁；记录存储异常处理 | 实际浏览器试玩者确认；目前仍为待验收 |
| 验收证据 | 性能、提示与真实音效 | 末关浏览器帧率、BGM连续播放、动物提示与遮挡、农夫箭头、蛇蛋反应、暂停／继续／退出；记录所用设备与窗口 | 原生／无声自动检查已有，真人浏览器验收仍需补 |
| 可访问证据 | 仅保留在E:/Codes的历史日志 | 如要作为评阅证据，选择无敏感信息的摘要或截图上传到可访问的仓库附件／Issue／Release并链接；其余保留为本机历史引用 | 证据持有人整理；无需上传全部缓存、构建目录或个人信息 |
| 来源核实 | 实际采用的外部参考 | 若借鉴游戏、教程、代码或素材，补准确来源和本项目改变了什么；原创部分说明设计取舍 | 实际使用者确认，避免推测来源 |

上述清单中的检查与补充尚未被视为完成。增加提交数、代码行数或新玩法不能替代真实反馈与迭代证据。

### 周交付补录模板

| 课周日期（香港时间） | 当时实际展示／构建 | 导师反馈或主要阻碍 | 根据反馈的调整／下一目标 | 负责人／可访问证据 |
| --- | --- | --- | --- | --- |
| 2026-11-05 | 待实际参会者补充 | 待补 | 待补 | 待补 |
| 2026-11-12 | 待实际参会者补充 | 待补 | 待补 | 待补 |
| 2026-11-19 | 待实际参会者补充 | 待补 | 待补 | 待补 |
| 2026-11-26 | 待实际参会者补充 | 待补 | 待补 | 待补 |
| 2026-12-03 | 待实际参会者补充 | 待补 | 待补 | 待补 |

### 真实试玩记录模板

| 日期／匿名试玩者 | 最终SHA／部署版本 | 设备、浏览器、窗口与关卡 | 任务及实际观察／原话 | 问题和修改决定 | 负责人／复测证据 |
| --- | --- | --- | --- | --- | --- |
| 待实际试玩后填写 | 待补 | 待补 | 首次操作、完成一局、升级和刷新、遇敌躲藏等具体步骤 | 待补 | 待补 |

### Outstanding information — English summary

Before submission, the team must confirm Canvas submission of the sd5913 repository URL, all teammates' Write access, at least one other person's real playtest and actionable feedback, actual tutor-delivery notes for 5/12/19/26 November and 3 December, audio provenance, and accessible task ownership/planning records. A GitHub Project is recommended; the linked plan and progress log can serve as the equivalent shared record.

Verify the final deployment/build against a recorded source SHA and retain its CI result. Browser saves, sequential unlocks in a separate configuration, storage failure handling, final-room frame rates, sound continuity and feedback comprehension still need human/browser evidence. If local historical logs are used as assessment evidence, publish selected sanitized summaries or screenshots and link them. Actual external references must be supplied by their users. This addition provides fill-in templates and records pending items without inventing attendance, feedback, licensing or test results.
