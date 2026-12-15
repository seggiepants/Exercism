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
  -- Calculate the value and units for a trio of resistor colors
  -- units can be ohms, kiloohms, megaohms, or gigaohms
  -- @param string c1: First digit color band 
  -- @param string c2: Second digit color band 
  -- @param string c3: Power of ten scaling color band 
  -- @return int, string: Returns the normalized value and the associated unit for the color trio
  label = function(c1, c2, c3)
    result = ((10 * lookup[c1]) + lookup[c2]) * (10^lookup[c3])
    if (result >= 1000000000) then
      return (result / 1000000000), 'gigaohms'
    elseif (result >= 1000000) then
      return (result / 1000000), 'megaohms'
    elseif (result >= 1000) then
      return (result / 1000), 'kiloohms'
    end 
    return result, 'ohms'

  end
}
