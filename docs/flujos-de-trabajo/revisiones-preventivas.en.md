# Preventive reviews

## What is review calculation

In an asset maintenance management system, the purpose of review calculation (RC) is to generate the work orders needed to carry out the preventive maintenance plans established for an organization's assets. This process focuses on scheduling and coordinating maintenance activities before problems occur, with the goal of maximizing the reliability, availability, and performance of assets.

For more information on defining maintenance plans, see [Maintenance plans](planes-de-mantenimiento.md).

!!! note "Note"
    We use the term Review to refer to the Planned Job of a given intervention of a maintenance plan assigned to an Asset.

!!! warning "Prerequisite"
    For the preventive reviews of assets to be calculated, the assets must be in Active status. The process does not handle assets in Blocked or Decommissioned status.

## Manual execution

To run the review calculation manually, you can do so from the processes available in the asset planner:

![](../../docs_assets/images/39rKKzU9nvjLQVf1fJyIM9Xgz5HyqTELEg.png)

- **Calcular por fecha**: asks you to specify a *calculation date* and runs the calculation based on that date.
- **Calcular al Periodo**: asks you to specify a start date and an end date. In this case, it runs the calculation for each of the dates within the period, one after another in ascending order.

## Related parameters

You can configure whether to exclude days of the week so that, if the planning date of the reviews falls on those days, the next enabled day is used.

!!! example "Example"
    In the example, we exclude Saturday and Sunday:

    ![](../../docs_assets/images/lCVpCwNyTtL4oru74hwBNt9C-T-3-0mTUw.png)

## DATE review calculation

The date-type calculation to generate Review X is based on locating the last date of that intervention and applying the defined frequency to it to obtain the date of the next planned job or next review.

![](../../docs_assets/images/qIeO5lZa_Brr-Aj0T5jy6wPO6fEIOJCIrw.png)

!!! warning "Commissioning date"
    When there is no review record yet for an intervention, the calculation takes the asset's commissioning date as the initial date. Therefore, if we do not fill in this field, the review calculations for that asset will never start.

## Calculation date

The calculation date is the date you specify when running the review calculation process.

The calculation date should be understood as the date from which we want to obtain the date of the asset's next review. This prevents jobs from being planned in the past. Therefore, its usual use is to run the calculation as of the current date and on a regular basis. If reviews have not been calculated for some time and some are pending generation, when they are calculated they are generated as of the calculation date and not in the past.

The calculation date also establishes when the triggers of each maintenance plan intervention must be activated and, based on that activation, generate reviews on the corresponding dates according to the maintenance plan configuration.

To clarify this concept, see the following diagram:

![](../../docs_assets/images/E6jl5gnS6ctafj0tPbRicUV84c1zcSZqgw.png)

In this case, it is the current date and we run the review calculation process with a calculation date of the following day.

Based on that calculation date, we go through the maintenance plans to see whether that calculation date activates any trigger. We reach the review shown in the diagram and follow this logic:

1. We see that it has a weekly frequency and that the previous review was carried out last Friday (WO2).
2. Therefore, the next review, WO3, falls on the Friday after WO2.
3. Now we check whether we need to generate WO3 now or wait.
4. The *days before planning* in the trigger is 2. That means we want to generate WO3 whenever the calculation date is at least 2 days before the date of WO3.
5. Therefore, when the calculation date reaches or passes the Wednesday before the Friday (the expected date of WO3), WO3 is generated in the system.

## COUNTER review calculation

The counter-type calculation to generate Review X is based on the readings recorded on the asset's meters and the average usage defined on each meter.

From the Asset edit page, you can see the different meters assigned to the asset.

![](../../docs_assets/images/9KWDe5Czfpypc71P2LvHCDxkNYC7Kp_g3A.png)

Here we see:

| Field | Description |
|---|---|
| **Contador** | The meter type. Depending on the meter type, we know whether or not it is a cumulative meter. |
| **Valor** | Cycles recorded in the last reading taken from the asset's meter. |
| **Fecha** | Date on which the last reading of the asset's meter was recorded. |
| **Valor de Partida** | Meter value from which we start taking the meter into account for review calculation. For example, if we define a review trigger every 10,000 km and we buy a vehicle with 50,000 km, the starting value is 50,000, since the reviews from 0 to 50,000 km no longer need to be generated. |
| **Promedio Diario Estimado (Uso)** | Number of hours configured as the estimated daily cycles of the meter. This value is important in the counter-type review calculation because, if it is 0, the calculation always works from the Value recorded on the meter. If we enter a Usage > 0, the process calculates what value the meter will have on the calculation date using the following formula (see below). |

Value (Estimated) = Value + ((Difference in days between Date and Calculation Date) x Average Usage)

!!! example "Example"
    Asset with a kilometer meter, 500 km of estimated daily usage, and a last meter reading recorded of 47,000 km on Feb 1. The asset has the following maintenance plan:

    ![](../../docs_assets/images/X_Smkc-2NKs9_3XVVMGiqjvQEyekcK5ZRA.png)

The following diagram shows the calculation logic:

![](../../docs_assets/images/gnKh_KiLCrS6iQKXeY_mfSQArQbyK9fEpQ.png)

1. To launch review generation, the review trigger must always be activated, and to determine this we check that the last reading is within the activation range or exceeds it.
2. If so, we then calculate on which day we need to plan the review. To do this, if we have average daily usage, we project it from the date of the last reading to see when it reaches the kilometers specified in the MP intervention (in our case, 50,000). If there is no estimated daily usage, there is no prior activation range and the system waits until there is a reading of 50,000 or more.
3. With that projected date, we check whether it is later than the calculation date; if so, we generate the review on that date. If it is earlier than the calculation date, we generate the review on the day after the calculation date, fulfilling the premise of planning in the future and planning from the calculation date. As follows:

![](../../docs_assets/images/AaSqNZI4hz25BOeBOLd27SUBvY7O7djEPA.png)

## GAUGE review calculation

In this case, the calculation process takes no action.

GAUGE reviews are run based on out-of-range readings entered on the assets' non-cumulative meters.

When a reading is recorded on the meter, if it is an out-of-range reading and there is a trigger in the asset's interventions that monitors this event, the corresponding review is generated.

## EVENTS review calculation

The system has an Events register that we must complete for any Event we add to the system.

During the calculation process, the Maintenance Plan Events register is traversed and the system checks whether there are triggers linked to those events in the interventions of the corresponding assets.

In that case, the reviews corresponding to the events are generated.

In each review calculation run, all events are marked as handled, whether or not they generated reviews.
