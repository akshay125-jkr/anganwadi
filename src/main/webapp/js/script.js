/* =========================================================
   Diet & Nutrition Awareness Tool for Anganwadi Children
   JavaScript: Navigation Toggle, Form Validation &
               Age + Gender-Based Balanced Indian Meal Planner
   ========================================================= */

function toggleMenu() {
    var navLinks = document.getElementById("navLinks");
    if (navLinks) {
        navLinks.classList.toggle("show");
    }
}

function validateChildForm() {
    var nameInput = document.getElementById("childName");
    var ageInput = document.getElementById("age");
    var genderInput = document.getElementById("gender");
    var weightInput = document.getElementById("weight");
    var heightInput = document.getElementById("height");
    var errorBox = document.getElementById("formError");

    var errors = [];
    var name = nameInput.value.trim();
    var age = parseFloat(ageInput.value);
    var gender = genderInput.value;
    var weight = parseFloat(weightInput.value);
    var height = parseFloat(heightInput.value);

    if (name.length < 2) {
        errors.push("Please enter the child's name (at least 2 characters).");
    }
    if (isNaN(age) || age <= 0 || age >= 6) {
        errors.push("Please enter a valid age below 6 years (e.g., 0.5 to 5.9 years).");
    }
    if (gender === "") {
        errors.push("Please select the child's gender.");
    }
    if (isNaN(weight) || weight < 2 || weight > 35) {
        errors.push("Please enter a valid weight between 2 kg and 35 kg.");
    }
    if (isNaN(height) || height < 45 || height > 130) {
        errors.push("Please enter a valid height between 45 cm and 130 cm.");
    }

    if (errors.length > 0) {
        errorBox.innerHTML = errors.join("<br>");
        errorBox.style.display = "block";
        return false;
    }

    errorBox.style.display = "none";
    return true;
}

