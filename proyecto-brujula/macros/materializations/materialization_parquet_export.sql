{% materialization parquet_export, adapter='duckdb' %}
    {% set target_relation = this.incorporate(type='table') %}
    {% set existing_relation = load_relation(this) %}
    {% set output_path = config.meta_require('export_path') %}
    {% set sql = model['compiled_code'] %}

    {{ run_hooks(pre_hooks) }}

    {% if existing_relation is not none %}
        {% do adapter.drop_relation(existing_relation) %}
    {% endif %}

    {% call statement('main') %}
        {{ create_table_as(False, target_relation, sql) }}
    {% endcall %}

    {% call statement('export') %}
        COPY {{ target_relation }} TO '{{ output_path }}'
            (FORMAT PARQUET, OVERWRITE_OR_IGNORE TRUE)
    {% endcall %}

    {{ run_hooks(post_hooks) }}
    {% do persist_docs(target_relation, model) %}
    {{ return({'relations': [target_relation]}) }}
{% endmaterialization %}
