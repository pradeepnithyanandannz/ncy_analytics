{#
    By default dbt concatenates the target schema + custom schema
    (e.g. DEV_SILVER). For this project we want clean, explicit
    schemas: BRONZE / SILVER / GOLD regardless of target.
#}

{% macro generate_schema_name(custom_schema_name, node) -%}

    {%- set default_schema = target.schema -%}
    {%- if custom_schema_name is none -%}

        {{ default_schema }}

    {%- else -%}

        {{ custom_schema_name | trim | upper }}

    {%- endif -%}

{%- endmacro %}
