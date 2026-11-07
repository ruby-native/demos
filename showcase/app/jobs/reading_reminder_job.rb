class ReadingReminderJob < ApplicationJob
  def perform(user)
    return if user.push_devices.none?

    notification_for(user).deliver_later_to(user.push_devices)
  end

  private

  def notification_for(user)
    book = user.books.currently_reading.order(updated_at: :desc).first
    return ApplicationPushNotification.new(title: copy(:fallback_title), body: copy(:fallback_body), data: { path: "/discover" }) unless book

    body = book.current_page.to_i.positive? ? copy(:reminder_body, page: book.current_page, title: book.title) : copy(:reminder_body_unstarted, title: book.title)
    ApplicationPushNotification.new(title: copy(:reminder_title), body: body, data: { path: Rails.application.routes.url_helpers.book_path(book) })
  end

  def copy(key, **options)
    I18n.t("features.push_notifications.#{key}", **options)
  end
end
