select 
    sum(payment_amount) as total_payment_amount
from {{ ref('stg_stripe_payment') }}
where payment_status = 'success'