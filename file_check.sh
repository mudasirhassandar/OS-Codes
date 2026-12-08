echo "File Checking Utility:"

while true
do
    echo "Enter a filename (or enter 'exit' to quit): "
    read file


    if [ "$file" = "exit" ]; then
        echo "Exiting program..."
        break
    fi


    if [ -e "$file" ]; then
        echo "File or directory exists."


        if [ -f "$file" ]; then
            echo "It is a regular file."
        elif [ -d "$file" ]; then
        	echo "It is a directory."
        fi


        if [ -r "$file" ]; then
            echo "Readable: Yes"
        else
            echo "Readable: No"
        fi


        if [ -w "$file" ]; then
            echo "Writable: Yes"
        else
            echo "Writable: No"
        fi


    else
        echo "File or directory does not exist."
    fi
done
