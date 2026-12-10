--creating variable 

-- {% set var_name="datchu"%}
-- {{var_name}}

--for loop
{% set apples=["jelly","jam","fuji"] %}
{% for i in apples %}
    {{i}}
{% endfor %}

--if condition
{% for i in apples%}
    {%if i!="jelly"%}
        {{i}}
    {%else%}
        {{i}} is not allowed
    {%endif%}
{% endfor %}
