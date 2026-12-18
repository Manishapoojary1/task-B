

#!/bin/bash

echo "===== CALCULATOR ====="

read -p "Enter first number: " num1
read -p "Enter second number: " num2

echo "Select operation"
echo "1. Addition"
echo "2. Subtraction"
echo "3. Multiplication"
echo "4. Division"
echo "5. Modulus"

read -p "Enter your choice: " choice

case $choice in
    1)
        echo "Addition = $((num1 + num2))"
        ;;
    2)
        echo "Subtraction = $((num1 - num2))"
        ;;
    3)
        echo "Multiplication = $((num1 * num2))"
        ;;
    4)
        if [ "$num2" -ne 0 ]; then
            echo "Division = $((num1 / num2))"
        else
            echo "Cannot divide by zero"
        fi
        ;;
    5)
        if [ "$num2" -ne 0 ]; then
            echo "Modulus = $((num1 % num2))"
        else
            echo "Cannot calculate modulus by zero"
        fi
        ;;
    *)
      echo "Invalid choice"
        ;;
esac
