require File.expand_path("../../test_helper", __FILE__)

class RefProjectsTest < Redmine::HelperTest
  include ERB::Util

  fixtures :all

  def test_no_args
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

  def test_subprojects_of_current_project
    User.current = User.find_by_login("jsmith")
    expected = <<~HTML.delete("\n")
      <p><ul>
      <li><a href="/projects/private-child">Private child of eCookbook</a></li>
      <li><a href="/projects/subproject1">eCookbook Subproject 1</a></li>
      <li><a href="/projects/subproject2">eCookbook Subproject 2</a></li>
      </ul></p>
    HTML
    assert_equal(expected, textilizable("{{ref_projects(-c)}}", :object => WikiPage.find(1).content))
  end

  def test_subprojects_by_name
    User.current = User.find_by_login("jsmith")
    expected = <<~HTML.delete("\n")
      <p><ul>
      <li><a href="/projects/private-child">Private child of eCookbook</a></li>
      <li><a href="/projects/subproject1">eCookbook Subproject 1</a></li>
      <li><a href="/projects/subproject2">eCookbook Subproject 2</a></li>
      </ul></p>
    HTML
    assert_equal(expected, textilizable("{{ref_projects(-p=eCookbook)}}"))
  end

  def test_subprojects_by_identifier
    User.current = User.find_by_login("jsmith")
    expected = <<~HTML.delete("\n")
      <p><ul>
      <li><a href="/projects/private-child">Private child of eCookbook</a></li>
      <li><a href="/projects/subproject1">eCookbook Subproject 1</a></li>
      <li><a href="/projects/subproject2">eCookbook Subproject 2</a></li>
      </ul></p>
    HTML
    assert_equal(expected, textilizable("{{ref_projects(-i=ecookbook)}}"))
  end

  def test_public_only
    User.current = User.find_by_login("jsmith")
    expected = <<~HTML.delete("\n")
      <p><ul>
      <li><a href="/projects/ecookbook">eCookbook</a></li>
      <li><a href="/projects/project6">Child of private child</a></li>
      <li><a href="/projects/subproject1">eCookbook Subproject 1</a></li>
      <li><a href="/projects/subproject2">eCookbook Subproject 2</a></li>
      </ul></p>
    HTML
    assert_equal(expected, textilizable("{{ref_projects(-o)}}"))
  end

  def test_no_display_if_no_projects
    User.current = User.find_by_login("jsmith")
    assert_equal("<p></p>", textilizable("{{ref_projects(-i=onlinestore, -0)}}"))
  end
end
