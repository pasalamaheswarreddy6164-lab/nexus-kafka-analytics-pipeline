{% snapshot customer_snapshot %}

{{
  config(
    target_schema='NEXUSSCHEMA',
    unique_key='customer_id',
    strategy='timestamp',
    updated_at='update_time'
  )
}}

SELECT * FROM {{ ref('stg_customer_updates') }}

{% endsnapshot %}