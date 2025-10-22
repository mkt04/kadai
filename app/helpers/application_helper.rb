module ApplicationHelper
  def flash_css(type)
    case type
    when "notice" then "text-notice"
    when "alert" then "text-alert"
    else ""
    end
  end
end
