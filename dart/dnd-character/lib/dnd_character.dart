import 'dart:math';

// Exercise: Dungeons and Dragons Character Generator

class DndCharacter {
  // Put your code here

  int strength = 0;
  int dexterity = 0;
  int constitution = 0;
  int intelligence = 0;
  int wisdom = 0;
  int charisma = 0;
  static Random rand = Random();

  // Compute the hitpoints based on constitution modifier
  // @return int: Computed total hitpoints
  int get hitpoints {
    return 10 + DndCharacter.modifier(this.constitution);
  }
  
  // Roll an ability. Four rolled dice, smallest row excluded and added up.
  // @returns int: Random number based ability score 3-18
  static int ability() {
    List<int> rolls = List.filled(4, 0);
    for(int i = 0; i < rolls.length; i++) {
      rolls[i] = rand.nextInt(6) + 1;
    }
    
    return rolls.fold(0, (accumulator, value) => accumulator + value) - rolls.reduce(min);
  }

  // Create a Dungeons and Dragons character.
  // @returns DndCharacter: The created character with randomly generated abilities.
  static DndCharacter create() {
    DndCharacter character = DndCharacter();
    character.strength = DndCharacter.ability();
    character.dexterity = DndCharacter.ability();
    character.constitution = DndCharacter.ability();
    character.intelligence = DndCharacter.ability();
    character.wisdom = DndCharacter.ability();
    character.charisma = DndCharacter.ability();
    return character;
  }

  // Modifier score - Create the modifier value for a given ability.
  // @param int value: The value of the desired ability should be 3 to 18.
  // @returns int: The value ran through the modifier function.
  static int modifier(int value) {
    return ((value - 10) / 2).floor().toInt();
  }

}
