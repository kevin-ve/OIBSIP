// ---------- 1. Find the page elements ----------
const tempInput = document.getElementById("temp-input");
const unitSelect = document.getElementById("unit-select");
const convertBtn = document.getElementById("convert-btn");
const errorMessage = document.getElementById("error-message");
const resultsBox = document.getElementById("results");
const resultC = document.getElementById("result-c");
const resultF = document.getElementById("result-f");
const resultK = document.getElementById("result-k");

// ---------- 2. Helper functions ----------
function showError(message) {
    errorMessage.textContent = message;
    resultsBox.hidden = true;
}

function toCelsius(value, unit) {
    if (unit === "F") {
        return (value - 32) * 5 / 9;
    }
    if (unit === "K") {
        return value - 273.15;
    }
    return value;
}

function formatNumber(number) {
    return Number(number.toFixed(2)).toString();
}

// ---------- 3. The main conversion ----------
function convert() {
    errorMessage.textContent = "";

    const text = tempInput.value.trim();

    if (text === "") {
        showError("Please enter a temperature value.");
        return;
    }

    const value = Number(text);

    if (!Number.isFinite(value)) {
        showError("Please enter a valid number, for example 25 or -10.5.");
        return;
    }

    const celsius = toCelsius(value, unitSelect.value);
    const celsiusRounded = Math.round(celsius * 100) / 100;

    if (celsiusRounded < -273.15) {
        showError("That is below absolute zero (-273.15 °C, -459.67 °F or 0 K). Nothing can be that cold. Please enter a higher value.");
        return;
    }

    const fahrenheit = celsius * 9 / 5 + 32;
    const kelvin = celsius + 273.15;

    resultC.textContent = formatNumber(celsius) + " °C";
    resultF.textContent = formatNumber(fahrenheit) + " °F";
    resultK.textContent = formatNumber(kelvin) + " K";
    resultsBox.hidden = false;
}

// ---------- 4. Connect the events ----------
convertBtn.addEventListener("click", convert);

tempInput.addEventListener("keydown", function (event) {
    if (event.key === "Enter") {
        convert();
    }
});