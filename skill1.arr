use context dcic2024
fun grade-performance(score :: Number) -> String:
  doc: "Gives the letter grade"
  if (score >= 90) and (score <= 100):
    "A"
  else if (score >= 80) and (score < 90):
    "B"
  else if (score >= 70) and (score < 80):
    "C"
  else if (score >= 60) and (score < 70):
    "D"
  else if (score >= 0) and (score < 60):
    "F"
  else:
    "Invalid score, score must be between 0 and 100"
  end
where:
  grade-performance(50) is "F"
  grade-performance(65) is "D"
  grade-performance(69) is "D"
  grade-performance(81) is "B"
  grade-performance(100) is "A"
end

fun ticket-price(age :: Number) -> String:
  doc: "Gives the ticket price"
  if age < 12:
    "$8"
  else if (age >= 12) and (age < 65):
    "$12"
  else if age >= 65:
    "$6"
  else:
    "Not a valid age, please enter a age 0 or higher."
  end
where:
  ticket-price(12) is "$12"
  ticket-price(70) is "$6"
  ticket-price(1) is "$8"
end