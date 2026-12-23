select unique_id
from {{ info_schema('models') }}
where original_file_path like 'models/marts/%'
  and coalesce(trim(description), '') = ''
