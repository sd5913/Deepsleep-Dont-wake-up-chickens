# 夜访农场 · Pocket Harvest

[English](README.md) · [浏览器试玩](https://night-coop-play-7k2.limberpetunia4.chatgpt.site)

单人像素风限时收集游戏，面向喜欢短局收集、路线选择和躲避挑战的电脑玩家。四张地图分别收集鸡蛋、羊毛、松果和包菜，共16关。每局60秒，边收集边避开动物视野和农夫，用收益购买升级再挑战。

玩法与机制参考《吸血鬼幸存者》等生存割草游戏的短局积累、范围收集和增益组合，结合夜间农场、视野遮挡、蛇蛋风险及农夫追捕。

## 开始游玩

- [直接在浏览器游玩](https://night-coop-play-7k2.limberpetunia4.chatgpt.site)，使用电脑键盘与鼠标。当前为自由试玩版，四图十六关全部可选。
- 本地安装 **Godot 4.5.1 Standard**，导入根目录 `project.godot`，按 **F5**。Compatibility渲染器，无需.NET、额外插件或API密钥。主场景为 `scenes/arcade/game.tscn`；根目录 `game.tscn` 保留早期潜行原型。
- WASD／方向键移动；普通地面物品入圈自动收集；金色物品、隐藏蛇蛋和资源点左键交互；碰到道具自动使用；Esc暂停或返回。
- 主要支持桌面浏览器与原生桌面运行。网页需要WebAssembly／WebGL 2.0并通过HTTP(S)打开，未适配触屏。存档保存在当前浏览器或设备，不跨设备同步，清除网站数据会失去本地存档。

## 玩法与机制

- **范围吸收**：普通地面鸡蛋、羊毛、松果和包菜进入玩家拾取圈后自动吸收，木箱等掩体仍会阻挡。金色物品、隐藏蛇蛋和资源点仍需左键点击；点击地面物品仍可收取整个圈内无遮挡物品。WASD／方向键移动，Esc 暂停。沿用连击、飞入背包效果和拾取音效。基础拾取半径70世界单位，范围升级每级增加4。
- **开局保护与巡逻**：每局前 3 秒可以放心走位，鸡不会因看到玩家而鸣叫或增加警戒。鸡分散出生，每轮随机走遍四个区域，不再只绕着出生点巡视。
- **持续有蛋可捡**：开局铺满鸡蛋，地面不定时分批补充；草窝中的 2～6 枚蛋按前后层次直接显示，取空后补货。鸡蛋飞入角色背包并即时跳分。
- **连续得分**：2.2 秒内继续收集可以维持连捡，每 12 次提高一档倍率，最高四倍；断连不扣已得分数。连击在角色身边显示，每 5 连击弹出鼓励特效。时间到直接结算，没有固定蛋数和撤离要求。
- **逐步解锁的散落道具**：鸡舍1-1先熟悉收集，1-2加入6秒得分双倍徽章；羊圈2-1加入6秒拾取半径+35%的大菜篮；松鼠区3-1加入4秒隐匿护盾，动物和农夫暂时看不见玩家，蛇碰撞仍有效。此前种类保留到后图。每关3～4件道具开局就分散铺好，彼此至少约160世界单位（固定1倍镜头），取消相邻成对刷出；碰到即自动使用，不用点击。普通地面物品进入范围自动吸收，金色物品、蛇蛋和资源点仍用左键。角色附近显示倒计时；首次接触先暂停说明，确认后获得完整效果，已读状态随存档保留。
- **四图十六关**：鸡舍捡蛋、羊圈收羊毛、松鼠区收松果、菜园偷包菜（小狗巡视）。每图四小关，顺序模式完成第四小关后解锁下一地图；当前试玩版直接开放全部关卡。沿用随机生成、近距离点击和扇形巡视。各地图复用原四关布局，采用有限大地图与固定1倍缩放的平滑跟随镜头，屏幕只显示地图的一部分。
- **黄金奖励**：鸡、羊和小狗保留黄金动物事件；松鼠关不出现黄金松鼠，金松果与普通松果一起按随机地面刷新产生，基础五分。普通收集物基础一分。
- **金币与增益**：每五分兑换一枚金币。金币跨地图、重开地图和重新打开游戏都保留；拾取范围、额外收获、资源窝补货三项增益在本图四小关间累积，进入其他地图或重开此图时归零。菜单可直接购买所选新图的增益；点击开始只播放一次过场，随后直接进入对局。购买新图增益或出发时才重置旧图增益，金币保留。
- **进度与过场**：保存小关纪录、地图总分和解锁状态。约一秒的跑步过场不消耗关卡时间；未结算的小关退出后重新开始。旧版存档保留原金币、增益与第一地图进度。存档在当前浏览器，不跨设备同步。
- **像素界面**：地图侧栏、关卡按钮、增益卡片与道具提示统一为深蓝暖金样式；结算分开显示得分、收集数量与金币。局内新增分段警戒条、最后10秒时钟提示和角色旁紧凑道具计时；暂停使用独立卡片。界面设计见 [UI_DESIGN.md](UI_DESIGN.md)。


### 动物、农夫与蛇蛋

开局保护为3秒。动物保留视野遮挡和绕障巡视，按实际位移检测卡住并脱困。视野约54～60度，射程按 `(140 + pressure * 5) * room_scale` 计算，约140～254世界单位。被发现会短暂震屏并显示感叹号，持续发现不会逐帧重复震屏。

所有关卡警戒达到100时农夫从北侧入场。玩家速度330，农夫185～222.5；入场后先走向报警区域，抵达搜寻区或看到玩家后，连续3秒失去视线就放弃。离场不再抓人，离场后至少6秒不重复入场。屏幕外已入场的农夫以边缘箭头提示方向，暂停、教学、结算和离场时隐藏。被抓提前结算已有积分，但不提前解锁下一关。

鸡舍1-1无蛇，1-2／1-3／1-4开局分别随机隐藏2／3／4枚蛇蛋，外观与普通蛋相同，只通过点击触发。约1.5秒拿起、放大、裂开、受惊后沿锁定方向冲刺，速度460，不追踪玩家，撞障碍／墙或超时消失。碰撞扣至多3分、断连并给予1.2秒保护，不扣金币也不结束本局。

动物视野边缘接近玩家时有轻声提示，四图分别使用鸡、羊、松鼠和狗的声音；边缘距离小于42时启用，全局间隔至少2.4秒、单只动物至少5秒。掩体、开局保护、隐匿、暂停及危险报警期间抑制提示。

### 地图、镜头与界面

每张地图的四小关在开局一次生成，尺寸如下。界面设计尺寸960×540，桌面启动最大化；Camera2D固定 `zoom=(1,1)`，平滑速度6，边界与震屏偏移限制在地图内。出生和换关重置平滑，避免从旧位置滑入。

| 小关 | 地图尺寸 | 面积系数 | 障碍 | 资源点 | 初始地面物品 |
| --- | --- | ---: | ---: | ---: | ---: |
| 1 | 1920×1080 | 4 | 14 | 12 | 96 |
| 2 | 2304×1296 | 5.76 | 21 | 18 | 139 |
| 3 | 2688×1512 | 7.84 | 28 | 24 | 189 |
| 4 | 3072×1728 | 10.24 | 36 | 31 | 246 |

面积基准为原可玩区域888×404。地面库存上限为 `ceil(40×面积系数)`；动物数量按面积与关卡压力增长，约11～39只。按约320×260分区轮换采样，障碍／资源点／动物最小中心间距分别220／180／140，地面物品间距40。障碍离出生点至少200，动物离出生点至少“本关视距+100”。地砖128×96平铺，边缘按固定间隔装饰，生成有次数上限，并重新烘焙导航。

鼠标选取使用镜头下的世界坐标，连击、保护和道具计时在镜头更新后定位；背包飞入效果沿用世界坐标。分数、时间和暂停固定在屏幕上，提示条440×36、背景55%不透明。

菜单将地图选择和关卡准备分开，升级／操作说明居中显示，背景按钮在弹窗期间禁用；连续购买留在升级窗口。主面板缩至原布局87%，弹窗82%；主题小农场复用现有素材做轻微起伏和悬停，不运行巡逻AI或GIF。返回标题、逐级Esc返回及退出确认可用；原生退出关闭窗口，网页退出停止世界与音频并显示结束页。

### 存档

金币、纪录、解锁与教学状态保存在本地。同图小关之间保留增益，重开或换图清空本图增益并保留金币。自由选关不直接修改地图解锁数；设 `ArcadeGame.free_stage_select=false` 可使用原顺序流程。

读取失败或内容无法识别时使用临时进度并避免覆盖旧存档；写入失败保留内存进度并显示保存警告，下次实际保存成功后更新提示。浏览器隐私／存储策略可能影响保存。

## 共享进度与试玩记录（更新至2026年12月6日）

按日期记录开发、集成、反馈及检查。11月9日为早期潜行原型，后续演进为当前限时收集游戏；日期为香港时间。

| 日期 | 参与者 | 工作与变化 | 检查／反馈 | 提交 |
| --- | --- | --- | --- | --- |
| 2026-11-05 | FAN Wenqing | 提出夜晚农场潜行收集方案，拆分观察、搜寻、警报、躲藏和收集循环，以 Catch the Light 起始项目建立仓库。 | 概念讨论与仓库初始化。 | [`0f200ed`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0f200ed) |
| 2026-11-09 | FAN Wenqing | 配置 Godot 4.5.1、模板和三平台导出；实现首个鸡舍原型：移动与碰撞、3个木箱、6个巢、120秒收集6蛋、按住E搜寻、撤离、暂停和重开。 | 移动、搜寻、取消和结算检查；早期模板路径问题在后续导出前解决。 | [`a1a72a7`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/a1a72a7) |
| 2026-11-09 | FAN Wenqing | 加入两只巡逻母鸡、可见视野与掩体遮挡、噪声、警戒、农夫入场／绕障／追捕／最后目击点搜寻／撤退。 | 检查隔墙抓捕和视线；原型警戒阈值60，现行版为100。 | [`a1a72a7`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/a1a72a7) |
| 2026-11-09 | FAN Wenqing | 固定随机库存、防取消刷奖励、饲料诱饵与恢复巡逻；实现56像素网格随机布局、出生安全、可达性检查、12次重试及固定图回退。 | 阶段检查192组库存／目标组合与96个布局种子，最终另抽查256种子；批次可能重叠。 | [`a1a72a7`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/a1a72a7) |
| 2026-11-09 | FAN Wenqing | 完成首版占位夜景、6类基础声音及HUD；修复暂停松开E后的旧搜寻进度。 | Windows与Chrome导出包自动输入通关：种子2用25秒收6蛋撤离；8次重开、4种窗口尺寸；Linux验证导出。自动试玩静音。 | [`a1a72a7`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/a1a72a7) |
| 2026-11-09 | FAN Wenqing | 加入中英界面与语言保留，拆分双语README，编写功能入口、构建和交接说明。 | 中英文运行、文档链接及当时三平台导出检查。 | [`92f8bb6`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/92f8bb6), [`9a220ce`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/9a220ce), [`dfde567`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/dfde567), [`80ab256`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/80ab256) |
| 2026-11-12 | Liu Pai / 刘派 | 改进母鸡移动，增加游走母鸡，接入像素角色、农场环境与缩放调整。 | 经PR #1整合；提交保留移动与素材迭代。 | [`b0aa752`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/b0aa752), [`166a036`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/166a036), [`3483fa1`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/3483fa1), [`494ea88`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/494ea88) |
| 2026-11-12 | Liu Pai / 刘派 | 从目标撤离改为限时冲分；迭代可恢复警戒、诱饵、资源点、四小关和升级，恢复巡视与局部点击收集。 | 形成街机玩法分支；后续继续调整为每局60秒。 | [`c2a3f03`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/c2a3f03), [`0ae7ad1`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0ae7ad1), [`d03ecd6`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/d03ecd6), [`9ded2c5`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/9ded2c5), [`9d617e4`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/9d617e4) |
| 2026-11-12 | FAN Wenqing | 组织共享仓库协作并合并队友PR #1。 | 合并记录；功能作者仍按原提交归属。 | [`0a0f3c8`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0a0f3c8) |
| 2026-11-13 | Liu Pai / 刘派 | 加入开局保护、全区游走与更宽容拾取；尝试首版大地图跟随镜头。 | 早期大地图方案次日回退（0cf426b），并非当前12月镜头实现。 | [`a524eba`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/a524eba), [`8bc20c6`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/8bc20c6) |
| 2026-11-13 | FAN Wenqing | 合并队友PR #2，继续同步共享主线。 | PR与本地版本核对。 | [`1fa4359`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/1fa4359) |
| 2026-11-14 | Liu Pai / 刘派 | 扩为鸡舍、羊圈、松鼠区和菜园共16关，加入跨局金币、蛇蛋、自由选关及主题美术。 | 四图与蛇蛋实现进入共享源码。 | [`175215d`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/175215d), [`185f45f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/185f45f), [`33f0638`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/33f0638) |
| 2026-11-15 | Liu Pai / 刘派 | 调整整圈拾取、较慢农夫、脱离追捕和一次点击开始流程。 | 11月16日经PR #4合并（2bfea84）；有无头／原生检查及CI导出记录。 | [`92c3842`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/92c3842) |
| 2026-11-16 | Liu Pai / 刘派 | 缩小后期巡视扇形，令显示范围与实际侦测一致。 | PR #5合并，CI导出及原生视野对比。 | [`bbde8bd`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/bbde8bd), [`c1306ea`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/c1306ea) |
| 2026-11-16 | Liu Pai / 刘派 | 区分无存档、读取失败和写入失败；补存档提示及共享开发记录。 | PR #6合并；读取异常时避免覆盖原存档。 | [`7440002`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/7440002), [`ad0f42f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/ad0f42f) |
| 2026-11-16 | Liu Pai / 刘派 | 网页版迭代双倍徽章、大菜篮、隐匿护盾、接触使用、首次教学与角色旁计时。 | 当时先更新网页；11月19日同步源码。 | [`f85a7d5`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/f85a7d5) |
| 2026-11-19 | Liu Pai / 刘派 | 将分阶段道具、分散铺放与新版农场UI同步到共享仓库。 | PR #7；Godot导入、无头回归与Web导出记录。 | [`f85a7d5`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/f85a7d5), [`d98ac1f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/d98ac1f) |
| 2026-11-19 | Yan Yiming | 制作6张按钮状态图、13个地图／关卡／功能图标和菜单背景，统一深蓝暖金风格；修复文字偏移及焦点阴影。 | Godot 4.5.1导入、8项无头回归与960×540中英文原生截图检查。 | [`f8b184f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/f8b184f) |
| 2026-11-19 | FAN Wenqing | 在原开发目录同步主线，核对入口及本地配置。 | 导入通过；该次Web导出缺少匹配模板。 | [`ad0f42f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/ad0f42f) |
| 2026-11-24 | Liu Yiqun | 加入四图配乐及拾取、倍率、道具、危险、蛇与结算等音效。 | 音频专项无头检查；后续随PR #10合并。 | [`ebc4605`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/ebc4605) |
| 2026-11-26 | Liu Yiqun | 根据反馈增加四种动物接近视野边缘时的轻声提示，加入全局与单动物冷却。 | 动物接近音效专项检查。 | [`0c87019`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0c87019) |
| 2026-11-26 | Liu Yiqun | 接入开始页并迭代月夜农场标题画面，开始后进入选关。 | 原生启动与界面检查；图片制作署名见素材说明。 | [`13165e6`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/13165e6), [`6be5e0d`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/6be5e0d) |
| 2026-11-26 | Yan Yiming | 收窄得分框；警戒条与边框统一暖金色，80以上以亮黄强调。 | HUD脚本提交。 | [`4504eaf`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/4504eaf) |
| 2026-11-26 | Giovanni Lion | 检查首次界面并修复警戒文字语言；完善桌面归档及带条件的Pages发布配置，修正macOS lipo参数顺序。 | 仓库外部贡献；发布配置随后继续演进。 | [`7b87785`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/7b87785), [`5da5c9f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/5da5c9f), [`6e872c4`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/6e872c4) |
| 2026-12-03 | Yan Yiming | 加入胜负结算页、得分／收集数／金币展示和返回菜单；整理输入事件序列化；加入全屏标题、语言和退出入口。 | 按键语义不变；标题进入选关，结算返回菜单。 | [`5d9724b`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/5d9724b), [`63e28e9`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/63e28e9), [`fb1048e`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/fb1048e) |
| 2026-12-04 | Liu Yiqun / Liu Pai | 处理音频、标题、主线菜单与结算冲突，合并PR #10。 | 固定帧率无头检查覆盖启动、音频、提示、对局与地图进度。 | [`62d4d32`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/62d4d32), [`48d01ad`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/48d01ad) |
| 2026-12-04 | FAN Wenqing | 建立新本地副本并分批同步标题、音频、UI，梳理玩法及代码功能。 | 核对本地与远程提交，形成大地图改造基线。 | [`4504eaf`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/4504eaf), [`fb1048e`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/fb1048e), [`48d01ad`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/48d01ad) |
| 2026-12-05 | FAN Wenqing | 配置godot命令、启动最大化；普通地面物品改为范围吸收，保留遮挡、连击、音效和背包飞入效果；提示条缩至440×36、55%不透明。 | 自动吸收专项回归，特殊物品仍需点击。 | [`0b2bfbb`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0b2bfbb) |
| 2026-12-05 | FAN Wenqing | 扩大每关地图，加入固定1倍平滑跟随镜头、地图边界和震屏约束；扩展地砖、装饰、资源、障碍及动物。 | 16关×3种子共48组数量、分布、出生安全和导航检查。 | [`0b2bfbb`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0b2bfbb) |
| 2026-12-05 | FAN Wenqing | 修复世界／视口／界面坐标与镜头后刷新；增加屏幕外农夫方向箭头，防止农夫未到报警点就离开。 | 新增6个测试、更新4个测试，当时18项通过；四图原生画面及六局自动路线检查。 | [`0b2bfbb`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0b2bfbb) |
| 2026-12-05 | FAN Wenqing | 同步英文玩法、地图参数、密度、音频、坐标、农夫提示和六局记录。 | 核对两版关键数值和链接。 | [`e41f939`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/e41f939) |
| 2026-12-06 | Liu Pai / 刘派 | 针对大地图卡顿，跳过屏幕外视野扇形绘制计算和视距外掩体角点；修正压缩配乐循环终点。 | PR #11；原生采样约6.19ms降至2.41ms，非浏览器FPS数据。 | [`0868b4a`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0868b4a), [`60b0b3f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/60b0b3f) |
| 2026-12-06 | Liu Pai / 刘派 | 按反馈拆分地图与准备页，升级／说明居中弹窗，缩小菜单并加入轻动画农场布景；补返回、退出确认与Web结束页。 | PR #12；菜单交互检查；主面板87%、弹窗82%，布景不运行巡逻AI。 | [`4dde63c`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/4dde63c), [`8285d63`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/8285d63), [`f578a3d`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/f578a3d), [`3c1eabb`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/3c1eabb) |
| 2026-12-06 | Liu Pai / 刘派 | 整理现行机制，确认游戏图片由本人使用GPT多轮生成、筛选和修改。 | 素材说明与版本记录。 | [`376fb92`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/376fb92), [`5a9854d`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/5a9854d) |
| 2026-12-06 | Yan Yiming | 整理共享进度、界面与流程工作记录。 | README提交记录。 | [`5279fd1`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/5279fd1), [`3bf7eb1`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/3bf7eb1), [`4ea7ea9`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/4ea7ea9), [`083aff6`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/083aff6) |
| 2026-12-06 | Liu Yiqun | 补充配乐、音效、动物接近提示与开始页贡献记录。 | README提交记录。 | [`e006d66`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/e006d66) |
| 2026-12-06 | FAN Wenqing | 核对早期开发聊天、原型记录和Git历史，补工作量、运行入口与发布说明；随后整理双语时间线与全员贡献。 | 保留可核对交付，不估算未记录工时。 | [`514952e`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/514952e), [`f43b05a`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/f43b05a) |
| 2026-12-06 | FAN Wenqing | 确认Canvas已提交、成员均有admin权限，沿用现有游戏版本交付；本机浏览器试玩反馈为有些卡顿。 | 实际反馈记录，保留现有GPT Site试玩入口。 | — |

## 贡献与工作量

以下按已记录的交付整理，实际工时未记录，因此不估算小时数或百分比。提交差异含资源、导入、测试与文档。早期开发聊天用于补全原型过程，公开记录见提交、源码和测试。

### FAN Wenqing — 贡献与工作量记录

Git署名：`Thermomento`.

| 范围 | 完成内容 | 交付／记录 |
| --- | --- | --- |
| 方案与首个原型 | 规划10阶段；移动、碰撞、搜寻、警戒、巡逻、诱饵、农夫、随机布局、HUD及结算。 | a1a72a7：58个文件，+3580／−82，含源码、资源、导入和文档。 |
| 原型验证与交接 | 192组库存／目标组合、96布局种子、后续256种子、8次重开、4种窗口；Windows／Web自动通关及Linux导出。 | 双语界面、README和功能交接说明；各测试批次不相加。 |
| 共享仓库集成 | 协作者配置、PR #1／#2合并，多轮主线同步与代码功能梳理。 | 0a0f3c8、1fa4359及本地开发记录。 |
| 大地图与收集改造 | 自动吸收、最大化、小型半透明提示、四档地图、平滑镜头、密度与导航、坐标和农夫方向提示。 | 0b2bfbb：26个文件，+710／−66，含测试与文档。 |
| 回归与双语记录 | 新增6个、更新4个测试；当时18项通过，48组生成检查、6局自动路线；同步英文并整理全员历史。 | e41f939、514952e、f43b05a；本次统一双语文档。 |

### Liu Pai / 刘派 — 贡献与工作量记录

Git署名：`pai liu / liupai-rachel / 刘派`.

| 范围 | 完成内容 | 交付／记录 |
| --- | --- | --- |
| 玩法主线 | 将早期潜行原型扩为60秒冲分、四图16关、全区巡视、金币与升级、整圈拾取、蛇蛋和自由选关。 | PR #1、#2、#4及11月迭代提交。 |
| 体验与保存 | 调整视野、农夫追捕和逃脱；区分存档失败；加入3种渐进道具、分散铺放、教学和计时。 | PR #5、#6、#7；复用共享测试。 |
| 像素美术 | 使用GPT多轮生成、筛选和修改游戏图片，整合角色、动物、环境、资源及道具主题。 | 166a036、3483fa1、494ea88、185f45f、33f0638；5a9854d确认来源。 |
| 性能与菜单 | 屏幕外扇形计算剔除、视距外掩体剔除、压缩音乐循环修复；拆分地图／准备菜单、居中弹窗、动态农场及退出流程。 | PR #11／#12；新增菜单交互测试，原生性能采样与导出记录。 |

### Yan Yiming — 贡献与工作量记录

Git署名：`YanYiming57`.

| 范围 | 完成内容 | 交付／记录 |
| --- | --- | --- |
| 像素UI组件 | 6张按钮状态图、13个地图／关卡／功能图标、菜单背景；统一深蓝暖金风格、9-slice与焦点样式。 | f8b184f；修复文字偏下及焦点阴影；8项回归与中英文截图。 |
| HUD与结算 | 收窄分数框，暖金警戒条；实现胜负结算页、得分／数量／金币和菜单返回。 | 4504eaf、5d9724b。 |
| 标题、输入与记录 | 全屏标题背景与艺术字、开始／语言／退出；输入序列化整理；维护共享进度和个人贡献。 | 63e28e9、fb1048e、5279fd1、3bf7eb1、4ea7ea9、083aff6。 |

### Liu Yiqun — 贡献与工作量记录

Git署名：`LiuYiqun7 / LiuYiqun`.

| 范围 | 完成内容 | 交付／记录 |
| --- | --- | --- |
| 配乐与音效 | 四图循环配乐；拾取、倍率、道具、警告、蛇、升级、结算及界面等音效。 | ebc4605；四首地图配乐及音频专项测试。 |
| 动物接近提示 | 4种动物轻声提示，42距离边缘判断、全局2.4秒／单只5秒冷却及保护状态抑制。 | 0c87019；animal_approach_audio专项检查。 |
| 开始页与集成 | 开始页与月夜农场画面迭代；合并时处理标题、主菜单、结算与音频冲突，补贡献记录。 | 13165e6、6be5e0d、62d4d32、PR #10、e006d66。图片制作署名沿用Credits。 |

### Giovanni Lion — 贡献与工作量记录

Git署名：`Giovanni Lion`.

| 范围 | 完成内容 | 交付／记录 |
| --- | --- | --- |
| 仓库支持贡献 | 首次界面检查、警戒文本语言修复、桌面归档与有条件Pages配置、macOS打包参数修正。 | 7b87785、5da5c9f、6e872c4；单独列为仓库贡献，不计为四位成员的功能工作。 |

## 试玩与检查

2026年12月5日，Godot 4.5.1，种子7，脚本通过移动输入沿导航路线收集普通物品；已确认教学，不主动点击特殊物品或使用空格挑战。这组结果用于比较地图覆盖与收集节奏，保留60秒局长、330移速及现有密度。

| 地图／小关 | 时间（秒） | 收集数 | 到访分区 | 结果 |
| --- | ---: | ---: | ---: | --- |
| 鸡舍1-1 | 57.1 | 428 | 4 | 被抓 |
| 羊圈2-1 | 60.0 | 462 | 4 | 时间到结算 |
| 松鼠区3-1 | 60.0 | 411 | 4 | 时间到结算 |
| 菜园4-1 | 60.0 | 488 | 4 | 时间到结算 |
| 鸡舍1-4 | 60.0 | 401 | 3 | 时间到结算 |
| 菜园4-4 | 38.7 | 321 | 4 | 被抓 |

四主题做过原生渲染检查。12月6日本机浏览器反馈为有些卡顿。视野优化的原生采样从约6.19ms降至2.41ms，只表示该次采样开销，不代表浏览器帧率。自动路线结果也不等同于真人操作反馈。

### 本地检查与导出

`tests/` 覆盖玩法、自动吸收、地图进度、巡逻脱困、蛇、道具、音频、镜头、坐标、导航和菜单。可逐个执行同目录其他脚本：

```bash
godot --headless --path . --import
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/arcade_flow.gd
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/auto_absorb.gd
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/camera_follow.gd
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/world_density.gd
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/screen_coordinates.gd
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/farmer_arrival.gd
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/menu_navigation.gd
```

导出前安装匹配的 **4.5.1** 模板并创建 `build/web` 目录；Godot菜单“项目 → 导出”选择Web，或运行：

```bash
godot --headless --path . --export-release Web build/web/index.html
python -m http.server 8000 --directory build/web
```

访问 `http://localhost:8000`。Linux云环境可运行 `.codex/setup.sh` 配置编辑器与模板。Windows／Linux另有导出预设；构建文件和本地日志不提交Git。GitHub Actions的 [Check and export](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/actions/workflows/build.yml) 负责Web与桌面导出并提供 `game-exports` 产物，自动回归脚本与导出检查分开运行。

## 发布与性能

当前交付沿用2026年12月6日主线游戏版本，浏览器入口为上方GPT Site。源码提交与网站发布分别进行。

| 发布方式 | 使用方法 |
| --- | --- |
| 当前GPT Site | 保留现有试玩链接。 |
| itch.io | 面向游戏试玩与下载。Web导出目录中的文件打成ZIP，根目录包含index.html；创建HTML项目，上传并设置浏览器运行。[官方说明](https://itch.io/docs/creators/html5)。 |
| GitHub Pages | 适合从仓库发布静态Web导出。Settings → Pages选择GitHub Actions，再添加导出、上传Pages产物和部署工作流。[官方说明](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages)。 |
| Cloudflare | 已有手动备用工作流 `.github/workflows/deploy.yml`；需要配置见 [CREDITS.md](CREDITS.md)。 |

现行Web预设关闭线程，使用Compatibility渲染器。先在支持WebGL 2.0并启用硬件加速的桌面浏览器中对比窗口模式与全屏、当前网站与本地Web导出。加载慢与局内掉帧分别排查：更换静态托管主要改善分发；持续卡顿需要用Godot分析器检查脚本、物理与绘制耗时。现有版本已减少屏幕外扇形生成；后续可根据分析结果给纯视觉效果降低更新频率、减少重复HUD刷新或批量处理地面物品，保持屏幕外动物逻辑与实际视线判定。原生桌面版也可作为浏览器性能受限设备的选择。[Godot 4.5 Web说明](https://docs.godotengine.org/en/4.5/tutorials/export/exporting_for_web.html)。

## 项目信息与来源

共享仓库由 [sd5913](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens) 持有。2026年12月6日确认Canvas已提交，成员均有admin权限；共享进度、实现归属和检查记录见本页。

项目从Catch the Light课程起始项目逐步改造。游戏图片由刘派使用GPT辅助生成并反复筛选修改；ChatGPT／Codex参与方案、代码、诊断、测试与文档。配乐及游戏音效接入由Liu Yiqun负责，字体附带SIL OFL许可。完整署名、代码基线、音频来源说明与发布配置见 [CREDITS.md](CREDITS.md)。

开发资料：[功能与文件说明](PROJECT_GUIDE.md) · [玩法框架](GAME_FRAMEWORK.md) · [道具规则](ITEM_DESIGN.md) · [界面设计](UI_DESIGN.md)。部分设计文件保留演进过程，当前操作以本页为准。
