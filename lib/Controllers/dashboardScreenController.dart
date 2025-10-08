import 'package:flutter/widgets.dart';

class Dashboardscreencontroller with ChangeNotifier{


bool addProductButtonClicked=false;
void navigateToAddProductScreen(){
   addProductButtonClicked=true;
   notifyListeners();
}
bool editProductButtonClicked=false;
void navigateToEditProductScreen(){
   editProductButtonClicked=true;
   notifyListeners();
}
void navigateToPrviousScreen(){
    editProductButtonClicked=false;
   addProductButtonClicked=false;
   notifyListeners();
}
String ?productId;
}