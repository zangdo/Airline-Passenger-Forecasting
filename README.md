
  
# ✈️ Airline Passenger Forecasting: A Comparison of ARIMA, ETS, and SNAIVE
  
This project demonstrates time series forecasting using the `fpp3` (Tidyverts) ecosystem in R. The goal is to predict the monthly number of international airline passengers and compare the performance of three different forecasting algorithms to determine which model captures the underlying patterns most effectively.

## 🧠 The Forecasting Algorithms

In this project, we pit three distinct forecasting models against each other:
  
1. **ARIMA (AutoRegressive Integrated Moving Average):** A classic and highly flexible statistical model that describes the autocorrelations in the data. The `fpp3` package automatically searches for the optimal $p, d, q$ and seasonal $P, D, Q$ parameters.
2. **ETS (Error, Trend, Seasonality / Exponential Smoothing):** This state-space model relies on weighted averages of past observations, with the weights decaying exponentially as the observations get older. It is exceptionally good at capturing distinct trend and seasonal components.
3. **SNAIVE (Seasonal Naïve):** The ultimate baseline model. It simply assumes that the forecast for this month is exactly equal to the actual value observed in the same month last year. If a complex model (like ARIMA or ETS) cannot beat SNAIVE, the complex model is not worth using!
  
---
  
## 📊 Dataset Overview
  
The dataset used is the classic "Airline Passengers" dataset, containing monthly totals of international airline passengers from 1949 to 1960. 

Here is a glimpse of the raw data converted into a `tsibble` object:
  
> *[Insert image of your console showing the first few rows of the tsibble data here]*  
> ![Raw Data Preview](image/datalines.png)

Before modeling, we split the data into a **Training Set** (1949 - 1958) and a **Test Set** (1959 - 1960). An exploratory time plot reveals a clear upward trend and a strong multiplicative seasonal pattern (the seasonal peaks grow larger as the overall level increases).

> *[Insert image of the initial autoplot() of the entire dataset here]*  
> ![Initial Time Plot](image/dataplot.png)

---
  
## 📈 Forecasting Results
  
We trained all three models on the training set and forecasted the next 24 months (2 years). Below are the visual results comparing each model's forecast (blue with prediction intervals) against the actual test data (red line).

### 1. The Baseline: SNAIVE Model
The SNAIVE model successfully captures the seasonal shape but completely fails to account for the upward trend. Because it only copies last year's data, its forecasts fall significantly short of the actual red line.

> *[Insert image of the SNAIVE forecast plot here (the one you provided)]*  
> ![SNAIVE Forecast](image/SNAIVE.png)

### 2. The ETS Model
*(Notice how ETS adapts to both the trend and the growing seasonal peaks...)*
  
> *[Insert image of the ETS forecast plot here]*  
> ![ETS Forecast](image/ETS.png)

### 3. The ARIMA Model
*(Notice how ARIMA handles the autocorrelations and tracks the actual data...)*
  
> *[Insert image of the ARIMA forecast plot here]*  
> ![ARIMA Forecast](image/ARIMA.png)

---
  
## 📏 Model Evaluation & Metrics
  
Visual inspection is great, but we need hard numbers to declare a winner. We use the `accuracy()` function to evaluate the models against the actual test set. 

Here are the key metrics used:
* **RMSE (Root Mean Squared Error):** Measures the average magnitude of the errors. Penalizes larger errors more heavily.
* **MAE (Mean Absolute Error):** The average absolute difference between the forecast and the actual values.
* **MAPE (Mean Absolute Percentage Error):** The most intuitive metric for business contexts. It expresses the error as a percentage of the actual value. A MAPE of 4% means the model's predictions are, on average, off by 4% from the true values.

---
  
## 🏆 Final Comparison (The Scoreboard)
  
We ranked the models from lowest error to highest error based on **MAPE**:
  
```R
bang_diem <- accuracy(ket_qua_du_bao_3_mon, du_lieu_bay) |> 
  arrange(MAPE)
```

**Final Accuracy Table:**
  
> *[Insert image of your R Console showing the final sorted accuracy table here]*  
> ![Accuracy Scoreboard](image/comparesult.png)

**Conclusion:** 
*(Based on your actual results, write 1-2 sentences here. E.g., "As seen in the table above, the [Winning Model] achieved the lowest MAPE of X.X%, significantly outperforming the SNAIVE baseline and proving to be the most robust model for this specific dataset.")*
  
---
### 🛠️ Technologies Used
* **Language:** `R`
* **IDE:** RStudio / VS Code
* **Core Packages:** `fpp3`, `tsibble`, `dplyr`, `ggplot2`