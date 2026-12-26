import Foundation

class BlackjackGame {
    private let player: Player
    private let dealer: Dealer
    private let deck: Deck
    private var statistic: Statistic
    private var roundNumber: Int = 0
    init(playerName: String) {
        self.player = Player(name: playerName)
        self.dealer = Dealer(name: "Дилер")
        self.deck = Deck()
        self.statistic = Statistic()
    }
    func start() {
        while true {
            print("1 - Новый раунд")
            print("2 - Посмотреть статистику")
            print("3 - Сбросить статистику")
            print("0 - Выход")
            if let command = readLine() {
                if command == "1" {
                    startRound()
                } else if command == "2" {
                    statistic.showStatistic()
                } else if command == "3" {
                    statistic.reset()
                } else if command == "0" {
                    exit(0)
                } else {
                    print("Некорректный ввод")
                }
            } else {
                return
            }
        }
    }
    func startRound() {
        // Prepare
        roundNumber+=1
        player.clearHand()
        dealer.clearHand()
        deck.reset()
        // Раздача
        for _ in 0..<2 {
            if let card = deck.take() {
                player.takeCard(card: card)
            }
        }
        for _ in 0..<2 {
            if let card = deck.take() {
                dealer.takeCard(card: card)
            }
        }
        dealer.showHiddenHand()
        if !playerTurn(player: player) {
            return
        }
        if player.score <= 21 {
            if !playerTurn(player: dealer) {
                return
            }
        }
        finishRound(result: Winner())
    }
    func playerTurn(player:Players) -> Bool {
        player.showHand()
        while player.score < 21 {
            var decision = player.makeDecision()
            if decision == true {
                if deck.count == 0 {
                    print("Колода закончилась")
                    return false
                }
                if let card = deck.take() {
                    player.takeCard(card: card)
                    player.showHand()
                }
            } else if decision == false{
                print("Ход завершен")
                return true
            }
        }
        return true
    }
    func Winner() -> GameResult {
        if player.score > 21 {
            return .lose
        }
        if player.score <= 21 && dealer.score < player.score{
            return .win
        } else if dealer.score > 21 && player.score <= 21 {
            return .win
        } else if dealer.score > player.score {
            return .lose
        } else if dealer.score < player.score {
            return .win
        } else {
            return .draw
        }
    }
    func finishRound(result: GameResult) {
        print("Результат игрок")
        player.showHand()
        print("Результат дилер")
        dealer.showHand()
        switch result {
        case .win:
            print("Вы победил")
            statistic.record(result: .win)
        case .lose:
            print("Дилер выиграл")
            statistic.record(result: .lose)
        case .draw:
            print("Ничья")
            statistic.record(result: .draw)
        }
    }
}
