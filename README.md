# 流体牛 · StoneBlock 4 简体中文补丁

适用于 FTB StoneBlock 4 1.25.0、Minecraft 1.21.1、NeoForge 21.1.268 和 Moo Fluids 1.3.6。请保留整合包自带的流体牛模组。

## 安装

关闭游戏后按表放置文件，再在游戏里选择简体中文并启用资源包，建议将它移到顶部。下载单个文件即可，整个仓库的 ZIP 不能作为资源包使用。

| 下载 | 放置目录 | 用途 |
| --- | --- | --- |
| [简体中文资源包](https://github.com/KomariF/MooFluids-zh_CN/raw/main/dist/MooFluids-zh_CN-1.21.1.zip) | resourcepacks | 物品、流体牛罐、繁育、转化、提示与补丁文字 |
| [客户端文字扩展](https://github.com/KomariF/MooFluids-zh_CN/raw/main/dist/moozh-1.0.0.jar) | mods | 配合资源包翻译 Jade 状态、倒计时、JEI 成功率及内置服务器流体列表命令的标题 |

扩展只在客户端环境加载。加入他人游戏无需同步此汉化，独立服务器不用安装。扩展不添加注册内容或网络通道。切换其他语言可保留原版提示。遇到兼容问题可先移出 moozh-1.0.0.jar 再启动游戏。

## 流体牛速查

| 对普通牛使用 | 结果 |
| --- | --- |
| 黏土苹果 | 从 15 种流体中按权重随机选择 |
| 水桶 | 水 |
| 烈焰棒 | 熔岩 |
| 末影之眼 | 熔融末影珍珠 |
| 绝缘树脂 | 胶乳 |

幼年流体牛长大后可以采集流体。奶桶能让流体牛变回普通牛。用炼金玻璃瓶查看 JEI 繁育配方，例如熔融铁牛和熔融镍牛有机会生出熔融殷钢牛。流体名称沿用对应模组的语言文件。

## 可选任务补丁

在仓库根目录用 PowerShell 7 运行下列命令，把示例路径替换为实例目录。脚本仅识别匹配的原版中文任务文件和已应用 [养鸡补丁](https://github.com/KomariF/RoostUltimate-zh_CN) 的版本。如需两个补丁，先处理养鸡任务。脚本生成新文件，检查后请先备份原文件，再将新文件放回原处并改为原文件名。

~~~powershell
$instance = "D:/MC/.minecraft/versions/FTB StoneBlock 4"
./quests.ps1 -Source "$instance/config/ftbquests/quests/lang/zh_cn.snbt" -Destination "$PWD/zh_cn.new.snbt"
~~~

## 构建及验证范围

pack 下的 assets 和 pack.mcmeta 位于资源包根目录。addon 包含扩展源码。构建需要 JDK 21 或更新版本、PowerShell 7 和本机 NeoForge 的 SRG 客户端、Brigadier 及 Mixin 库。

~~~powershell
./build.ps1 -Libraries "D:/MC/.minecraft/libraries"
~~~

已离线核对 21 个原模组英文语言键及占位符，测试了文字替换与非中文回退，并检查任务差异。未在游戏内验证实际注入和布局。不同版本的整合包、其他模组的流体翻译及独立服务器发出的固定文字可能有差异。

## 许可

本项目原创译文和补丁代码按 MIT 许可发布。不含原模组程序、整合包、完整任务文件或个人游戏数据。
