#import "@preview/showybox:2.0.4": *
#import "@preview/booticons:0.0.1": *
#import "@preview/tdtr:0.6.1": *
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.10": *
#import "@preview/fletcher:0.5.8" as fletcher: *
#import "@preview/pinit:0.2.2": *
#import "@preview/icu-datetime:0.2.2": *
#import "@preview/zebraw:0.6.3": *
#import "@preview/confy:0.1.0": confy
#import "@preview/pillar:0.3.3"

// Le site web est généré avec `typst compile --features html --input html=1`.
// En PDF, ce drapeau vaut "0" et le template se comporte comme avant.
#let is-html = sys.inputs.at("html", default: "0") == "1"

// Conserve les dessins Typst en SVG dans l'export HTML.
#let html-frame(content, width: auto) = if is-html {
  html.frame(if width == auto { content } else { block(width: width, content) })
} else {
  content
}

#let css-length(value) = {
  let (ratio, length) = if type(value) == relative {
    (value.ratio, value.length)
  } else {
    (0%, value)
  }
  let terms = ()
  if ratio != 0% { terms.push(str(ratio / 1%) + "%") }
  if length.abs != 0pt { terms.push(str(length.abs.pt()) + "pt") }
  if length.em != 0 { terms.push(str(length.em) + "em") }
  if terms == () { return "0" }
  // Typst affiche le signe moins Unicode, alors que CSS attend un tiret ASCII.
  let sum = terms.join(" + ").replace("−", "-").replace(" + -", " - ")
  if terms.len() > 1 { "calc(" + sum + ")" } else { sum }
}

#let html-grid(it) = {
  let children = it.children
  let columns = it.columns
  let column-gutter = it.column-gutter
  let row-gutter = it.row-gutter
  let inset = it.inset
  let cell-align = it.align

  // Les grilles avec tracés ou placement explicite restent des dessins Typst.
  if (
    it.stroke not in (none, (:)) or it.fill != none
    or it.rows != () or column-gutter.len() > 1 or row-gutter.len() > 1
    or type(inset) not in (length, relative, dictionary) or (cell-align != auto and type(cell-align) != alignment)
    or children.any(cell => cell.func() != grid.cell or cell.fields().keys() != ("body",))
  ) {
    return html-frame(it, width: 480pt)
  }

  if columns == () { columns = (auto,) }
  let gap = column-gutter.first(default: 0% + 0pt)
  let total-gap = gap * (columns.len() - 1)
  let tracks = columns.map(track => {
    if track == auto { "minmax(0, auto)" }
    else if type(track) == fraction { "minmax(0, " + str(track / 1fr) + "fr)" }
    else {
      // Typst calcule les pourcentages sur la largeur hors gouttières.
      css-length(track - total-gap * (track.ratio / 100%))
    }
  })
  let style = (
    "--typst-grid-columns: " + tracks.join(" "),
    "column-gap: " + css-length(gap),
    "row-gap: " + css-length(row-gutter.first(default: 0pt)),
  )
  let vertical = if cell-align == auto { none } else { cell-align.y }
  if vertical != none {
    style.push("align-items: " + (top: "start", horizon: "center", bottom: "end").at(str(vertical)))
  }
  let horizontal = if cell-align == auto { none } else { cell-align.x }
  if horizontal != none {
    style.push("text-align: " + str(horizontal))
  }
  let padding = ("top", "right", "bottom", "left").map(side => {
    css-length(if type(inset) == dictionary { inset.at(side, default: 0pt) } else { inset })
  }).join(" ")
  html.div(
    children.map(cell => html.div(cell.body, style: "padding: " + padding)).join(),
    class: "typst-grid",
    style: style.join("; "),
  )
}

#let inline-icon(name) = bsicon(
  name,
  height: auto,
  baseline: 20%,
)

#let box-icon(name) = bsicon(
  name,
  height: 15pt,
)

#let html-callout(kind, title, content) = html.div(
  html.div(title, class: "callout-title")
    + html.div(content, class: "callout-body"),
  class: "callout " + kind,
)

