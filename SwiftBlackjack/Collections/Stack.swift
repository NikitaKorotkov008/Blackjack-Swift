struct Stack<T> {
    private var items: [T] = []
    var count: Int {
        items.count
    }
    var isEmpty: Bool {
        if items.count > 0 {
            return false
        } else {
            return true
        }
    }
    mutating func push(item: T) {
        items.append(item)
    }
    mutating func pop() -> T? {
        return items.popLast()
    }
    func peek() -> T? {
        return items.last
    }
    mutating func shuffle() {
        items.shuffle()
    }
    mutating func clear() {
        items = []
    }
}
