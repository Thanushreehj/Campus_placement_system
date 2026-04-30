package com.placement.util;

import java.util.*;

/**
 * Feature 1 & 2 — Eligibility Indicator + Placement Predictor
 *
 * Computes a 0–100 match score between a student and a job based on:
 *   • CGPA gap          (40 points)
 *   • Skill overlap     (40 points)
 *   • Deadline urgency  (not scored — used for UI label only)
 *
 * Also returns a human-readable gap message so the student knows
 * exactly what to improve to qualify.
 */
public class PlacementPredictorUtil {

    /**
     * Main result object returned per job.
     */
    public static class PredictionResult {
        public final int     matchScore;       // 0–100
        public final String  cgpaStatus;       // "meets" | "gap"
        public final double  cgpaGap;          // 0 if meets, else shortfall
        public final int     skillMatchCount;  // how many required skills student has
        public final int     totalSkills;      // total required skills for the job
        public final String  label;            // "Excellent" | "Good" | "Fair" | "Low"
        public final String  labelColor;       // CSS variable name

        public PredictionResult(int matchScore, String cgpaStatus, double cgpaGap,
                                int skillMatchCount, int totalSkills) {
            this.matchScore      = matchScore;
            this.cgpaStatus      = cgpaStatus;
            this.cgpaGap         = cgpaGap;
            this.skillMatchCount = skillMatchCount;
            this.totalSkills     = totalSkills;

            if (matchScore >= 80) {
                this.label      = "Excellent Match";
                this.labelColor = "var(--green)";
            } else if (matchScore >= 60) {
                this.label      = "Good Match";
                this.labelColor = "var(--teal)";
            } else if (matchScore >= 40) {
                this.label      = "Fair Match";
                this.labelColor = "#d97706";
            } else {
                this.label      = "Low Match";
                this.labelColor = "var(--red)";
            }
        }
    }

    /**
     * Compute a prediction result for one student–job pair.
     *
     * @param studentCgpa       student's current CGPA
     * @param studentSkillsCsv  comma-separated skills from student profile
     * @param jobCgpa           minimum CGPA required by the job
     * @param jobSkillsCsv      comma-separated required skills for the job
     */
    public static PredictionResult predict(double studentCgpa,
                                           String studentSkillsCsv,
                                           double jobCgpa,
                                           String jobSkillsCsv) {

        // ── CGPA component (40 pts) ───────────────────────────
        double cgpaGap   = 0;
        String cgpaStatus;
        int    cgpaScore;

        if (studentCgpa >= jobCgpa) {
            cgpaStatus = "meets";
            cgpaScore  = 40;
        } else {
            cgpaStatus = "gap";
            cgpaGap    = Math.round((jobCgpa - studentCgpa) * 100.0) / 100.0;
            // Partial credit: lose 8 pts per 0.5 CGPA gap, min 0
            cgpaScore  = Math.max(0, (int)(40 - (cgpaGap / 0.5) * 8));
        }

        // ── Skill component (40 pts) ──────────────────────────
        Set<String> studentSkills = parseSkills(studentSkillsCsv);
        List<String> jobSkills    = parseSkillsList(jobSkillsCsv);

        int matchCount = 0;
        for (String s : jobSkills) {
            if (studentSkills.contains(s)) matchCount++;
        }

        int skillScore = jobSkills.isEmpty() ? 40
                       : (int)((matchCount * 40.0) / jobSkills.size());

        // ── Profile completeness bonus (20 pts) ───────────────
        int bonusScore = 0;
        if (studentCgpa > 0)           bonusScore += 10;
        if (!studentSkills.isEmpty())  bonusScore += 10;

        int total = Math.min(100, cgpaScore + skillScore + bonusScore);

        return new PredictionResult(total, cgpaStatus, cgpaGap, matchCount, jobSkills.size());
    }

    // ── Helpers ───────────────────────────────────────────────

    private static Set<String> parseSkills(String csv) {
        Set<String> set = new HashSet<>();
        if (csv == null || csv.isBlank()) return set;
        for (String s : csv.split(",")) {
            String trimmed = s.trim().toLowerCase();
            if (!trimmed.isEmpty()) set.add(trimmed);
        }
        return set;
    }

    private static List<String> parseSkillsList(String csv) {
        List<String> list = new ArrayList<>();
        if (csv == null || csv.isBlank()) return list;
        for (String s : csv.split(",")) {
            String trimmed = s.trim().toLowerCase();
            if (!trimmed.isEmpty()) list.add(trimmed);
        }
        return list;
    }
}
