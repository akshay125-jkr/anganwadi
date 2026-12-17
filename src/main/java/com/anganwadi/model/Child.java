package com.anganwadi.model;

/**
 * Model (JavaBean) representing an Anganwadi child and WHO child growth screening.
 * Uses WHO age- and sex-specific Weight-for-Age, Height-for-Age, and BMI-for-Age
 * standards for children below 6 years (never adult BMI categories).
 */
public class Child {

    private int id;
    private String childName;
    private double age; // in years (0.1 to 5.9)
    private String gender;
    private double weight; // in kg
    private double height; // in cm
    private String createdAt;

    // Reference ages in months: 0, 6, 12, 18, 24, 30, 36, 42, 48, 54, 60, 72
    private static final double[] MONTHS = {0, 6, 12, 18, 24, 30, 36, 42, 48, 54, 60, 72};

    // WHO Boys Weight-for-Age (kg)
    private static final double[] BOYS_W_SD3_NEG = {2.1, 5.7, 6.9, 7.8, 8.6, 9.4, 10.0, 10.7, 11.2, 11.8, 12.4, 13.5};
    private static final double[] BOYS_W_SD2_NEG = {2.5, 6.4, 7.7, 8.8, 9.7, 10.5, 11.3, 12.0, 12.7, 13.4, 14.1, 15.9};
    private static final double[] BOYS_W_MEDIAN  = {3.3, 7.9, 9.6, 10.9, 12.2, 13.3, 14.3, 15.3, 16.3, 17.3, 18.3, 20.5};
    private static final double[] BOYS_W_SD2_POS = {4.4, 9.8, 12.0, 13.7, 15.3, 16.9, 18.3, 19.7, 21.2, 22.7, 24.2, 27.1};

    // WHO Girls Weight-for-Age (kg)
    private static final double[] GIRLS_W_SD3_NEG = {2.0, 5.1, 6.3, 7.2, 8.1, 8.8, 9.6, 10.2, 10.9, 11.5, 12.1, 13.2};
    private static final double[] GIRLS_W_SD2_NEG = {2.4, 5.7, 7.0, 8.1, 9.0, 10.0, 10.8, 11.6, 12.3, 13.0, 13.7, 15.3};
    private static final double[] GIRLS_W_MEDIAN  = {3.2, 7.3, 8.9, 10.2, 11.5, 12.7, 13.9, 15.0, 16.1, 17.2, 18.2, 20.2};
    private static final double[] GIRLS_W_SD2_POS = {4.2, 9.3, 11.5, 13.2, 14.8, 16.5, 18.1, 19.8, 21.5, 23.2, 24.9, 27.8};

    // WHO Boys Height/Length-for-Age (cm)
    private static final double[] BOYS_H_SD3_NEG = {44.2, 61.2, 68.6, 74.2, 78.0, 81.4, 85.0, 88.2, 91.2, 94.1, 96.7, 101.2};
    private static final double[] BOYS_H_SD2_NEG = {46.1, 63.3, 71.0, 76.9, 81.0, 84.6, 88.7, 91.9, 94.9, 97.8, 100.7, 106.1};
    private static final double[] BOYS_H_MEDIAN  = {49.9, 67.6, 75.7, 82.3, 87.8, 91.9, 96.1, 99.9, 103.3, 106.7, 110.0, 116.0};

    // WHO Girls Height/Length-for-Age (cm)
    private static final double[] GIRLS_H_SD3_NEG = {43.6, 58.9, 66.3, 72.0, 76.0, 79.7, 83.6, 86.8, 89.8, 92.7, 95.4, 100.2};
    private static final double[] GIRLS_H_SD2_NEG = {45.4, 61.2, 68.9, 74.9, 79.3, 83.1, 87.4, 90.9, 94.1, 97.1, 99.9, 105.1};
    private static final double[] GIRLS_H_MEDIAN  = {49.1, 65.7, 74.0, 80.7, 86.4, 90.7, 95.1, 99.0, 102.7, 106.2, 109.4, 115.1};

