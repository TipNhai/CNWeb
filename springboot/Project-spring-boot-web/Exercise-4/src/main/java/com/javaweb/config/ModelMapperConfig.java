package com.javaweb.config;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.model.dto.BuildingDTO;
import org.modelmapper.ModelMapper;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;

@Configuration
@ComponentScan(basePackages = "com.javaweb")
public class ModelMapperConfig {
    @Bean
    public ModelMapper modelMapper() {
        ModelMapper modelMapper = new ModelMapper();

//        modelMapper.addMappings(new org.modelmapper.PropertyMap<BuildingDTO, BuildingEntity>() {
//            @Override
//            protected void configure() {
//                skip(destination.getListRentAreaEntities());
//            }
//        });
//
//        modelMapper.addMappings(new org.modelmapper.PropertyMap<BuildingEntity, BuildingDTO>() {
//            @Override
//            protected void configure() {
//                skip(destination.getStrRentArea());
//            }
//        });
//
//        modelMapper.addMappings(
//                new org.modelmapper.PropertyMap<BuildingEntity, com.javaweb.model.response.BuildingSearchResponse>() {
//                    @Override
//                    protected void configure() {
//                        skip(destination.getRentArea());
//                    }
//                });

        return modelMapper;
    }
}
