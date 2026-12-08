# 2. for loop

echo "Numbers from 1 to 5:"

for i in 1 2 3 4 5
do
    echo $i
done

echo
echo

#user input

echo "Enter a number:"
read n

echo "Numbers from 1 to $n:"

for ((i=1; i<=n; i++))
do
    echo $i
done

echo
echo
echo

# 3. while loop

echo "Countdown 5 to 1:"

count=5

while [ $count -ge 1 ]
do
echo $count
count=$((count - 1))
done

echo
echo

#user input 

echo "Enter a number:"
read count

echo "Countdown:"

while [ $count -ge 1 ]
do
    echo $count
    count=$((count - 1))
done

