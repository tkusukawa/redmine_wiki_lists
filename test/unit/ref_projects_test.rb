require File.expand_path("../../test_helper", __FILE__)

class RefProjectsTest < Redmine::HelperTest
  include ERB::Util

  fixtures :all

  def test_ref_projects
    User.current = User.find_by_login("jsmith")
    expected = <<~HTML.delete("\n")
      <p><ul>
      <li><a href="/projects/ecookbook">eCookbook</a></li>
      <li><a href="/projects/private-child">Private child of eCookbook</a></li>
      <li><a href="/projects/project6">Child of private child</a></li>
      <li><a href="/projects/subproject1">eCookbook Subproject 1</a></li>
      <li><a href="/projects/subproject2">eCookbook Subproject 2</a></li>
      <li><a href="/projects/onlinestore">OnlineStore</a></li>
      </ul></p>
    HTML
    assert_equal(expected, textilizable("{{ref_projects}}"))
  end
end
