# GTA VI 真实车标与简体中文真车名（2.1.0 汉化分支）

本分支在原版 `gta6-real-car-logos 2.1.0` 基础上新增完整简体中文（`zh-CN`）真实品牌与车型名称汉化：

- 覆盖 `data/lang/chinesesimp_final.rpf` 中全部 672 处修改（`idb_vehicle` 185 条 + `global` 487 条），对应全部 173 款真实车辆及品牌名（如：福特野马 GT、雪佛兰科尔维特 C8、道奇挑战者地狱猫、保时捷 911、保时捷卡宴、劳斯莱斯库里南、丰田凯美瑞、本田思域 Type R、吉普牧马人、路虎揽胜等）。
- 修复原版简中补丁中的 3 处异常词条：
  - `比尔医生的瞬息`：`Dr. Bill's LaCrosse` -> `比尔医生的君越`
  - `冒险家警用猛牛`：`冒险家警用Charger` -> `道奇警用战马`
  - `救护车`：`Ambulance` -> `救护车`
- 安装器默认生成汉化版 `noms_chinesesimp.carpatch`，并同步写入 `mods\carswap\logos-sauvegarde\liste.json` 校验值以支持 `Desinstaller.bat` 完整卸载；如需保留原版英文车名，可附加 `--en-names`。

## 命令行用法

```powershell
# 完整安装（默认启用简体中文真车名汉化）
.\logos-installeur.exe --jeu "<游戏目录>" --mods "<启动器mods目录>" --pak "<logos.pak路径>" --dll "<carswap.dll路径>" --oui

# 仅重编并更新已安装目录中的简体中文车名补丁
.\logos-installeur.exe --patch-zh "<游戏目录>" "<启动器mods目录>"

# 卸载
.\logos-installeur.exe --retour --mods "<启动器mods目录>"
```

## 重要提示（dstorage 缓存）

安装或更新补丁后，如启动器启用了持久化 DirectStorage 缓存（Vodka、VIctory Suspect、LMB、BEER 等），请先关闭游戏与启动器并清空缓存目录下的 `dstorage` 文件夹，否则旧缓存会在内存替换生效前命中，导致远景残留旧车标或部分车体部件消失。
