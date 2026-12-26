class Deck {
    private var cards = Stack<Card>()
    init() {
        reset()
    }
    var count: Int {
        return cards.count
    }
    var isEmpty: Bool {
        if cards.count > 0 {
            return false
        } else {
            return true
        }
    }
    func reset() {
        cards.clear()
        for mast in masti.allCases {
            for num in nums.allCases {
                cards.push(item: Card(masti: mast, mean: num))
            }
        }
        cards.shuffle()
    }
    func take() -> Card? {
        if cards.count <= 0 {
            return nil
        } else {
            return cards.pop()
        }
    }
}
