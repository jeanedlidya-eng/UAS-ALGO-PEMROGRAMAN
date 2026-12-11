package main

import "fmt"

func main() {
	nilai := 85
	if nilai >= 80 {
		fmt.Println("Grade A")
	} else if nilai >= 70 {
		fmt.Println("Grade B")
	} else {
		fmt.Println("Grade C")
	}

	hari := "Sabtu"
	switch hari {
	case "Sabtu", "Minggu":
		fmt.Println("Hari Libur")
	default:
		fmt.Println("Hari Kerja")
	}

	for i := 1; i <= 5; i++ {
		fmt.Println("Perulangan ke-", i)
	}
}
