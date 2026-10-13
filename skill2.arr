use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")
fun add-bad-year-column(t :: Table) -> Table:
  fun helper(r :: Row) -> Boolean:
    r["cost"] > r["revenue"]
  end
  build-column(t, "bad-year", helper)
where:
  test-data = table: year :: String, cost :: Number, revenue :: Number
    row: "2002", 5, 20
    row: "2005", 3000, 2099
  end
  result-data = table: year :: String, cost :: Number, revenue :: Number, bad-year :: Boolean
    row: "2002", 5, 20, false
    row: "2005", 3000, 2099, true
  end
  add-bad-year-column(test-data) is result-data
end