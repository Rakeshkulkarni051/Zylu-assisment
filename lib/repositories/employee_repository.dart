import '../models/employee.dart';
import '../services/firestore_service.dart';

class EmployeeRepository {
  final FirestoreService _firestoreService;

  EmployeeRepository(this._firestoreService);

  Stream<List<Employee>> watchEmployees() {
    return _firestoreService.getEmployeesStream();
  }

  Future<void> addEmployee(Employee employee) async {
    await _firestoreService.addEmployee(employee);
  }

  Future<void> updateEmployee(String id, Employee employee) async {
    await _firestoreService.updateEmployee(id, employee);
  }

  Future<void> deleteEmployee(String id) async {
    await _firestoreService.deleteEmployee(id);
  }
}
