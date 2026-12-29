from calendar import isleap
import datetime
import random

# Exercise: Baffling Birthdays

# How many days in a month with a zero first so that
# we align to 1-12 for months
days_of_month = [0, 31, 28, 31, 30, 31, 30, 31, 31,  30, 31, 30, 31]

def shared_birthday(birthdates):
    """
    Check if multiple people in the given list of birthdates shares a 
    birthday.
    @param birthdates: List of birthdates in YYYY-MM-DD format.
    @return boolean: True if any matches found
    """
    unique_birthdays = set(value[5:] for value in birthdates)
    return len(unique_birthdays) != len(birthdates)

def random_birthdates(number):
    """
    Generate a given number of random birthdates. The main qualifier is that they must not
    fall on a leap year.
    @param number: The number of birthdates to generate
    @return: A list of birthdates as date objects
    """
    ret = [];
    for i in range(number):
        # Last 1000 years or so.
        year = 1926 + random.randint(0, 1000)
        while (isleap(year)):
            year = 1926 + random.randint(0, 1000)
        month = random.randint(1, 12)
        day = random.randint(1, days_of_month[month])
        ret.append(datetime.date(year, month, day))
    return ret

def estimated_probability_of_shared_birthday(number):
    """
    Calculate the probability of a room full of number people that there is 
    at least one shared birthdate.
    @param number: The number of people in the room.
    @return: estimated probablity of a shared birthday
    """
    # Swiped from the referenced wikipedia page.
    if number >= 365:
        return 1.0
    
    if number <= 1:
        return 0.0

    ret = 1.0
    for i in range(number):
        ret *= float(365 - i)/365.0

    return (1.0 - ret) * 100.0
