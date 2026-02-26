module FlashMessageHelper
  def flash_message(resource, action)
    key = "league.flash.#{resource}_#{action}"
    I18n.exists?(key) ? I18n.t(key) : I18n.t("league.flash.saved", default: "Saved.")
  end
end
