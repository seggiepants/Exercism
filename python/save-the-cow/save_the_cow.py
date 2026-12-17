from enum import Enum
# Exercise: Save the Cow

# Save the Cow Guessing Game RuntimeError subclassed as GameOverError
class GameOverError(RuntimeError):
    """Exception raised when you try to guess but the game is over.

    message: explanation of the error (from super class).

    """
    pass

# Save the Cow Guessing Game state enumeration.
class GameStatus(Enum):
    ONGOING = 0
    WIN = 1
    LOSE = 2
    pass

# Save the Cow Guessing Game
class SaveTheCow:
    def __init__(self, word):
        """
        Setup the class instance for a new game of Save the Cow
        @param string word: The word the player will try to guess
        """
        self.status = GameStatus.ONGOING
        self.remaining_guesses = 9
        self.guesses = []
        self.word = word

    def guess(self, char):
        """
        Guess a letter in the guessing game.
        @param string char: Letter to guess (should be a one character string)
        @raises GameOverError: if you guess when the game is won/lost
        """
        if self.status != GameStatus.ONGOING:
            raise GameOverError('You cannot guess after the game is over.')
        if char in self.guesses: # already guessed is a miss
            self.remaining_guesses -= 1 
        else:
            if char not in self.word: # incorrect guess decrements remaining guesses
                self.remaining_guesses -= 1
            self.guesses.append(char)
        if self.get_masked_word() == self.word:
            self.status = GameStatus.WIN
        elif self.remaining_guesses < 0:
            self.remaining_guesses = 0
            self.status = GameStatus.LOSE

    def get_masked_word(self):
        """
        Return the word to guess with any un-guessed letters replaced with a '_'
        """
        return ''.join(['_' if char not in self.guesses else char for char in self.word])        

    def get_status(self):
        """
        Get the current Game Status
        @returns GameStatus: The current game status
        """
        return self.status
