package com.placement.util;

import java.util.*;

/**
 * PlacementPredictor.java
 * ───────────────────────
 * Calculates a "match score" (0–100%) for a student against a job posting.
 *
 * Weights:
 *   CGPA Match    → 40 pts
 *   Skills Match  → 35 pts
 *   Branch Match  → 15 pts
 *   Bonus (both)  → 10 pts
 *
 * Usage (in Servlet):
 *   int score = PlacementPredictor.getMatchScore(studentProfile, jobMap);
 */
public class PlacementPredictor {

    /**
     * Returns an integer match score between 0 and 100.
     *
     * @param profile  Map from student_profiles (cgpa, branch, skills)
     * @param job      Map from job_postings (eligibility_cgpa, description, title)
     */
    public static int getMatchScore(Map<String, Object> profile, Map<String, Object> job) {
        int score = 0;

        // ── 1. CGPA Score (40 pts) ───────────────────────────────
        double studentCgpa    = toDouble(profile.get("cgpa"));
        double requiredCgpa   = toDouble(job.get("eligibilityCgpa"));

        if (requiredCgpa <= 0) {
            // No CGPA requirement — full marks
            score += 40;
        } else if (studentCgpa >= requiredCgpa) {
            // Met requirement — scale extra CGPA as bonus (max 40)
            double extra = studentCgpa - requiredCgpa;
            int cgpaScore = (int) Math.min(40, 30 + (extra * 5));
            score += cgpaScore;
        } else {
            // Below requirement — partial credit based on how close they are
            double ratio = studentCgpa / requiredCgpa;
            score += (int) (ratio * 25); // max 25 pts if below threshold
        }

        // ── 2. Skills Match (35 pts) ─────────────────────────────
        String studentSkillsRaw = toString(profile.get("skills"));
        String jobText = (toString(job.get("description")) + " " + toString(job.get("title"))).toLowerCase();

        if (!studentSkillsRaw.isEmpty()) {
            String[] skills = studentSkillsRaw.toLowerCase().split("[,;\\s]+");
            int matchedSkills = 0;
            for (String skill : skills) {
                skill = skill.trim();
                if (!skill.isEmpty() && jobText.contains(skill)) {
                    matchedSkills++;
                }
            }
            int totalSkills = skills.length;
            if (totalSkills > 0) {
                // Scale matched skills to 35 pts
                double skillRatio = Math.min(1.0, matchedSkills / (double) Math.min(totalSkills, 5));
                score += (int) (skillRatio * 35);
            }
        }

        // ── 3. Branch Match (15 pts) ─────────────────────────────
        String branch  = toString(profile.get("branch")).toLowerCase();
        String jobDesc = jobText; // already lowercased above

        // Common branch keywords
        Map<String, String[]> branchKeywords = new LinkedHashMap<>();
        branchKeywords.put("computer science", new String[]{"software", "developer", "engineer", "java", "python", "web", "data", "full stack", "backend", "frontend", "cloud"});
        branchKeywords.put("electronics",      new String[]{"embedded", "vlsi", "hardware", "circuit", "iot", "firmware", "signal"});
        branchKeywords.put("mechanical",       new String[]{"design", "manufacturing", "cad", "automotive", "production"});
        branchKeywords.put("civil",            new String[]{"construction", "structural", "infrastructure", "site"});
        branchKeywords.put("electrical",       new String[]{"power", "electrical", "energy", "control systems"});

        boolean branchMatched = false;
        for (Map.Entry<String, String[]> entry : branchKeywords.entrySet()) {
            if (branch.contains(entry.getKey()) || branch.contains(entry.getKey().substring(0, 3))) {
                for (String keyword : entry.getValue()) {
                    if (jobDesc.contains(keyword)) {
                        score += 15;
                        branchMatched = true;
                        break;
                    }
                }
                if (branchMatched) break;
            }
        }

        // ── 4. Bonus (10 pts) — if both CGPA met AND skills matched ──
        if (studentCgpa >= requiredCgpa && !studentSkillsRaw.isEmpty()) {
            String[] skills = studentSkillsRaw.toLowerCase().split("[,;\\s]+");
            boolean anySkillMatched = false;
            for (String skill : skills) {
                if (!skill.trim().isEmpty() && jobText.contains(skill.trim())) {
                    anySkillMatched = true;
                    break;
                }
            }
            if (anySkillMatched) score += 10;
        }

        return Math.min(score, 100);
    }

    /**
     * Returns a label and CSS color class based on score.
     * Used in JSP to display colored badge.
     */
    public static String getScoreLabel(int score) {
        if (score >= 80) return "Excellent Match";
        if (score >= 60) return "Good Match";
        if (score >= 40) return "Fair Match";
        return "Low Match";
    }

    public static String getScoreColor(int score) {
        if (score >= 80) return "#10b981"; // green
        if (score >= 60) return "#3b82f6"; // blue
        if (score >= 40) return "#f59e0b"; // amber
        return "#ef4444";                   // red
    }

    // ── Helpers ───────────────────────────────────────────────────
    private static double toDouble(Object val) {
        if (val == null) return 0.0;
        try { return Double.parseDouble(val.toString()); }
        catch (NumberFormatException e) { return 0.0; }
    }

    private static String toString(Object val) {
        return val == null ? "" : val.toString().trim();
    }
}
