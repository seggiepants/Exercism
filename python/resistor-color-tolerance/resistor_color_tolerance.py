# Exercise: Resistor Color Tolerance

color_bands = {
    'black': 0,
    'brown': 1,
    'red': 2,
    'orange': 3,
    'yellow': 4,
    'green': 5,
    'blue': 6,
    'violet': 7,
    'grey': 8,
    'white': 9,
}

tolerance_bands = {
    'grey': '±0.05%',
    'violet': '±0.1%',
    'blue': '±0.25%',
    'green': '±0.5%',
    'brown': '±1%',
    'red': '±2%',
    'gold': '±5%',
    'silver': '±10%',
}

def adjust_color(color):
    """ 
    Normalize a color to remove extra whitespace and normalize casing.
    @param color: The color to normalize
    @return: The normalized color.
    """
    return color.lower().strip()

def label_decoder(colors):
    """
    Return the numeric value for the first three colors in the given colors list
    If there are less than three colors only the available colors will be counted. With zero for an empty list
    The third color is a power of ten multiplier. Value will be returned as a string like 33 ohms however for
    large ohm values the ohm label may be replaced with kiloohms, megaohms or gigaohms with the value reduced
    accordingly.
    colors: a list of color names
    """
    ret = 0
    rangeMax = len(colors) - 2 if len(colors) > 4 else 2
    for index in range(rangeMax):
        if len(colors) >= (index + 1):
            ret = ret * 10 + color_bands[adjust_color(colors[index])]

    if len(colors) >= 3:
        index = max(2, len(colors) - 2)
        multiplier = color_bands[adjust_color(colors[index])]
        ret = ret * (10**multiplier)

    scale = ''
    if 1_000 <= ret < 1_000_000:
        ret /= 1_000
        scale = 'kilo'
    elif 1_000_000 <= ret < 1_000_000_000:
        ret /= 1_000_000
        scale = 'mega'
    elif ret >= 1_000_000_000:
        ret /= 1_000_000_000
        scale = 'giga'

    tolerance = ''
    if len(colors) >= 4 and colors[-1] in tolerance_bands:
        tolerance = ' ' + tolerance_bands[colors[-1]]

    # :g removes trailing zeros after the decimal point.
    return f'{ret:g} {scale}ohms{tolerance}'
