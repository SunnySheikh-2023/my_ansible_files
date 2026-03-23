#!/bin/bash

# Define the log file and output file
log_file="qualys-cloud-agent.log"
output_file="7dayslog.txt"

# Get the range of dates to search for
start_date=$(date -d "2023-06-15" +%s)
end_date=$(date -d "2023-06-21" +%s)

# Clear the output file if it exists
> "$output_file"

# Read the log file line by line
while IFS= read -r line
do
    # Extract the date part from each line
    log_date=$(echo "$line" | grep -oP '^\w{3} \d{1,2}' | xargs -I{} date -d "{} 2023" +%s)
    
    # Check if the log date is within the range
    if [ "$log_date" -ge "$start_date" ] && [ "$log_date" -le "$end_date" ]; then
        echo "$line" >> "$output_file"
    fi
done < "$log_file"

