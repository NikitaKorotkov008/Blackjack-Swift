print("Введите ваше имя:")
let name = readLine() ?? "Игрок"
let game = BlackjackGame(playerName: name)
game.start()
