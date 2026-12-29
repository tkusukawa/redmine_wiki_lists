module RedmineWikiLists::RefProjects
  Redmine::WikiFormatting::Macros.register do
    desc "Displays a list of projects.\n\n" +
         "  {{ref_projects}}\n" +
         "  {{ref_projects(-c)}} -- subprojects of the current project\n" +
         "  {{ref_projects(-p=NAME)}} -- subprojects of the project\n" +
         "  {{ref_projects(-i=IDENTIFIER)}} -- subprojects of the project"

    macro :ref_projects do |obj, args|
      projects = Project.visible.sorted
      args.each do |arg|
        case arg.strip
        when "-c"
          parent = obj.project
        when /\A-p=(.+)\z/
          parent = Project.find_by_name($1.strip)
        when /\A-i=(.+)\z/
          parent = Project.find_by_identifier($1.strip)
        else
          raise "unknown option: #{arg}"
        end
        raise "project not found: #{arg}" if parent.nil?
        projects = projects.where(parent_id: parent.id)
      end
      content_tag(:ul) do
        safe_join(projects.collect {|project| content_tag(:li, link_to_project(project))})
      end
    end
  end
end
