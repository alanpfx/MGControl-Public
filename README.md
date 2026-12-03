# MGControl · MG 车控助手

[加入 QQ 群：MG 车控助手交流（1048547373）](https://qun.qq.com/universal-share/share?ac=1&authKey=mP0d%2BInDEeQ5SUbRe4aXhIqIXR%2FPH3wBM6pXCouZ4Z9bGPtht5bxQXVb0wfRmMpX&busi_data=eyJncm91cENvZGUiOiIxMDQ4NTQ3MzczIiwidG9rZW4iOiJVemRJbElDQXNIanJxMVV5UWtTbEtoaXkyT2t4bTNMVlU2eldaRUxuZzVuMFduazN5UTZwdzJUdll0cC9IT3duIiwidWluIjoiMzA2ODA2OTQ3In0%3D&data=S9HyGqIYoxeeids4ghl0VT-x1pmEbJaOgcKGEBPJTB4qNMTf3iZro0IUhelRkrWgfaVW0aJ1_Ep2w3NRYxDuEA&svctype=4&tempid=h5_group_info)

面向 iPhone 的第三方车辆辅助工具：车况卡片、远程车控、蓝牙数字钥匙、无感开关锁、桌面小组件与实时活动。

**当前测试版：0.91（122）｜iOS 15.0 及以上｜主要围绕 2026 款 MG4 测试。**

0.91（122）：车辆名称、车牌号和显示开关加入 iCloud App 设置同步。705 项单元测试、31 项界面测试通过。双机与实车待验。[本版使用与验收](docs/0.91测试操作说明.md)。

0.90.7（121）：电动尾门实验、蓝牙监测恢复与车旁配件广播预检，以及新款 MG4 普通与充电场景取景优化。701 项单元测试、31 项界面测试通过。真机待验。[本版使用与验收](docs/0.90.7测试操作说明.md)。

0.90.6（120）：手机轨迹地图、里程来源和同车轨迹合并，新款 MG4 普通首页旋转时固定镜头。698 项单元测试、30 项界面测试通过。真机待验。[本版使用与验收](docs/0.90.6测试操作说明.md)。

0.90.5（119）：修复手机轨迹详情导航，完善蓝牙锁车后自动哨兵，更新新款 MG4 车模、玻璃、灯光及充电首页。694 项单元测试、29 项界面测试通过。真机与实车待验。[本版使用与验收](docs/0.90.5测试操作说明.md)。

0.90.4（118）：将车辆切换并入车名，收紧普通与充电首页布局，支持保存和恢复当前涂装，新增机盖与前挡、尾门与后挡共用画布。691 项单元测试、28 项界面测试通过。真机与实车待验。[本版使用与验收](docs/0.90.4测试操作说明.md)。

0.90.3（117）：改善蓝牙初始化、设备查找和回执不明后的短时恢复，更新设置布局、能耗月度概览及手机轨迹详情，修复涂装文件导入和锁屏实时活动外观。687 项单元测试、26 项界面测试通过。真机与实车待验。[本版使用与验收](docs/0.90.3测试操作说明.md)。

0.90.2（116）：离车锁车回执未确认时核对实车锁态，保留暂停保护。新增自动充电记账和手机轨迹蓝牙联动。修复文件选图和整车贴图导入，恢复锁屏实时活动车况。679 项单元测试、25 项界面测试零失败。真机和实车待验。[本版使用与验收](docs/0.90.2测试操作说明.md)。

0.90.1（115）：精简锁屏实时活动，调整灵动岛边距。修复自定义照片和整车贴图文件导入。临时下车移到蓝牙钥匙页并加入 Siri 和 NFC，iCloud 共享登录归入 iCloud。明确的认证时序异常只重连一次。676 项单元测试和 24 项界面测试零失败。真机和实车待验。[本版使用与验收](docs/0.90.1测试操作说明.md)。

0.90（114）：灵动岛、锁屏与设置页新增蓝牙快捷操作。无感设置新增信号尺和最近 30 秒曲线，保存阈值后同步更新状态岛。原厂无感开关和实验距离可在监测中设置。增加 iCloud 设置备份，修复小组件快捷模式遇到旧入口时弹出确认。671 项单元测试与 24 项界面测试零失败。覆盖安装与实车待验。[本版使用与验收](docs/0.90测试操作说明.md)。

0.89.7（113）：原厂近车解锁和离车闭锁接为正式开关，iPhone 17 Pro 可按需开启距离实验。修正 iOS 15 卡片上的滚动和系统配对码显示，增加覆盖安装双端版本诊断。664 项单元测试和 24 项界面测试零失败。设备与实车待验。[本版使用与验收](docs/0.89.7测试操作说明.md)。

0.89.6（112）：新增原厂近车解锁和离车闭锁的测试入口，记录提交、同一绑定读回和下次蓝牙连接同步阶段。修复自动车况刷新间隔回到 30 分钟的问题。662 项单元测试和 23 项界面测试零失败。设备和实车待验。[本版使用与验收](docs/0.89.6测试操作说明.md)。

0.89.5（111）：改进锁屏蓝牙重连，保留原有钥匙和钥匙串保护。空调与备车支持 Lo/Hi，首页充电与车辆提醒共用一张卡，新款 MG4 前灯增大光束并修整尾灯罩。661 项单元测试和 22 项界面测试零失败。设备和实车待验。[本版使用与验收](docs/0.89.5测试操作说明.md)。

0.89.4（110）：更新车辆广播辅助唤醒和分来源诊断，缩小车控确认弹窗。新款 MG4 修整后侧窗反光与环绕缩放，支持整侧贴图、机盖方向纠正及边缘渐隐。659 项单元测试和 22 项界面测试零失败。设备和实车待验。[本版使用与验收](docs/0.89.4测试操作说明.md)。

0.89.3（109）：新款 MG4 支持跨双门照片涂装、逐部位换图和原车底色。天幕前宽后窄，修平前挡内角，调整前后保险杠、低机位和车内屏幕。656 项单元测试和 22 项界面测试零失败。设备和实车待验。[本版使用与验收](docs/0.89.3测试操作说明.md)。

0.89.2（108）：新款 MG4 一次选图可裁剪 13 个车身部位，预览后应用。修正前灯及右侧轮毂显示，统一玻璃并调整低机位取景。654 项单元测试和 22 项界面测试零失败。设备和实车待验。[本版使用与验收](docs/0.89.2测试操作说明.md)。

0.89.1（107）：新款 MG4 更新前挡与深色天幕、原厂轮毂和前后展示牌，加入三套展车涂装。改进外观交互与小组件诊断。651 项单元测试和 22 项界面测试零失败。设备和实车待验。[本版使用与验收](docs/0.89.1测试操作说明.md)。

0.89（106）：新款 MG4 环绕车模、隐私玻璃与本地自定义涂装，修正充电结束与自动更新，调大中号小组件设计 01 和 02。649 项单元和 22 项界面测试零失败。设备安装、系统文件导入和实车待验证。[本版使用与验收](docs/0.89测试操作说明.md)。

0.88.4（105）：新款 MG4 六色反射和提亮、专属充电场景、自动行程漏记修复。648 项单元和 22 项界面测试零失败，真机与实车反馈按本版清单记录。[本版使用与验收](docs/0.88.4测试操作说明.md)。

0.88.3（104）：新增本机自动行程记录、充电和门窗等状态岛、顶部蓝牙配对码。新款 MG4 六色车漆、侧窗及主题灯光已调整。645 项单元和 22 项界面测试全部通过，真机与实车仍待验。[本版使用与验收](docs/0.88.3测试操作说明.md)。

0.88.2（103）：充电电压/电流/计算功率正式展示，停止后按较新车况恢复车控；新增默认关闭的小组件固定动作快捷模式，明确启用后打开App直接执行，仍需手机解锁和安全码。修正浅色实时活动与经典中号可读性。正式640单元+21UI零失败，最终两IPA核验通过；仅提供主程序与TrollStore，自动行程未包含，真机Widget/签名容器及实车闭环待验。[本版使用与验收](docs/0.88.2测试操作说明.md)。

0.88.1（102）：蓝牙阶段诊断、默认关闭的iOS17+系统自动重连原型、后台条件预检，以及可选前台充电电气自动更新（1/2/5/10/30分钟）。629单元+20UI零失败，最终三包核验通过；配件迁移尚未启用，真机后台/耗电、Widget与实车待验。[本版使用与验收](docs/0.88.1测试操作说明.md)。

**严禁营利性与商业性使用。** 下载安装、阅读或分享前，请先阅读 [非商业使用与禁止营利协议](LICENSE)。

[安装与使用](docs/INSTALL.md) · [免责声明](docs/DISCLAIMER.md) · [更新日志](CHANGELOG.md) · [公开范围](docs/SOURCE-SCOPE.md) · [版权声明](COPYRIGHT.md)

0.91 直接下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.91/MGControl-V0.91-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.91/MGControl-V0.91-widget-trollstore-appgroups.ipa)。

