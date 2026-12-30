module RedmineWikiLists::RefProjects
  Redmine::WikiFormatting::Macros.register do
    desc "Displays a list of projects.\n\n" +
         "  {{ref_projects}}\n" +
         "  {{ref_projects(-c)}} -- subprojects of the current project\n" +
         "  {{ref_projects(-p=NAME)}} -- subprojects of the project\n" +
         "  {{ref_projects(-i=IDENTIFIER)}} -- subprojects of the project\n" +
         "  {{ref_projects(-o)}} -- public projects only\n" +
         "  {{ref_projects(-0)}} -- no display if no projects"

    macro :ref_projects do |obj, args|
      projects = Project.visible.sorted
      hide_empty = false
      args.each do |arg|
        case arg.strip
        when "-c"
          projects = projects.where(parent_id: obj.project.id)
        when /\A-p=(.+)\z/
          projects = projects.where(parent_id: Project.find_by_name!($1.strip).id)
        when /\A-i=(.+)\z/
          projects = projects.where(parent_id: Project.find_by_identifier!($1.strip).id)
        when "-o"
          projects = projects.where(is_public: true)
        when "-0"
          hide_empty = true
        else
          raise "unknown option: #{arg}"
        end
      end
      if hide_empty && projects.empty?
        ""
      else
        content_tag(:ul) do
          safe_join(projects.collect {|project| content_tag(:li, link_to_project(project))})
        end
      end
    end
  end
end
