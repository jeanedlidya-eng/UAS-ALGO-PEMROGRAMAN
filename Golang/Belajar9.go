package main

import "fmt"

func main() {
	angka := 10
	var pointerAngka *int = &angka

	fmt.Println("Nilai awal:", angka)
	fmt.Println("Alamat memori:", pointerAngka)

	*pointerAngka = 50
	fmt.Println("Nilai setelah diubah via pointer:", angka)
}
