mixin class Validator {
  bool isNotEmpty(String text) => text.trim().isNotEmpty;
}

class FormA extends Validator {} // 1. Works with 'extends'

class FormB with Validator {} // 2. Works with 'with'

class FormC implements Validator {
  // 3. Works with 'implements'
  @override
  bool isNotEmpty(String text) => true;
}

void main() {
  var v = Validator(); // 4. Works with instantiation
  var formA = FormA();
  var formB = FormB();
  var formC = FormC();

  print("Direct instance: ${v.isNotEmpty('  ')}"); // false
  print("FormA (extends): ${formA.isNotEmpty('Hi')}"); // true
  print("FormB (with):    ${formB.isNotEmpty('Hi')}"); // true
  print("FormC (impl):    ${formC.isNotEmpty('  ')}"); // true (overridden)
}
