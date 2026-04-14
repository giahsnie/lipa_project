import 'package:flutter/material.dart';
import '../data/permit_model.dart';

class PermitFormProvider extends ChangeNotifier {
  int _currentStep = 0;
  PermitRequest _request = PermitRequest();

  int get currentStep => _currentStep;
  PermitRequest get request => _request;

  void setStep(int step) {
    _currentStep = step;
    notifyListeners();
  }

  void updateClassification(String value) {
    _request.classification = value;
    notifyListeners();
  }

  void nextStep() {
    if (_currentStep < 3) {
      _currentStep++;
      notifyListeners();
    }
  }

  void prevStep() {
    if (_currentStep > 0) {
      _currentStep--;
      notifyListeners();
    }
  }
}