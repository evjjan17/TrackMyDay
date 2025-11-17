import Foundation
import SwiftUI

struct Event: Identifiable, Hashable {
    let id: Int
    let type: EventType
}

enum EventType: Hashable {
    case wakeup(Date)
    case sleep(Date)
    case nap(start: Date, end: Date)
    case arriveAtWork(Date)
    case leaveWork(Date)
    case eat(Date)
}

extension Event {
    var description: String {
        switch self.type {
        case .arriveAtWork(let date):
            "Arrived at work at \(date.hhmm)"
        case .leaveWork(let date):
            "Left work at \(date.hhmm)"
        case .eat(let date):
            "Ate at \(date.hhmm)"
        case .nap(start: let start, end: let end):
            "Napped from \(start.hhmm) to \(end.hhmm)"
        case .wakeup(let date):
            "Woke up at \(date.hhmm)"
        case .sleep(let date):
            "Fell asleep at \(date.hhmm)"
        }
    }
}

extension [Event] {
    static let preview = [
        Event(
            id: 0,
            type: .wakeup(Calendar.current.date(bySettingHour: 5, minute: 30, second: 0, of: .now)!)
        ),
        Event(
            id: 1,
            type: .eat(Calendar.current.date(bySettingHour: 6, minute: 0, second: 0, of: .now)!)
        ),
        Event(
            id: 2,
            type: .arriveAtWork(Calendar.current.date(bySettingHour: 8, minute: 30, second: 0, of: .now)!)
        ),
        Event(
            id: 3,
            type: .eat(Calendar.current.date(bySettingHour: 11, minute: 0, second: 0, of: .now)!)
        ),
        Event(
            id: 4,
            type: .leaveWork(Calendar.current.date(bySettingHour: 15, minute: 0, second: 0, of: .now)!)
        ),
        Event(
            id: 5,
            type: .eat(Calendar.current.date(bySettingHour: 16, minute: 0, second: 0, of: .now)!)
        ),
        Event(
            id: 6,
            type: .nap(
                start: Calendar.current.date(bySettingHour: 16, minute: 30, second: 0, of: .now)!,
                end: Calendar.current.date(bySettingHour: 17, minute: 30, second: 0, of: .now)!
            )
        ),
        Event(
            id: 7,
            type: .eat(Calendar.current.date(bySettingHour: 20, minute: 0, second: 0, of: .now)!)
        ),
        Event(
            id: 8,
            type: .sleep(Calendar.current.date(bySettingHour: 22, minute: 0, second: 0, of: .now)!)
        ),
    ]
}

extension Date {
    var hhmm: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: self)
    }
}
