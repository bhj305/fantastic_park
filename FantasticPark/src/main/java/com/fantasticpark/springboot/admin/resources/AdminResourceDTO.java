package com.fantasticpark.springboot.admin.resources;

import lombok.Data;

@Data
public class AdminResourceDTO {
	private String resource_code;
	private String category;
	private String resource_description;
	private String resource_name;
	private String resource_enable;
	
	private int start;
	private int pageSize;
}
