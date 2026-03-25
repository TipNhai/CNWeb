package com.javaweb.service;

import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;

import java.util.List;

public interface IBuildingService {
    ResponseDTO listStaffs(Long buildingId);

    void updateAssignmentBuilding(AssignmentBuildingDTO assignmentBuildingDTO);

    void createOrUpdateBuilding(BuildingDTO buildingDTO);
    void deleteBuilding(List<Long> ids);
    BuildingDTO findById(Long id);
    List<BuildingSearchResponse> findAllBuilding(BuildingSearchRequest model);
}
