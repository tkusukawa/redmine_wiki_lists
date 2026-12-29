require File.expand_path("../../test_helper", __FILE__)

class RefIssuesTest < Redmine::IntegrationTest
  fixtures :all

  def test_custom_query_name
    WikiContent.find(1).update!(:text => "{{ref_issues(-q=Open issues by priority and tracker)}}")
    get("/projects/ecookbook/wiki")
    # The query shows only open issues. #1 is open and #8 is closed.
    assert_select("table.issues tr#issue-1")
    assert_select("table.issues tr#issue-8", 0)
  end

  def test_custom_query_name_with_quote
    WikiContent.find(1).update!(:text => "{{ref_issues(-q=x' OR '1'='1)}}")
    get("/projects/ecookbook/wiki")
    assert_select("div.flash.error", :text => /can not find CustomQuery Name:'x' OR '1'='1'/)
  end
end