#let html-code-block(it) = {
  let language = codly-languages.at(it.lang, default: (name: it.lang, icon: box([</>])))
  let badge = html.div(
    html.span(language.name)
      + html.span(language.icon.body, class: "code-language-icon", aria-hidden: true),
    class: "code-language",
  )
  html.div(badge + it, class: "code-block")
}

#let colorBox(title, icon, color, content) = if is-html {
  html-callout("custom", title, content)
} else {
  showybox(
    frame: (
      border-color: color.darken(50%),
      title-color: color.lighten(60%),
      body-color: color.lighten(80%),
      radius: 7pt,
    ),
    title-style: (
      color: black,
      weight: "regular",
      align: left,
    ),
    title: inline-icon(icon) + " " + title,
    grid(
      columns: 2,
      align: horizon,
      h(0.5em), content,
    ),
  )
}

#let def(name, content) = if is-html {
  html-callout("def", name, content)
} else {
  colorBox(
    strong(name),
    "bookmark",
    green,
    content,
  )
}

#let th(name, content) = if is-html {
  html-callout("th", name, content)
} else {
  colorBox(
    strong(name),
    "book",
    purple,
    content,
  )
}

#let rk(content) = if is-html {
  html-callout("rk", [Remarque], content)
} else {
  colorBox(
    [*Remarque*],
    "lightbulb",
    yellow,
    content,
  )
}

#let rappel(content) = if is-html {
  html-callout("rappel", [Rappel], content)
} else {
  colorBox(
    [*Rappel*],
    "alarm",
    orange,
    content,
  )
}

#let attention(content) = if is-html {
  html-callout("attention", [Attention], content)
} else {
  colorBox(
    [*Attention*],
    "exclamation-triangle",
    red,
    content,
  )
}

#let exemple(content) = if is-html {
  html-callout("exemple", [Exemple], content)
} else {
  colorBox(
    [*Exemple*],
    "balloon",
    gray.lighten(95%),
    content,
  )
}

#let exercice(numbering, content) = if is-html {
  html-callout("exercice", [Exercice #numbering], content)
} else {
  colorBox(
    [*Exercice #numbering*],
    "pencil",
    gray.lighten(95%),
    content,
  )
}

#let question(content) = if is-html {
  html.div(
    html.div([Question], class: "callout-title") + content,
    class: "question",
  )
} else {
  rect(
    stroke: (left: 2pt + gray.lighten(40%)),
    underline[*Question*] + v(3pt) + content,
  )
}

#let syntx(
  text-size: 9pt,
  languages: codly-languages,
  lang: true,
  inset: 10pt,
  bg-color: luma(97%),
  radius: 10pt,
  stroke: none,
  highlight-lines: (),
  it,
) = {
  set text(size: text-size)
  let lan-pill = if it.lang != none and lang {
    let lan = languages.at(it.lang)
    rect(
      height: 15pt,
      radius: 100%,
      stroke: 0.4pt + lan.at("color"),
      fill: lan.at("color").lighten(90%),

      align(center + horizon, lan.at("name") + " " + box(baseline: 20%, width: 10pt, height: 10pt, lan.at("icon"))),
    )
  } else {
    none
  }
  let rect-inset = if it.lang != none and lang {
    (top: inset + 10pt, rest: inset)
  } else {
    inset
  }
  block(
    breakable: false,
    {
      rect(
        stroke: stroke,
        fill: bg-color,
        inset: rect-inset,
        width: 100%,
        radius: radius,
        zebraw(
          lang: false,
          numbering: false,
          highlight-lines: highlight-lines,
          indentation: 2,
          background-color: bg-color,
          hanging-indent: true,
          it,
        ),
      )
      place(top + right, lan-pill, dx: -5pt, dy: 5pt)
    },
  )
}

#let text-size = 12pt

