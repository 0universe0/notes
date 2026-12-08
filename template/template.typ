#import "@preview/physica:0.9.8": *
#import "@preview/chemformula:0.1.3": ch

#set text(
  font: "New Computer Modern"
)
#set heading(numbering: " 1.1 ")
#set math.equation(numbering: "(1)")

#show ref: it => {
  let eq = math.equation
  let el = it.element
  // Skip all other references.
  if el == none or el.func() != eq { return it }
  // Override equation references.
  link(el.location(), counter(eq).display(at: el.location()))
}


#show title: set text(size: 17pt)
#show title: set align(center)

#set document(
  title: []
)

#title()
#outline()