0.90.7 直接下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.7/MGControl-V0.90.7-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.7/MGControl-V0.90.7-widget-trollstore-appgroups.ipa)。

0.90.6 直接下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.6/MGControl-V0.90.6-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.6/MGControl-V0.90.6-widget-trollstore-appgroups.ipa)。

0.90.5 直接下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.5/MGControl-V0.90.5-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.5/MGControl-V0.90.5-widget-trollstore-appgroups.ipa)。

0.90.4 直接下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.4/MGControl-V0.90.4-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.4/MGControl-V0.90.4-widget-trollstore-appgroups.ipa)。

0.90.3 直接下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.3/MGControl-V0.90.3-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.3/MGControl-V0.90.3-widget-trollstore-appgroups.ipa)。

0.90.2 直接下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.2/MGControl-V0.90.2-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.2/MGControl-V0.90.2-widget-trollstore-appgroups.ipa)。

0.90.1 直接下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.1/MGControl-V0.90.1-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90.1/MGControl-V0.90.1-widget-trollstore-appgroups.ipa)。

0.90 直接下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90/MGControl-V0.90-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.90/MGControl-V0.90-widget-trollstore-appgroups.ipa)。

0.89.7 直接下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.7/MGControl-V0.89.7-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.7/MGControl-V0.89.7-widget-trollstore-appgroups.ipa)。

