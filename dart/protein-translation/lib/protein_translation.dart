// Exercise: Protein Translation
class ProteinTranslation {
  // Put your code here

  // Translate a sequence of codons into a sequence of amino acids. Stop early if a stop sequence is found.
  // @param String codons: The sequence to translate.
  // @returns List<String>: Amino acids found before end of codons or a stop codon is found.
  List<String> translate(String codons) {
    const int CODON_SIZE = 3;
    Map<String, String> aminoAcids = {
      'AUG': 'Methionine',
      'UUU': 'Phenylalanine', 
      'UUC': 'Phenylalanine',
      'UUA': 'Leucine',
      'UUG': 'Leucine',
      'UCU': 'Serine',
      'UCC': 'Serine',
      'UCA': 'Serine',
      'UCG': 'Serine',
      'UAU': 'Tyrosine',
      'UAC': 'Tyrosine',
      'UGU': 'Cysteine',
      'UGC': 'Cysteine',
      'UGG': 'Tryptophan',
      'UAA': 'STOP',
      'UAG': 'STOP',
      'UGA': 'STOP',
    };
    List<String> results = [];

    for(int i = 0; i < codons.length; i+= CODON_SIZE) {
      String sequence = codons.substring(i, i + CODON_SIZE);
      String? aminoAcid = aminoAcids[sequence];
      if (aminoAcid == null) {
        throw ArgumentError("Not found: $sequence");
      }
      if (aminoAcid == "STOP") {
        break;
      }
      results.add(aminoAcid);
    }
    return results;
  }
}
