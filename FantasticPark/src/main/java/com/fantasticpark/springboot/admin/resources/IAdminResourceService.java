package com.fantasticpark.springboot.admin.resources;

import java.util.ArrayList;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface IAdminResourceService {
	public int getResourceTotalCount(AdminResourceDTO DTO);
	public ArrayList<AdminResourceDTO> adminResourceList(AdminResourceDTO DTO);
	public int insertLectureWithoutFile
			(@Param("_resource_code") String resource_code,
			@Param("_category") String category,
			@Param("_resource_description") String resource_description,
			@Param("_resource_name") String resource_name,
			@Param("_resource_enable") String resource_enable);
	
}