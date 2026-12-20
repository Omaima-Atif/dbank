import Debug "mo:base/Debug";
import Time "mo:base/Time";
import Float "mo:base/Float";

actor DBank {
  stable var currentValue : Float = 3000; // orthogonal persistence
  stable var startTime = Time.now();
  let id = 1234;

  Debug.print(debug_show(startTime));
  Debug.print("hello");
  Debug.print(debug_show(id));
  Debug.print(debug_show(currentValue));

  public func topUp(amount : Float) {
    currentValue += amount;
    Debug.print(debug_show(currentValue));
  };

  public func CutDown(amount : Float) {
    let tempValue : Float = currentValue - amount;
    if (tempValue >= 0) {
      currentValue -= amount;
      Debug.print(debug_show(currentValue));
    } else {
      Debug.print("Invalid Transaction");
    };
  };

  public query func CheckBalance() : async Float {
    return currentValue;
  };

  public func Compound() {
    let currentTime = Time.now();
    let timeElapsedNS = currentTime - startTime;
    let timeElapsedS = timeElapsedNS / 1000000000;
    currentValue := currentValue * (1.01 ** Float.fromInt(timeElapsedS));
    startTime := currentTime;
  };
}