module ApplicationHelper
  def format_date(date)
    return "-" if date.blank?
    I18n.l(date, format: :league)
  end

  def user_display_name(user)
    return "Account" if user.blank? || user.email.blank?
    part = user.email.split("@").first
    part.present? ? part.capitalize : "Account"
  end
end
