module FeaturesHelper
  def feature_button_class(style = :secondary)
    base = "block w-full rounded-xl py-2.5 text-center text-[0.9375rem] font-medium active:scale-[0.99] transition cursor-pointer"
    style == :primary ? "#{base} bg-accent-600 text-white" : "#{base} bg-stone-100 text-stone-800"
  end
end
