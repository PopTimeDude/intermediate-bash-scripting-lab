#!/bin/bash

# Display the script title
echo "----------------------------------"
echo " Welcome to the Bash Script Menu "
echo "----------------------------------"
echo ""

function menu_options {
    # Display the menu options
    echo "Select one of the following options using the number keys:"
    echo "1: Show System Info"
    echo "2: Show Disk Usage"
    echo "3: Show Current Users"
    echo "4: Show Top Processes"
    echo "5: Exit"

    # Capture the user's choice
    read -p "Enter your choice: " user_choice

        # Handle the menu options using if/elif/else
        if [ "$user_choice" == "1" ]; then
            echo "You selected Option 1: System Info"
            echo "Operating System: $(lsb_release -d | cut -f2)"
            echo "Hostname: $(hostname)"
            echo "Kernel Version: $(uname -r)"
            echo "System Uptime: $(uptime -p)"
    
        elif [ "$user_choice" == "2" ]; then
            echo "You selected Option 2: Show Disk Usage"
            echo "$(df -h)"

        elif [ "$user_choice" == "3" ]; then
            echo "You selected Option 3: Show Current Users"
            echo "$(users)" 
            echo "$(ps aux)"

        elif [ "$user_choice" == "4" ]; then
            echo "$(ps -eo pcpu,pid,user,cmd --sort=-%cpu | head -n 6)"

        elif [ "$user_choice" == "5" ]; then
            echo "Exiting the script. Goodbye!"
            exit 0

        elif [ "$user_choice" == "help" ]; then
            echo "$(./sysinfo.sh -h)"

        else
            echo "Invalid selection. Please enter a number between 1 and 4."

        fi
}
while true; do
    menu_options
done



