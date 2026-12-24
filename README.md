# learn-lean

用 Lean 4 和 Mathlib 从直角条件证明勾股定理。下载或克隆后，双击 [report.html](report.html) 离线阅读图解和逐步证明。用 VS Code 打开项目根目录，在 [Pythagoras.lean](Pythagoras.lean) 中查看 Lean Infoview。

已安装 [elan](https://lean-lang.org/install/) 和 Git 时，在项目根目录运行：

```powershell
lake exe cache get Mathlib.Geometry.Euclidean.Angle.Unoriented.Affine
lake build
lake env lean .\Pythagoras.lean
```

首次运行需要联网。`lean-toolchain` 指定 Lean 4.37.1，`lake-manifest.json` 固定 Mathlib 和其他依赖的提交。最后一条命令会列出 `LearnLean.pythagoras` 使用的公理。
