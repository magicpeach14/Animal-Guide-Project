package com.mvc.controller;

import java.io.IOException;

import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class WildController {

	@RequestMapping(value="/wild")
	public ModelAndView wild(HttpServletResponse response) throws IOException{
		return new ModelAndView("wild");
	}
	
	
	@RequestMapping(value="/tiger")
	public ModelAndView tiger(HttpServletResponse response) throws IOException{
		return new ModelAndView("tiger");
	}
	
	
	@RequestMapping(value="/lion")
	public ModelAndView lion(HttpServletResponse response) throws IOException{
		return new ModelAndView("lion");
	}
	
	@RequestMapping(value="/wolf")
	public ModelAndView wolf(HttpServletResponse response) throws IOException{
		return new ModelAndView("wolf");
	}
	
	
	@RequestMapping(value="/cheetah")
	public ModelAndView cheetah(HttpServletResponse response) throws IOException{
		return new ModelAndView("cheetah");
	}
}
