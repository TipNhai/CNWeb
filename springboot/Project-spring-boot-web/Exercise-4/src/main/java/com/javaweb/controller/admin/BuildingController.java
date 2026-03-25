package com.javaweb.controller.admin;

import com.javaweb.constant.SystemConstant;
import com.javaweb.enums.districtCode;
import com.javaweb.service.IUserService;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.service.impl.BuildingService;
import com.javaweb.utils.BuildingType;
import com.javaweb.utils.DisplayTagUtils;
import com.javaweb.utils.MessageUtils;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import com.javaweb.model.response.BuildingSearchResponse;

@Controller(value = "buildingControllerOfAdmin")
public class BuildingController {
    @Autowired
    private IUserService userService;

    @Autowired
    private MessageUtils messageUtil;

    @Autowired
    private BuildingService buildingService;

    // GET: Mở trang danh sách tòa nhà
    @RequestMapping(value = "/admin/building-list", method = RequestMethod.GET)
    public ModelAndView buildingList(@ModelAttribute(SystemConstant.MODEL) BuildingSearchRequest model,
            HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/building/list");
        DisplayTagUtils.of(request, model);

        // Gán cứng dữ liệu để test
        // List<BuildingSearchResponse> listResult = new ArrayList<>();
        //
        // BuildingSearchResponse building1 = new BuildingSearchResponse();
        // building1.setId(1L);
        // building1.setName("Tòa nhà Bitexco");
        // building1.setAddress("2 Hải Triều, Quận 1, TP.HCM");
        // building1.setNumberOfBasement(5L);
        // building1.setFloorArea(68000L);
        // building1.setManagerName("Nguyễn Văn A");
        // building1.setManagerPhone("0901234567");
        // building1.setRentPrice(500L);
        // building1.setServiceFee("100,000 VNĐ/m²");
        //
        // BuildingSearchResponse building2 = new BuildingSearchResponse();
        // building2.setId(2L);
        // building2.setName("Tòa nhà Landmark 81");
        // building2.setAddress("720A Điện Biên Phủ, Bình Thạnh, TP.HCM");
        // building2.setNumberOfBasement(6L);
        // building2.setFloorArea(140000L);
        // building2.setManagerName("Trần Thị B");
        // building2.setManagerPhone("0987654321");
        // building2.setRentPrice(800L);
        // building2.setServiceFee("150,000 VNĐ/m²");
        //
        // listResult.add(building1);
        // listResult.add(building2);
        List<BuildingSearchResponse> listResult = buildingService.findAllBuilding(model);
        model.setListResult(listResult);
        model.setTotalItems(listResult.size());

        mav.addObject(SystemConstant.MODEL, model);
        mav.addObject("districtmaps", districtCode.type());
        mav.addObject("staffLists", userService.getStaffs());
        mav.addObject("buildingTypeMaps", BuildingType.type());

        initMessageResponse(mav, request);
        return mav;

    }

    private void initMessageResponse(ModelAndView mav, HttpServletRequest request) {
        String message = request.getParameter("message");
        if (message != null && StringUtils.isNotEmpty(message)) {
            Map<String, String> messageMap = messageUtil.getMessage(message);
            mav.addObject(SystemConstant.ALERT, messageMap.get(SystemConstant.ALERT));
            mav.addObject(SystemConstant.MESSAGE_RESPONSE, messageMap.get(SystemConstant.MESSAGE_RESPONSE));
        }
    }

    // GET: Mở form thêm mới tòa nhà
    @RequestMapping(value = "/admin/building-edit", method = RequestMethod.GET)
    public ModelAndView buildingEditGet(HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/building/edit");
        mav.addObject(SystemConstant.MODEL, new BuildingDTO());
        mav.addObject("districtmaps", districtCode.type());
        mav.addObject("buildingTypeMaps", BuildingType.type());
        initMessageResponse(mav, request);
        return mav;
    }

    // GET: Sửa tòa nhà
    @RequestMapping(value = "/admin/building-edit-{id}", method = RequestMethod.GET)
    public ModelAndView buildingEditGet(@PathVariable("id") Long id, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/building/edit");
        BuildingDTO buildingDTO = buildingService.findById(id);
        mav.addObject(SystemConstant.MODEL, buildingDTO);
        mav.addObject("districtmaps", districtCode.type());
        mav.addObject("buildingTypeMaps", BuildingType.type());
        initMessageResponse(mav, request);
        return mav;
    }

    // POST: Lưu dữ liệu tòa nhà
    @RequestMapping(value = "/admin/building-edit", method = RequestMethod.POST)
    public ModelAndView buildingEditPost(@ModelAttribute(SystemConstant.MODEL) BuildingDTO buildingDTO,
            HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/building/edit");
        mav.addObject(SystemConstant.MODEL, buildingDTO);
        mav.addObject("districtmaps", districtCode.type());
        mav.addObject("buildingTypeMaps", BuildingType.type());
        initMessageResponse(mav, request);
        return mav;
    }

}
