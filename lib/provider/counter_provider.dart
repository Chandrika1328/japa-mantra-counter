import 'package:flutter/material.dart';
import 'package:mantracounterapp/services/storage_service.dart';
import 'package:vibration/vibration.dart';

class CounterProvider with ChangeNotifier{
  int _count = 0;
   int _target = 108; 
   int _malacount = 0;
int get target => _target;
 int get malacount => _malacount;
  int get count => _count;
    String _bgImage = 'assets/images/universe.jpg';
     String get bgImage => _bgImage;

  //  StorageService instance
  final StorageService _storage = StorageService();



 

  // Load everything on app start
  Future<void> loadData() async {
    _count = await _storage.loadCount();
    _target = await _storage.loadTarget();
    _malacount = await _storage.loadMala();
    _bgImage = await _storage.loadBg();
    notifyListeners();
  }


  void increment(){
    if(_count< _target){
      _count++;
       if (_count == _target) {
         _malacount++;    
     
      Vibration.vibrate(duration: 600);
      _storage.saveMala(_malacount);
    } else {
      
      Vibration.vibrate(duration: 50);
    
    }
    
    }
    else{
      _count = 0;
    }
    _storage.saveCount(_count);  
    notifyListeners();
  }


  void reset(){
    _count = 0;
    _malacount = 0;
     _storage.saveCount(_count);      
    _storage.saveMala(_malacount);
    notifyListeners();
  
  }

  void setTarget(int newTarget) {
    _target = newTarget;
     _storage.saveTarget(_target);  
    notifyListeners();
  }

void setBgImage(String path) {
    _bgImage = path;
    _storage.saveBg(_bgImage);        
    notifyListeners();
  }

}