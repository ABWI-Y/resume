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
#let fa-microsoft = box(baseline: 25%, height: 1.25em, image("icons/fa-microsoft.svg"))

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
  "llvm/llvm-project : 编译器工具链基础设施 (stars: 41.9k) | Contributor",
)

- *MS inline asm 除零崩溃修复*：修复 X86 后端汇编解析器在解析 MS inline asm 中 `1 / 0`、`1 % 0` 等除零表达式时触发断言、导致编译器崩溃的问题，改为报告 `division by zero in assembly expression` / `modulo by zero in assembly expression` 编译错误。
- *表达式求值状态机加固*：在 `X86AsmParser::InfixCalculator::execute` 的除法、取模分支补充除零检查，命中时设置错误状态并安全返回，避免断言失败导致编译器异常终止（Fixes #213415）。
- *回归测试*：新增 `llvm/test/MC/X86/intel-expr-div-by-zero.s`，对整除、取模两种除零场景进行覆盖。

#fa-microsoft #repo-link(
  "https://github.com/microsoft/STL/pull/6401",
  "microsoft/STL : MSVC C++ 标准库 (stars: 11.2k) | Contributor",
)

- *模板宏文档化*：为 `<type_traits>` 中用于批量生成函数模板特化的宏（`_EMIT_CDECL`、`_EMIT_CLRCALL`、`_EMIT_FASTCALL`、`_EMIT_VECTORCALL` 等）补充注释，说明各调用约定在 x86 / x64 等平台上的适用条件。
- *宏族语义说明*：为 `_NON_MEMBER_CALL`、`_MEMBER_CALL`、`_CLASS_DEFINE_CV_REF_NOEXCEPT` 等组合宏补充说明，明确其按 cv 限定符、引用限定符与 `noexcept` 规格展开特化的行为，并标注旧宏仅用于兼容既有代码（Closes #348）。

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
  - *C++*：熟悉基础语法与 STL 常用容器（`vector`、`map`、`set`、`string` 等）及常用算法（排序、二分查找、去重等）的使用，具备良好的编码习惯
  - *Python*：熟悉基础语法与内置数据结构，能够使用标准库编写脚本处理日常问题
  - *MySQL*：掌握数据库基本概念与常用 SQL 操作，熟悉增删改查、条件查询、分组聚合与多表连接
  ]
)

== #fa-code 项目经历

// TODO: 项目经历暂时留空

== #fa-award 算法竞赛

#logo-icpc #text(weight: "bold")[ICPC 国际大学生程序设计竞赛（International Collegiate Programming Contest）]

- 2025 ICPC 亚洲区域赛（香港站）铜牌（The 2025 ICPC Asia Hong Kong Regional Contest · Bronze Medal）
- 2025 四川省大学生程序设计竞赛（2025 Sichuan Provincial Collegiate Programming Contest）铜牌

#logo-ccpc #text(weight: "bold")[CCPC 中国大学生程序设计竞赛（China Collegiate Programming Contest）]

- 2025 年中国大学生程序设计竞赛 四川省大学生程序设计竞赛铜奖（Bronze Medal）

#logo-lanqiao #text(weight: "bold")[蓝桥杯全国大学生软件和信息技术大赛]

- 第十七届蓝桥杯全国大学生软件和信息技术大赛软件赛—Python 程序设计全国总决赛一等奖

#logo-baidu-star #text(weight: "bold")[百度之星程序设计大赛（Baidu Star）]

- 第 22 届百度之星程序设计大赛省赛（人才专项赛道）金奖