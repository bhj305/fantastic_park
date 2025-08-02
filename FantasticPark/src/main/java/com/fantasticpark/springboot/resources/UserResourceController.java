package com.fantasticpark.springboot.resources;

import java.util.ArrayList;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.fantasticpark.springboot.utils.PagingUtil;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class UserResourceController {
	@Autowired
	IUserResourceService dao;
	
	@GetMapping("userResourceMain")
	public String userResourceMain(UserResourceDTO DTO, Model model, HttpServletRequest req) {
//		페이징처리
		int totalCount = dao.getResourceTotalCount(DTO);
		int pageSize = 5; 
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
				req.getContextPath()+"/userResourceMain?");
		model.addAttribute("pagingImg", pagingImg);
		
//		자원 테이블에서 예약 가능한 자원 가져오기
		ArrayList<UserResourceDTO> resourceLists = dao.resourceLists(DTO);
		ArrayList<UserResourceDTO> resourceReservationLists = dao.resourceReservationLists(DTO);

		model.addAttribute("resourceLists", resourceLists);
		model.addAttribute("resourceReservationLists", resourceReservationLists);
		
		return "user/resources/userResourceMain";
	}
	
//	@GetMapping("userResourceReservation")
//	public String userResourceReservation(Model model) {
//		String[] timeSlot = {"09:00~10:00", "10:00~11:00", "11:00~12:00", "12:00~13:00", "13:00~14:00",
//				"14:00~15:00", "15:00~16:00", "16:00~17:00", "17:00~18:00", "18:00~19:00", "19:00~20:00",
//				"20:00~21:00", "21:00~22:00", "23:00~00:00"};
//		model.addAttribute("timeSlot", timeSlot);
//		
//		return "user/resources/userResourceReservation";
//	}
}
