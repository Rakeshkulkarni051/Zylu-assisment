import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/employee.dart';

class FirestoreService {
  final CollectionReference _employeesRef = FirebaseFirestore.instance
      .collection('employees');

  Stream<List<Employee>> getEmployeesStream() {
    return _employeesRef.snapshots().map((snapshot) {
      return snapshot.docs
          .map(
            (doc) =>
                Employee.fromMap(doc.id, doc.data() as Map<String, dynamic>),
          )
          .toList();
    });
  }

  Future<void> addEmployee(Employee employee) async {
    await _employeesRef.add(employee.toMap());
  }

  Future<void> updateEmployee(String id, Employee employee) async {
    await _employeesRef.doc(id).update(employee.toMap());
  }

  Future<void> deleteEmployee(String id) async {
    await _employeesRef.doc(id).delete();
  }
}
