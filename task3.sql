CREATE OR REPLACE TABLE taxirides.2015_fare_amount_predictions
  AS
SELECT * FROM ML.PREDICT(MODEL taxirides.MODEL_NAME,(
  SELECT * FROM taxirides.report_prediction_data)
)