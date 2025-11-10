use context starter2024
#| Using recursion, design a function make-positive that takes a list of numbers and returns a new list where each number is replaced by its absolute value. |#

fun make-positive(l :: List<Number>) -> List<Number>:
  doc: "Takes absolute value of every number in list"
  cases (List<Number>) l:
    | empty => empty
    | link(f, r) =>
      [list: num-abs(f)] + make-positive(r)
  end
where:
  make-positive([list: -1, -2, -3]) is [list: 1, 2, 3]
  make-positive(empty) is empty
  make-positive([list: 2, 4, 6]) is [list: 2, 4, 6]
end

#| Practice Problems 1 and 2 |#

fun count-warm(l :: List<Number>) -> Number:
  doc: "Counts how many numbers are greater than 70"
  cases (List<Number>) l:
    | empty => 0
    | link(f, r) =>
      if f > 70:
        1 + count-warm(r)
      else:
        count-warm(r)
      end
  end
where:
  count-warm([list: 65, 75, 80, 60]) is 2
  count-warm(empty) is 0
  count-warm([list: 35, 40, 45, 50]) is 0
end

fun build-string(l :: List<String>) -> String:
  doc: "Adds all strings together in order"
  cases (List<String>) l:
    | empty => ""
    | link(f, r) =>
      f + build-string(r)
  end
where:
  build-string([list: "Ash", "smith"]) is "Ashsmith"
  build-string(empty) is ""
  build-string([list: "ash"]) is "ash"
end