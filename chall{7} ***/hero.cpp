#include <iostream>
#include <map>
#include <string>

class Hero {
public:
  std::string name;
  int bravery_score;

  /*
  bool operator<(const Hero& other) const {
    return bravery_score < other.bravery_score;
  }
  */

  Hero(std::string n, int s) : name(n), bravery_score(s) {}
};

int main() {
  std::map<Hero, std::string> hero_loot;
  Hero finn("Finn", 100);
  Hero jake("Jake", 95);
  hero_loot[finn] = "Demon Blood Sword";

  std::cout << "Loot stored successfully!" << std::endl;
  return 0;
}
