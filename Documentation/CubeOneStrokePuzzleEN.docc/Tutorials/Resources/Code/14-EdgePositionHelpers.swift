struct TileID: Hashable, CustomStringConvertible {
    let row: Int
    let column: Int

    var name: String {
        "tile_\(row)_\(column)"
    }

    var description: String {
        name
    }

    func isOnEdge(_ edge: TileEdge, boardSize: Int) -> Bool {
        if edge == .top {
            return row == 0
        } else if edge == .right {
            return column == boardSize - 1
        } else if edge == .bottom {
            return row == boardSize - 1
        } else {
            return column == 0
        }
    }

    func position(on edge: TileEdge, boardSize: Int) -> Int? {
        if isOnEdge(edge, boardSize: boardSize) == false {
            return nil
        }

        if edge == .top || edge == .bottom {
            return column
        }

        return row
    }
}

enum TileEdge {
    case top
    case right
    case bottom
    case left

    func tileID(at position: Int, boardSize: Int) -> TileID? {
        if position < 0 || position >= boardSize {
            return nil
        }

        if self == .top {
            return TileID(row: 0, column: position)
        } else if self == .right {
            return TileID(row: position, column: boardSize - 1)
        } else if self == .bottom {
            return TileID(row: boardSize - 1, column: position)
        } else {
            return TileID(row: position, column: 0)
        }
    }
}
