package com.fantasticpark.springboot.resources;

import java.time.LocalDateTime;

import lombok.Data;

@Data
public class UserResourceDTO {
	private String resource_code; // FK: resources table
	private String resource_name;
	private String resource_enable;
	private String category;
	private String resource_description;
	
	private int resource_idx;
	private LocalDateTime date;
	private LocalDateTime start_time;
	private LocalDateTime end_time;
	private String reservation_usage;
	private String employee_id; // FK: employees table
	
	private String searchField;
	private String searchKeyword;
	
	private int start;
	private int pageSize;
	
}
