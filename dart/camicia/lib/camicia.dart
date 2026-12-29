// Exercise: Camicia

// Game status helper class
// Records are immutable so you got this instead.
class Status {
  String status;
  int cards;
  int tricks;

  // Initialize the state.
  Status(this.status, this.cards, this.tricks);
}

typedef Cards = ({List<String> playerA, List<String> playerB, List<String> pile});

// Simulate a game of Camicia, does it loop?
class Camicia {
  // Put your code here
  static Map<String, int> royalty = {
    'J': 1,
    'Q': 2, 
    'K': 3,
    'A': 4
  };

  // Simulate a game of Camicia. Determine how many cards are played, how many tricks and 
  // if it loops or not.
  // @param List<String> playerA: Cards held by playerA. 'A', 'K', 'Q', 'J', or '2' to '10'
  // @param List<String> playerB: Cards held by playerB. 'A', 'K', 'Q', 'J', or '2' to '10'
  // @return Map<String, Object>: Dictionary with keys for 'status' - loop/finished, 
  //cards: integer number of cards played, and tricks: integer how many tricks
  Map<String, Object> simulateGame(List<String> playerA, List<String> playerB) {
    Status ret = Status('', 0, 0);
    
    Set<String> moves = {};
    int turn = 0; // will use 1 - turn to toggle between 0 and 1.
    var flag = [0, 0];

    List<String> _playerA = [...playerA];
    List<String> _playerB = [...playerB];
    List<String> _pile = [];

    moves.add(state2String(_playerA, _playerB));
    while (ret.status.length == 0) {
      String? card = this.nextCard(turn, _playerA, _playerB);
      flag[turn] = 1;
      if (card == null)
      {
        Cards result = nullCard(1 - turn, _playerA, _playerB, _pile, ret);
        _playerA = result.playerA;
        _playerB = result.playerB;
        _pile = result.pile;
      }
      else 
      {
        _pile.add(card);
        ret.cards++;
      }

      if (card != null && royalty.keys.contains(card))
      {
        int penalty = Camicia.royalty[card]!;
        int recipient = turn;
        turn = 1 - turn;
        while (penalty > 0) {
          String? next = nextCard(turn, _playerA, _playerB);
          flag[turn] = 1;
          if (next == null)
          {
            Cards result = nullCard(recipient, _playerA, _playerB, _pile, ret);
            _playerA = result.playerA;
            _playerB = result.playerB;
            _pile = result.pile;
            break;
          }
          else
          {
            _pile.add(next);
            ret.cards++;
            penalty--;
          }

          if (royalty.keys.contains(next))
          {          
            penalty = Camicia.royalty[next]!;
            recipient = turn;
            turn = 1 - turn;
          }
        }

        if (penalty == 0)
        {
          Cards result = collectPile(recipient, _playerA, _playerB, _pile, ret);
          _playerA = result.playerA;
          _playerB = result.playerB;
          _pile = result.pile;
          turn = 1 - recipient;
        }
      }
      turn = 1 - turn;
      if (flag[0] == flag[1] && flag[0] == 1)
      {
        updateMoves(_playerA, _playerB, _pile, moves, ret);
        flag[0] = 0;
        flag[1] = 0;
      }
      isFinished(_playerA, _playerB, _pile, ret);
    }
    return {'status': ret.status, 'cards': ret.cards, 'tricks': ret.tricks};
  }

  // Player A or B should collect all of the cards in the pile.
  // @param int turn: 0 = playerA, 1 = playerB
  // @param List<String>playerA: Player A's cards
  // @param List<String>playerB: Player B's cards
  // @param List<String>pile: cards in the discard pile.
  // @param Status status: game status (holds tricks, cards, status)
  // @returns: The cards after the pile has been collected
  Cards collectPile(int turn, List<String>playerA, List<String>playerB, List<String>pile, Status status) {
    if (turn == 0) {
      playerA.addAll(pile);
    } else {
      playerB.addAll(pile);
    }
      status.tricks++;
      return (playerA: playerA, playerB: playerB, pile: []);
    }

    // Check if the game has finished.
    // @param List<String>playerA: Player A's cards
    // @param List<String>playerB: Player B's cards
    // @param List<String>pile: cards in the discard pile.
    // @param Status status: game status (holds tricks, cards, status)
    // @return bool: True if we already have a status, or one player has all the cards
    bool isFinished(List<String>playerA, List<String>playerB, List<String>pile, Status status)
    {
      if (status.status.length > 0) { // Don't break an already set status
        return true;
      }

      int total = playerA.length + playerB.length + pile.length;
      if (playerA.length == total || playerB.length == total)
      {
        status.status = 'finished';
        return true;
      }
      return false;
    }

    // Get the next card.
    // @param int turn: 0 = playerA, 1 = playerB
    // @param List<String>playerA: Player A's cards
    // @param List<String>playerB: Player B's cards
    // @return String?: null if player has no cards, otherwise the player's first card.
    String? nextCard(int turn, List<String>playerA, List<String>playerB)
    {
      if (turn == 0)
      { 
        if (playerA.length == 0) {
          return null;
        }
        String next = playerA.removeAt(0);
        return next;
      }
      else 
      {
        if (playerB.length == 0) {
          return null;
        }
        String next = playerB.removeAt(0);
        return next;
      }   
    }

    // Change game state to a string. Used to recognize when we are replaying a previously played state.
    // Note: if card is 2-10 we treat it as N. This will help us see loops easier.
    // @param List<String> playerA: playerA's cards
    // @param List<String> playerB: playerB's cards
    // @return String: game state for the current players hands
    String state2String(List<String>playerA, List<String>playerB) {
      var replacementA = playerA.map((value) => royalty.keys.contains(value) ? value : 'N');
      String partA = '';
      if (replacementA.isNotEmpty) {
        partA = replacementA.reduce((value, element) => value + element);
      }
      
      var replacementB = playerB.map((value) => royalty.keys.contains(value) ? value : 'N');
      String partB = '';
      if (replacementB.isNotEmpty) {
        partB = replacementB.reduce((value, element) => value + element);
      }

      return partA + "|" + partB;
    }

    // Handles drawing a card when the player has no cards.
    // @param int turn: 0 = playerA, 1 = playerB
    // @param List<String>playerA: Player A's cards
    // @param List<String>playerB: Player B's cards
    // @param Status status: Keep track of tricks/cards/status
    // @return Cards: cards for playerA, B, and the pile
    Cards nullCard(int turn, List<String>playerA, List<String>playerB, List<String>pile, Status status) {
      Cards ret = collectPile(turn, playerA, playerB, pile, status);
      isFinished(ret.playerA, ret.playerB, ret.pile, status);
      return ret;
    }

    // Update the set of previously played moves and detect if we have looped.
    // @param List<String>playerA: Player A's cards
    // @param List<String>playerB: Player B's cards
    // @param List<String>pile: cards in the discard pile
    // @param Set<String>moves: The play states we have seen previously.
    // @param Status status: Keep track of tricks/cards/status
    void updateMoves(List<String>playerA, List<String>playerB, List<String>pile, Set<String> moves, Status status)
    {
      String move = state2String(playerA, playerB);
      if (moves.contains(move)) {
        status.status = 'loop';
      }
      moves.add(move);
    }
}
