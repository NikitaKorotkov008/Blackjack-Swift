struct Statistic {
    private(set) var wins = 0
    private(set) var loses = 0
    private(set) var draws = 0
    var totalGames: Int {
        return wins + loses + draws
    }
    var winRate: Double {
        if totalGames == 0 {
            return 0
        }
        return Double(wins)/Double(totalGames) * 100
    }
    mutating func record(result: GameResult) {
        switch result {
        case .win:
            wins+=1
        case .lose:
            loses+=1
        case .draw:
            draws+=1
        }
    }
    func showStatistic() {
        print("Всего игр: \(totalGames)")
        print("Побед: \(wins)")
        print("Поражений: \(loses)")
        print("Ничьих: \(draws)")
        print("Процент побед: \(winRate)")
    }
    mutating func reset() {
        wins = 0
        loses = 0
        draws = 0
    }
}
