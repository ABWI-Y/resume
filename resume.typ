#import "template.typ": *

#let theme-color = rgb("#3B3B3B")
#let icon = icon.with(fill: theme-color)

#let fa-award = icon("icons/fa-award.svg")
#let fa-building-columns = icon("icons/fa-building-columns.svg")
#let fa-code = icon("icons/fa-code.svg")
#let fa-envelope = icon("icons/fa-envelope.svg")
#let fa-github = icon("icons/fa-github.svg")
#let fa-graduation-cap = icon("icons/fa-graduation-cap.svg")
#let fa-linux = icon("icons/fa-linux.svg")
#let fa-phone = icon("icons/fa-phone.svg")
#let fa-windows = icon("icons/fa-windows.svg")
#let fa-wrench = icon("icons/fa-wrench.svg")
#let fa-work = icon("icons/fa-work.svg")
#let fa-opensource = icon("icons/fa-opensource.svg")
#let fa-website = box(height: 0.7em, width: 1.25em, align(center + horizon, image("icons/fa-website.svg", height: 1em)))
#let fa-llvm = box(baseline: 25%, height: 1.5em, image("icons/fa-llvm.svg"))
#let fa-fmt = box(baseline: 25%, height: 1.5em, image("icons/fa-fmt.png"))

// 算法竞赛标识（尺寸与开源贡献部分的 logo 保持一致）
#let logo-icpc = box(baseline: 25%, height: 1.5em, image("icons/logo-icpc.png"))
#let logo-ccpc = box(baseline: 25%, height: 1.5em, image("icons/logo-ccpc.png"))
#let logo-lanqiao = box(baseline: 25%, height: 1.5em, image("icons/logo-lanqiao.png"))
#let logo-baidu-star = box(baseline: 25%, height: 1.5em, image("icons/logo-baidu-star.png"))

#show: resume.with(
  size: 10pt,
  theme-color: theme-color,
  margin: (top: 1.5cm, bottom: 2cm, left: 2cm, right: 2cm),
)[
  = 陈纪元

  #info(
    (
      icon: fa-building-columns,
      content: "成都大学",
    ),
    (
      icon: fa-graduation-cap,
      content: "计算机科学与技术",
    ),
    (
      icon: fa-envelope,
      content: "abwiyuan@outlook.com",
      link: "mailto:abwiyuan@outlook.com",
    ),
    (
      icon: fa-phone,
      content: "18224050391",
    ),
    (
      icon: fa-github,
      content: "github.com/ABWI-Y",
      link: "https://github.com/ABWI-Y",
    )
  )
][
  #h(2em)
]

#let repo-link(url, name) = link(url)[#text(weight: "bold")[#name]]

== #fa-opensource 开源贡献

#fa-llvm #repo-link(
  "https://github.com/llvm/llvm-project/pull/213539",
  "llvm/llvm-project #213539 : [X86][AsmParser] Fix compiler crash on division by zero in MS inline asm",
)

- 修复 X86 AsmParser 在 MS inline asm 中解析 `1 / 0`、`1 % 0` 等除零表达式时的编译器崩溃，改为给出正常的编译错误信息
- 新增回归测试 `llvm/test/MC/X86/intel-expr-div-by-zero.s`

#fa-fmt #repo-link(
  "https://github.com/fmtlib/fmt",
  "fmtlib/fmt : C++ 格式化库 | Contributor",
)

== #fa-wrench 专业技能

#sidebar(
  [C++

  Python

  MySQL],
  [
  - C++：掌握基础语法与 STL 常用容器、算法
  - Python：掌握基础语法
  - MySQL：掌握数据库基础与常用 SQL
  ]
)

== #fa-code 项目经历

// TODO: 项目经历暂时留空

== #fa-award 算法竞赛

#logo-icpc #text(weight: "bold")[ICPC 国际大学生程序设计竞赛（International Collegiate Programming Contest）]

- 2025 ICPC 亚洲区域赛（香港站）铜牌（The 2025 ICPC Asia Hong Kong Regional Contest · Bronze Medal），2025 年 11 月 29–30 日
- 2025 四川省大学生程序设计竞赛（2025 Sichuan Provincial Collegiate Programming Contest）铜牌，2025 年 6 月 8 日

#logo-ccpc #text(weight: "bold")[CCPC 中国大学生程序设计竞赛（China Collegiate Programming Contest）]

- 2025 年中国大学生程序设计竞赛 四川省大学生程序设计竞赛铜奖（Bronze Medal），2025 年 6 月 8 日

#logo-lanqiao #text(weight: "bold")[蓝桥杯全国大学生软件和信息技术大赛]

- 第十七届蓝桥杯全国大学生软件和信息技术大赛软件赛—Python 程序设计全国总决赛一等奖，2026 年 6 月

#logo-baidu-star #text(weight: "bold")[百度之星程序设计大赛（Baidu Star）]

- 第 22 届百度之星程序设计大赛省赛（人才专项赛道）金奖，2026 年 6 月