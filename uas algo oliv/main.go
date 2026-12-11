package main

import (
	"fmt"
	"log"
	"net/http"
	"strconv"
)

type Game struct {
	Board    [25]string
	Mode     string
	Current  string
	Winner   string
	Finished bool
	Draw     bool
}

var game = Game{
	Mode:    "computer",
	Current: "X",
}

func resetGame() {
	mode := game.Mode
	game = Game{
		Mode:    mode,
		Current: "X",
	}
}

func checkWinner(mark string) bool {
	directions := [][2]int{
		{0, 1},
		{1, 0},
		{1, 1},
		{1, -1},
	}

	for i := 0; i < 25; i++ {
		if game.Board[i] != mark {
			continue
		}

		row := i / 5
		col := i % 5

		for _, d := range directions {
			count := 1

			for step := 1; step < 4; step++ {
				r := row + d[0]*step
				c := col + d[1]*step

				if r < 0 || r >= 5 || c < 0 || c >= 5 {
					break
				}

				if game.Board[r*5+c] != mark {
					break
				}

				count++
			}

			if count >= 4 {
				return true
			}
		}
	}

	return false
}

func checkDraw() bool {
	for _, cell := range game.Board {
		if cell == "" {
			return false
		}
	}
	return true
}

func finishTurn(mark string) {
	if checkWinner(mark) {
		game.Winner = mark
		game.Finished = true
		return
	}

	if checkDraw() {
		game.Draw = true
		game.Finished = true
	}
}

func computerMove() {
	if game.Finished {
		return
	}

	// Cari langkah yang membuat komputer menang.
	for i := 0; i < 25; i++ {
		if game.Board[i] == "" {
			game.Board[i] = "O"

			if checkWinner("O") {
				game.Winner = "O"
				game.Finished = true
				return
			}

			game.Board[i] = ""
		}
	}

	// Coba menghalangi kemenangan pemain.
	for i := 0; i < 25; i++ {
		if game.Board[i] == "" {
			game.Board[i] = "X"

			if checkWinner("X") {
				game.Board[i] = "O"
				finishTurn("O")
				return
			}

			game.Board[i] = ""
		}
	}

	// Jika tidak ada langkah khusus, pilih kotak kosong.
	for i := 0; i < 25; i++ {
		if game.Board[i] == "" {
			game.Board[i] = "O"
			finishTurn("O")
			return
		}
	}
}

