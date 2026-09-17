module ShotsHelper
  # SF Symbol to Material name for the icons the shot URLs use. The gem
  # resolves per platform, and an SF Symbol name renders as a missing glyph
  # box on Android.
  ANDROID_ICONS = {
    "plus" => "add",
    "pencil" => "edit",
    "trash" => "delete",
    "tray" => "inbox",
    "archivebox" => "archive",
    "ellipsis.circle" => "more_vert",
    "checkmark.circle" => "check_circle",
    "square.and.arrow.up" => "share",
    "rectangle.portrait.and.arrow.right" => "logout"
  }.freeze

  def shot?(name) = params[name].present?

  def shot_value(name) = params[name].presence

  def shot_list(name) = shot_value(name).to_s.split(",").map(&:strip).reject(&:empty?)

  # One menu item per comma-separated entry: "Title", "Title:icon", or
  # "Title:icon!" for a destructive one.
  def shot_menu_items(name)
    shot_list(name).map do |entry|
      destructive = entry.end_with?("!")
      title, icon = entry.delete_suffix("!").split(":", 2)
      { title: title, icon: icon.presence, destructive: destructive }
    end
  end

  def shot_icons(icon)
    return nil if icon.blank?
    { ios: icon, android: ANDROID_ICONS.fetch(icon, icon) }
  end

  # Segment 0 lists everything; later ones narrow to a single row, so switching
  # is visibly a filter rather than a relabel.
  def shot_segment_rows(todos, index)
    return todos if index.zero?

    [ todos[(index - 1) % todos.size] ]
  end

  def shot_navbar? = %i[navbar segments button share submit menu title_menu].any? { |name| shot?(name) }
end
