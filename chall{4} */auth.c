#include <stdio.h>

int main() {
  int is_admin = 0;
  char buffer[8];

  printf("Enter your name: ");
  scanf("%s", buffer);

  if (is_admin != 0) {
    printf("Welcome, Admin! (How did you get here?)\n");
  } else {
    printf("Welcome, User: %s\n", buffer);
  }
  return 0;
}
