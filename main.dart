import 'dart:io';

double average(List<double> scores) =>
scores.reduce((a, b) => a + b) / scores.length;

void main() {
stdout.write("Name: ");
String? name = stdin.readLineSync();

stdout.write("Age: ");
int age = int.parse(stdin.readLineSync()!);

List<double> scores = [];

for (int i = 1; i <= 3; i++) {
stdout.write("Quiz $i: ");
scores.add(double.parse(stdin.readLineSync()!));
}

double avg = average(scores);

if (avg >= 75) {
    print("Student: $name");
    print("Average: ${avg.toStringAsFixed(0)}");
    print("Status: Passed");
    print("Remark: Good job, keep it up!");
} else {
    print("Student: $name");
    print("Average: ${avg.toStringAsFixed(0)}");
    print("Status: Failed");
    print("Remark: Needs improvement.");
    }
}
