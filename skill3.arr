use context dcic2024
fun list-of-squares(l :: List<Number>) -> List<Number> block:
  doc: "makes a list with the numbers squared"
  var newlist = empty
  for each(n from l):
    newlist := newlist + [list: n * n]
  end
  newlist
where:
  list-of-squares([list: 1, 2, 3]) is [list: 1, 4, 9]
  list-of-squares([list: -1, 0, 1]) is [list: 1, 0, 1]
  list-of-squares(empty) is empty
end