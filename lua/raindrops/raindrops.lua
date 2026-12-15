-- Exercise: Raindrops

-- Make a raindrop noise based on a given number 
-- if it is not evenly divisible by 3, 5, or 7 return the number as a string. If it is divisible by 
-- 3, 5, or 7 return 'Pling' for 3, Plang for 5, and Plong for 7. You may have multiple sounds if it
-- is divisible by more than one of 3, 5, or 7.
-- @param n: The number to generate a raindrop sound from
-- @return string: The generated raindrop message based on n
return function(n)
    result = ''
    if (n % 3 == 0) then
        result = result .. 'Pling'
    end
    
    if (n % 5 == 0) then
        result = result .. 'Plang'
    end

    if (n % 7 == 0) then
        result = result .. 'Plong'
    end

    if (n % 3 ~= 0 and n % 5 ~= 0 and n % 7 ~= 0) then
        result = result .. tostring(n)
    end
    
    return result
end
