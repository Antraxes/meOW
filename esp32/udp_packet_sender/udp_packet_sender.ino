#include <WiFi.h>

#include <WiFiUdp.h>

// we are using pointers here as WiFi.softAP and udp.beginPacket need const char* params

const char* ssid = "GameController";
const char* pwd = "meowmeowmeow";
const char* udpAddress = "192.168.4.2";
const int udpPort = 50000;

WiFiUDP udp;

const int buttonPins[6] = {12, 14, 27, 26, 25, 33};

const int numButtons = 6;

// create array to track last known state of each button

int lastButtonStates[6] = {1, 1, 1, 1, 1, 1};

void setup() {

  Serial.begin(115200); // this is baud make sure this is same in serial monitor in ide
  Serial.println("Setting up WiFi Access point..");
  WiFi.softAP(ssid, pwd);
  Serial.println("ESP32 IP Address (AP): ");
  Serial.println(WiFi.softAPIP());
  udp.begin(udpPort);
  Serial.println("UDP initialized on port");
  Serial.println(udpPort);

  for (int i = 0; i < numButtons; i++) {
    pinMode(buttonPins[i], INPUT_PULLUP);
  }
}

void loop() {

  for (int i = 0; i < numButtons; i++) {
    int currentState = digitalRead(buttonPins[i]);
    if (currentState == LOW && lastButtonStates[i] == HIGH) {
      Serial.println("Button pressed");

      switch (i) {
        case 0: sendUdpPacket("1"); break; // left
        case 1: sendUdpPacket("2"); break; // up
        case 2: sendUdpPacket("3"); break; // right
        case 3: sendUdpPacket("4"); break; // down
        case 4: sendUdpPacket("5"); break; // A
        case 5: sendUdpPacket("6"); break; // B
      }

    }

    // update last known state
    lastButtonStates[i] = currentState;

  }

}
void sendUdpPacket(const char* message) {

  udp.beginPacket(udpAddress, udpPort);
  udp.print(message);
  udp.endPacket();
  Serial.print("Sent UDP Packet: ");
  Serial.println(message);

}
