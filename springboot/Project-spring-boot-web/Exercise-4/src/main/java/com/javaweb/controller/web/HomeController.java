package com.javaweb.controller.web;

import com.javaweb.enums.districtCode;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.utils.BuildingType;
import com.javaweb.utils.DistrictCode;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.authentication.logout.SecurityContextLogoutHandler;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@Controller(value = "homeControllerOfWeb")
public class HomeController {

    @Autowired
    private com.javaweb.service.IBuildingService buildingService;

    @RequestMapping(value = "/trang-chu", method = RequestMethod.GET)
    public ModelAndView homePage(BuildingSearchRequest buildingSearchRequest, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("web/home");
        mav.addObject("modelSearch", buildingSearchRequest);
        mav.addObject("districts", districtCode.type());
        mav.addObject("buildingTypes", BuildingType.type());
        mav.addObject("buildings", buildingService.findAllBuilding(null));
        return mav;
    }


    @GetMapping(value="/san-pham")
    public ModelAndView buidingList(BuildingSearchRequest buildingSearchRequest){
        ModelAndView mav = new ModelAndView("/web/list");
        mav.addObject("model", buildingSearchRequest);
        mav.addObject("districts", districtCode.type());
        mav.addObject("buildingTypes", BuildingType.type());
        mav.addObject("products", buildingService.findAllBuilding(buildingSearchRequest));
        return mav;
    }

    @GetMapping(value="/tin-tuc")
    public ModelAndView news(){
        ModelAndView mav = new ModelAndView("/web/news");
        return mav;
    }

    @GetMapping(value="/lien-he")
    public ModelAndView contact(){
        ModelAndView mav = new ModelAndView("/web/contact");
        return mav;
    }

    @GetMapping(value="/gioi-thieu")
    public ModelAndView about(){
        ModelAndView mav = new ModelAndView("/web/about");
        return mav;
    }

    @GetMapping(value="/du-an")
    public ModelAndView projects(){
        ModelAndView mav = new ModelAndView("/web/projects");
        mav.addObject("buildings", buildingService.findAllBuilding(null));
        return mav;
    }

    @GetMapping(value="/van-phong")
    public ModelAndView offices(){
        ModelAndView mav = new ModelAndView("/web/offices");
        mav.addObject("buildings", buildingService.findAllBuilding(null));
        return mav;
    }

    @GetMapping(value="/thiet-ke")
    public ModelAndView design(){
        ModelAndView mav = new ModelAndView("/web/design");
        mav.addObject("buildings", buildingService.findAllBuilding(null));
        return mav;
    }

    @GetMapping(value="/toa-nha/{id}")
    public ModelAndView buildingDetail(@PathVariable Long id){
        ModelAndView mav = new ModelAndView("web/building_detail");
        mav.addObject("building", buildingService.findById(id));
        return mav;
    }

	@RequestMapping(value = "/login", method = RequestMethod.GET)

	public ModelAndView login() {
		ModelAndView mav = new ModelAndView("login");
		return mav;
	}

	@RequestMapping(value = "/access-denied", method = RequestMethod.GET)
	public ModelAndView accessDenied() {
		return new ModelAndView("redirect:/login?accessDenied");
	}

	@RequestMapping(value = "/logout", method = RequestMethod.GET)
	public ModelAndView logout(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
		Authentication auth = SecurityContextHolder.getContext().getAuthentication();
		if (auth != null) {
			new SecurityContextLogoutHandler().logout(request, response, auth);
		}
		return new ModelAndView("redirect:/trang-chu");
	}
}
