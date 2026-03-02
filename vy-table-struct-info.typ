#let get-table-struct-info(table-obj) = {
    let table-struct-info = (
      headers: (
        rows: 0,
        cells: 0,
        cells-effective: 0,
        list: (),
      ),
      body: (
        rows: 0,
        cells: 0,
        cells-effective: 0,
      ),
      footers: (
        rows: 0,
        cells: 0,
        cells-effective: 0,
        list: (),
      ),
      total: (
        rows: 0,
        cells: 0,
        cells-effective: 0,
      ),
    )

    let cols = table-obj.columns.len() // Get the number of columns. table-obj.columns has sizes of columns
    table-struct-info.cols = cols

    for table-child in table-obj.children {
      if (table-child.func() == table.cell) {
        table-struct-info.body.cells += 1
        if ("colspan" in table-child.fields()) {
          table-struct-info.body.cells-effective += table-child.colspan - 1
        }
      } else if (table-child.func() == table.header or table-child.func() == table.footer) {
        let cells = 0
        let cells-effective = 0
        for table-grandchild in table-child.children {
          if(table-grandchild.func() == table.cell) {
            cells += 1
            if ("colspan" in table-grandchild.fields()) {
              cells-effective += table-grandchild.colspan - 1
            }
          }
        }
        cells-effective += cells
        let rows = calc.ceil(cells-effective/cols)
        if (cells == 0) { rows = 1 } // Even without cells, a header/footer row exists. Typst creates ghost cells to fill them up, and even renders them.
        // https://github.com/typst/typst/issues/7924
        if (table-child.func() == table.header) {
          table-struct-info.headers.rows += rows
          table-struct-info.headers.cells += cells
          table-struct-info.headers.cells-effective += cells-effective
          table-struct-info.headers.list.push((
            rows: rows,
            cells: cells,
            cells-effective: cells-effective,
          ))
        } else if (table-child.func() == table.footer) {
          table-struct-info.footers.rows += rows
          table-struct-info.footers.cells += cells
          table-struct-info.footers.cells-effective += cells-effective
          table-struct-info.footers.list.push((
            rows: rows,
            cells: cells,
            cells-effective: cells-effective,
          ))
        }
      }
    }
    table-struct-info.body.cells-effective += table-struct-info.body.cells
    //table-struct-info.headers.cells-effective += table-struct-info.headers.cells
    //table-struct-info.footers.cells-effective += table-struct-info.footers.cells

    table-struct-info.body.rows += calc.ceil(table-struct-info.body.cells-effective/cols)
    table-struct-info.total.cells = table-struct-info.body.cells + table-struct-info.headers.cells + table-struct-info.footers.cells
    table-struct-info.total.cells-effective = table-struct-info.body.cells-effective + table-struct-info.headers.cells-effective + table-struct-info.footers.cells-effective
    table-struct-info.total.rows = table-struct-info.body.rows + table-struct-info.headers.rows + table-struct-info.footers.rows

    return table-struct-info
}
