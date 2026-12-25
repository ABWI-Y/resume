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

#show: resume.with(
  size: 10pt,
  theme-color: theme-color,
  margin: (top: 1.5cm, bottom: 2cm, left: 2cm, right: 2cm),
)[
  = 张三

  #info(
    (
      icon: fa-building-columns,
      content: "原神大学",
    ),
    (
      icon: fa-graduation-cap,
      content: "计算机科学与技术",
    ),
    (
      icon: fa-envelope,
      content: "114514@qq.com",
      link: "mailto:114514@qq.com",
    ),
    (
      icon: fa-phone,
      content: "11451419198",
    ),
    (
      icon: fa-github,
      content: "github.com/xxx",
      link: "https://github.com/xxx",
    )
  )
][
  #h(2em)
]

#let repo-link(url, name) = link(url)[#text(weight: "bold")[#name]]

== #fa-opensource 开源贡献

#fa-llvm #repo-link(
  "https://github.com/llvm/llvm-project",
  "llvm/llvm-project : 编译器工具链基础设施 | contributor",
)

- one
- two

#fa-microsoft #repo-link(
  "https://github.com/microsoft/STL",
  "microsoft/STL : MSVC C++ 标准库 | Contributor",
)

- one
- two

#fa-fmt #repo-link(
  "https://github.com/fmtlib/fmt",
  "fmtlib/fmt : C++ 格式化库 | Contributor",
)

- one

== #fa-wrench 专业技能

#sidebar(
[C++

与

系统架构],
[
- one
- two
- three
]
)

== #fa-code 项目经历

#item(
  [#link("https://github.com")[项目]],
  [],
  date[2025年 - 至今]
)
- one
- two
