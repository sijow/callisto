#import "/callisto.typ"

#set page(width: 110mm, margin: 5mm)
#set image(height: 2cm)

#callisto.render(
  nb: path("notebook.ipynb"),
  theme: "notebook-grid",
)

#pagebreak()

Placeholder:

// Check placeholder
#callisto.In(
  nb: path("notebook.ipynb"),
  ```
  a = 2+2
  ```,
  theme: "notebook-grid",
  placeholder: true,
)

#pagebreak()

Now with large spacing between "normal" blocks but small spacing around code
cells:

#set block(spacing: 3em)

// Handler that sets tight block spacing (used for code cells)
#let handler-tight-spacing(x, ..args) = {
  set block(spacing: 0.8em)
  x
}

#callisto.render(
  nb: path("notebook.ipynb"),
  theme: "notebook-grid",
  // For code cells, process normally then add "tight spacing" wrapper
  handlers: (code-cell: (auto, handler-tight-spacing)),
  range(5),
)
