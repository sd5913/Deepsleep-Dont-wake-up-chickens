# Credits / 来源与工具

游戏中的图片素材由刘派使用 GPT（ChatGPT 图像生成功能）辅助制作，经过多轮生成、筛选和修改后整合进游戏。此说明依据素材制作者于2026年12月6日的确认。字体与音频分别登记如下。

| 内容 | 已核实来源 / 说明 | 许可 / 待补 |
| --- | --- | --- |
| Source 字体 | Adobe；见仓库随附版权声明 | SIL OFL 1.1，[许可](assets/fonts/OFL.txt) |
| Press Start 2P 字体 | The Press Start 2P Project Authors | SIL OFL 1.1，[许可](assets/fonts/PressStart2P-OFL.txt) |
| 角色、场景、动物与道具图集 | 刘派使用 GPT 辅助生成 | 多轮生成、筛选、调整并整合进游戏 |
| 标题画面及其他游戏图片 | 刘派确认游戏图片均使用 GPT 辅助制作 | 经多版修改后用于游戏 |
| BGM与音效 | assets/audio 中的曲目与音效 | 提供者补原创/生成/第三方来源、作者、工具、许可或授权链接 |
| 游戏引擎 | Godot 4.5.1 Standard | [Godot license](https://godotengine.org/license/) |
| AI开发协助 | ChatGPT / Codex 用于代码协助、诊断、测试和文档；本次辅助修复视野性能与音乐循环 | 小组审阅最终结果；未把自动检查表述为真人试玩 |

素材登记格式：文件/目录｜提供者｜作者/工具｜来源URL或原创说明｜许可/参考使用权｜修改内容。
团队代码贡献以Git提交和PR为依据；导师反馈和周进度由实际参与者填写，不由AI推测补全。


## 代码基线与发布配置

项目从课程的 Catch the Light 起始项目逐步改造，仓库初始基线为 [0f200ed](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0f200ed0c3a71af8786e1bfdb83d8629758a7f0a)。原始基线与小组后续实现可沿Git历史区分；具体个人贡献见中英文README。若另有参考代码、游戏或外部素材，请由实际使用者补充出处和修改说明。

游戏本地运行不需要密钥。备用Cloudflare手动发布工作流位于 `.github/workflows/deploy.yml`；维护者需在仓库的GitHub Actions／production环境中配置变量 `CLOUDFLARE_WORKER_NAME`，以及Secrets `CLOUDFLARE_API_TOKEN`、`CLOUDFLARE_ACCOUNT_ID`，再运行手动部署。文档只登记配置名，凭据由有权限的维护者在平台中管理。现有Sites试玩发布流程独立于这一备用工作流。

### 音频提供者需补充的资料

| 范围 | 当前可追溯记录 | 提供者填写 |
| --- | --- | --- |
| 四图BGM，`assets/audio/music/` | `ebc4605`；贡献记录中的 LiuYiqun7 | 原创／AI生成／第三方；作者、制作或生成工具；若第三方则提供来源链接与使用许可；如有参考曲目说明参考方式 |
| 游戏音效与动物提示声，`assets/audio/gameplay/` | `ebc4605`、`0c87019`；贡献记录中的 LiuYiqun7 | 按相同来源分组说明制作方式、作者／工具、第三方来源与许可 |
| 早期基础音效，`assets/audio/*.wav` | 原型 `a1a72a7` 的生成与交付记录 | 如当前仍分发，补充原始生成脚本或制作工具说明；与后续配乐、动物提示分别登记 |

维护者可填文件或目录、作者／工具、来源、修改方式和授权依据。现有贡献记录确认谁提供或接入音频，尚未确认全部文件的具体来源。
