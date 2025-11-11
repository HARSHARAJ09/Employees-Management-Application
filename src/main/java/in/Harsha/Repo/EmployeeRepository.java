package in.Harsha.Repo;

import org.springframework.data.jpa.repository.JpaRepository;

import in.Harsha.Entity.Employee;

public interface EmployeeRepository extends JpaRepository<Employee, Integer>{

}
