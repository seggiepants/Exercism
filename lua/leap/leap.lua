-- Exercise: Leap Year

-- Check if a year is a leap year
-- @param int number: The year to check
-- @return bool: True if a leap year
local leap_year = function(number)
    if (number % 400 == 0) then
        return true
    elseif (number % 100 == 0) then
        return false
    elseif (number % 4 == 0) then
        return true
    end
    return false
end

return leap_year
