package com.javaweb.repository.custom.builder;

import java.util.List;
import java.util.stream.Collectors;

public class BuildingSearchBuilder {
    private StringBuilder join = new StringBuilder();
    private StringBuilder where = new StringBuilder(" WHERE 1=1 ");
    private boolean joinedRentArea = false;
    private boolean joinedAssignment = false;

    // === CÁC ĐIỀU KIỆN TRÊN BẢNG building ===

    public BuildingSearchBuilder withName(String name) {
        if (name != null && !name.trim().isEmpty()) {
            where.append(" AND b.name LIKE '%" + name.trim() + "%' ");
        }
        return this;
    }

    public BuildingSearchBuilder withDistrict(String district) {
        if (district != null && !district.trim().isEmpty()) {
            where.append(" AND b.district = '" + district.trim() + "' ");
        }
        return this;
    }

    public BuildingSearchBuilder withWard(String ward) {
        if (ward != null && !ward.trim().isEmpty()) {
            where.append(" AND b.ward LIKE '%" + ward.trim() + "%' ");
        }
        return this;
    }

    public BuildingSearchBuilder withStreet(String street) {
        if (street != null && !street.trim().isEmpty()) {
            where.append(" AND b.street LIKE '%" + street.trim() + "%' ");
        }
        return this;
    }

    public BuildingSearchBuilder withFloorArea(Long floorArea) {
        if (floorArea != null) {
            where.append(" AND b.floorarea = " + floorArea + " ");
        }
        return this;
    }

    public BuildingSearchBuilder withNumberOfBasement(Long numberOfBasement) {
        if (numberOfBasement != null) {
            where.append(" AND b.numberofbasement = " + numberOfBasement + " ");
        }
        return this;
    }

    public BuildingSearchBuilder withDirection(String direction) {
        if (direction != null && !direction.trim().isEmpty()) {
            where.append(" AND b.direction LIKE '%" + direction.trim() + "%' ");
        }
        return this;
    }

    public BuildingSearchBuilder withLevel(Long level) {
        if (level != null) {
            where.append(" AND b.level = " + level + " ");
        }
        return this;
    }

    public BuildingSearchBuilder withRentPriceBetween(Long rentPriceFrom, Long rentPriceTo) {
        if (rentPriceFrom != null) {
            where.append(" AND b.rentprice >= " + rentPriceFrom + " ");
        }
        if (rentPriceTo != null) {
            where.append(" AND b.rentprice <= " + rentPriceTo + " ");
        }
        return this;
    }

    // === CÁC ĐIỀU KIỆN CẦN JOIN ===

    public BuildingSearchBuilder withAreaBetween(Long areaFrom, Long areaTo) {
        if (areaFrom != null || areaTo != null) {
            if (!joinedRentArea) {
                join.append(" INNER JOIN rentarea ra ON ra.buildingid = b.id ");
                joinedRentArea = true;
            }
            if (areaFrom != null) {
                where.append(" AND ra.value >= " + areaFrom + " ");
            }
            if (areaTo != null) {
                where.append(" AND ra.value <= " + areaTo + " ");
            }
        }
        return this;
    }

    public BuildingSearchBuilder withStaffIds(List<Long> staffIds) {
        if (staffIds != null && !staffIds.isEmpty()) {
            if (!joinedAssignment) {
                join.append(" INNER JOIN assignmentbuilding ab ON ab.buildingid = b.id ");
                joinedAssignment = true;
            }
            String ids = staffIds.stream().map(Object::toString).collect(Collectors.joining(","));
            where.append(" AND ab.staffid IN (" + ids + ") ");
        }
        return this;
    }

    public BuildingSearchBuilder withTypeIn(List<String> typeCodes) {
        if (typeCodes != null && !typeCodes.isEmpty()) {
            StringBuilder typeSql = new StringBuilder(" AND ( ");
            for (int i = 0; i < typeCodes.size(); i++) {
                if (i > 0) {
                    typeSql.append(" OR ");
                }
                typeSql.append("b.type LIKE '%" + typeCodes.get(i).trim() + "%'");
            }
            typeSql.append(" ) ");
            where.append(typeSql);
        }
        return this;
    }

    // === BUILD CÂU SQL HOÀN CHỈNH ===

    public String build() {
        return "SELECT DISTINCT b.* FROM building b"
                + join.toString()
                + where.toString();
    }
}
