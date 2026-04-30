package com.placement.util;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.temporal.ChronoUnit;

/**
 * DeadlineUtil.java
 * ─────────────────
 * Converts a deadline date string into a human-friendly countdown label.
 *
 * Usage in Servlet:
 *   String label = DeadlineUtil.getCountdown("2025-06-15");
 *   String css   = DeadlineUtil.getCssClass("2025-06-15");
 */
public class DeadlineUtil {

    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd");

    /**
     * Returns a human-readable countdown label.
     * Examples: "Closes today!", "2 days left", "12 days left", "Closed"
     */
    public static String getCountdown(Object deadlineObj) {
        if (deadlineObj == null) return "";
        try {
            LocalDate deadline = LocalDate.parse(deadlineObj.toString().substring(0, 10), FMT);
            LocalDate today    = LocalDate.now();
            long daysLeft      = ChronoUnit.DAYS.between(today, deadline);

            if (daysLeft < 0)  return "Closed";
            if (daysLeft == 0) return "Closes today!";
            if (daysLeft == 1) return "1 day left";
            if (daysLeft <= 3) return daysLeft + " days left";
            if (daysLeft <= 7) return daysLeft + " days left";
            return daysLeft + " days left";

        } catch (Exception e) {
            return deadlineObj.toString();
        }
    }

    /**
     * Returns a CSS class name based on urgency.
     * Classes: deadline-closed | deadline-urgent | deadline-soon | deadline-ok
     */
    public static String getCssClass(Object deadlineObj) {
        if (deadlineObj == null) return "deadline-ok";
        try {
            LocalDate deadline = LocalDate.parse(deadlineObj.toString().substring(0, 10), FMT);
            LocalDate today    = LocalDate.now();
            long daysLeft      = ChronoUnit.DAYS.between(today, deadline);

            if (daysLeft < 0)  return "deadline-closed";
            if (daysLeft <= 1) return "deadline-urgent";
            if (daysLeft <= 4) return "deadline-soon";
            return "deadline-ok";

        } catch (Exception e) {
            return "deadline-ok";
        }
    }

    /**
     * Returns days remaining as a number (-ve if expired).
     */
    public static long getDaysLeft(Object deadlineObj) {
        if (deadlineObj == null) return 999;
        try {
            LocalDate deadline = LocalDate.parse(deadlineObj.toString().substring(0, 10), FMT);
            return ChronoUnit.DAYS.between(LocalDate.now(), deadline);
        } catch (Exception e) {
            return 999;
        }
    }
}
