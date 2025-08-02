package com.fantasticpark.springboot.admin.dept;


import java.util.ArrayList;

import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface AdminDeptService {
	
	public ArrayList<AdminDeptDTO> adminDeptListPage(AdminDeptDTO DTO) ;
	
}

