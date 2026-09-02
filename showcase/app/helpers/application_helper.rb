module ApplicationHelper
  # The build and OS parts are nil on apps built before the User-Agent carried
  # them, so each piece has to survive being missing on its own.
  def platform_version_line
    return "Shelf on the web" unless native_app?

    app = ["Shelf", native_app_version, ("(#{native_app_build})" if native_app_build)].compact.join(" ")
    os = [native_platform == "android" ? "Android" : "iOS", native_os_version].compact.join(" ")
    "#{app} on #{os}"
  end
end
