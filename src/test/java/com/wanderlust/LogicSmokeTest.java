package com.wanderlust;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;

/** Dependency-free smoke tests; run with: java -cp target/test-classes:target/classes com.wanderlust.LogicSmokeTest */
public final class LogicSmokeTest {
    public static void main(String[] args) {
        double usdToInr = TourismApp.convertCurrency(10, 83.27, 1.0);
        check(Math.abs(usdToInr - 832.7) < 0.0001, "USD to INR conversion");
        double inrToUsd = TourismApp.convertCurrency(832.7, 1.0, 83.27);
        check(Math.abs(inrToUsd - 10.0) < 0.0001, "INR to USD conversion");
        ZonedDateTime london = TourismApp.convertFromIndia(LocalDateTime.of(2026, 1, 1, 12, 0, 0), ZoneId.of("Europe/London"));
        check(london.getHour() == 6 && london.getMinute() == 30, "India to London timezone conversion");
        boolean rejected = false;
        try { TourismApp.convertCurrency(-1, 1, 1); } catch (IllegalArgumentException expected) { rejected = true; }
        check(rejected, "negative amount rejected");
        System.out.println("PASS: 4 logic smoke tests");
    }
    private static void check(boolean condition, String name) { if (!condition) throw new AssertionError("FAIL: " + name); System.out.println("PASS: " + name); }
}
