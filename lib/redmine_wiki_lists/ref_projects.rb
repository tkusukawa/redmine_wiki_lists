module RedmineWikiLists::RefProjects
  Redmine::WikiFormatting::Macros.register do
    desc 'Displays a list of projects.'
    macro :ref_projects do |obj, args|
      projects = Project.visible.sorted
      content_tag(:ul) do
        safe_join(projects.collect {|project| content_tag(:li, link_to_project(project))})
      end
    end
  end
end
