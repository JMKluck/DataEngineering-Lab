# For each city type, calculate the average age and average rating of 
# delivery persons operating in that city type. Count each delivery 
# person only once per city type.

# Round the average age and average rating to 2 decimal places.

# The output DataFrame should contain the columns: city_type, 
# avg_age, avg_rating.

# dim_delivery_person_grubhub_python
# Delivery_person_ID 	
# Delivery_person_Age 	
# Delivery_person_Rating

# dim_restaurants_grubhub_python
# restaurant_ID 	
# restaurant_name 	
# restaurant_cuisine_offered

# fact_orders_grubhub_python

# order_id 	
# order_date 	
# order_time 	
# order_picked_time 	
# order_type 	
# delivery_duration 	
# weather_condition 	
# road_traffic 	
# is_festival 	
# city_type 	
# Delivery_person_ID 	
# Restaurant_ID 	

# Expected output
#       city_type  avg_age  avg_rating
# 0  Metropolitian    31.52        4.64
# 1     Semi-Urban    35.00        4.30
# 2          Urban    31.77        4.68


df = fact_orders_grubhub_python.merge(
    dim_delivery_person_grubhub_python,
    on='Delivery_person_ID'
)

# Count each delivery person only once per city type
df = df.drop_duplicates(
    subset=['city_type', 'Delivery_person_ID']
)

# Calculate average age and rating for each city type
df = df.groupby('city_type').agg({
    'Delivery_person_Age': 'mean',
    'Delivery_person_Ratings': 'mean'
}).reset_index()

# Round values to 2 decimal places
df['Delivery_person_Age'] = df['Delivery_person_Age'].round(2)
df['Delivery_person_Ratings'] = df['Delivery_person_Ratings'].round(2)

# Rename columns
df.rename(columns={
    'Delivery_person_Age': 'avg_age',
    'Delivery_person_Ratings': 'avg_rating'
}, inplace=True)

print(df)