package com.javaweb.api.admin;

import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.service.IBuildingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.javaweb.model.dto.BuildingDTO;

import java.util.List;

@RestController
@RequestMapping(value = "/api/building")
public class BuildingAPI {

    @Autowired
    private IBuildingService buildingService;

    @PostMapping
    public BuildingDTO createOrUpdateBuilding(@RequestBody BuildingDTO buildingDTO) {
        buildingService.createOrUpdateBuilding(buildingDTO);
        return buildingDTO;
    }

    @DeleteMapping("/{ids}")
    public void deleteBuilding(@PathVariable List<Long> ids) {
        buildingService.deleteBuilding(ids);
        System.out.println("delete building");
    }

    @GetMapping("/{id}/staffs")
    public ResponseDTO loadStaffs(@PathVariable Long id) {
        ResponseDTO responseDTO = buildingService.listStaffs(id);
        return responseDTO;
    }

    @PostMapping("/assignmentbuilding")
    public void assignmentBuilding(@RequestBody AssignmentBuildingDTO assignmentBuildingDTO) {
        // Gọi xuống tầng Service để thực hiện logic cập nhật
        buildingService.updateAssignmentBuilding(assignmentBuildingDTO);

        System.out.println("Đã cập nhật giao tòa nhà thành công!");
    }

}
