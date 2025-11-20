require "rails/generators/base"

class TableScaffoldGenerator < Rails::Generators::NamedBase
  source_root File.expand_path("templates", __dir__)
  argument :attributes, type: :array, default: [], banner: "field:type field:type"

  def create_scaffold
    generate "scaffold", "#{name} #{attributes.map(&:original_string).join(' ')}"
  end

  def copy_view_files
    template "index.html.erb.tt", "app/views/#{plural_name}/index.html.erb", force: true
    template "show.html.erb.tt", "app/views/#{plural_name}/show.html.erb", force: true
    template "new.html.erb.tt", "app/views/#{plural_name}/new.html.erb", force: true
    template "edit.html.erb.tt", "app/views/#{plural_name}/edit.html.erb", force: true
    template "_form.html.erb.tt", "app/views/#{plural_name}/_form.html.erb", force: true
    template "partial.html.erb.tt", "app/views/#{plural_name}/_#{singular_name}.html.erb", force: true
  end
end