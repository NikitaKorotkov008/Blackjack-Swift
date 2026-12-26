class Player: Players {
    override func makeDecision() -> Bool {
        while true {
            print("1 - взять еще, 2 - оставить")
            if let text = readLine() {
                if text == "1" {
                    return true
                } else if text == "2" {
                    return false
                } else {
                    print("Некорректный ввод")
                }
            } else {
                return false
            }
        }
    }
}
