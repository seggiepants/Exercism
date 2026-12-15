return {
  -- Get the color code for an associated color
  -- @param string color: The color to search for.
  -- @return int or nil: integer color mapping if found, or nil if color is unknown  
  color_code = function(color)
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
      white = 9}
    return lookup[color]
  end,

  -- Return the list of available colors
  -- @return table: List of colors with known mappings
  colors = function() 
    return  {
      'black', 
      'brown', 
      'red', 
      'orange', 
      'yellow', 
      'green', 
      'blue', 
      'violet', 
      'grey', 
      'white'
    }
  end
}
