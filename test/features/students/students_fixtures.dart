import 'package:voxo/features/students/domain/entities/student.dart';

Student student(String firstName, String lastName, {bool archived = false}) =>
    Student(id: StudentId('$firstName-$lastName'), lastName: lastName, firstName: firstName, archived: archived);
