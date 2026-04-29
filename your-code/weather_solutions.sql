USE weather_data;
SELECT * FROM austin_weather;
/*- a) How many days are recorded in the dataset?
 - b) What is the day with the Highest Temperature in Fahrenheit (column TempHighF)
 - c) What is the average Humidity across all days? (column HumidityAvgPercent)
 - d) Top 10 days, where SeaLevelPressureAvgInches is the highest, knowing DewPointAvgF is higher than 28 ?*/
 
 SELECT COUNT(Date) FROM austin_weather;
 
SELECT Date, TempHighF 
FROM austin_weather
WHERE TempHighF = (
    SELECT MAX(TempHighF)
    FROM austin_weather
);

SELECT AVG(HumidityAvgPercent) 
FROM austin_weather;

SELECT Date, SeaLevelPressureAvgInches FROM austin_weather
WHERE DewPointAvgF > 28
ORDER BY SeaLevelPressureAvgInches DESC
LIMIT 10;

