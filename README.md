# learn-lean

用 Lean 4 证明勾股定理。下载或克隆后，双击 [report.html](report.html) 离线阅读图解和逐步证明。用 VS Code 打开项目根目录，选择以下文件查看 Lean Infoview：

- [Elementary.lean](Elementary.lean)：以作高、AA 相似和线段相加等初等几何事实为前提，推出勾股定理。`Geometry` 显式列出前提，未从欧几里得公设推导这些事实。
- [Pythagoras.lean](Pythagoras.lean)：在实内积空间中展开向量差的长度平方。

## 视频讲解

[下载 1080p 视频](Pythagoras.mp4)（11 分 04 秒，云希普通话合成旁白，画面内含中文字幕） · [独立 SRT 字幕](Pythagoras.zh-CN.srt)

| 时间 | 内容 |
|---|---|
| 00:00 | 作高，找出两对相似三角形和对应边 |
| 01:29 | 区分 Lean 语法、Mathlib 已有定理和本文件声明的字段 |
| 03:19 | `Geometry` 要求的七条规则、本题假设和待证目标 |
| 04:39 | 用 AA 相似证明 `leg_sq`，再两次调用引理得到 `ha` 和 `hb` |
| 07:19 | 区分中间结论与主目标，拆解最后一行 `rw` |
| 08:29 | 两个错误示范、proof term 和 kernel |
| 10:12 | 分别检查逻辑公理和几何前提 |

## 本地运行

已安装 [elan](https://lean-lang.org/install/) 和 Git 时，在项目根目录运行：

```powershell
lake exe cache get Mathlib.Geometry.Euclidean.Angle.Unoriented.Affine
lake build
lake env lean .\Elementary.lean
lake env lean .\Pythagoras.lean
```

首次运行需要联网。`lean-toolchain` 指定 Lean 4.37.1，`lake-manifest.json` 固定 Mathlib 和其他依赖的提交。最后两条命令分别列出两个定理使用的公理。定理参数中的几何前提不在公理列表中。
