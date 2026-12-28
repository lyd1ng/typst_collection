/*
*
* A minimal scientific document template.
*
*/
#let titleblock_(
  title_,
  authors,
  abstract,
) = [
    #show title: set text(size: 17pt)
    #show title: set align(center)
    #place(top + center, scope: "parent", float: true)[
    #line(length: 100%)
    #title(title_)
    #line(length: 100%)
    #grid(
      columns: (1fr,) * authors.len(),
      ..(authors.map(it => align(center)[#it.at(0)\ #it.at(1)\ #it.at(2)])),
    )
    #align(center)[
      #set par(justify: false)
      *Abstract* \
      #abstract
    ]
    #line(length: 100%)
    #v(1em)
  ]
]

#let msdl(title: "", authors: (), abstract: "", index: "", columns: 2, body) = {
  set document(title: title)
  set page(
    paper: "a4",
    header: context if here().page() > 1 [#align(center)[#title #line(length: 100%)]],
    footer: [
      #line(length: 100%)
      #context grid(
        columns: (1fr, auto, 1fr),
        align: (left, center, right),
        index,
        counter(page).display("1"),
        datetime.today().display()
      )
    ],
    columns: columns,
  )
  titleblock_(title, authors, abstract)
  set heading(numbering: "1.1")
  counter(page).update(1)
  body
}
