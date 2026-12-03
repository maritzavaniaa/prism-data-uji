class ContactService
  DEFAULT_LOCALE = "id"
  MAX_RETRIES = 3

  def initialize
    @name = "Gilang"
    @email = "gilang.prakoso.uji@outlook.com"
    @enabled = true
  end

  def enabled?
    @enabled
  end

  def contact_name
    @name
  end
end