0.89.6 历史下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.6/MGControl-V0.89.6-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.6/MGControl-V0.89.6-widget-trollstore-appgroups.ipa)。

0.89.5 历史下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.5/MGControl-V0.89.5-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.5/MGControl-V0.89.5-widget-trollstore-appgroups.ipa)。

0.89.4 历史下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.4/MGControl-V0.89.4-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.4/MGControl-V0.89.4-widget-trollstore-appgroups.ipa)。

0.89.3 历史下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.3/MGControl-V0.89.3-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.3/MGControl-V0.89.3-widget-trollstore-appgroups.ipa)。

0.89.2 历史下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.2/MGControl-V0.89.2-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.2/MGControl-V0.89.2-widget-trollstore-appgroups.ipa)。

0.89.1 历史下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.1/MGControl-V0.89.1-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89.1/MGControl-V0.89.1-widget-trollstore-appgroups.ipa)。

0.89 历史下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89/MGControl-V0.89-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.89/MGControl-V0.89-widget-trollstore-appgroups.ipa)。

0.88.4 历史下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.88.4/MGControl-V0.88.4-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.88.4/MGControl-V0.88.4-widget-trollstore-appgroups.ipa)。

0.88.3 历史下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.88.3/MGControl-V0.88.3-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.88.3/MGControl-V0.88.3-widget-trollstore-appgroups.ipa)。

0.88.2 历史下载：[主程序（带小组件）IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.88.2/MGControl-V0.88.2-widget-ready-unsigned.ipa) · [TrollStore 专用 IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.88.2/MGControl-V0.88.2-widget-trollstore-appgroups.ipa)。

