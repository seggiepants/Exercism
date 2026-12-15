local lookup = {
  black = 0,
  brown = 1,
  red = 2,
  orange = 3,
  yellow = 4,
  green = 5,
  blue = 6,
  violet = 7,
  grey = 8,
  gray = 8,
  white = 9
}

return {
  -- Lookup the value for a pair of resistor colors
  -- @param table colors: A table of two or more values of resistor colors
  -- @return int: First two digits as a number
  value = function(colors)    
    result = 0
    for index, value in ipairs(colors) do
      if (index > 2) then 
        break
      end
      result = (10 * result) + lookup[value]      
    end
    return result
  end
}
