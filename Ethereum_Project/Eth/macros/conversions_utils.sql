{% macro ethereum_conversion(col_name) %}
    sum( {{col_name}} )/1e18

{% endmacro %}


{% macro stablecoin_conversion(col_name) %}
    sum( {{col_name}} )/1e6

{% endmacro %}


{% macro conversion(col_name, factor) %}
    sum( {{col_name}} )/1e{{ factor}}

{% endmacro %}