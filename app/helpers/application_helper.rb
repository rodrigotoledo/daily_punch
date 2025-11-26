module ApplicationHelper
  def nav_link_class(path, base_classes: "rounded-md px-3 py-2 text-sm font-medium transition")
    active = request.path == path
    active_classes = "bg-gray-800 text-green-400"
    inactive_classes = "text-gray-300 hover:bg-gray-800 hover:text-white"

    "#{base_classes} #{active ? active_classes : inactive_classes}"
  end

  def mobile_nav_link_class(path)
    nav_link_class(path, base_classes: "block rounded-md px-3 py-2 text-base font-medium")
  end
end
