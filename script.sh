echo "Welcome to Brick Team's Calculator"
echo "=================================="
echo "Choose an Option:"
echo "1 - Addition"
echo "2 - Subtraction"
echo "3 - Multiplication"
echo "4 - Division"
echo "\n"

read option

echo "\n"
echo "Type the first value:"
read value1

echo "\n"
echo "Type the second value:"
read value2

case "$option" in
  1) echo "Result: $(($value1 + $value2))";;
  2) echo "Result: $(($value1 - $value2))";;
  3) echo "Result: $(($value1 * $value2))";;
  4)
  if [ "value2" = 0 ]
  then echo "Invalid number: Division by 0 is not possible."
  else echo "Result: $(($value1 / $value2))"
  fi
  ;;
  *) echo "Invalid option: Please choose a number between 1 and 4."
esac
