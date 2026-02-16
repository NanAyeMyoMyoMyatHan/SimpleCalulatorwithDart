import 'dart:io';
void main(){
  print("Welcome To Simple Calculator");
  //step1: get the first number
  double num1;
  while(true){
    print("Please enter the first number:");
    String?input=stdin.readLineSync();
    if(input!=null && input.isNotEmpty){
      try{
        num1=double.parse(input);
        break;
      }catch(e){
        print(" Error: PLease enter the valid number");
      }
    }
    else print("Input number cannot be empty.Please Enter the valid number");
    
  }
  //step2: get the second number
  double num2;
  while(true){
    print("Please enter the Second number:");
    String?input=stdin.readLineSync();
    if(input!=null && input.isNotEmpty){
      try{
        num2=double.parse(input);
        break;
      }catch(e){
        print(" Error: PLease enter the valid number");
      }
    }
    else print("Input number cannot be empty.Please Enter the valid number");
    
  }
//step3: display about operation
print("Choose for operation");
print("1.Add");
print("2.Substrat");
print("3.Multplication");
print("4.Division");
//step4: take the operation
int choice;
while(true){
  print("Please enter your choice(1/2/3/4)");
  String?input=stdin.readLineSync();
  if(input!=null && input.isNotEmpty){
    choice=int.tryParse(input) ?? 0;
    if(choice>=1&& choice<=4){
      break;
    }else{
      print("Please enter the valid number ");
    }
  }
else{
  print("Your choice can not empty.Please enter the valid number");
}
}
//step5: calculation
double result=0;
switch(choice){
  case 1:
  result=num1+num2;
  print("This result is $num1+$num2 =$result");
  case 2:
  result=num1-num2;
  print("This result is $num1-$num2 =$result");
  case 3:
  result=num1*num2;
  print("This result is $num1*$num2 =$result");
  case 4:
  if(num2==0){
    print("Error:Can not divided by zero");
  }else{
    result=num1/num2;
    print("The result is: $num1*$num2 = $result");
  }
}
//repeat the calculation
print("Do you to do the calculation again (y/n)");
String?repeat=stdin.readLineSync();
if(repeat?.toLowerCase()=='y'){
main();
}else{
  print("Thankyou for using the Simple Calculator");
}
}