# TPC#3 Acceptance Scenario

## Chosen scenario
**Meal logging with automatic nutrition progress update**

## BDD specification
**Given** an authenticated user is on the SoFitWare dashboard  
**When** the user opens the meal logging screen and saves a meal with a valid name and calorie value  
**Then** the meal should be stored in the daily history  
**And** the consumed calories should be updated  
**And** the remaining calories should be recalculated  
**And** the dashboard should reflect the new progress toward the daily goal

## Negative scenario
**Given** the user is on the meal logging screen  
**When** the user tries to save a meal with an empty name or invalid calories  
**Then** the system should show a validation error  
**And** the meal should not be stored
