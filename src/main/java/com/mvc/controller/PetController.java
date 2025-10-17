package com.mvc.controller;

import java.io.IOException;

import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class PetController {

	@RequestMapping(value="/pet")
	public ModelAndView pet(HttpServletResponse response) throws IOException{
		return new ModelAndView("pet");
	}
	@RequestMapping(value="/cow")
	public ModelAndView cow(HttpServletResponse response) throws IOException{
		return new ModelAndView("cow");
	}
	
	@RequestMapping(value="/dog")
	public ModelAndView dog(HttpServletResponse response) throws IOException{
		return new ModelAndView("dog");
	}
	
	
	@RequestMapping(value="/ cat")
	public ModelAndView cat(HttpServletResponse response) throws IOException{
		return new ModelAndView("cat");
	}
	
	@RequestMapping(value="/rab")
	public ModelAndView rab(HttpServletResponse response) throws IOException{
		return new ModelAndView("rab");
	}
	
	
	
	
}
