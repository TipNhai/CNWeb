package com.javaweb.repository.custom.impl;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.repository.custom.BuildingReposityoryCustom;
import com.javaweb.repository.custom.builder.BuildingSearchBuilder;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import java.util.List;

@Repository
public class BuildingReposityoryCustomImpl implements BuildingReposityoryCustom {

    @PersistenceContext
    private EntityManager entityManager;

    @Override
    public List<BuildingEntity> findBuilding(BuildingSearchRequest request) {
        String sql = new BuildingSearchBuilder()
                .withName(request.getName())
                .withDistrict(request.getDistrict())
                .withWard(request.getWard())
                .withStreet(request.getStreet())
                .withFloorArea(request.getFloorArea())
                .withNumberOfBasement(request.getNumberOfBasement())
                .withDirection(request.getDirection())
                .withLevel(request.getLevel())
                .withAreaBetween(request.getAreaFrom(), request.getAreaTo())
                .withRentPriceBetween(request.getRentPriceFrom(), request.getRentPriceTo())
                .withStaffIds(request.getStaffIds())
                .withTypeIn(request.getTypeCode())
                .build();

        Query query = entityManager.createNativeQuery(sql, BuildingEntity.class);
        @SuppressWarnings("unchecked")
        List<BuildingEntity> result = query.getResultList();
        return result;
    }
}
