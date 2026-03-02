#let vy-table-generator(
  cols: 3, 
  rows-header:1, 
  rows-body: 4, 
  rows-footer: 1,
  content-callback: (row, col, area) => { // area is "header", "body" or "footer"
    [#smallcaps(area) ] + text([R#row C#col], fill: blue)
  },
) = {
  if(cols > 0 and rows-header + rows-body + rows-footer > 0) {
    //let table-header = table.header
    //let table-footer = table.header
    let table-contents = ()
    //if(rows-header <= 0) { table-header = (..args) => {} }
    //if(rows-footer <= 0) { table-footer = (..args) => {} }
    if(rows-header > 0) {
      table-contents.push(
        table.header(..range(1, rows-header + 1).map(
          row => (..range(1, cols + 1).map(col => (content-callback)(row, col, "header")))
        ).flatten())
    )}
    let body = (..range(1, rows-body + 1).map(
        row => (..range(1, cols + 1).map(col => (content-callback)(row, col, "body")))
      ).flatten())
    table-contents = table-contents + body
    if(rows-footer > 0) {
      table-contents.push(
      table.footer(..range(1, rows-footer + 1).map(
        row => (..range(1, cols + 1).map(col => (content-callback)(row, col, "footer")))
      ).flatten())
    )}
    table(
      columns: cols,
      ..table-contents,
    )
  } else {
    table(
      columns: 1,
    )
  }
}