#let template(
  cours: none,
  auteur: "Raphaël Glet",
  niveau-scolaire: none,
  semestre: none,
  annee: none,
  show-outline: true,
  content,
) = {
  set raw(
    syntaxes: "syntax/SWI-Prolog.sublime-syntax",
    theme: "colors/GitHub.tmTheme",
  )

  if is-html {
    set text(size: text-size, lang: "fr")
    set par(justify: true)
    set table(stroke: 0.5pt)

    show grid: it => context if target() == "html" { html-grid(it) } else { it }
    show rect: html-frame
    show raw.where(block: true): it => context {
      if target() == "html" and it.lang not in (none, "") { html-code-block(it) } else { it }
    }

    if show-outline {
      outline()
    }

    content
  } else {
    let languages = codly-languages
    languages.insert("prolog", (
      name: "Prolog",
      color: rgb("#2892b3"),
      icon: box(image("icons/prolog-icon.svg", height: 150%, fit: "contain")) + h(0.3em),
    ))
    codly(
      languages: languages,
      breakable: false,
      stroke: 0.4pt + gray,
      fill: white,
      number-format: _ => [],
      header-cell-args: (align: center),
      highlighted-default-color: green.lighten(70%),
      inset: (x: 1.5pt),
    )
    show raw: set text(font: "JetBrains Mono")

    show raw.where(block: false): it => box(
      fill: luma(94%),
      // stroke: 0.4pt + rgb("#bdbdbd"),
      radius: 3pt,
      inset: (x: 4pt),
      outset: (y: 3.5pt, x: -1pt),
      it,
    )
    show raw.where(block: true): it => syntx(
      text-size: text-size - 3pt,
      languages: languages,
      it,
    )

    // show raw : it=>highlight(fill: rgb("#ececec"), radius: 2pt, stroke: 0.4pt + rgb("#bdbdbd"), bottom, it)

    // show: codly-init.with()

    set table(stroke: 0.5pt)
    set par(justify: true)
    set page(
      margin: (x: 50pt),
      header: grid(
        columns: (1fr,) * 2,
        align(left)[#{
          niveau-scolaire + if niveau-scolaire != none and auteur != none { [ -- ] } + cours
        }],
        align(right)[#{
          (
            auteur
              + if annee != none and auteur != none { ", " }
              + annee
              + if annee != none { " (" + semestre + ")" } else { semestre }
          )
        }],
      )
        + line(length: 100%, stroke: 0.5pt),
      footer: line(length: 100%, stroke: 0.5pt)
        + grid(
          columns: (1fr,) * 3,
          align: horizon,
          text(size: 8pt, "Dernière mise à jour : " + fmt(datetime.today(), locale: "fr", length: "long")),
          align(center, context counter(page).display("1")),
        ),
    )
    set text(size: text-size, lang: "fr")
    title(cours)
    if show-outline {
      outline()
      pagebreak()
    }

    content
  }
}

#let is-draft = sys.inputs.at("draft", default: "0") == "1"

#let real_barebone_tree = tidy-tree-graph.with(
  draw-node: ((label,)) => (stroke: none, label: $label$),
  draw-edge: (stroke: .5pt, marks: "-"),
)

#let barebone_tree(temp_show: false, body, ..args) = {
  let tree = if is-draft and not temp_show {
    box(width: 100%, height: 3cm, stroke: .5pt + gray, inset: 4pt, align(center + horizon)[#text(
      fill: gray,
    )[Tree disabled during preview mode]])
  } else {
    real_barebone_tree(body, ..args)
  }
  html-frame(tree)
}

#let circle_tree(..args) = html-frame(
  tidy-tree-graph.with(
    draw-node: ((label,)) => (stroke: 0.4pt, label: $label$, shape: circle),
    draw-edge: (stroke: .5pt, marks: "-"),
  )(..args),
)

#let rect_tree(..args) = html-frame(
  tidy-tree-graph.with(
    draw-node: ((label,)) => (stroke: 0.4pt, label: $label$, shape: rect),
    draw-edge: (stroke: .5pt, marks: "-"),
    compact: true,
  )(..args),
)

// Les documents utilisent `diagram` ; on l'enveloppe pour que le schéma
// soit rendu en SVG dans la version web.
#let diagram = (..args) => html-frame(fletcher.diagram(..args))
