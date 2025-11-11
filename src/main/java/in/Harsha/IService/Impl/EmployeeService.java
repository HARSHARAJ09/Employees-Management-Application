package in.Harsha.IService.Impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import in.Harsha.Entity.Employee;
import in.Harsha.IService.IEmployeeService;
import in.Harsha.Repo.EmployeeRepository;
@Service
public class EmployeeService implements IEmployeeService{
	@Autowired
	private EmployeeRepository erepo;

	@Override
	public Integer saveEmployee(Employee emp) {
		
		return erepo.save(emp).getEmpId();
	}
	

	@Override
	public List<Employee> getAllEmployees() {
		// TODO Auto-generated method stub
		return erepo.findAll();
	}

	@Override
	public Employee getOneEmployee(Integer id) {
		return erepo.findById(id).get();
//		return erepo.findById(id).orElseThrow(()->new IllegalArgumentException("Invalid Employee Id"));
	}

	@Override
	public void updateEmployee(Employee emp) {
		erepo.save(emp);
	}

	@Override
	public void deleteEmployee(Integer id) {
		erepo.deleteById(id);
	}

}
