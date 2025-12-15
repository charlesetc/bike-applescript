tell application "Bike"
    tell front document
        set currentRow to selection row
        set rowText to name of currentRow
        
        -- Try to parse "Week of YYYY-MM-DD"
        if rowText starts with "Week of " then
            set dateString to text 9 thru -1 of rowText
            
            -- Use shell to calculate next week and generate the days
            set nextWeekDate to do shell script "date -j -v+7d -f '%Y-%m-%d' '" & dateString & "' +'%Y-%m-%d'"
            
            -- Create the new "Week of" row above the current one
            set newWeekRow to make row at (before currentRow) with properties {name:"Week of " & nextWeekDate}
            
            -- Create 7 day rows under the new week row (Sunday first, Monday last)
            repeat with i from 6 to 0 by -1
                set dayDate to do shell script "date -j -v+" & i & "d -f '%Y-%m-%d' '" & nextWeekDate & "' +'%Y-%m-%d %A'"
                tell newWeekRow
                    make row at end of rows with properties {name:dayDate}
                end tell
            end repeat
            
            -- Select the new week row
            select at newWeekRow
        else
            display dialog "Current row doesn't match 'Week of YYYY-MM-DD' format" buttons {"OK"} default button "OK"
        end if
    end tell
end tell