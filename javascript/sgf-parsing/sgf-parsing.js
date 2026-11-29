// Exercise: SGF Parsing

// Parse SGF formatted data
// @param data: String with the SGF formatted data
// @returns: SGF node tree with two attributes properties, and children. 
// Properties is a map of property name to value and children is a list of child trees or properties.
// A property can hold a list of data [a] is a list with a single item [a][b][c], would give you a list of ['a', 'b', 'c']
export const parse = (data) => {
  let text = data.trim();
  if ((text.length === 0) || (text[0] !== '(')) {
    throw Error('tree missing')
  }
  let node = parseTree(text, 1)
  return {properties: node.properties, children: node.children}
};

// Parse sub-tree of SGF formatted data
// @param data: String with the SGF formatted data
// @param start: Integer into zero indexed string to parse from.
// @returns: SGF node tree with three attributes index, properties, and children. 
// Properties is a map of property name to value and children is a list of child trees or properties.
// A property can hold a list of data [a] is a list with a single item [a][b][c], would give you a list of ['a', 'b', 'c']
// Index is where to continue parsing from.
const parseTree = (data, start) => {
  // Fake State enumeration of parse mode.
  const modes = {
    start: 0, // Skip whitespace, change to property on ; with prior '(', error on anything else.
    property: 1, // Fill up name until '[' without a leading '\' when that happens switch to value. Complete tree if ')' with no leading '\', read a node if '(' without leading '\' and property is empty.
    value: 2, // Fill up value until ']' without a leading '\' when that happens switch back to property.
  }

  let properties = {}
  let children = []
  let mode = modes.start
  let char = '('
  let previous = ''
  let name = ''
  let value = ''
  let escape = false

  for(let i = start; i < data.length; i++) {
    previous = char
    char = data[i]

    switch(mode) {
      case modes.start:
        if (' \\t\\r\\n();'.indexOf(char) < 0) {
          throw Error('tree missing')          
        }
        if (char === ';' && previous === '(') {
          mode = modes.property
          name = ''
          value = ''
          escape = false
        } else if (char === ')') {
          throw Error('tree with no nodes')
        } else {
          throw Error('Parse error')
        }
        break;
      case modes.property:
        // Fill up name until '[' without a leading '\' when that happens switch to value. 
        
        // Complete tree if ')' with no leading '\',
        // read a node if '(' without leading '\' and property is empty.
        if (escape && ((char === '[') || (char === ']') || (char === '(') || (char === ')') || (char === '\\'))) {
          name += char
          escape = false
        } else {
          if (char === '[') {
            mode = modes.value
            name = name.trim()
            if (name !== name.toUpperCase()) {
              throw Error('property must be in uppercase')
            }
          } else if (char === ')') {
            if (name.length > 0 && !(name in properties)) {
              throw Error('properties without delimiter')
            }
            if (properties.length === 0 && children.length === 0) {
              throw Error('tree with no nodes')
            }
            return {index: i + 1, properties: properties, children: children}            
          } else if (char === '(') {
            if (properties.length === 0 && name.length > 0) {
              throw Error('properties without delimiter')
            }
            let node = parseTree(data, i + 1)
            i = node.index - 1 // subtract one as for loop will increment this and want to stay in place
            children.push({properties: node.properties, children: node.children})
          } else if (char === ';') {
            let node = parseTree(data, i)
            children.push({properties: node.properties, children: node.children})
            i = node.index - 2 // Want to actually go back two so we parse the ending ) and account for the for loop increment
          }else if (char !== '\\') {
            if (previous === ']') { // Clean up for next property. Stall until now in case we have multiple values. Already know char is not [
              name = ''
            }
            name += char
          } else {
            escape = true // char == '\\'
          }
        }
        break;
      case modes.value:
        // Complete value if ']' without a leading '\'  when that happens switch back to name
        if (escape) { 
          if (char === '\t') {            
            char = ' '
          }
          if (char === '\n') {
            char = ''
          }          
          value += char
          escape = false
        } else {
          if (char === ']') {
            value = clean(value)
            // Add to or start an array for the name.
            if (name in properties) {
              properties[name] = [...properties[name], value]
            } else {
              properties[name] = [value]
            }
            value = ''
            mode = modes.property
          } else if (char !== '\\') {
            value += char
          } else {
            escape = true // char = escape
          }
        }
        break;
    }
  }
  
  throw Error(`Parse Error: ${data}`)
}

// Replace tab to space for a string. Could have added \n or \r too but tests break if I do.
// @param data: String to clean
// @returns: Cleaned up string with tabs replaced.
const clean = (data) => {
  let result = data.replaceAll('\t', ' ')
  return result
}