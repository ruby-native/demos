module FeaturesHelper
  # The Features tab shows a dot until it's visited, once per app launch.
  def features_tab_dot?
    !cookies[:features_visited]
  end

  def feature_link_path(feature)
    feature.key == "forms" ? new_form_features_path : feature_path(feature)
  end

  def feature_button_class(style = :secondary)
    base = "block w-full rounded-xl py-2.5 text-center text-[0.9375rem] font-medium active:scale-[0.99] transition cursor-pointer"
    style == :primary ? "#{base} bg-accent-600 text-white" : "#{base} bg-stone-100 text-stone-800"
  end

  # Not t("."): inside the "Try it" block that resolves against the _demo partial.
  def feature_t(key, **options)
    t("features.#{@feature.key}.#{key}", **options)
  end
end
