package com.javaweb.service.impl;

import com.javaweb.converter.BuildingConverter;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.model.response.StaffResponseDTO;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.UserRepository;
import com.javaweb.service.IBuildingService;
import com.javaweb.utils.UploadFileUtils;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.Entity;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class BuildingService implements IBuildingService {

    @Autowired
    private BuildingRepository buildingRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private BuildingConverter buildingConverter;

    @Autowired
    private UploadFileUtils uploadFileUtils;

    @Override
    public ResponseDTO listStaffs(Long buildingId) {
        List<UserEntity> staffs = userRepository.findByStatusAndRoles_Code(1, "STAFF");
        BuildingEntity building = buildingRepository.findById(buildingId).get();
        List<UserEntity> assignmentStaffs = building.getUserEntities();
        List<StaffResponseDTO> staffsList = new ArrayList<>();
        ResponseDTO responseDTO = new ResponseDTO();
        for (UserEntity staff : staffs) {
            StaffResponseDTO staffResponseDTO = new StaffResponseDTO();
            staffResponseDTO.setStaffId(staff.getId());
            staffResponseDTO.setFullName(staff.getFullName());

            if (assignmentStaffs.contains(staff)) {
                staffResponseDTO.setChecked("checked");
            } else {
                staffResponseDTO.setChecked("");
            }
            staffsList.add(staffResponseDTO);
        }
        responseDTO.setData(staffsList);
        return responseDTO;
    }

    public List<BuildingSearchResponse> findAllBuilding(BuildingSearchRequest model) {
        List<BuildingEntity> entities;
        if (model == null) {
            entities = buildingRepository.findAll();
        } else {
            entities = buildingRepository.findBuilding(model);
        }
        return entities.stream()
                .map(buildingConverter::convertToSearchResponse)
                .collect(Collectors.toList());
    }

    @Override
    @Transactional
    public void updateAssignmentBuilding(AssignmentBuildingDTO assignmentBuildingDTO) {
        BuildingEntity building = buildingRepository.findById(assignmentBuildingDTO.getBuildingId())
                .orElseThrow(() -> new RuntimeException("Building not foundExcept"));
        List<Long> newStaffIds = assignmentBuildingDTO.getStaffs();
        List<UserEntity> oldStaffs = building.getUserEntities();
        List<Long> oldStaffIds = oldStaffs.stream()
                .map(UserEntity::getId)
                .collect(Collectors.toList());
        List<Long> idsToAdd = new ArrayList<>(newStaffIds);
        idsToAdd.removeAll(oldStaffIds);
        List<Long> idsToRemove = new ArrayList<>(oldStaffIds);
        idsToRemove.removeAll(newStaffIds);
        // Phải dùng UserEntity vì quan hệ MTOM ở UserEntity
        if (!idsToRemove.isEmpty()) {
            List<UserEntity> removeStaffs = userRepository.findAllById(idsToRemove);
            for (UserEntity removeStaff : removeStaffs) {
                removeStaff.getBuildings().remove(building);
            }
        }
        if (!idsToAdd.isEmpty()) {
            List<UserEntity> newStaffs = userRepository.findAllById(idsToAdd);
            for (UserEntity newStaff : newStaffs) {
                newStaff.getBuildings().add(building);
            }
        }
    }

    @Override
    @Transactional
    public void createOrUpdateBuilding(BuildingDTO buildingDTO) {
        BuildingEntity buildingEntity = buildingConverter.convertToEntity(buildingDTO);

        if (StringUtils.isNotBlank(buildingDTO.getImageBase64())) {
            try {
                String base64Data = buildingDTO.getImageBase64();
                if (base64Data.contains(",")) {
                    base64Data = base64Data.substring(base64Data.indexOf(",") + 1);
                }
                byte[] imageBytes = java.util.Base64.getDecoder().decode(base64Data);
                String rawFileName = buildingDTO.getImageName();
                String sanitizedFileName = java.text.Normalizer.normalize(rawFileName, java.text.Normalizer.Form.NFD)
                        .replaceAll("\\p{InCombiningDiacriticalMarks}+", "")
                        .replaceAll("[^a-zA-Z0-9.-]", "_");
                String fileName = "building_" + System.currentTimeMillis() + "_" + sanitizedFileName;
                String uploadPath = "/" + fileName; // Path relative to the base directory
                uploadFileUtils.writeOrUpdate(uploadPath, imageBytes);
                buildingEntity.setImage("/repository" + uploadPath);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        buildingRepository.save(buildingEntity);
    }

    @Override
    public void deleteBuilding(List<Long> ids) {
        for (Long id : ids) {
            buildingRepository.deleteById(id);
        }
    }

    @Override
    public BuildingDTO findById(Long id) {
        BuildingEntity buildingEntity = buildingRepository.findById(id).get();
        BuildingDTO buildingDTO = buildingConverter.convertToDto(buildingEntity);
        return buildingDTO;
    }
}
