package in.Harsha.IService;

import java.util.List;

import in.Harsha.Entity.Employee;

public interface IEmployeeService {
	Integer saveEmployee(Employee emp);
	List<Employee> getAllEmployees();
	Employee getOneEmployee(Integer id);
	void updateEmployee(Employee emp);
	void deleteEmployee(Integer id);

}
