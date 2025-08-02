package com.fantasticpark.springboot;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class MainController
{
	

	@GetMapping("/")
	public String home()
	{
		return "home";
	}
	
	@GetMapping("/myLogin.do")
	public String myLogin() {
		return  "auth/login";
	}
	
	@GetMapping("/denied.do")
	public String denied() {
		return  "auth/denied";
	}
}
