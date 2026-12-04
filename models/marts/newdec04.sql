select customer_id, customer_name
from {{ ref("decem04")}}
where customer_id=2