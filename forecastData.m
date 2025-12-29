function forecastedValues = forecastData(ts, futureSteps)

    % Simple forecasting using last value (naive forecast)
    lastValue = ts(end);

    forecastedValues = zeros(1, futureSteps);
    for i = 1:futureSteps
        forecastedValues(i) = lastValue;
    end

end
