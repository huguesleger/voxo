import 'package:voxo/features/appreciations/domain/entities/appreciation.dart';
import 'package:voxo/features/appreciations/domain/entities/appreciation_status.dart';
import 'package:voxo/features/export/domain/entities/export_document.dart';
import 'package:voxo/features/school_years/domain/entities/period.dart';
import 'package:voxo/features/students/domain/entities/student.dart';

const ExportHeaders headers = (lastName: 'Nom', firstName: 'Prénom', appreciation: 'Appréciation');

Appreciation appreciationOf(Student student, AppreciationStatus status, String text) =>
    Appreciation(student: student.id, period: Period.t1, text: text, status: status);
