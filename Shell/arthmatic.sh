#!/bin/bash

read -p "enter number1 :" num1
read -p "enter number2 :" num2

echo -e "nunber one is $num1 \n number two is $num2"
ADD=$"(( num1 + num2 ))"
SUB=$"(( num1 - num2 ))"
MUL=$"(( num1 * num2 ))"

echo -e "\nwhile addition  $num1 + $num2 value is = $ADD"
echo -e "\nwhile substracted $num1 - $num2 value  is= $SUB"
echo -e "\nwhile Multipled $num1 * $num2 value is = $MUL"