    // WHO Boys BMI-for-Age (kg/m^2): -3SD, -2SD (Wasting), +2SD (Overweight)
    private static final double[] BOYS_BMI_SD3_NEG = {10.2, 13.6, 13.4, 13.1, 12.9, 12.7, 12.4, 12.2, 12.1, 12.1, 12.1, 12.1};
    private static final double[] BOYS_BMI_SD2_NEG = {11.1, 14.7, 14.4, 14.0, 13.8, 13.6, 13.4, 13.2, 13.1, 13.0, 13.0, 13.0};
    private static final double[] BOYS_BMI_SD2_POS = {16.3, 20.5, 19.6, 19.0, 18.7, 18.5, 18.4, 18.3, 18.2, 18.3, 18.3, 18.5};

    // WHO Girls BMI-for-Age (kg/m^2): -3SD, -2SD (Wasting), +2SD (Overweight)
    private static final double[] GIRLS_BMI_SD3_NEG = {10.1, 13.2, 13.0, 12.7, 12.4, 12.2, 12.0, 11.9, 11.8, 11.8, 11.8, 11.8};
    private static final double[] GIRLS_BMI_SD2_NEG = {11.1, 14.3, 13.9, 13.6, 13.3, 13.1, 12.9, 12.8, 12.8, 12.7, 12.7, 12.7};
    private static final double[] GIRLS_BMI_SD2_POS = {16.1, 20.3, 19.4, 18.9, 18.7, 18.5, 18.4, 18.4, 18.5, 18.6, 18.8, 19.2};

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

    public boolean hasCompleteMeasurements() {
        return childName != null && !childName.trim().isEmpty()
                && gender != null && !gender.trim().isEmpty()
                && age > 0 && age < 6
                && weight >= 2 && weight <= 35
                && height >= 45 && height <= 130;
    }

