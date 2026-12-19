extern "C" {
  void initialize_gpio();
  void update_led();
}

void setup() {
  initialize_gpio();
}

void loop() {
  update_led();
}