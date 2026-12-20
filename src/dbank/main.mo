import Debug "mo:base/Debug";
import Time "mo:base/Time";
import Float "mo:base/Float";

actor DBank {
  stable var currentValue:Float = 3000; //orthogonal persistence
  //currentValue := 2500;
  let id = 1234;
   stable var startTime=Time.now();
   Debug.print(debug_show(startTime));
  Debug.print("hello");
  Debug.print(debug_show(id));
  Debug.print(debug_show(currentValue));

  func TopUp() { //not accessible in terminal (dfx canister call DBank TopUp)
    currentValue += 1;
    Debug.print(debug_show(currentValue));
  };

  public func CutDown(amount:Float) { //accessible in terminal (dfx canister call DBank TopUp)
    let tempValue:Float=currentValue-amount;
    if(tempValue>=0){
        currentValue-=amount;
         Debug.print(debug_show(currentValue));
    }
    else{
      Debug.print("Invalid Transaction");
    }
   
    
  };

  public  query func CheckBalance():async Float{
    return currentValue
  };

  public func Compound(){
    let currentTime=Time.now();
    let timeElapsedNS=currentTime-startTime;
    let timeElapsedS=timeElapsedNS/1000000000;
    currentValue:=currentValue*(1.01**Float.fromInt(timeElapsedS));
    startTime:=currentTime;
  };

  TopUp(); // fine: private functions can be called directly
}