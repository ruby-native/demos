[
  { title: "Try every stack", notes: "Turbo, plain, React, Vue. Settings tab switches.", completed: false },
  { title: "Open a task in a modal", notes: "New and Edit are decorated with data-native-context=\"modal\".", completed: false },
  { title: "Break the navigator", notes: "Tap fast, swipe mid-load, submit forms in sheets.", completed: false },
  { title: "Read the research doc", notes: nil, completed: true }
].each { |attrs| Task.find_or_create_by!(title: attrs[:title]) { |t| t.assign_attributes(attrs) } }

AppSetting.current
