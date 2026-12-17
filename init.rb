# frozen_string_literal: true

require 'redmine'

Redmine::Plugin.register :rewuu_feedback_forms do
  name 'Rewuu Feedback Forms'
  author 'Rewuu'
  description 'Adds a Rewuu Feedback Forms tab to the project menu and a Rewuu Feedback Forms link to the issue sidebar. Rewuu is AI customer feedback software.'
  version '0.1.0'
  url 'https://rewuu.com'
  author_url 'https://rewuu.com'
  requires_redmine version_or_higher: '5.0.0'

  settings default: { 'feedback_url' => 'https://rewuu.com' },
           partial: 'settings/rewuu_feedback_forms'

  menu :project_menu, :rewuu_feedback_forms,
       'https://rewuu.com',
       caption: :label_rewuu_feedback_forms,
       after: :overview
end

module RewuuFeedbackForms
  # Renders the Rewuu Feedback Forms block in the issue sidebar.
  class Hooks < Redmine::Hook::ViewListener
    render_on :view_issues_sidebar_queries_bottom,
              partial: 'rewuu_feedback_forms/issue_link'
  end
end