    public double getAgeInMonths() {
        return Math.round(age * 12.0 * 10.0) / 10.0;
    }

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
        double m = Math.max(0, Math.min(72, months));
        for (int i = 0; i < MONTHS.length - 1; i++) {
            if (m >= MONTHS[i] && m <= MONTHS[i + 1]) {
                double ratio = (m - MONTHS[i]) / (MONTHS[i + 1] - MONTHS[i]);
                return values[i] + ratio * (values[i + 1] - values[i]);
            }
        }
        return values[values.length - 1];
    }

    public double getWhoMedianWeight() {
        return Math.round(interpolate(age * 12.0, isFemale() ? GIRLS_W_MEDIAN : BOYS_W_MEDIAN) * 10.0) / 10.0;
    }

    public double getWhoMedianHeight() {
        return Math.round(interpolate(age * 12.0, isFemale() ? GIRLS_H_MEDIAN : BOYS_H_MEDIAN) * 10.0) / 10.0;
    }

    public String getWeightForAgeStatus() {
        double m = age * 12.0;
        double sd3Neg = interpolate(m, isFemale() ? GIRLS_W_SD3_NEG : BOYS_W_SD3_NEG);
        double sd2Neg = interpolate(m, isFemale() ? GIRLS_W_SD2_NEG : BOYS_W_SD2_NEG);
        double sd2Pos = interpolate(m, isFemale() ? GIRLS_W_SD2_POS : BOYS_W_SD2_POS);

        if (weight < sd3Neg) return "Severely Underweight (< -3 SD)";
        if (weight < sd2Neg) return "Moderately Underweight (< -2 SD)";
        if (weight > sd2Pos) return "Above Expected Weight (> +2 SD)";
        return "Normal Weight-for-Age";
    }

    public String getHeightForAgeStatus() {
        double m = age * 12.0;
        double sd3Neg = interpolate(m, isFemale() ? GIRLS_H_SD3_NEG : BOYS_H_SD3_NEG);
        double sd2Neg = interpolate(m, isFemale() ? GIRLS_H_SD2_NEG : BOYS_H_SD2_NEG);

        if (height < sd3Neg) return "Severely Stunted (< -3 SD)";
        if (height < sd2Neg) return "Moderately Stunted (< -2 SD)";
        return "Normal Height-for-Age";
    }

    /**
     * Classifies child into one of the 4 WHO-based nutritional status categories:
     * 1. Healthy / Normal nutritional status
     * 2. Underweight
     * 3. Wasted / At risk of malnutrition
     * 4. Overweight
     */
    public String getNutritionalCategory() {
        if (!hasCompleteMeasurements()) {
            return "Incomplete Details";
        }
        double m = age * 12.0;
        double bmi = getBmi();
        double bmiSd2Neg = interpolate(m, isFemale() ? GIRLS_BMI_SD2_NEG : BOYS_BMI_SD2_NEG);
        double bmiSd2Pos = interpolate(m, isFemale() ? GIRLS_BMI_SD2_POS : BOYS_BMI_SD2_POS);
        double wSd2Neg = interpolate(m, isFemale() ? GIRLS_W_SD2_NEG : BOYS_W_SD2_NEG);

        if (bmi < bmiSd2Neg) {
            return "Wasted / At risk of malnutrition";
        }
        if (weight < wSd2Neg) {
            return "Underweight";
        }
        if (bmi > bmiSd2Pos) {
            return "Overweight";
        }
        return "Healthy / Normal nutritional status";
    }

    public boolean isSpecialSupportNeeded() {
        String cat = getNutritionalCategory();
        return "Underweight".equals(cat) || "Wasted / At risk of malnutrition".equals(cat);
    }

    public boolean isSeverelyUndernourished() {
        if (!hasCompleteMeasurements()) {
            return false;
        }
        double m = age * 12.0;
        double bmi = getBmi();
        double bmiSd3Neg = interpolate(m, isFemale() ? GIRLS_BMI_SD3_NEG : BOYS_BMI_SD3_NEG);
        double wSd3Neg = interpolate(m, isFemale() ? GIRLS_W_SD3_NEG : BOYS_W_SD3_NEG);
        return bmi < bmiSd3Neg || weight < wSd3Neg;
    }

    public String getNutritionalExplanation() {
        if (!hasCompleteMeasurements()) {
            return "Child age, gender, height, or weight is missing. Please enter complete measurements before classification.";
        }
        String cat = getNutritionalCategory();
        if ("Wasted / At risk of malnutrition".equals(cat)) {
            return "Based on WHO BMI-for-Age standards for a " + age + "-year-old " + gender.toLowerCase()
                    + " (" + height + " cm, " + weight + " kg, BMI " + getBmi()
                    + "), weight is low relative to height. Small, frequent, energy- and protein-dense Indian meals are recommended.";
        }
        if ("Underweight".equals(cat)) {
            return "Based on WHO Weight-for-Age standards (" + weight + " kg vs WHO median " + getWhoMedianWeight()
                    + " kg), weight is below the expected range for age. Nutrient-dense Indian meals rich in protein, iron, calcium, and healthy fats are recommended.";
        }
        if ("Overweight".equals(cat)) {
            return "Based on WHO BMI-for-Age standards (BMI " + getBmi()
                    + "), weight is above the expected range for height and age. Offer balanced home-cooked Indian meals with plenty of vegetables, fruits, and active play.";
        }
        return "Based on WHO child growth standards for a " + age + "-year-old " + gender.toLowerCase()
                + " (" + height + " cm, " + weight + " kg), growth is within the healthy expected range. Continue a balanced daily Indian diet.";
    }

    public boolean needsNutritionalAttention() {
        String wStatus = getWeightForAgeStatus();
        String hStatus = getHeightForAgeStatus();
        return wStatus.contains("Underweight") || wStatus.contains("Above Expected") || hStatus.contains("Stunted")
                || isSpecialSupportNeeded();
    }

    public String getOverallGuidance() {
        if (isSeverelyUndernourished() || getHeightForAgeStatus().contains("Severely")) {
            return "Priority screening alert: Measurements fall below WHO -3 SD. Please consult an Anganwadi worker or qualified healthcare professional at the nearest Primary Health Centre (PHC).";
        }
        if (needsNutritionalAttention()) {
            return "Moderate attention advised: Include nutrient-dense Indian meals (dal khichdi with ghee, ragi porridge with milk, egg, banana, green leafy vegetables) and monitor growth monthly.";
        }
        return "Healthy growth indicator: Measurements are within the expected WHO range for age and sex. Continue balanced daily Indian meals and clean hydration.";
    }
}
