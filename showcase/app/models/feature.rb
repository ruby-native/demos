# Copy and order live in config/locales/features.en.yml.
class Feature < Data.define(:key, :group, :title, :summary, :code)
  def self.all
    I18n.t("features").filter_map do |key, attributes|
      new(key: key.to_s, **attributes.slice(*members.excluding(:key))) if attributes.is_a?(Hash) && attributes[:group]
    end
  end

  def self.find(slug)
    all.find { |feature| feature.slug == slug } or raise ActiveRecord::RecordNotFound
  end

  def self.grouped
    all.group_by(&:group)
  end

  def slug
    key.dasherize
  end

  def to_param
    slug
  end
end
