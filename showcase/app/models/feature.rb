class Feature < Data.define(:slug, :title, :summary, :group, :code)
  def self.all
    ALL
  end

  def self.find(slug)
    ALL.find { |feature| feature.slug == slug } or raise ActiveRecord::RecordNotFound
  end

  def self.grouped
    ALL.group_by(&:group)
  end

  def to_param
    slug
  end

  Doc = Data.define(:title, :summary, :url)

  DOCS = [
    Doc.new(
      title: "OAuth",
      summary: "Sign in with Google, GitHub, and other providers through the system browser.",
      url: "https://rubynative.com/docs/oauth"
    ),
    Doc.new(
      title: "In-app purchases",
      summary: "Subscriptions and one-time purchases through the App Store and Google Play.",
      url: "https://rubynative.com/docs/in-app-purchases"
    ),
    Doc.new(
      title: "Push notifications",
      summary: "Register devices and send notifications from your Rails app.",
      url: "https://rubynative.com/docs/push-notifications"
    )
  ].freeze

  ALL = [
    new(
      slug: "navbar", group: "Navigation",
      title: "Navbar buttons and menus",
      summary: "Native buttons on either side of the bar, with dropdown menus.",
      code: <<~ERB
        <%= native_navbar_tag "Navbar" do |navbar| %>
          <% navbar.button "Info", icon: "info.circle", click: "#info", position: :leading %>
          <% navbar.button "More", icon: "ellipsis.circle" do |menu| %>
            <% menu.item "Edit", href: edit_path, icon: "pencil" %>
            <% menu.share_item %>
            <% menu.item "Delete", click: "#delete", destructive: true %>
          <% end %>
        <% end %>
      ERB
    ),
    new(
      slug: "title-menu", group: "Navigation",
      title: "Title menu",
      summary: "Turn the navbar title into a dropdown, like a sort picker.",
      code: <<~ERB
        <%= native_navbar_tag do |navbar| %>
          <% navbar.button position: :title do |menu| %>
            <% menu.item "Newest", href: "?sort=newest", selected: true %>
            <% menu.item "Oldest", href: "?sort=oldest" %>
          <% end %>
        <% end %>
      ERB
    ),
    new(
      slug: "segments", group: "Navigation",
      title: "Segmented control",
      summary: "A native segmented control centered in the navbar.",
      code: <<~ERB
        <%= native_navbar_tag do |navbar| %>
          <% navbar.segment "Fiction", href: "?shelf=fiction", selected: true %>
          <% navbar.segment "Nonfiction", href: "?shelf=nonfiction" %>
        <% end %>
      ERB
    ),
    new(
      slug: "root", group: "Navigation",
      title: "Root pages",
      summary: "Land a page with nothing behind it and no back button.",
      code: <<~ERB
        <%= native_presentation_tag :root %>
      ERB
    ),
    new(
      slug: "pull-to-refresh", group: "Navigation",
      title: "Pull to refresh",
      summary: "On for every page by default. Turn it off where it gets in the way.",
      code: <<~ERB
        <%= native_navbar_tag "Map", pull_to_refresh: false %>
      ERB
    ),
    new(
      slug: "external-links", group: "Navigation",
      title: "External links",
      summary: "Links to other sites open in an in-app browser.",
      code: <<~ERB
        <%= link_to "Ruby Native", "https://rubynative.com", target: "_blank" %>
      ERB
    ),
    new(
      slug: "toasts", group: "Feedback",
      title: "Toasts",
      summary: "Transient native messages that float above everything.",
      code: <<~ERB
        <%= native_toast_tag flash[:notice] %>

        <script>
          RubyNative.toast({ message: "Saved.", appearance: "system" })
        </script>
      ERB
    ),
    new(
      slug: "haptics", group: "Feedback",
      title: "Haptics",
      summary: "Taps you can feel on buttons, links, and form submissions.",
      code: <<~ERB
        <%= button_to "Delete", book, method: :delete,
              data: native_haptic_data(:warning) %>

        <script>RubyNative.haptic("selection")</script>
      ERB
    ),
    new(
      slug: "review", group: "Feedback",
      title: "App Store reviews",
      summary: "Ask for a rating at a happy moment. The system decides when to show it.",
      code: <<~ERB
        <%= native_review_tag %>

        <script>RubyNative.requestReview()</script>
      ERB
    ),
    new(
      slug: "badges", group: "Feedback",
      title: "Badges",
      summary: "Counts on a tab and on the app icon.",
      code: <<~ERB
        <%= native_badge_tag(tab: @unread_count, home: @unread_count) %>

        <script>RubyNative.setBadge({ tab: 3, home: 3 })</script>
      ERB
    ),
    new(
      slug: "menus", group: "Controls",
      title: "Anchored menus",
      summary: "A native menu that pops out of any element on the page.",
      code: <<~ERB
        <span id="status-pill">Want to read</span>

        <%= native_menu_tag anchor: "#status-pill" do |menu| %>
          <% menu.item "Start reading", click: "#start-reading" %>
          <% menu.item "Mark as finished", click: "#finish" %>
        <% end %>
      ERB
    ),
    new(
      slug: "fab", group: "Controls",
      title: "Floating action button",
      summary: "One primary action that floats above the content.",
      code: <<~ERB
        <%= native_fab_tag icons: { ios: "plus", android: "add" },
              href: new_book_path, color: :tint %>
      ERB
    ),
    new(
      slug: "share", group: "Controls",
      title: "Share sheet",
      summary: "The system share sheet, from the navbar or a menu.",
      code: <<~ERB
        <%= native_navbar_tag "Share" do |navbar| %>
          <% navbar.share_button url: book_url(@book) %>
        <% end %>
      ERB
    ),
    new(
      slug: "forms", group: "Forms and input",
      title: "Forms",
      summary: "A native Save button, and back skips the form after you submit.",
      code: <<~ERB
        <%= native_form_tag %>
        <%= native_navbar_tag "New note" do |navbar| %>
          <% navbar.submit_button title: "Save" %>
        <% end %>
      ERB
    ),
    new(
      slug: "keyboard", group: "Forms and input",
      title: "Keyboard toolbar",
      summary: "Hide the iOS previous, next, and Done bar above the keyboard.",
      code: <<~ERB
        <%= native_keyboard_tag(toolbar: false) %>
      ERB
    ),
    new(
      slug: "scanner", group: "Forms and input",
      title: "Barcode scanner",
      summary: "Scan a barcode or QR code straight into a field.",
      code: <<~ERB
        <%= text_field_tag :code, nil, id: "code" %>
        <%= native_scan_button_tag "Scan", target: "#code" %>
      ERB
    ),
    new(
      slug: "uploads", group: "Forms and input",
      title: "Photo uploads",
      summary: "File inputs open the native camera and photo picker.",
      code: <<~ERB
        <%= form.file_field :cover, accept: "image/*" %>
      ERB
    ),
    new(
      slug: "device", group: "Device",
      title: "Device info",
      summary: "Know when you're in the app, on which platform and version.",
      code: <<~ERB
        <% if native_app? %>
          <%= native_platform %> <%= native_os_version %>
          Shelf <%= native_app_version %> (<%= native_app_build %>)
        <% end %>
      ERB
    )
  ].freeze
end
