echo "Enter a number"
read num

if [ $num -gt 0 ]; then
    echo "$num is positive."
elif [ $num -lt 0 ]; then
    echo "$num is negative."
else
    echo "$num is zero."
fi
echo
echo
echo
echo "Enter a number:"
read num

if [ $((num % 2)) -eq 0 ]; then
    echo "$num is an Even number."
else
    echo "$num is an Odd number."
fi
echo
echo
echo

echo "Enter first number:"
read a

echo "Enter second number:"
read b

echo "Enter third number:"
read c

if [ $a -gt $b ] && [ $a -gt $c ]; then
    echo "$a is the greatest number."
elif [ $b -gt $a ] && [ $b -gt $c ]; then
    echo "$b is the greatest number."
else
    echo "$c is the greatest number."
fi