0.88.1历史下载：[带小组件IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.88.1/MGControl-V0.88.1-widget-ready-unsigned.ipa) · [纯App IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.88.1/MGControl-V0.88.1-app-only-ready-unsigned.ipa) · [TrollStore专用IPA](https://github.com/alanpfx/MGControl-Public/releases/download/v0.88.1/MGControl-V0.88.1-widget-trollstore-appgroups.ipa)。安装包保留现有UI与3D模型，源码及设计原稿不公开。

> 本项目不是 MG Live 官方客户端，与上汽、名爵及官方车联网服务不存在官方隶属或背书关系。请先阅读免责声明，始终保留官方 App 和实体钥匙。
>
> 此仓库仅提供发布文档及经过审查的构建支持。应用 UI 源码、设计原稿、3D 模型及相关制作资源不公开。UI 设计著作权归孔乙己KongYJen所有；3D 模型及相关原创源码著作权归作者所有，第三方权利与许可保留。

0.87（98）测试版：长按卡片进入编辑，双列拖动吸附、上下移、保存取消与恢复默认均有反馈；移除单列／大字号选项。新增可选 iCloud 共享登录凭据，以及本地充电记账、费用与加权能耗统计、CSV 导出。613 项单元 + 17 项原生 UI 零失败，18 项 Python 及最终三包核验通过。iCloud 两机到达、系统分享、Widget 宿主和实车仍待验；已有钥匙不清除不重领。[使用与验收](docs/0.87测试操作说明.md)。

0.86（97）测试版：正式共享远控凭据导出/导入，其他设备确认保存后无需再次短信登录；远控和蓝牙身份独立，复制按钮就近反馈。573项单元+11项UI零失败，18项Python及最终三包核验通过。用户已报告同会话双机交替只读成功，本版远控与长期共存、设备/Widget宿主仍待验证；iCloud未包含。[使用与验收](docs/0.86测试操作说明.md)。

0.85.4（95）测试版：单次文件选择独立持有解密码，避免窗口关闭/页面输入清理影响回调；A导出码与B输入分开，文件名带唯一编号。分开显示格式、认证不匹配、解密后结构/时钟/有效期失败。565项单元+10项UI零失败、18项构建脚本测试和三包核验通过；真实两机导入及本次手机根因仍待验证，不改主登录或蓝牙钥匙。[测试步骤](docs/0.85.4测试操作说明.md)。

0.85.3（94）测试版：加密实验改为原生复制式文件导入，增加完整加密JSON文本备用入口、固定取消按钮与键盘收起，就近显示读取/解密/取消反馈。563项单元+10项UI零失败、18项构建脚本测试通过。系统文件提供器实际文件点选、Widget宿主和实车仍待验证，不改主登录或已有蓝牙钥匙。[测试步骤](docs/0.85.3测试操作说明.md)。

0.85.2（90）测试版：远控后模型保留待确认目标姿态，较新匹配车况接管，明确失败恢复；暂停时充电线保留绿色示意。增加按车辆保存的3D/2D切换和自定义车牌，修正加密实验文件选择及取消反馈。560项单元+9项UI零失败，18项构建脚本测试与三包检查通过；系统文件选择器、Widget宿主、真机显示及实车闭环仍待验证。已有钥匙不清除不重领。[测试步骤](docs/0.85.2测试操作说明.md)。

0.85.1（88）测试版：统一中性页面与3D背景，加入共用会话加密导入只读验证，解密码本机剪贴板保留5分钟。A导出后B不短信登录，按A→B→A→B读取车况；不覆盖两端登录和蓝牙钥匙。557项单元+9项UI零失败，三包检查通过；双机共存、真机与实车待验证。iCloud同步未包含。[测试步骤](docs/0.85.1测试操作说明.md)。

0.85（87）测试版：主账号改用MP登录后交换车控凭据（安卓版路径），蓝牙账号与离线钥匙独立保留。覆盖安装后，在设置里重新登录一次主账号才能启用新路径。新增充电状态卡片与银灰充电桩/流动电缆示意；电压、电流、功率暂无本车详情响应，保留空值。552项单元与9项UI交互测试零失败，三类IPA包检查通过；双机共存、真机与实车待验证，不保证服务端不会撤销凭据。本版没有新增跨设备凭据分享入口。[测试步骤](docs/0.85测试操作说明.md)。

0.84：修复「车控正常、只有蓝牙钥匙一直报14101」的鉴权通道问题——车控走MP直连令牌、数字钥匙走交换令牌，后者被作废时车控仍正常，只有钥匙接口拒绝；本版在数字钥匙通道失效时用最新登录重新交换并只重试一次，同时把「令牌失效」与「账号无钥匙权限」在提示和诊断里分开。正式云端测试、三类IPA核验与本地可信归档仍按流程复核；真机安装、Widget宿主、iOS15启动与实车闭环待验收。[测试步骤](docs/0.84测试操作说明.md)。

0.83：原厂无感按官方两条线路实现（优先云端下发的广播UUID，缺失时用钥匙里的bleMac本地推算），推算规则以实车广播校准，与安卓扫描值逐字符一致；修复首页四个快捷入口和空调控制在缺少安全码时"点了没反应"的问题，按钮保持可点并给出明确提示，禁用态同时显著变淡。正式云端测试、三类IPA核验与本地可信归档仍按流程复核；真机安装、Widget宿主、iOS15启动与实车闭环待验收。[测试步骤](docs/0.83测试操作说明.md)。

0.81：整合首页五个矢量入口、统一可取消车控弹窗、蓝牙灰蓝状态入口、空调实际状态切换、iOS26原生玻璃导航与旧系统尾部留白；新增小组件独立风格与六车色适配、离线钥匙故障容错、离车保电关闭及哨兵开启识别/延迟确认。导入最新2026模型，补三角玻璃、低机位、珠光清漆、垂直投影与统一悬浮顶，保留原版尾门联动。正式510项单元+8项UI交互零失败，18项Python、模型本地8项独立检查/10项WebGL、最终三IPA与可信本地归档核验通过；设备安装、真实Widget宿主、iOS WebGL/GPU及实车闭环仍待验收。卡片自由拖拽未包含，能耗仍未接通，已有钥匙不清除不重领。[测试步骤](docs/0.81测试操作说明.md)。

0.80：缩小悬浮导航并保留整块点击区域与底部滚动留白；无感开关即时保存，信号规则合卡保存；原厂无感方案改二级入口，NFC与Siri说明精简并提供快捷指令入口；修复小组件浅深色同步、前窗重复内框，保留0.78原尾门动画并加入成功回执展示与解锁灯效。正式云端470项单元测试和4项模拟器点击测试零失败，18项Python检查、最终三IPA及本地可信源码归档核验通过。真机、签名后共享容器、桌面宿主及实车仍待验证；不清除或重领已有钥匙。[测试步骤](docs/0.80测试操作说明.md)。

0.79：新增两款按 Illustrator 原稿重建的中号小组件（车辆图片版、简洁版），在设置→中号小组件风格中切换，经典、小号和大号保留。苹方动态文字、原矢量图标和透明车辆图，四个入口为锁车/解锁、鸣笛寻车、空调开关、后备箱，均进入主App确认流程。车辆图版有静态玻璃高光，系统透明/着色模式会改变配色。463项iOS测试零失败，三包静态检查与本地私有源码归档验证通过；真机桌面、运行时共享容器及实车待验证。首页卡片拖拽本版仅完成方案。[测试步骤](docs/0.79测试操作说明.md)。

0.78：新增默认关闭的持续后台定位增强连接；优化初始强信号误解锁、备车保存反馈、Siri前台切换等待与活动更新队列，设置增加实时活动/灵动岛总开关。导入已确认的模型接缝、固定窗、灯组、天幕与后车标修复。云端测试/编译及三包静态核验通过，设备与实车仍待验证；已有钥匙无需清除或重新领取。增强模式在蓝牙钥匙→无感开关锁设置中开启并保存，需始终允许定位，会增加耗电。

0.77：修正设置保存/暂停/授权反馈及主账号登录入口，手机号隐藏中间四位，精简首页及历史实验入口。iBeacon参数支持尽力自动采集但仍由用户启用；改进2026车模灯组、内饰、玻璃、同色把手、后雨刮和MG标识，移除车牌及牌框。456项iOS测试零失败，三包静态核验通过；真机与实车仍待测试。[测试步骤](docs/0.77测试操作说明.md)。

0.76：修正主账号选择覆盖蓝牙映射、登录按钮重复点击无反馈及车辆列表解析；滚动内容按悬浮导航高度留白。加入2026 MG4参考模型和门窗/尾门动画，改善材质及背景。450项iOS测试0失败，三种IPA包检查通过；新版设备/实车待测。iBeacon辅助默认关闭，必须确认本车广播参数后使用，不保证唤醒成功。[测试步骤](docs/0.76测试操作说明.md) · [如何确认本车iBeacon参数](docs/iBeacon参数确认.md)。

0.75：正式主账号登录切换为MP直接登录。主账号凭证用于网络车况与远控，蓝牙配置可单独选择主账号或登录分享账号，互不覆盖；保留已有离线钥匙。更新后在设置→主账号远程控车→登录/更新主账号远控凭证，短信登录一次主账号切换新通道，无需清除或重领蓝牙钥匙。3D背景跟随界面颜色，悬浮导航增加底部留白。云端测试、编译及三个IPA静态核验通过，逐项实车待测。[测试步骤](docs/0.75测试操作说明.md)。

0.74：修正悬浮导航点击区域和底部留白，更新3D背景，演示后备箱可明确打开/关闭。备车加入预约时间和重复星期；哨兵支持自动执行或开启前询问；设置可开启车控结果本地通知，系统消息可只读查看。Siri复用蓝牙快捷指令。云端测试/编译和三包静态核验通过，真机及本版实车待测。[逐项测试说明](docs/0.74测试操作说明.md)。

已有用户报告0.73的停车照片、计划新增删除、MP锁车，以及官方App重新登录后再次MP锁车成功；该结果限本次账号设备，不代表分享账号授权或长期共存。此段为0.74历史状态；0.75正式入口已切换MP，旧实验仍单独保留作对照。

0.73：3D车型进入首页，增加地面阴影与尾门状态动画；悬浮导航在新系统采用原生玻璃效果，保留底部空间。停车照片外部显示入口和五视角缩略图，点击进入五方位选择、缩放与保存详情。备车可新增、编辑、删除及取消预约；新预约时间仍在官方App配置。使用旧款MG4参考模型，车型外观不代表实车。云端测试与三包核验通过，设备及实车结果待反馈。

设置 → 实验 → MP直接登录 · 独立验证：新增仅验证安全码、用户明确确认后提交一次锁车及查询任务结果。旧实验凭据未保存登录身份时，请在实验页重新短信登录一次；不影响正式登录或BLE钥匙，不需要重新领取。先只读检测，再仅验证PIN，最后在安全停车条件下确认一次锁车并核对实车。失败或结果未知不要重复下发。已有同一凭据短时只读共存反馈，但远控授权、官方重新登录后的影响和长期共存仍未证实。

0.71：按车辆保存主账号凭证，统一远控token与请求身份；明确拒绝车况刷新时提示过期并保留界面。修正BLE当前账号授权、3D资源响应与底部导航遮挡；备车和能耗增加异常保护。云端测试/两种编译、三包摘要/权限/兼容性核验通过，实机与实车结果继续按设备记录。保存副本不能恢复服务端已撤销token。

0.70修好 3D 预览的资源定位（蓝色文件夹在包里是目录，`Bundle.url(forResource:)` 对目录返回 nil，所以页面和模型一直加载失败），并移除页面 CSP、清掉未随包的 Draco/KTX2 解码器配置，失败时直接显示原因；登录会话失效判定改为「只记录不删凭据」：官方 App 重新登录导致的 14101/14102/14108 不再把本机登录和车辆缓存清掉，首页给出说明条与重新登录入口，蓝牙钥匙不受影响；分享账号登录不再清空当前车辆。

0.67新增充电、一键备车与能耗入口；蓝牙仅增加旧配对提示，配置流程与0.66一致。

0.66优化蓝牙配置流程，现在由程序自动判断当前连接步骤，失败后会从中断处继续执行，不需要用户再自行分布执行。

0.65测试已通过，精确测试总数未提取，不沿用0.64的379项。

0.64起支持主App与小组件共享组统一匹配；已有部分证书设备确认同步成功，巨魔覆盖升级异常仍按设备排查。详见[共享组适配说明](docs/WIDGET-GROUP-MATCHING.md)。

0.63已通过369项测试与两种设备构建，三种IPA已发布；后续已获一次锁车后自动开启哨兵的实车成功反馈，当前状态显示问题仍待处理。[使用与测试步骤](docs/LOCK-SENTINEL.md)。

0.63：新增默认关闭的锁车后自动哨兵。需联网、新车况确认上锁及安全码；受理不代表最终开启成功，其他设备仍须实测。入口：设置 → 锁车后自动开启哨兵。

0.62：增加小组件分阶段错误码与安装后包内权限诊断，巨魔专用包改用精确应用标识。iOS15.5巨魔包已获同步成功反馈，其他签名方式需分别核对共享权限；未更改蓝牙及远控协议。

0.61：实车渲染首页、合并快捷入口、双列卡片、统一舒适控制与浮动导航。355项测试及两种构建通过；普通IPA已规范755/644权限。巨魔小组件另提供带App Groups权限的专用补包，参见[安装验证说明](docs/TROLLSTORE-WIDGET.md)。车辆认证与车控协议未改动，真机外观待反馈。一键备车尚未接入。

## 给设计师：UI设计工作台

独立原生仿真App，可调系统图标、按钮尺寸、字号、间距、卡片样式、颜色与顺序，并导入/导出JSON设计文件。无需登录，不连接车辆，可与正式App并存。


首版是参数式编辑，尚无桌面拖拽或自定义图片图标；正式MGControl尚未直接读取此配置，不能宣称已实现自动1:1还原。

## 项目介绍

MGControl 使用 SwiftUI 构建，目标是在 iPhone 上集中展示最近车况、提供经过确认的快捷操作，并把蓝牙钥匙入口独立出来，以便在网络不可用时使用已准备好的本机钥匙。

### 安装包功能

| 模块 | 当前能力与边界 |
| --- | --- |
| 车况 | 电量、续航、里程、低压电池电压、温度、胎压、门锁门窗及数据时间；缺失数据不会伪装为实时值 |
| 远程车控 | 锁车、解锁、车窗通风、关闭车窗、鸣笛寻车；是否可用由车辆和账号实际权限决定 |
| 空调 | 温控、制冷、制热和关闭空调集中在同一面板；部分模式仍需车型实测 |
| 车辆位置 | 展示车辆最近上报位置对应的地址及定位时间，需账号授权及有效位置数据 |
| 蓝牙钥匙 | 配置、系统配对、初始化、手动开关锁；已准备且有效的本机资料可供离线连接使用 |
| 持续连接 | 保存成功认证并控车的设备后，持续等待该设备进入通信范围；不保证进程永久运行 |
| 无感控制 | 近车解锁、离车锁车分别开关；信号阈值、持续时长、动作冷却可调，属于实验功能 |
| 自动刷新 | 可设置 10 分钟、30 分钟、1 小时、2 小时、3 小时、4 小时、5 小时、6 小时；后台执行时点由 iOS 调度 |
| 系统展示 | 桌面小组件；iOS 16.2 及以上支持实时活动，灵动岛还需兼容机型；显示最近同步的数据和明确的状态时间 |
| 个性化 | 系统/浅色/深色外观、车辆颜色、自定义车名；小组件跟随App外观或系统模式 |

0.60 已通过354项自动化测试及两种安装包构建，最低系统保持iOS15.0。首次配对采用最多15秒的完整车架号识别记录、3秒内广播和固定1秒确认窗口，减少间歇名称造成的重复等待；保留多候选冲突拦截与手动扫描回退。新识别逻辑仍需实车复测，特定新设备的认证失败也需单独验证。保留0.58的系统蓝牙恢复、锁车后车况核验及默认关闭的位置辅助。

测试时建议先关闭位置辅助，验证在线锁车核验和离线蓝牙开关锁；再到“蓝牙钥匙 → 无感开关锁设置”开启并保存位置辅助，确认系统定位权限为“始终”，锁车后离开停车区域再返回对比。位置只用于辅助准备连接，不用 GPS 直接开关锁，也不持续开启高精度定位。后台事件由 iOS 调度；进程重启后钥匙串不可读时需解锁，不保证强退或熄屏持续运行。

小组件的快捷按钮会打开 App 中对应操作入口，再由用户确认；不会因为点击图标就直接在后台发出车辆指令。分享钥匙的“全功能”不等同于拥有车主网络远控权限，不能借本 App 获得未被授予的权限。

### 已有验证与待验证内容

- 用户已反馈：数字钥匙配对、初始化、蓝牙手动解锁/锁车、离线连接及车辆检测钥匙启动、0.51 的自动连接可用。
- 0.54 完整内部版本通过 316 项测试，以及带小组件和纯 App 两种未签名 arm64 安装包编译。
- iOS 15 真机首次登录、蓝牙配对、无感响应速度、不同机型与长时间后台表现仍需实车验证。自动化测试不能替代车辆测试。
- 座椅通风/加热、方向盘加热、远程通风和极速冷暖已接入；部分功能已获车主成功反馈，副驾座椅加热此前出现失败回执，仍待排查。具体可用性受车型与账号权限限制。
- 暂不宣称支持其他名爵/荣威车型；车辆、账号权限及系统版本不同，结果可能不同。

## TrollStore 安装修复

0.60 已补发文件名含 `trollstore` 的权限修复包，巨魔用户请优先下载这两个新包。修复包仅规范 ZIP 条目权限，包内文件内容与原 0.60 一致，版本仍为 0.61（45）。后续导出和发布自动规范目录、Mach-O 可执行文件为755、资源为644。错误181也可能有其他原因，使用修复包仍失败时请反馈完整安装日志。

## 快速开始

1. 阅读 [免责声明](docs/DISCLAIMER.md)，在 Release 下载合适的 **未签名 IPA**。
2. 使用自己的合法签名方式安装。首次安装前确认是否能正确签名小组件和 App Groups；不支持时选 `app-only`。
3. 根据 [安装与使用](docs/INSTALL.md) 使用自己的手机号完成验证登录和车辆确认；本次完整包已内置应用登录配置，不再要求手动导入。项目不会分发任何真实账号、令牌、安全码或钥匙。
4. 蓝牙钥匙页选择“设置蓝牙钥匙/继续设置”，按准备、连接和验证推进。已有钥匙复用；用户确认开关锁且车辆执行成功后自动保存连接设备，无需先手动清除旧凭据。
5. 无感开关锁默认关闭。先在停车、随身携带实体钥匙的情况下单独开启和测试。

## 公开内容与版权

本仓库保留安装说明、测试清单、更新日志、发布校验记录与构建支持，不提供可重建完整应用的源码或 UI 预览工程。UI 设计归孔乙己KongYJen所有，模型及相关原创源码归作者所有。详见 [版权声明](COPYRIGHT.md) 和 [公开范围](docs/SOURCE-SCOPE.md)。

编译安装包保留现有 UI、3D 模型及功能，可继续公开分发；保密范围是源码、设计原稿和模型制作工程。删除当前分支不会抹除历史提交及他人副本，历史资源清理情况单独记录。

## 反馈与隐私

请通过 [Issues](https://github.com/alanpfx/MGControl-Public/issues) 提供版本号、iPhone/iOS 信息、操作步骤及脱敏诊断。不要公开上传手机号、完整车架号、车辆地址、账号令牌、配对码、数字钥匙、HAR 或系统诊断原包。提交截图前遮挡个人与车辆信息。

定位、车况和远控需要相应服务与账号权限；验证页面、地图/地址解析也可能使用相关服务提供方。请不要把本项目理解为“所有网络请求都不会离开手机”。

## 源码、标识及鸣谢

本项目采用自定义的 [MGControl 非商业使用与禁止营利协议](LICENSE)。**严禁营利性和商业性使用**，包括收费分发、付费激活、收费签名/安装/配置服务、广告变现及商业捆绑。个人非商业学习、研究与使用须保留协议、出处及免责声明；修改和分享不得取消原有非商业限制。

这是自定义个人非商业使用许可，不是 MIT、Apache 或其他标准开放源代码许可证。品牌、商标与相关素材权益归各自权利人，协议不授予第三方标识使用权。详见 [源码范围](docs/SOURCE-SCOPE.md)。

文档组织参考了 [MR Linker（上汽车联助手）](https://gitee.com/yangyachao-X/mr-linker) 的项目介绍、安装和使用说明结构，本文针对 MGControl 独立编写；两者系统平台、功能及许可不应混同，不代表代码合作或授权。


NFC 与快捷指令设置：[使用说明](docs/NFC快捷指令使用说明.md)。iOS 16+ 原生动作；iOS 15 打开 URL 后确认。当前绑定车辆需单独授权。
