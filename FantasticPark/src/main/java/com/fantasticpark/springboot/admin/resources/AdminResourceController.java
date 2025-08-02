package com.fantasticpark.springboot.admin.resources;

import java.util.ArrayList;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.fantasticpark.springboot.utils.PagingUtil;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class AdminResourceController {
	
	@Autowired
	IAdminResourceService dao;
	
	@GetMapping("/admin/resourceMain")
	public String adminResourceMain(Model model, HttpServletRequest req, AdminResourceDTO DTO) {
//		페이징처리
		int totalCount = dao.getResourceTotalCount(DTO);
		int pageSize = 7; 
		int blockPage = 3; 
		int pageNum = (req.getParameter("pageNum")==null 
			|| req.getParameter("pageNum").equals("")) 
			? 1 : Integer.parseInt(req.getParameter("pageNum"));
		
		PagingUtil.paging(req, model, totalCount, pageSize, blockPage, pageNum);
		
		int start = (pageNum-1) * pageSize;
		
		DTO.setStart(start);
		DTO.setPageSize(pageSize);
		
		
		String pagingImg =
			PagingUtil.pagingImg(totalCount, pageSize, 
				blockPage, pageNum,
				req.getContextPath()+"/admin/resourceMain?");
		model.addAttribute("pagingImg", pagingImg);
		
//		DB에서 resources 데이터 가져오기
		ArrayList<AdminResourceDTO> resources = dao.adminResourceList(DTO);
		model.addAttribute("resources", resources);
		
		return "admin/resources/resourceMain";
	}
	
	@GetMapping("/admin/adminResourceWrite")
	public String adminResourceWrite() {
		return "admin/resources/resourceWrite";
	}
	
	@PostMapping("/admin/lectureUploadProc")
	public String lectureUploadProc(HttpServletRequest req, Model model) {
		String resource_code;
		String category = req.getParameter("category");
		String resource_description =  req.getParameter("resource_description");
		String resource_name =  req.getParameter("resource_name");
		String resource_enable =  req.getParameter("resource_enable");
		
		if (category.equals("회의실")) {
			resource_code = "CONF-";
		} else if (category.equals("차량")) {
			resource_code = "VEH-";
		} else resource_code = "IT-";

		dao.insertLectureWithoutFile(resource_code, category, resource_description, resource_name, resource_enable);
		
		return "redirect:resourceMain";
	}
	
}
