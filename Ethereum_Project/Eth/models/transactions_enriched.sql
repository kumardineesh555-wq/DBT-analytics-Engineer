SELECT 
    t.hash,
    t.block_number,
    t.date,
    t.from_address,
    t.to_address,
    t.value,
    t.receipt_contract_address,
    t.input,
    tt.token_transfer_count,

    case 
        when t.receipt_contract_address != '' then 'contract creation'
        when tt.transaction_hash is not null then 'token_transfer'
        when t.input = '0x' and t.value>0 then 'plain eth transfer'
    else 'other'
    end as transaction_category
FROM {{ source( 'Eth', 'TRANSACTIONS' ) }} t

left join (
    select transaction_hash,
        count(*) as token_transfer_count
    from {{ source('Eth','TOKEN_TRANSFERS') }}
    group by transaction_hash
) tt
on t.hash = tt.transaction_hash

