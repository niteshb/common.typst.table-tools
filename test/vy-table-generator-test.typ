#import "@vy/table-tools:0.1.0": *

== Default param call
#vy-table-generator()
== Custom content-callback
#vy-table-generator(content-callback: (row, col, area) => {[#row.#col]})

== Empty content-callback
#vy-table-generator(cols: 8, content-callback: (..args) => {[]})

== Uniform content-callback
`#vy-table-generator(content-callback: (..args) => {C})`
#vy-table-generator(content-callback: (..args) => {`C`})
Expected: A 6x3 table with `"C"` filled in it

== No header or footer rows
`#vy-table-generator(cols: 2, rows-header: 0, rows-body: 1, rows-footer: 0)`
#let tab1 = vy-table-generator(cols: 2, rows-header: 0, rows-body: 1, rows-footer: 0)
#tab1
Expected: A 1x2 table
//==== Table info
//[#get-table-struct-info(tab1)]

== No rows what-so-ever
`#vy-table-generator(cols: 2, rows-header: 0, rows-body: 0, rows-footer: 0)`
#let tab1 = vy-table-generator(cols: 2, rows-header: 0, rows-body: 0, rows-footer: 0)
#tab1
Expected: No output
==== Table info
[#get-table-struct-info(tab1)]

== No body rows
`#vy-table-generator(rows-body: 0)`
#vy-table-generator(rows-body: 0)
Expected: A 2x3 table with default header footer entries

== Only header rows
`#vy-table-generator(rows-body: 0, rows-footer: 0)`
#vy-table-generator(rows-body: 0, rows-footer: 0)
Expected: A 1x3 table with default header entries

== Only Footer Rows
`#vy-table-generator(rows-body: 0, rows-header: 0)`
#vy-table-generator(rows-body: 0, rows-header: 0)
Expected: A 1x3 table with default footer entries

== No cols
`#vy-table-generator(cols: 0)`
#vy-table-generator(cols: 0)
Expected: Error

== No cols or rows
`#vy-table-generator(cols: 0, rows-header: 0, rows-body: 0, rows-footer: 0)`
#vy-table-generator(cols: 0, rows-header: 0, rows-body: 0, rows-footer: 0)
Expected: Error
