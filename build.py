#!/usr/bin/env python3

import os
import subprocess

files = ["resume.typ"]

if not os.path.exists("build"):
    os.mkdir("build")

for f in files:
    if os.path.exists(f):
        name = os.path.splitext(f)[0]
        print(f"编译: {f} -> build/{name}.pdf")
        subprocess.run(["typst", "compile", f, f"build/{name}.pdf", "--font-path", "fonts"])
    else:
        print(f"警告: {f} 不存在")

print("完成!")
