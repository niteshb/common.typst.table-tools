#import "vy-table-struct-info.typ": *

#let result-text-size = 12pt
#let result-text-weight = 900

#let table-info-content(cells, cols, rows, cells-eff-body, cells-eff-total, fill: blue, msg:"Expected Result") = {
  set text(fill: fill, weight:result-text-weight, size: result-text-size)
  [Cols: #cols, Cells: #cells, Rows: #rows, Cells-Effective: (Body: #cells-eff-body, Total: #cells-eff-total) #msg \ ]
}

#let table-debugging-template(
  ..content,
  fill: (orange.lighten(90%), green.lighten(90%), blue.lighten(90%),),
  expected: none,
  expected-advanced: none,
  expected-msg: none,
) = {
  show table.cell: (it) => {
    it
  }
  show table: it => {
    let tsi = get-table-struct-info(it)
    [#tsi]
    it // Display the table
    // Print debugging information
    set text(fill: red, weight:result-text-weight, size: result-text-size)
    //[ Total: #tsi.total \ ]
    //[ Headers: #tsi.headers \ ]
    //[ Body: #tsi.body \ ]
    //[ Footers: #tsi.footers \ ]
    table-info-content(tsi.total.cells, tsi.cols, tsi.total.rows, tsi.body.cells-effective, tsi.total.cells-effective, fill: red, msg: "Calculated Result")
    if(expected != none) {
      let expected-msg-2 = "Expected Result"
      if expected-msg != none { expected-msg-2 = expected-msg }
      let (cells, cols, rows, cells-eff-body, cells-eff-total) = expected
      table-info-content(..expected, msg: expected-msg-2)
      set text(size: 18pt)
      if(
        tsi.total.cells == cells
        and tsi.cols == cols 
        and tsi.total.rows == rows 
        and tsi.body.cells-effective == cells-eff-body
        and tsi.total.cells-effective == cells-eff-total) {
        set text(fill: green)
        [TEST PASSED \ ]
      } else {
        set text(fill: red)
        [TEST FAILED \ ]
      }
    }
    if(expected-advanced != none) {
      set text(size: 18pt)
      if(expected-advanced == tsi) {
        set text(fill: green)
        [ADVANCED TEST PASSED \ ]
      } else {
        set text(fill: red)
        [ADVANCED TEST FAILED \ ]
      }
    }
  }

  table(
    fill: (x, y) => {
      if (type(fill) == color or type(fill) == gradient or type(fill) == tiling or type(fill) == type(none)) {
        return fill
      }
      if(type(fill) == array) {
        return fill.at(calc.rem(x + y, fill.len()))
      }
      return none
    },
    inset: 10pt,
    align: center,
    ..content,
  )
}
