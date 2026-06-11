const apiKey = "YOUR_API_KEY";

const searchBtn = document.getElementById("searchBtn");

searchBtn.addEventListener("click", getWeather);

async function getWeather() {
    const city = document.getElementById("cityInput").value;

    if (city === "") {
        alert("Please enter a city name");
        return;
    }

    const url =
        `https://api.openweathermap.org/data/2.5/weather?q=${city}&appid=${apiKey}&units=metric`;

    try {
        const response = await fetch(url);
        const data = await response.json();

        if (data.cod === "404") {
            alert("City not found");
            return;
        }

        document.getElementById("cityName").textContent =
            `${data.name}, ${data.sys.country}`;

        document.getElementById("temperature").textContent =
            `🌡 Temperature: ${data.main.temp}°C`;

        document.getElementById("description").textContent =
            `☁ Weather: ${data.weather[0].description}`;

        document.getElementById("humidity").textContent =
            `💧 Humidity: ${data.main.humidity}%`;

        document.getElementById("wind").textContent =
            `💨 Wind Speed: ${data.wind.speed} m/s`;

    } catch (error) {
        alert("Error fetching weather data");
        console.error(error);
    }
}