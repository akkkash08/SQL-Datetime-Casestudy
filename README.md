# SQL Date-Time Case Study on Flight Data

A date and time case study on flight data using MySQL. It answers 17 questions on flight traffic, ticket prices and journey durations.

<!--
## Key findings
Fill these from your results, then delete the comment markers.
- Busiest month:
- Weekday with the highest fare:
- Cheapest weekday and time slot for Bangalore to Delhi:
-->

## Dataset

The analysis uses a single table, `flights`, and these columns:

| Column | Description |
|---|---|
| `Airline` | Airline name |
| `Date_of_Journey` | Date of the flight |
| `Source` | Departure city |
| `Destination` | Arrival city |
| `Dep_Time` | Departure time |
| `Duration` | Journey time as text, e.g. `2h 50m` |
| `Total_Stops` | Number of stops |
| `Price` | Ticket price |

Note: Bangalore is spelled `Banglore` in the data, so the queries use that spelling.

## Feature engineering

The raw data keeps date and departure time apart and stores duration as text, so three columns were added:

| New column | How it was built |
|---|---|
| `Dep_DateTime` | Date and departure time combined with `STR_TO_DATE` |
| `Duration_in_Min` | Duration text converted to minutes with `SUBSTRING_INDEX`, `REPLACE` and `CAST` |
| `Arrival` | `Dep_DateTime` plus duration, using `ADDDATE` |

## Questions answered

### Flight traffic
- Month with the most flights (Q1)
- IndiGo flights in each month (Q3)
- Weekend departures from Bangalore (Q5)
- Quarter-wise number of flights for each airline (Q11)

### Arrival and duration
- Arrival time and arrival date of every flight (Q6, Q7)
- Number of flights that arrive on a later date than they depart (Q8)
- Average duration between city pairs (Q9)
- Non-stop flights that depart before midnight and arrive after it (Q10)
- Average duration by number of stops (Q12)
- Longest flight of each airline (Q14)
- City pairs with an average duration above 3 hours (Q15)

### Filtering
- Bangalore to Delhi flights departing between 10 AM and 2 PM (Q4)
- Air India flights from Delhi within a date range (Q13)

### Pricing and time slots
- Highest ticket price on each weekday (Q2)
- Bangalore to Delhi flight count by weekday and 6-hour departure slot (Q16)
- Bangalore to Delhi average fare by weekday and 6-hour departure slot (Q17)

## SQL concepts used
- Date and time functions: `MONTHNAME`, `DAYNAME`, `QUARTER`, `HOUR`, `DATE`, `TIME`, `STR_TO_DATE`, `ADDDATE`, `SEC_TO_TIME`, `TIME_FORMAT`
- String functions: `CONCAT`, `SUBSTRING_INDEX`, `REPLACE`
- `CASE WHEN`, conditional aggregation and CTEs
- `GROUP BY`, `HAVING` and `ORDER BY`
- `ALTER TABLE` and `UPDATE`

## How to run
1. Create a database in MySQL.
2. Import the flight data into a table named `flights`.
3. Run `flights_case_study.sql` from top to bottom. Later queries use the columns added at Q6.
