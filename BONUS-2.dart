import 'dart:ffi';

bool isBalance(String text) {
  List<String> stack = [];

  Map<String, String> pairs = {')': '(', ']': '[', '}': '{'};

  for (var char in text.split('')) {
    if (pairs.values.contains(char)) {
      stack.add(char);
    } else if (pairs.keys.contains(char)) {
      if (stack.isEmpty || stack.removeLast() != pairs[char]) {
        return false;
      }
    }
  }

  return true;
}

main() {
  String test = '[hello]';
  print(isBalance(test));
}
