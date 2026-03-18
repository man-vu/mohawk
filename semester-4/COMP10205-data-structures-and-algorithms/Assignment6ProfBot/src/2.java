        for (Integer shipLength: aliveShips) {
            for (int y = 0; y < GAMESIZE; ++y) {
                for (int x = 0; x < GAMESIZE - shipLength + 1; ++x) {
                    canPlace = true;

                    for (int l = 0; l < shipLength; ++l) {
                        if (!canPlaceShip(board[x + l][y])) {
                            canPlace = false;
                            break;
                        }
                    }

                    if (canPlace) {
                        for (int l = 0; l < shipLength; ++l) {
                            board[x + l][y].incrementPlaceCount();
                        }
                    }
                }
            }
        }