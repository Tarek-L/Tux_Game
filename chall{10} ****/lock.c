#include <stdio.h>

int main() {
  const int limit = 100;

  printf("Original Limit: %d\n", limit);

  int *hacker_ptr = (int *)&limit;

  *hacker_ptr = 500;

  printf("Hacked Limit:   %d\n", limit);

  return 0;
}
