void wait_for_signal(int *ptr) {
  int value = *ptr;

  while (value == 0) {
    value = *ptr;
  }
}
