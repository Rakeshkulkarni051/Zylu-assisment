import 'package:flutter/material.dart';
import '../models/employee.dart';
import '../repositories/employee_repository.dart';
import '../core/app_constants.dart';

enum EmployeeViewState { loading, loaded, error, empty }

class EmployeeViewModel extends ChangeNotifier {
  final EmployeeRepository _repository;

  EmployeeViewModel(this._repository) {
    _listenToEmployees();
  }

  List<Employee> _employees = [];
  List<Employee> _filteredEmployees = [];
  EmployeeViewState _state = EmployeeViewState.loading;
  String _searchQuery = '';
  String? _errorMessage;

  List<Employee> get employees => _filteredEmployees;
  EmployeeViewState get state => _state;
  String? get errorMessage => _errorMessage;
  int get totalEmployees => _employees.length;
  int get activeEmployees => _employees.where((e) => e.isActive).length;

  void _listenToEmployees() {
    _state = EmployeeViewState.loading;
    notifyListeners();

    _repository.watchEmployees().listen(
      (employeesList) {
        _employees = employeesList;
        _applySearch();
        _state = _employees.isEmpty
            ? EmployeeViewState.empty
            : EmployeeViewState.loaded;
        notifyListeners();
      },
      onError: (error) {
        _errorMessage = error.toString();
        _state = EmployeeViewState.error;
        notifyListeners();
      },
    );
  }

  void search(String query) {
    _searchQuery = query;
    _applySearch();
    notifyListeners();
  }

  void _applySearch() {
    if (_searchQuery.isEmpty) {
      _filteredEmployees = List.from(_employees);
    } else {
      _filteredEmployees = _employees
          .where(
            (e) =>
                e.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                e.designation.toLowerCase().contains(
                  _searchQuery.toLowerCase(),
                ),
          )
          .toList();
    }
  }

  String getRandomAvatarColor() {
    final random =
        AppConstants.avatarPalette[DateTime.now().millisecondsSinceEpoch %
            AppConstants.avatarPalette.length];
    return random;
  }

  Future<void> addEmployee(Employee employee) async {
    await _repository.addEmployee(employee);
  }

  Future<void> deleteEmployee(String id) async {
    await _repository.deleteEmployee(id);
  }
}
