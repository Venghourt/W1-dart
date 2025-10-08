void main() {
  // List of student scores
  List<int> scores = [45, 67, 82, 49, 51, 78, 92, 30];

  // You code
  var result = scores.where((score) {
    return score > 50;
  }).toList();

  int numberOfStudent = result.length;
  print(result);
  print('$numberOfStudent Studets passed');
}
