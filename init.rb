plugin_name = :redmine_wiki_lists

%w{
  issue_name_link
  ref_issues
  ref_issues/parser
  ref_projects
  wiki_list
}.each do |file_name|
  require_relative "lib/#{plugin_name}/#{file_name}"
end

Redmine::Plugin.register plugin_name do
  requires_redmine :version_or_higher => '3.4'
  name 'Redmine Wiki Lists plugin'
  author 'Tomohisa Kusukawa'
  description 'wiki macros to display lists of issues.'
  version '0.0.11'
  url 'https://www.r-labs.org/projects/wiki_lists/wiki/Wiki_Lists_en'
  author_url 'https://github.com/tkusukawa/'
end
