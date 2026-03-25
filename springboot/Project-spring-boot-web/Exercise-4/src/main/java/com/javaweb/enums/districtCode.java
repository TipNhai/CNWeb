package com.javaweb.enums;

import java.util.HashMap;
import java.util.Map;
import java.util.TreeMap;

public enum districtCode {
    QUAN_1("Quận 1"),
    QUAN_2("Quận 2"),
    QUAN_3("Quận 3"),
    QUAN_4("Quận 4"),
    QUAN_5("Quận 5"),
    QUAN_6("Quận 6"),
    QUAN_7("Quận 7"),
    QUAN_8("Quận 8"),
    QUAN_9("Quận 9"),
    QUAN_10("Quận 10"),
    QUAN_12("Quận 12"),
    QUAN_BINH_THANH("Quận Bình Thạnh");

    private final String name;

    districtCode(String name) {
        this.name = name;
    }

    public String getName() {
        return name;
    }

    public static Map<String, String> type() {
        Map<String, String> districtMap = new TreeMap<>();
        for (districtCode it : districtCode.values()) {
            districtMap.put(it.name(), it.getName());
        }
        return districtMap;
    }
}
