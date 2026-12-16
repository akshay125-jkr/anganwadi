package com.anganwadi.model;

/**
 * Model (JavaBean) representing an Anganwadi child and WHO child growth screening.
 * Note: For children below 5 years, WHO age- and sex-specific Weight-for-Age and
 * Height-for-Age standards are used instead of adult BMI categories.
 */
public class Child {

    private int id;
    private String childName;
    private double age; // in years (0.1 to 5.9)
    private String gender;
    private double weight; // in kg
    private double height; // in cm
    private String createdAt;

    // WHO Weight-for-Age reference points (kg) at 0, 6, 12, 18, 24, 30, 36, 42, 48, 54, 60 months
    private static final double[] MONTHS = {0, 6, 12, 18, 24, 30, 36, 42, 48, 54, 60};

    // Boys Weight-for-Age (kg): -3SD, -2SD, Median, +2SD
    private static final double[] BOYS_W_SD3_NEG = {2.1, 5.7, 6.9, 7.8, 8.6, 9.4, 10.0, 10.7, 11.2, 11.8, 12.4};
    private static final double[] BOYS_W_SD2_NEG = {2.5, 6.4, 7.7, 8.8, 9.7, 10.5, 11.3, 12.0, 12.7, 13.4, 14.1};
    private static final double[] BOYS_W_MEDIAN  = {3.3, 7.9, 9.6, 10.9, 12.2, 13.3, 14.3, 15.3, 16.3, 17.3, 18.3};
    private static final double[] BOYS_W_SD2_POS = {4.4, 9.8, 12.0, 13.7, 15.3, 16.9, 18.3, 19.7, 21.2, 22.7, 24.2};

    // Girls Weight-for-Age (kg): -3SD, -2SD, Median, +2SD
    private static final double[] GIRLS_W_SD3_NEG = {2.0, 5.1, 6.3, 7.2, 8.1, 8.8, 9.6, 10.2, 10.9, 11.5, 12.1};
    private static final double[] GIRLS_W_SD2_NEG = {2.4, 5.7, 7.0, 8.1, 9.0, 10.0, 10.8, 11.6, 12.3, 13.0, 13.7};
    private static final double[] GIRLS_W_MEDIAN  = {3.2, 7.3, 8.9, 10.2, 11.5, 12.7, 13.9, 15.0, 16.1, 17.2, 18.2};
    private static final double[] GIRLS_W_SD2_POS = {4.2, 9.3, 11.5, 13.2, 14.8, 16.5, 18.1, 19.8, 21.5, 23.2, 24.9};

    // Boys Height/Length-for-Age (cm): -3SD, -2SD, Median
    private static final double[] BOYS_H_SD3_NEG = {44.2, 61.2, 68.6, 74.2, 78.0, 81.4, 85.0, 88.2, 91.2, 94.1, 96.7};
    private static final double[] BOYS_H_SD2_NEG = {46.1, 63.3, 71.0, 76.9, 81.0, 84.6, 88.7, 91.9, 94.9, 97.8, 100.7};
    private static final double[] BOYS_H_MEDIAN  = {49.9, 67.6, 75.7, 82.3, 87.8, 91.9, 96.1, 99.9, 103.3, 106.7, 110.0};

    // Girls Height/Length-for-Age (cm): -3SD, -2SD, Median
    private static final double[] GIRLS_H_SD3_NEG = {43.6, 58.9, 66.3, 72.0, 76.0, 79.7, 83.6, 86.8, 89.8, 92.7, 95.4};
    private static final double[] GIRLS_H_SD2_NEG = {45.4, 61.2, 68.9, 74.9, 79.3, 83.1, 87.4, 90.9, 94.1, 97.1, 99.9};
    private static final double[] GIRLS_H_MEDIAN  = {49.1, 65.7, 74.0, 80.7, 86.4, 90.7, 95.1, 99.0, 102.7, 106.2, 109.4};

    public Child() {
    }

