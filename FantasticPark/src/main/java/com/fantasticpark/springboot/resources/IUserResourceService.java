package com.fantasticpark.springboot.resources;

import java.util.ArrayList;

import org.apache.ibatis.annotations.Mapper;

import com.fantasticpark.springboot.admin.resources.AdminResourceDTO;

@Mapper
public interface IUserResourceService {
	public int getResourceTotalCount(UserResourceDTO DTO);
	
	public ArrayList<UserResourceDTO> resourceLists(UserResourceDTO DTO);
	public ArrayList<UserResourceDTO> resourceReservationLists(UserResourceDTO DTO);
	
}
