#!/bin/bash

show_welcome() {
  echo "🧱 Welcome to Brick Team's Calculator 🧮"
  echo "=================================="
}

show_menu() {
  echo ""
  echo "Choose an Option: 👇"
  echo "1 - Addition +"
  echo "2 - Subtraction -"
  echo "3 - Multiplication ×"
  echo "4 - Division ÷"
}

read_or_reuse() {
  local reuse_mode="$1"
  local last_result="$2"
  local label="$3"
  local value
  if [ "$reuse_mode" = "$label" ]; then
    echo "♻️ Reusing last result ($last_result) as the $label value." >&2
    echo "$last_result"
  else
    echo "Type the $label value: 🔢" >&2
    read value
    echo "$value"
  fi
}

divide() {
  if [ "$2" = 0 ]; then
    echo "⚠️ Invalid number: Division by 0 is not possible." >&2
  else
    echo $(($1 / $2))
  fi
}

calculate() {
  local option="$1"
  local first="$2"
  local second="$3"
  case "$option" in
    1) echo $((first + second));;
    2) echo $((first - second));;
    3) echo $((first * second));;
    4) divide "$first" "$second";;
    *) echo "❌ Invalid option: Please choose a number between 1 and 4." >&2;;
  esac
}

ask_continue() {
  local answer
  echo "🔁 Do you want to do another calculation? (y/n):" >&2
  read answer
  case "$answer" in
    y|Y) echo "yes";;
    *) echo "no";;
  esac
}

ask_reuse() {
  local last_result="$1"
  local choice
  echo "♻️ Do you want to reuse the last result ($last_result)?" >&2
  echo "1 - No, start a new calculation" >&2
  echo "2 - Use it as the first value" >&2
  echo "3 - Use it as the second value" >&2
  read choice
  case "$choice" in
    2) echo "first";;
    3) echo "second";;
    *) echo "none";;
  esac
}

main() {
  reuse="none"
  result=""
  show_welcome

  while true; do
    show_menu
    read option

    value1=$(read_or_reuse "$reuse" "$result" "first")
    value2=$(read_or_reuse "$reuse" "$result" "second")

    answer=$(calculate "$option" "$value1" "$value2")
    if [ -n "$answer" ]; then
      result="$answer"
      echo "$result"
    fi

    case "$(ask_continue)" in
      yes) reuse=$(ask_reuse "$result");;
      *) echo "🙏 Thank you for using Brick Team's Calculator. Goodbye! 👋"; break;;
    esac
  done
}

main
