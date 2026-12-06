# Credits / 素材与工具

## Code and gameplay / 代码与玩法

The project grew from the course's **Catch the Light** starter ([initial repository baseline](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0f200ed0c3a71af8786e1bfdb83d8629758a7f0a)). Team changes are traceable through Git history and the contribution records in [English](README.md) and [中文](README.cn.md).

项目从课程Catch the Light起始项目改造。玩法与机制参考《吸血鬼幸存者》及同类生存割草游戏的短局积累、范围收集与增益组合，结合本项目的农场、遮挡与追捕规则；此处说明玩法参考，不代表使用这些游戏的代码或素材。

Gameplay draws inspiration from *Vampire Survivors* and related survival horde games: short-run accumulation, proximity gathering and combined buffs, adapted to this project's farm, occlusion and pursuit rules. This describes design inspiration, not use of those games' code or assets.

## Images, audio and fonts / 图片、音频与字体

| Material / 内容 | Attribution / 署名 | Source or license / 来源或许可 |
| --- | --- | --- |
| Characters, environments, animals, items and game images / 游戏图片 | Liu Pai / 刘派 | GPT (ChatGPT image generation), repeatedly generated, selected and revised before integration; confirmed by the contributor on 6 December 2026. 使用GPT多轮生成、筛选和修改。 |
| Title-screen integration / 标题画面接入 | Liu Yiqun; Yan Yiming; later menu revisions by Liu Pai | Integration and layout contributions are recorded separately from image creation. 接入、排版与后续菜单改造见README贡献记录。 |
| Four map music loops / 四图配乐 | Contributed by Liu Yiqun (`LiuYiqun7`) | `assets/audio/music/`; introduced in `ebc4605`, loop handling refined in `0868b4a`. |
| Gameplay effects and animal calls / 玩法音效与动物提示 | Contributed by Liu Yiqun (`LiuYiqun7`) | `assets/audio/gameplay/`; `ebc4605`, `0c87019`. |
| Early prototype sound cues / 早期原型声音 | FAN Wenqing (`Thermomento`), with Codex assistance | Root `assets/audio/*.wav`; initial prototype `a1a72a7`. |
| Source font / Source字体 | Adobe | SIL OFL 1.1, [bundled license](assets/fonts/OFL.txt). |
| Press Start 2P | The Press Start 2P Project Authors | SIL OFL 1.1, [bundled license](assets/fonts/PressStart2P-OFL.txt). |
| Engine / 引擎 | Godot 4.5.1 Standard | [Godot license](https://godotengine.org/license/). |

Audio entries identify the contributor and integration history. The repository does not contain a complete per-file account of audio production tools or third-party licenses; contributor attribution alone does not establish redistribution rights for any third-party source.

音频条目记录提供者与接入历史。仓库未包含完整的逐文件制作工具或第三方许可说明，提供者署名本身不代表已确认第三方素材的再分发许可。

## AI assistance / AI协助

ChatGPT/Codex assisted scope planning, code implementation, diagnosis, regression scripts, performance investigation and bilingual documentation. GPT image generation was used for the game images described above. Workload records identify implementation and integration work alongside each contributor's Git history.

ChatGPT／Codex用于方案拆分、代码实现、问题诊断、回归测试、性能排查与双语文档；GPT图像生成用于上述游戏图片。各成员实现和集成工作见README与Git历史。

## Optional deployment configuration / 备用发布配置

No secrets are required to play or run the source locally. 游戏与本地运行无需密钥。

The optional Cloudflare workflow `.github/workflows/deploy.yml` uses the GitHub Actions `production` environment:

| Type / 类型 | Name / 配置名 |
| --- | --- |
| Variable / 变量 | `CLOUDFLARE_WORKER_NAME` |
| Secret | `CLOUDFLARE_API_TOKEN` |
| Secret | `CLOUDFLARE_ACCOUNT_ID` |

Configure these through GitHub Actions/environment settings and run the workflow manually. Credentials stay in platform settings, outside Git. The primary host is GitHub Pages, deployed by `.github/workflows/pages.yml` without additional secrets. The earlier GPT Site remains a separate demo.

在GitHub Actions／环境设置中配置后手动运行。凭据不写入仓库；主发布使用 `.github/workflows/pages.yml` 部署到GitHub Pages，无需额外密钥；早期GPT Site作为独立试玩页保留。
