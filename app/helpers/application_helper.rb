module ApplicationHelper
  def eur(cents)
    number_to_currency(cents.to_i / 100.0, unit: "€", format: "%n %u", separator: ",", delimiter: " ")
  end

  def toast_kind(name)
    name.to_s == "notice" ? "success" : "error"
  end

  def order_status_class(order)
    "status-#{order.status}"
  end
end
