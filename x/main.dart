
List <String> prenoms = ["Jeremie", "Bertin", "Joseph","Aurelie" ];

void main(){
  prenoms.removeWhere((item) => item.length > 6);
  print(prenoms);
}