
    

    create  table
      "northwind"."main_warehouse"."dim_employee__dbt_tmp"
  
    
    as (
      select distinct
  row_number() over (order by id)            as employee_key,
  id                                         as employee_id,
  company,
  last_name,
  first_name,
  email_address,
  job_title,                   
  business_phone,                
  home_phone,                
  mobile_phone,               
  fax_number,                   
  address,               
  city,                 
  state_province,                    
  zip_postal_code,                    
  country_region,                    
  web_page,                   
  notes,                     
  attachments
from"northwind"."raw"."employees"
    );
    
  