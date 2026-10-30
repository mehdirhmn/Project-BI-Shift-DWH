select * from(
select * , ROW_NUMBER() over (partition by cst_id order by cst_create_date desc) as flag_last
from bronze.crm_cust_info)t where flag_last != 1
-------------------------------------------------------------------------------------------------
select cst_id,
cst_key,
TRIM(cst_firstname) as cst_firstname,
TRIM(cst_lastname) as cst_lastname,
case when UPPER(TRIM(cst_gndr)) = 'F' then 'Female'
	 when UPPER(TRIM(cst_gndr)) = 'M' then 'Male'
	 Else 'N/A'
	 End cst_gndr,
case when UPPER(TRIM(cst_marital_status)) = 'S' then 'Single'
	 when UPPER(TRIM(cst_marital_status)) = 'M' then 'Married'
	 Else 'N/A'
	 End cst_marital_status,
cst_create_date
from
(
select * , ROW_NUMBER() over (partition by cst_id order by cst_create_date desc) as flag_last
from bronze.crm_cust_info where cst_id is not null )t where flag_last = 1
-------------------------------------------------------------------------------------------------
