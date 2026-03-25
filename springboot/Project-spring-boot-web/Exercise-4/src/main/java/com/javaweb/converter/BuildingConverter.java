package com.javaweb.converter;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.RentAreaEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.enums.districtCode;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.utils.DistrictCode;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Component
public class BuildingConverter {
    @Autowired
    private ModelMapper model;

    public BuildingDTO convertToDto(BuildingEntity entity){
        BuildingDTO dto = model.map(entity, BuildingDTO.class);
        
        dto.setImage(entity.getImage());

        if (entity.getType() != null && !entity.getType().isEmpty()) {
            List<String> typeCode = Arrays.asList(entity.getType().split(","));
            dto.setTypeCode(typeCode);
        }

        if(entity.getUserEntities() != null) {
            String managerName=entity.getUserEntities().stream()
                    .map(UserEntity::getFullName)
                    .collect(Collectors.joining(", "));
            dto.setManagerName(managerName);

            String phone=entity.getUserEntities().stream()
                    .map(UserEntity::getPhone)
                    .collect(Collectors.joining(", "));
            dto.setManagerPhone(phone);
        }

        if(entity.getListRentAreaEntities() != null) {
            String rentArea=entity.getListRentAreaEntities().stream()
                    .map(RentAreaEntity::getValue)
                    .map(Object::toString)
                    .collect(Collectors.joining(", "));
            dto.setStrRentArea(rentArea);
        }

        return dto;
    }



    public BuildingEntity convertToEntity(BuildingDTO dto){
        BuildingEntity entity = model.map(dto, BuildingEntity.class);
        
        entity.setImage(dto.getImage());

        if (dto.getTypeCode() != null && !dto.getTypeCode().isEmpty()) {
            entity.setType(String.join(",", dto.getTypeCode()));
        }

        // Handle string rentArea manual mapping
        String rentArea = dto.getStrRentArea();
        if (rentArea != null && !rentArea.trim().isEmpty()) {
            List<RentAreaEntity> rentAreaList = Arrays.stream(rentArea.split(","))
                    .map(String::trim)
                    .map(item -> {
                        RentAreaEntity areaEntity = new RentAreaEntity();
                        areaEntity.setValue(Long.valueOf(item));
                        areaEntity.setBuilding(entity);
                        return areaEntity;
                    })
                    .collect(Collectors.toList());
            entity.setListRentAreaEntities(rentAreaList);
        }
        
        return entity;
    }
    
    public BuildingSearchResponse convertToSearchResponse(BuildingEntity entity){
        BuildingSearchResponse response = model.map(entity, BuildingSearchResponse.class);
        
        response.setImage(entity.getImage());

        String districtName = entity.getDistrict();
        if (districtName != null && !districtName.isEmpty()) {
            try {
                districtName = districtCode.valueOf(entity.getDistrict()).getName();
            } catch (IllegalArgumentException e) {
                // Giữ nguyên giá trị gốc nếu không tìm thấy enum tương ứng
            }
        }
        response.setAddress(entity.getStreet() + "-" + entity.getWard() + "-" + districtName);

        if (entity.getUserEntities() != null) {
            String managerName=entity.getUserEntities().stream()
                    .map(UserEntity::getFullName)
                    .collect(Collectors.joining(", "));
            response.setManagerName(managerName);

            String phone=entity.getUserEntities().stream()
                    .map(UserEntity::getPhone)
                    .collect(Collectors.joining(", "));
            response.setManagerPhone(phone);
        }

        if (entity.getListRentAreaEntities() != null) {
            String rentArea = entity.getListRentAreaEntities().stream()
                    .map(RentAreaEntity::getValue)
                    .map(Object::toString)
                    .collect(Collectors.joining(", "));
            response.setRentArea(rentArea);
        }

        return response;
    }
}
