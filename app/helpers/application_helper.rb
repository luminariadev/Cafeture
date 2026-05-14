module ApplicationHelper
  def rupiah(value)
    number_to_currency(value, unit: "Rp ", precision: 0, delimiter: ".")
  end

  def nav_link(label, path)
    active = current_page?(path)
    classes = [
      "flex items-center justify-center rounded-lg px-3 py-2 text-sm font-semibold transition md:justify-start",
      active ? "bg-emerald-700 text-white shadow-sm" : "text-slate-600 hover:bg-slate-100 hover:text-slate-950"
    ].join(" ")

    link_to label, path, class: classes
  end

  def product_image_source(product)
    return product.image if product.image.attached?

    category = product.category.name.parameterize
    "/product-images/#{category}.svg"
  end
end
