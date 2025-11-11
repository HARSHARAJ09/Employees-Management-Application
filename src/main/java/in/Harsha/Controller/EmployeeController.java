package in.Harsha.Controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import in.Harsha.Entity.Employee;
import in.Harsha.IService.IEmployeeService;

@Controller
@RequestMapping("/employee")
public class EmployeeController {
	@Autowired
	private IEmployeeService service;
	
	
	//1.show Register page
	//register + GET
	@GetMapping("/register")
	public String showForm() {
		return "EmployeeRegister";
	}
	
	//2.Read form data and save it
	//save + POST
	@PostMapping("/save")
	public String readFormData(@ModelAttribute Employee emp,Model model) {
		System.out.println(emp);
		Integer id=service.saveEmployee(emp);
		String message="Employee '"+id+"' saved successfully";
		model.addAttribute("message", message);
		return "EmployeeRegister";
		//return "redirect:all";
	}

	@GetMapping("/alll")
	public String getAlll(Model model) {
		
		List<Employee> list=service.getAllEmployees();
		System.out.println(list);
		model.addAttribute("list",list);
		return "EmpData";
	}
	
	@GetMapping("/edit/{id}")//{id} act as placeholder
	public String showEdit(@PathVariable Integer id
			//to take a value from the URL
			//@RequestParam Integer id
			,Model model) {
		System.out.println("Edit Method");
		Employee emp=service.getOneEmployee(id);
		model.addAttribute("emp", emp);
		
		return "Edit";
	}
	@PostMapping("/update")
	public String update(@ModelAttribute Employee emp,Model model) {
	
		System.out.println(emp);
		System.out.println("Inside Update Method");
		
		service.updateEmployee(emp);
		
		return "redirect:alll";//return redirect to alll method("reidrect:/";)
	}

	
	@GetMapping("/delete/{id}")
	public String delete(@PathVariable Integer id,Model model) {
		service.deleteEmployee(id);
		return "redirect:/employee/alll";
	}
	

}
