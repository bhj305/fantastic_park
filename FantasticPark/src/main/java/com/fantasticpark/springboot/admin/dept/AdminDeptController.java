package com.fantasticpark.springboot.admin.dept;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;


@RestController
//@CrossOrigin(origins = "http://localhost:5173")
public class AdminDeptController {
	@Autowired
	AdminDeptService dao;
	
	@GetMapping("/admin/department")
	public List<AdminDeptDTO> departmentView(AdminDeptDTO DTO){
		List<AdminDeptDTO> departmentView = dao.adminDeptListPage(DTO);
		return departmentView;
	}
}
