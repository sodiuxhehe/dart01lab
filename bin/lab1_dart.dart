double average(List<int> grades) {
  if (grades.isEmpty) return 0;
  int sum = 0;
  for (var grade in grades) {
    sum += grade;
  }
  return sum / grades.length;
}

int maxGrade(List<int> grades) {
  if (grades.isEmpty) return 0;
  int max = grades[0];
  for (var grade in grades) {
    if (grade > max) max = grade;
  }
  return max;
}

int minGrade(List<int> grades) {
  if (grades.isEmpty) return 0;
  int min = grades[0];
  for (var grade in grades) {
    if (grade < min) min = grade;
  }
  return min;
}

int countExcellent(List<int> grades) {
  int count = 0;
  for (var grade in grades) {
    if (grade == 5) count++;
  }
  return count;
}

void main() {
  List<int> grades = [5, 4, 3, 5, 2, 4, 5, 3, 4];

  print('--- Анализатор оценок ---');
  print('Оценки: $grades');
  print('Средний балл: ${average(grades).toStringAsFixed(2)}');
  print('Максимальная оценка: ${maxGrade(grades)}');
  print('Минимальная оценка: ${minGrade(grades)}');
  print('Количество отличников (5): ${countExcellent(grades)}');
}