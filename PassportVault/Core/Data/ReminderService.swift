//
//  ReminderService.swift
//  PassportVault
//
//  Created by samita mandwe on 5/28/26.
//
import UserNotifications

final class ReminderService {

    func requestPermission() {
        UNUserNotificationCenter.current()
            .requestAuthorization(options: [.alert, .sound, .badge]) { _, _ in }
    }

    func scheduleReminder(title: String,
                          body: String,
                          date: Date) {

        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body

        let components = Calendar.current.dateComponents([
            .year,
            .month,
            .day,
            .hour,
            .minute
        ], from: date)

        let trigger = UNCalendarNotificationTrigger(dateMatching: components,
                                                    repeats: false)

        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request)
    }
}
