use context starter2024
data Beverage:
  | coffee(shots :: Number)
  | tea(name :: String, brew-time :: Number)
end

fun is-strong(b :: Beverage) -> Boolean:
  doc: "Tells you if your beverage is strong or not"
  cases (Beverage) b:
    | coffee(s) => s > 2
    | tea(n, t) => t > 5
  end
where:
  is-strong(coffee(3)) is true
  is-strong(tea("Green Tea", 1)) is false
  is-strong(tea("Lemon Tea", 6)) is true
  is-strong(tea("Black Tea", 5)) is false
  is-strong(coffee(2)) is false
  is-strong(coffee(1)) is false
end