var mealPlansData = {
    "6-12m": {
        "Male": {
            title: "6 to 12 Months - Male (Infant Complementary Feeding)",
            texture: "Smooth, lump-free, mashed or pureed foods. Continue mother's milk on demand; avoid added salt, sugar, or honey under 1 year.",
            tip: "Feed 3-4 small warm meals daily. Adding 1/2 tsp ghee to khichdi or ragi porridge provides healthy energy for growing baby boys.",
            meals: [
                { time: "Breakfast (8:30 AM)", food: "Warm Ragi Porridge (Nachni Malt) with mashed banana & 1/2 tsp ghee", groups: "Cereals, Fruits, Healthy Fats", portion: "1 small katori (smooth)", nutrients: "Calcium, Carbohydrates, Healthy Fats" },
                { time: "Morning Snack (11:00 AM)", food: "Steamed & mashed apple or ripe papaya puree", groups: "Fruits", portion: "3-4 tablespoons", nutrients: "Vitamins A & C, Fiber" },
                { time: "Lunch (1:00 PM)", food: "Soft Moong Dal & Rice Khichdi with mashed carrot", groups: "Pulses, Cereals, Vegetables", portion: "1 small bowl", nutrients: "Proteins, Carbohydrates, Vitamin A" },
                { time: "Evening Snack (4:30 PM)", food: "Mashed soft Idli soaked in mild dal water / sambar", groups: "Cereals, Pulses", portion: "3-4 tablespoons", nutrients: "Energy, Protein, B-Vitamins" },
                { time: "Dinner (7:30 PM)", food: "Soft Vegetable Upma (suji mashed smooth) or dal-rice mash", groups: "Cereals, Vegetables", portion: "1 small bowl", nutrients: "Carbohydrates, Minerals, Protein" }
            ]
        },
        "Female": {
            title: "6 to 12 Months - Female (Infant Iron & Bone Growth)",
            texture: "Smooth, soft-mashed foods easy to swallow. Continue mother's milk; avoid added salt, sugar, or honey under 1 year.",
            tip: "Pair iron-rich ragi and moong dal with vitamin-C fruits (papaya/orange) to support healthy hemoglobin and bone strength.",
            meals: [
                { time: "Breakfast (8:30 AM)", food: "Iron-rich Ragi Porridge (Nachni) with mashed banana", groups: "Millets, Fruits", portion: "1 small katori (smooth)", nutrients: "Iron, Calcium, Carbohydrates" },
                { time: "Morning Snack (11:00 AM)", food: "Mashed ripe papaya or soft guava pulp (seedless)", groups: "Fruits", portion: "3-4 tablespoons", nutrients: "Vitamin C (aids iron absorption)" },
                { time: "Lunch (1:00 PM)", food: "Soft Dal and Rice Khichdi with mashed spinach (palak) & 1/2 tsp ghee", groups: "Pulses, Cereals, Leafy Veg", portion: "1 small bowl", nutrients: "Proteins, Iron, Healthy Fats" },
                { time: "Evening Snack (4:30 PM)", food: "Mashed soft Idli with mild yellow dal", groups: "Cereals, Pulses", portion: "3-4 tablespoons", nutrients: "Carbohydrates, Protein" },
                { time: "Dinner (7:30 PM)", food: "Soft Vegetable Khichdi (pumpkin & moong dal)", groups: "Cereals, Pulses, Vegetables", portion: "1 small bowl", nutrients: "Vitamins A & C, Protein, Minerals" }
            ]
        }
    },
    "1-3y": {
        "Male": {
            title: "1 to 3 Years - Male (Toddler Active Energy & Protein)",
            texture: "Soft, finely chopped, bite-sized family foods easy to chew with baby teeth.",
            tip: "Serve 5 small meals a day. Active toddler boys need steady carbohydrates, proteins (dal, milk, egg), and colorful vegetables.",
            meals: [
                { time: "Breakfast (8:30 AM)", food: "Soft Idli and Sambar (mild) + 1 glass warm Milk", groups: "Cereals, Pulses, Dairy", portion: "2 small idlis + 150 ml milk", nutrients: "Carbohydrates, Proteins, Calcium" },
                { time: "Morning Snack (11:00 AM)", food: "1 ripe Banana or seasonal fruit slices (mango/apple)", groups: "Fruits", portion: "1 small fruit", nutrients: "Energy, Potassium, Vitamins" },
                { time: "Lunch (1:00 PM)", food: "Dal and Rice with carrot-peas sabzi & 1 Boiled Egg (or paneer)", groups: "Cereals, Pulses, Vegetables, Protein", portion: "1 medium plate", nutrients: "Proteins, Carbohydrates, Vitamin A" },
                { time: "Evening Snack (4:30 PM)", food: "Vegetable Upma with soft peas & warm Milk", groups: "Cereals, Vegetables, Dairy", portion: "1 small bowl + 150 ml milk", nutrients: "Energy, Calcium, Fiber" },
                { time: "Dinner (7:30 PM)", food: "Vegetable Khichdi (rice, dal, spinach, carrot) with 1 tsp ghee + Curd", groups: "Cereals, Pulses, Vegetables, Dairy", portion: "1 medium bowl", nutrients: "Balanced Carbs, Proteins, Healthy Fats" }
            ]
        },
        "Female": {
            title: "1 to 3 Years - Female (Toddler Iron, Calcium & Immunity)",
            texture: "Soft, bite-sized home-cooked foods. Encourage self-feeding with clean hands under adult supervision.",
            tip: "Include iron- and calcium-rich foods (ragi porridge, spinach, jaggery, curd) alongside vitamin-C fruits to prevent anemia.",
            meals: [
                { time: "Breakfast (8:30 AM)", food: "Ragi Porridge or Vegetable Upma + 1 glass warm Milk", groups: "Millets/Cereals, Dairy", portion: "1 bowl + 150 ml milk", nutrients: "Calcium, Iron, Carbohydrates" },
                { time: "Morning Snack (11:00 AM)", food: "Fresh Guava, Papaya, or Orange slices", groups: "Fruits", portion: "1 small bowl", nutrients: "Vitamin C, Vitamins, Hydration" },
                { time: "Lunch (1:00 PM)", food: "Dal and Rice with Spinach (Palak) sabzi & Curd (or 1/2 boiled egg)", groups: "Cereals, Pulses, Leafy Veg, Dairy", portion: "1 medium plate", nutrients: "Iron, Folate, Proteins, Calcium" },
                { time: "Evening Snack (4:30 PM)", food: "Soft Idli and Sambar or Roasted Chana-Jaggery Laddu", groups: "Cereals, Pulses", portion: "1-2 idlis or 1 laddu", nutrients: "Iron, Protein, Healthy Energy" },
                { time: "Dinner (7:30 PM)", food: "Moong Dal Vegetable Khichdi with beetroot/carrot & 1 tsp ghee", groups: "Cereals, Pulses, Vegetables, Fats", portion: "1 medium bowl", nutrients: "Iron, Vitamins, Proteins, Fats" }
            ]
        }
    },
    "3-6y": {
        "Male": {
            title: "3 to 6 Years - Male (Pre-School Energy & Growth)",
            texture: "Normal family-style soft meals with variety of textures to build chewing strength.",
            tip: "Active Anganwadi boys need balanced energy and protein from idli-sambar, dal-rice, chapati, eggs/sprouts, milk, and fruits.",
            meals: [
                { time: "Breakfast (8:30 AM)", food: "Idli and Sambar + 1 Boiled Egg (or Sprouts) + 1 glass Milk", groups: "Cereals, Pulses, Protein, Dairy", portion: "2-3 idlis + 1 egg + 200 ml milk", nutrients: "Proteins, Carbohydrates, Calcium" },
                { time: "Morning Snack (11:00 AM)", food: "Fresh Seasonal Fruits (Banana, Apple, or Mango)", groups: "Fruits", portion: "1 medium bowl", nutrients: "Energy, Vitamins, Minerals" },
                { time: "Lunch (1:00 PM)", food: "Dal and Rice + 1-2 Soft Chapatis + Mix Veg Sabzi + Curd", groups: "Cereals, Pulses, Vegetables, Dairy", portion: "1 full child plate", nutrients: "Carbohydrates, Proteins, Calcium" },
                { time: "Evening Snack (4:30 PM)", food: "Vegetable Upma or Peanut-Jaggery Chikki + Lemon Water", groups: "Cereals, Nuts, Hydration", portion: "1 bowl + 1 glass drink", nutrients: "Healthy Fats, Proteins, Hydration" },
                { time: "Dinner (7:30 PM)", food: "Vegetable Khichdi (rice, dal, peas, carrot, potato) + 1 tsp Ghee", groups: "Cereals, Pulses, Vegetables, Fats", portion: "1 full bowl", nutrients: "Energy, Proteins, Vitamins, Fats" }
            ]
        },
        "Female": {
            title: "3 to 6 Years - Female (Pre-School Iron, Calcium & Strength)",
            texture: "Normal family-style soft meals with colorful vegetables, pulses, and whole grains.",
            tip: "Pre-school girls benefit from ragi porridge, palak/methi, sprouted moong, curd, and citrus fruits to build strong bones and hemoglobin.",
            meals: [
                { time: "Breakfast (8:30 AM)", food: "Warm Ragi Porridge or Vegetable Upma + Sprouted Moong + Milk", groups: "Millets/Cereals, Pulses, Dairy", portion: "1 bowl + 200 ml milk", nutrients: "Iron, Calcium, Proteins, Fiber" },
                { time: "Morning Snack (11:00 AM)", food: "Vitamin-C Fruits (Guava, Orange, Amla, or Papaya)", groups: "Fruits", portion: "1 medium bowl", nutrients: "Vitamin C (Iron Absorption), Minerals" },
                { time: "Lunch (1:00 PM)", food: "Dal and Rice + 1 Soft Chapati + Palak/Methi Sabzi + Curd", groups: "Cereals, Pulses, Leafy Veg, Dairy", portion: "1 full child plate", nutrients: "Iron, Proteins, Calcium, Vitamins" },
                { time: "Evening Snack (4:30 PM)", food: "Idli and Sambar or Til-Gud (Sesame-Jaggery) Laddu + Buttermilk", groups: "Cereals, Pulses, Dairy", portion: "2 idlis or 1 laddu + 1 glass chaas", nutrients: "Calcium, Iron, Hydration" },
                { time: "Dinner (7:30 PM)", food: "Moong Dal Vegetable Khichdi with Spinach & Carrot + 1 tsp Ghee", groups: "Cereals, Pulses, Vegetables, Fats", portion: "1 full bowl", nutrients: "Balanced Iron, Vitamins, Proteins, Fats" }
            ]
        }
    }
};

