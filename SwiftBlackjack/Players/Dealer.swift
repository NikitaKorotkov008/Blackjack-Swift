class Dealer: Players {
    override func makeDecision() -> Bool {
        if score < 17 {
            return true
        } else {
            return false
        }
    }
    func showHiddenHand() {
        print("\(name): \(hand[0].good_view) [КРЫТО]")
    }
}
