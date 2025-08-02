package com.fantasticpark.springboot.admin.dept;

import lombok.Data;

@Data
public class AdminDeptDTO {
//	Department 테이블
	private String department_id;
	private String department_name;
	private String department_description;
	private String department_sequence;
}