    public Child(String childName, double age, String gender, double weight, double height) {
        this.childName = childName;
        this.age = age;
        this.gender = gender;
        this.weight = weight;
        this.height = height;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getChildName() { return childName; }
    public void setChildName(String childName) { this.childName = childName; }

    public double getAge() { return age; }
    public void setAge(double age) { this.age = age; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public double getWeight() { return weight; }
    public void setWeight(double weight) { this.weight = weight; }

    public double getHeight() { return height; }
    public void setHeight(double height) { this.height = height; }

    public String getCreatedAt() { return createdAt; }
    public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }

    public double getAgeInMonths() {
        return Math.round(age * 12.0 * 10.0) / 10.0;
    }

    /**
     * Numeric BMI = weight(kg) / (height(m))^2.
     * Shown only as a measurement value; adult BMI categories are NOT applied to children.
     */
    public double getBmi() {
        if (height <= 0) return 0;
        double heightInMeters = height / 100.0;
        double bmi = weight / (heightInMeters * heightInMeters);
        return Math.round(bmi * 100.0) / 100.0;
    }

    public String getRecommendedAgeGroup() {
        if (age < 1.0) return "6 to 12 Months (Infants)";
        else if (age <= 3.0) return "1 to 3 Years (Toddlers)";
        else return "3 to 6 Years (Pre-School / Anganwadi)";
    }

    public String getMealAgeGroupCode() {
        if (age < 1.0) return "6-12m";
        else if (age <= 3.0) return "1-3y";
        else return "3-6y";
    }

    private boolean isFemale() {
        return "Female".equalsIgnoreCase(gender);
    }

    private double interpolate(double months, double[] values) {
        double m = Math.max(0, Math.min(60, months));
        for (int i = 0; i < MONTHS.length - 1; i++) {
            if (m >= MONTHS[i] && m <= MONTHS[i + 1]) {
                double ratio = (m - MONTHS[i]) / (MONTHS[i + 1] - MONTHS[i]);
                return values[i] + ratio * (values[i + 1] - values[i]);
            }
        }
        return values[values.length - 1];
    }

    public double getWhoMedianWeight() {
        double m = age * 12.0;
        return Math.round(interpolate(m, isFemale() ? GIRLS_W_MEDIAN : BOYS_W_MEDIAN) * 10.0) / 10.0;
    }

    public double getWhoMedianHeight() {
        double m = age * 12.0;
        return Math.round(interpolate(m, isFemale() ? GIRLS_H_MEDIAN : BOYS_H_MEDIAN) * 10.0) / 10.0;
    }

    /**
     * WHO Weight-for-Age screening indicator (0-5 years) or 5-6 years BMI-for-Age indicator.
     */
    public String getWeightForAgeStatus() {
        if (age >= 5.0) {
            double bmi = getBmi();
            if (bmi < 12.1) return "Severely Thin (WHO 5-6y BMI-for-Age)";
            if (bmi < 13.0) return "Thinness Risk (WHO 5-6y BMI-for-Age)";
            if (bmi <= 16.8) return "Normal Growth (WHO 5-6y BMI-for-Age)";
            return "Above Expected BMI-for-Age (WHO 5-6y)";
        }

        double m = age * 12.0;
        double sd3Neg = interpolate(m, isFemale() ? GIRLS_W_SD3_NEG : BOYS_W_SD3_NEG);
        double sd2Neg = interpolate(m, isFemale() ? GIRLS_W_SD2_NEG : BOYS_W_SD2_NEG);
        double sd2Pos = interpolate(m, isFemale() ? GIRLS_W_SD2_POS : BOYS_W_SD2_POS);

        if (weight < sd3Neg) return "Severely Underweight (< -3 SD)";
        if (weight < sd2Neg) return "Moderately Underweight (< -2 SD)";
        if (weight > sd2Pos) return "Above Expected Weight (> +2 SD)";
        return "Normal Weight-for-Age";
    }

    /**
     * WHO Height-for-Age screening indicator (0-5 years).
     */
    public String getHeightForAgeStatus() {
        double m = Math.min(60.0, age * 12.0);
        double sd3Neg = interpolate(m, isFemale() ? GIRLS_H_SD3_NEG : BOYS_H_SD3_NEG);
        double sd2Neg = interpolate(m, isFemale() ? GIRLS_H_SD2_NEG : BOYS_H_SD2_NEG);

        if (height < sd3Neg) return "Severely Stunted (< -3 SD)";
        if (height < sd2Neg) return "Moderately Stunted (< -2 SD)";
        return "Normal Height-for-Age";
    }

    public boolean needsNutritionalAttention() {
        String wStatus = getWeightForAgeStatus();
        String hStatus = getHeightForAgeStatus();
        return wStatus.contains("Underweight") || wStatus.contains("Thin")
                || wStatus.contains("Above Expected") || hStatus.contains("Stunted");
    }

    public String getOverallGuidance() {
        if (getWeightForAgeStatus().contains("Severely") || getHeightForAgeStatus().contains("Severely")) {
            return "Priority screening alert: Weight or height is below WHO -3 SD. Refer the child to the nearest Anganwadi / Primary Health Centre (PHC) for medical checkup and nutrition support.";
        }
        if (needsNutritionalAttention()) {
            return "Moderate attention advised: Include energy- and protein-rich Indian meals (dal-khichdi, ragi porridge, milk, eggs, green leafy vegetables) and monitor growth monthly.";
        }
        return "Healthy growth indicator: Measurements are within the expected WHO range for age and sex. Continue balanced daily Indian meals and clean hydration.";
    }
}