function generateMealPlan() {
    var ageSelect = document.getElementById("ageGroup");
    var genderSelect = document.getElementById("mealGender");
    var tableBody = document.getElementById("mealPlanBody");
    var summaryBox = document.getElementById("mealPlanSummary");

    if (!ageSelect || !genderSelect || !tableBody || !summaryBox) {
        return;
    }

    var selectedGroup = ageSelect.value;
    var selectedGender = genderSelect.value;
    var agePlans = mealPlansData[selectedGroup];
    var plan = agePlans ? agePlans[selectedGender] : null;

    if (!plan) {
        return;
    }

    summaryBox.innerHTML =
        "<strong>Selected Plan:</strong> " + plan.title +
        "<br><strong>Food Texture &amp; Feeding Practice:</strong> " + plan.texture +
        "<br><strong>Nutrition Tip:</strong> " + plan.tip;

    tableBody.innerHTML = "";
    for (var i = 0; i < plan.meals.length; i++) {
        var meal = plan.meals[i];
        var row = document.createElement("tr");

        row.innerHTML =
            "<td><strong>" + meal.time + "</strong></td>" +
            "<td>" + meal.food + "</td>" +
            "<td>" + meal.groups + "</td>" +
            "<td>" + meal.portion + "</td>" +
            "<td>" + meal.nutrients + "</td>";

        tableBody.appendChild(row);
    }
}

document.addEventListener("DOMContentLoaded", function () {
    var ageSelect = document.getElementById("ageGroup");
    var genderSelect = document.getElementById("mealGender");

    if (ageSelect && genderSelect && document.getElementById("mealPlanBody")) {
        var params = new URLSearchParams(window.location.search);
        var ageGroupParam = params.get("ageGroup");
        var genderParam = params.get("gender");

        if (ageGroupParam && mealPlansData[ageGroupParam]) {
            ageSelect.value = ageGroupParam;
        }
        if (genderParam === "Male" || genderParam === "Female") {
            genderSelect.value = genderParam;
        }
        generateMealPlan();
    }
});
