use context dcic2024
data BinTree<a>:
  | leaf(val :: a)
  | node(left :: BinTree<a>, right :: BinTree<a>)
end

fun count-internal-nodes(bt :: BinTree) -> Number:
  doc: "Counts how many internal nodes there are"
  cases (BinTree) bt:
    | leaf(v) => 0
    | node(l, r) => 1 + count-internal-nodes(l) + count-internal-nodes(r)
  end
where:
  count-internal-nodes(leaf(5)) is 0
  count-internal-nodes(node(leaf(5), leaf(5))) is 1
end