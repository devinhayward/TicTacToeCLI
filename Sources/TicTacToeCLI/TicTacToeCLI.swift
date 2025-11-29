import Foundation

@main
struct TicTacToeCLI {
    static func main() {
        var game = Game()
        game.play()
    }
}

private struct Game {
    private enum Player: String {
        case x = "X", o = "O"

        var next: Player { self == .x ? .o : .x }
    }

    private var board: [Player?] = Array(repeating: nil, count: 9)
    private var currentPlayer: Player = .x

    mutating func play() {
        print("""
        Welcome to Tic Tac Toe!
        Enter a position 1-9 using the guide below. Type 'q' to quit.

          1 | 2 | 3
         ---+---+---
          4 | 5 | 6
         ---+---+---
          7 | 8 | 9
        """)

        while true {
            renderBoard()
            print("Player \(currentPlayer.rawValue), choose a cell (1-9): ", terminator: "")

            guard let input = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines), !input.isEmpty else {
                print("Please enter a number between 1 and 9.")
                continue
            }

            if input.lowercased() == "q" {
                print("Goodbye!")
                return
            }

            guard let position = Int(input), (1...9).contains(position) else {
                print("Invalid input. Enter a number 1-9.")
                continue
            }

            let index = position - 1
            if board[index] != nil {
                print("That cell is already taken. Try another.")
                continue
            }

            board[index] = currentPlayer

            if didPlayerWin(currentPlayer) {
                renderBoard()
                print("Player \(currentPlayer.rawValue) wins!")
                break
            }

            if isDraw() {
                renderBoard()
                print("It's a draw!")
                break
            }

            currentPlayer = currentPlayer.next
        }
    }

    private func renderBoard() {
        print("\nCurrent board:")
        for rowStart in stride(from: 0, to: 9, by: 3) {
            let row = (0..<3).map { column -> String in
                let index = rowStart + column
                if let player = board[index] {
                    return player.rawValue
                } else {
                    return String(index + 1)
                }
            }
            print(" \(row[0]) | \(row[1]) | \(row[2])")
            if rowStart < 6 { print("---+---+---") }
        }
        print("")
    }

    private func didPlayerWin(_ player: Player) -> Bool {
        let wins = [
            [0, 1, 2], [3, 4, 5], [6, 7, 8], // rows
            [0, 3, 6], [1, 4, 7], [2, 5, 8], // columns
            [0, 4, 8], [2, 4, 6]             // diagonals
        ]

        return wins.contains { line in
            line.allSatisfy { board[$0] == player }
        }
    }

    private func isDraw() -> Bool {
        return board.allSatisfy { $0 != nil }
    }
}
