#import "msdl.typ": msdl

#show: msdl.with(
  title: "Example of the Minimal Scientific Document Layout",
  authors: (
    (
      "F. Irst Author",
      "Lunar Base Laboratory",
      "first.author@lunar-base.lun"
    ),
    (
      "S. Econd Author",
      "Lunar Base Laboratory",
      "second.author@lunar-base.lun"
    ),
  ),
  abstract: [#lorem(54)],
  index: "Optional Index"
)

= Introduction
#lorem(1000)
