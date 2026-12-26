enum nums: String, CaseIterable {
    case two = "2", three = "3", four = "4", five = "5", six = "6", seven = "7", eight = "8", nine = "9", ten = "10"
    case Jack = "J", queen = "Q", King = "K", Tuz = "A"
    var point: Int {
        switch self {
        case .two:
            return 2
        case .three:
            return 3
        case .four:
            return 4
        case .five:
            return 5
        case .six:
            return 6
        case .seven:
            return 7
        case .eight:
            return 8
        case .nine:
            return 9
        case .ten:
            return 10
        case .Jack:
            return 10
        case .queen:
            return 10
        case .King:
            return 10
        case .Tuz:
            return 11
        }
    }
    var isTuz: Bool {
        if self == .Tuz {
            return true
        } else {
            return false
        }
    }
}
