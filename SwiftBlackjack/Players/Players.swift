class Players {
    var name: String
    private(set) var hand: [Card] = []
    var has21: Bool {
        score == 21
    }
    var score: Int {
        var total: Int = 0
        var tuz: Int = 0
        for card in hand {
            total += card.points
            if card.mean.rawValue == "A" {
                tuz+=1
            }
        }
        while total > 21 && tuz > 0 {
            total-=10
            tuz-=1
        }
        return total
    }
    init(name: String) {
        self.name = name
    }
    //METHODS
    func takeCard(card: Card) {
        hand.append(card)
    }
    func clearHand() -> Void {
        hand = []
    }
    func showHand() -> Void {
        print(name)
        for card in hand {
            print(card.good_view, terminator: " ")
        }
        print("Очки: \(score)")
    }
    func makeDecision() -> Bool {
        return false
    }
}
