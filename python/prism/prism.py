import math
import sys

def normalize_degree(angle):
    """ 
    Given a degree. Move it to [0, 360).
    @param degree: The angle to normalize.
    @returns: the normalized angle.
    """
    while angle >= 360.0:
        angle -= 360.0
	
    while angle < 0.0:
        angle += 360.0
    
    return angle

def find_sequence(start, prisms):
    """
    Find the sequence of prism's visited from a laser at a given starting point and angle.
    @param start: Start location and angle of the laser.
    @param prisms: List of Prisms (position, angle, and id).
    @returns: List of integers prism ids in the order they are interacted with.
    """
    MINIMAL = 0.01
    results = []
    
    currentPosition = {'x': start['x'], 'y': start['y'], 'angle': start['angle']}
    dx = 0.0
    dy = 0.0
    found = True
    while found:
        found = False
        minDist = sys.float_info.max
        minIdx = len(prisms)
        for idx, prism in enumerate(prisms):
            # considered a hit if the angle between the two points is
            # equal to the angle of travel.
            dx = prism['x'] - currentPosition['x']
            dy = prism['y'] - currentPosition['y']
            dist = math.sqrt(dx*dx + dy*dy)
            angle = normalize_degree((math.atan2(dy, dx) * 180.0) / math.pi)
            delta = math.fabs(normalize_degree(currentPosition['angle']) - angle)
            # Adjust for near zero on the 360 side.
            if delta > (360.0 - MINIMAL):
                delta = 360.0 - delta
            # Floating point is imprecise call it equal if less than 0.01 difference.
            if dist != 0.0 and delta < MINIMAL:
                # Only keep the nearest intersection.
                if dist < minDist:
                    minDist = dist
                    minIdx = idx
                    found = True                    
        if found:
            # Move laser to hit location and deflect by angle
            currentPosition['x'] = prisms[minIdx]['x']
            currentPosition['y'] = prisms[minIdx]['y']
            currentPosition['angle'] = normalize_degree(currentPosition['angle'] + prisms[minIdx]['angle'])
            
            results.append(prisms[minIdx]['id'])
    return results