func page(w http.ResponseWriter) {
	w.Header().Set("Content-Type", "text/html; charset=utf-8")

	status := "Giliran pemain X"
	if game.Finished {
		if game.Winner != "" {
			status = "Pemenang: " + game.Winner
		} else {
			status = "Permainan seri!"
		}
	} else if game.Mode == "computer" {
		status = "Giliran kamu (X)"
	} else if game.Current == "O" {
		status = "Giliran pemain O"
	}

	fmt.Fprint(w, `<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Tic Tac Toe 5x5</title>
<style>
* {
	box-sizing: border-box;
}
body {
	margin: 0;
	min-height: 100vh;
	padding: 25px 12px;
	display: flex;
	justify-content: center;
	align-items: center;
	font-family: Arial, sans-serif;
	background: linear-gradient(135deg, #101827, #263b69);
	color: white;
}
.container {
	width: 100%;
	max-width: 430px;
	padding: 24px;
	background: #1b2942;
	border: 1px solid #405578;
	border-radius: 20px;
	box-shadow: 0 15px 40px #0005;
	text-align: center;
}
h1 {
	margin: 0 0 8px;
	font-size: 28px;
	color: #75e4ff;
}
.subtitle {
	color: #bdcbe0;
	font-size: 14px;
	margin-bottom: 22px;
}
.modes {
	display: flex;
	gap: 8px;
	margin-bottom: 18px;
}
button {
	font-family: inherit;
	cursor: pointer;
}
.mode-button {
	flex: 1;
	padding: 11px 5px;
	border: 0;
	border-radius: 9px;
	background: #354968;
	color: white;
	font-size: 12px;
}
.mode-button.active {
	background: #087fbe;
}
.status {
	padding: 12px;
	margin-bottom: 18px;
	border-radius: 10px;
	background: #263b5b;
	font-weight: bold;
	color: #8ff5c8;
}
.board {
	display: grid;
	grid-template-columns: repeat(5, minmax(0, 1fr));
	gap: 6px;
}
.cell {
	width: 100%;
	aspect-ratio: 1;
	min-width: 0;
	border: 1px solid #526b91;
	border-radius: 9px;
	background: #2c4163;
	color: white;
	font-size: clamp(18px, 6vw, 30px);
	font-weight: bold;
}
.cell:disabled {
	cursor: default;
	opacity: 1;
}
.cell.x {
	color: #65dcff;
	background: #164a70;
}
.cell.o {
	color: #ff9bc5;
	background: #653456;
}
.reset {
	width: 100%;
	margin-top: 18px;
	padding: 13px;
	border: 0;
	border-radius: 10px;
	background: linear-gradient(90deg, #087fbe, #6854df);
	color: white;
	font-size: 15px;
	font-weight: bold;
}
.note {
	margin-top: 15px;
	color: #aabbd3;
	font-size: 12px;
	line-height: 1.5;
}
</style>
</head>
<body>
<div class="container">
	<h1>TIC TAC TOE</h1>
	<div class="subtitle">Tantang temanmu atau lawan komputer!</div>

	<div class="modes">
		<form method="POST" style="flex:1">
			<button class="mode-button `)

	if game.Mode == "computer" {
		fmt.Fprint(w, "active")
	}

	fmt.Fprint(w, `" name="action" value="computer" style="width:100%">
			Lawan Komputer
			</button>
		</form>
		<form method="POST" style="flex:1">
			<button class="mode-button `)

	if game.Mode == "two" {
		fmt.Fprint(w, "active")
	}

	fmt.Fprint(w, `" name="action" value="two" style="width:100%">
			2 Pemain
			</button>
		</form>
	</div>

	<div class="status">`)

	fmt.Fprint(w, status)

	fmt.Fprint(w, `</div>
	<form method="POST">
		<div class="board">`)

	for i, cell := range game.Board {
		class := "cell"
		if cell == "X" {
			class += " x"
		} else if cell == "O" {
			class += " o"
		}

		disabled := ""
		if cell != "" || game.Finished {
			disabled = "disabled"
		}

		fmt.Fprintf(w,
			`<button class="%s" name="cell" value="%d" %s>%s</button>`,
			class, i, disabled, cell)
	}

	fmt.Fprint(w, `</div>
	</form>

	<form method="POST">
		<button class="reset" name="action" value="reset">
			↻ Mulai Permainan Baru
		</button>
	</form>

	<div class="note">
		Dapatkan 4 simbol berurutan untuk menang.<br>
		X = pemain pertama &nbsp; | &nbsp; O = pemain kedua
	</div>
</div>
</body>
</html>`)
}

func handler(w http.ResponseWriter, r *http.Request) {
	if r.Method == http.MethodPost {
		r.ParseForm()
		action := r.FormValue("action")

		switch action {
		case "computer":
			game.Mode = "computer"
			resetGame()

		case "two":
			game.Mode = "two"
			resetGame()

		case "reset":
			resetGame()

		default:
			if !game.Finished {
				value := r.FormValue("cell")
				index, err := strconv.Atoi(value)

				if err == nil && index >= 0 && index < 25 &&
					game.Board[index] == "" {

					mark := game.Current
					game.Board[index] = mark
					finishTurn(mark)

					if !game.Finished {
						if game.Mode == "computer" {
							game.Current = "O"
							computerMove()

							if !game.Finished {
								game.Current = "X"
							}
						} else if game.Current == "X" {
							game.Current = "O"
						} else {
							game.Current = "X"
						}
					}
				}
			}
		}

		http.Redirect(w, r, "/", http.StatusSeeOther)
		return
	}

	page(w)
}

func main() {
	http.HandleFunc("/", handler)

	fmt.Println("Tic Tac Toe berjalan di http://localhost:8080")
	log.Fatal(http.ListenAndServe(":8080", nil))
}
