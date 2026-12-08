while true
do
    echo "===== MENU ====="
    echo "1. Check a file"
    echo "2. List files"
    echo "3. Display current directory"
    echo "4. Exit"

    echo "Enter your choice"
    read choice

    case "$choice" in

        1)
            echo "Enter filename : "
	    read file

            if [ -e "$file" ]; then
                echo "File or directory exists."
            else
                echo "File or directory does not exist."
            fi
            ;;

        2)
            ls -l
            ;;

        3)
            pwd
            ;;

        4)
            echo "Exiting program..."
            break
            ;;

        *)
            echo "Invalid choice."
            ;;

    esac

done

exit 0
