{% macro test_connection () %}
    {% set results = run_query('SELECT CURRENT_USER, CURRENT_DATABASE(), CURRENT_SCHEMA(), CURRENT_DATE') %}
    {{ log('Usuario: ' ~ results.columns[0].values()[0], info=True) }}
    {{ log('Base de datos: ' ~ results.columns[1].values()[0], info=True) }}
    {{ log('Esquema: ' ~ results.columns[2].values()[0], info=True) }}
    {{ log('Fecha: ' ~ results.columns[3].values()[0], info=True) }}

    {% set results = run_query('SELECT * FROM online_retail limit 10') %}
    {{ log('Resultado de la consulta: ' ~ results, info=True) }}
{% endmacro %}