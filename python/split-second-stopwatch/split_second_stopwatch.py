# Exercise: Split Second Stopwatch

"""
Stopwatch: Implement the split-second stopwatch. Lets you stop/start/lap and reset
a stopwatch. You can get the total time too. Time is advanced by an external clock.
"""
class Stopwatch:
    def __init__(self, clock):
        """
        Initialize the stopwatch
        @param clock: Time source
        """
        self.state = "ready"      
        self.clock = clock
        self._current_lap = 0
        self._lap_start = self.clock.return_value
        self._previous_laps = []

    def get_current_elapsed(self):
        """
        Get the current elapsed time in seconds. Only includes time since lap start
        if we are in the running state.
        """
        elapsed_time = self._current_lap
        if self.state == 'running':
            elapsed_time += self.clock.return_value - self._lap_start
        return elapsed_time
    
    @property
    def total(self):        
        """
        Return the sum of the current and previous lap times.
        @return: Total of lap times
        """
        return self.format_time(int(self.get_current_elapsed()) + sum(self._previous_laps))

    @property
    def current_lap(self):
        """
        Get the current lap time formatted in HH:MM:SS format where H = Hour, M = Minute, and S = Second
        @return: Formatted current lap time.
        """
        return self.format_time(self.get_current_elapsed())
    
    @property
    def previous_laps(self):
        """
        Return a list of previously saved lap times formatted in HH:MM:SS format (Hour, Minute, Second)
        @return: List of strings where each item is a formatted lap time.
        """
        return [self.format_time(lap) for lap in self._previous_laps]
        
    def start(self):
        """
        Set the split second time into the running state
        """
        if self.state == 'running':
            raise RuntimeError('cannot start an already running stopwatch')
        self.state = 'running'
        self._lap_start = self.clock.return_value

    def stop(self):
        """
        Stop the split second timer keeping track of current elapsed lap time.
        """
        if self.state != 'running':
            raise RuntimeError('cannot stop a stopwatch that is not running')
        self.state = 'stopped'
        self._current_lap += self.clock.return_value - self._lap_start

    def lap(self):
        """
        Save the current lap time and start a new lap
        """
        if self.state != 'running':
            raise RuntimeError('cannot lap a stopwatch that is not running')
        self._previous_laps.append(int(self.get_current_elapsed()))
        self._lap_start = self.clock.return_value

    def reset(self):
        """
        Reset the split second timer
        """
        if self.state != 'stopped':
            raise RuntimeError('cannot reset a stopwatch that is not stopped')
        self._current_lap = 0
        self._lap_start = self.clock.return_value
        self._previous_laps = []
        self.state = 'ready'

    def format_time(self, seconds):
        """
        Format a time duration expressed as seconds into HH:MM:SS (Hourse, Minutes, Seconds) format
        @return: Formatted time.
        """
        s = seconds % 60
        m = ((seconds - (seconds % 60)) // 60) % 60
        h = (seconds - (m * 60) - s) // (60 * 60)
        return str(int(h)).rjust(2, '0') + ':' + str(int(m)).rjust(2, '0') + ':' + str(int(s)).rjust(2, '0')


