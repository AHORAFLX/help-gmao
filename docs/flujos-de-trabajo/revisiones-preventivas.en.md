# Preventive reviews

Review calculation (RC) generates the work orders for the preventive maintenance plans of assets. Use this page to run the calculation and to understand when and why each review is generated. Plans are defined in [Maintenance plans](planes-de-mantenimiento.md).

!!! note "What a Review is"
    A Review is the Planned Job of an intervention of a maintenance plan assigned to an Asset.

!!! warning "Prerequisite"
    Only reviews of assets in Active status are calculated. The process does not handle assets in Blocked or Decommissioned status.

## Run the calculation manually

Launch the calculation from the processes available in the asset planner:

![](../../docs_assets/images/39rKKzU9nvjLQVf1fJyIM9Xgz5HyqTELEg.png)

| Process | What it asks for | What it does |
|---|---|---|
| **Calcular por fecha** | A *calculation date*. | Runs the calculation with that date. |
| **Calcular al Periodo** | A start date and an end date. | Runs the calculation for each date in the period, one after another in ascending order. |

## Exclude days of the week

You can exclude days of the week. If the planning date of a review falls on an excluded day, the next enabled day is used.

??? example "Example: exclude Saturday and Sunday"
    ![](../../docs_assets/images/lCVpCwNyTtL4oru74hwBNt9C-T-3-0mTUw.png)

## Calculation date

The calculation date is the date you specify when running the process. It is the date from which each asset's next review is obtained, so jobs are never planned in the past.

- **Usual use**: calculate as of the current date, on a regular basis.
- **Overdue reviews**: if you have not calculated for some time, pending reviews are generated as of the calculation date, not in the past.
- **Triggers**: the calculation date decides when the trigger of each maintenance plan intervention is activated. Once activated, reviews are generated on the dates set by the plan configuration.

### Example with weekly frequency

In the diagram, today is the current date and the calculation runs with a calculation date of the following day. The process goes through the maintenance plans and checks whether that date activates any trigger.

![](../../docs_assets/images/E6jl5gnS6ctafj0tPbRicUV84c1zcSZqgw.png)

For the review in the diagram, the logic is:

1. The frequency is weekly and the previous review (WO2) was carried out last Friday.
2. The next review, WO3, falls on the Friday after WO2.
3. The system must decide whether to generate WO3 now or wait.
4. The *days before planning* in the trigger is 2. WO3 is generated when the calculation date is at least 2 days before its date.
5. When the calculation date reaches or passes the Wednesday before the expected Friday, WO3 is generated.

## DATE review calculation

The date-type calculation takes the last date of the intervention and applies the defined frequency to it. The result is the date of the next planned job or review.

![](../../docs_assets/images/qIeO5lZa_Brr-Aj0T5jy6wPO6fEIOJCIrw.png)

!!! warning "Commissioning date"
    If an intervention has no reviews recorded yet, the calculation starts from the asset's commissioning date. If you do not fill in this field, review calculations for that asset will never start.

## COUNTER review calculation

The counter-type calculation uses the readings recorded on the asset's meters and the average usage defined on each one.

### Meter data

The assigned meters are shown on the Asset edit page.

![](../../docs_assets/images/9KWDe5Czfpypc71P2LvHCDxkNYC7Kp_g3A.png)

| Field | Description |
|---|---|
| **Contador** | The meter type. The type tells you whether or not it is a cumulative meter. |
| **Valor** | Cycles recorded in the last reading taken from the asset's meter. |
| **Fecha** | Date on which the last reading of the asset's meter was recorded. |
| **Valor de Partida** | Meter value from which the meter is taken into account for review calculation. For example, if you define a review trigger every 10,000 km and buy a vehicle with 50,000 km, the starting value is 50,000, since the reviews from 0 to 50,000 km do not need to be generated. |
| **Promedio Diario Estimado (Uso)** | Number of hours configured as the estimated daily cycles of the meter. If it is 0, the calculation always works from the Value recorded on the meter. If it is greater than 0, the process estimates the meter value on the calculation date using the formula below. |

Value (Estimated) = Value + ((Difference in days between Date and Calculation Date) x Average Usage)

### Calculation example

Asset with a kilometer meter, 500 km of estimated daily usage, and a last reading of 47,000 km on Feb 1. Its maintenance plan is the following:

![](../../docs_assets/images/X_Smkc-2NKs9_3XVVMGiqjvQEyekcK5ZRA.png)

The diagram shows the calculation logic:

![](../../docs_assets/images/gnKh_KiLCrS6iQKXeY_mfSQArQbyK9fEpQ.png)

1. To generate a review, its trigger must be activated. To check this, the system verifies that the last reading is within the activation range or exceeds it.
2. If it is activated, the system calculates the planning day:
    - **With average daily usage**: it projects from the date of the last reading until the kilometers of the MP intervention are reached (here, 50,000).
    - **Without estimated daily usage**: there is no prior activation range and the system waits for a reading of 50,000 or more.
3. The projected date is compared with the calculation date:
    - **Later than the calculation date**: the review is generated on the projected date.
    - **Earlier than the calculation date**: the review is generated on the day after the calculation date, so planning is always in the future.

![](../../docs_assets/images/AaSqNZI4hz25BOeBOLd27SUBvY7O7djEPA.png)

## GAUGE review calculation

The calculation process takes no action for this type.

GAUGE reviews are generated when out-of-range readings are entered on the assets' non-cumulative meters. If the reading is out of range and an intervention of the asset has a trigger that monitors this event, the corresponding review is generated.

## EVENTS review calculation

The system has an Events register that must be completed for any Event you add.

In each run, the process goes through the Maintenance Plan Events register and checks whether the interventions of the corresponding assets have triggers linked to those events. If so, it generates the corresponding reviews.

All events are marked as handled in each run, whether or not they generated reviews.
