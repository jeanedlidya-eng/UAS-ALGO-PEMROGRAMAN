package main

import "fmt"

func tambah(a int, b int) int {
	return a + b
}

func hitungPersegi(sisi int) (int, int) {
	luas := sisi * sisi
	keliling := 4 * sisi
	return luas, keliling
}

func main() {
	hasil := tambah(5, 7)
	fmt.Println("Hasil Tambah:", hasil)

	luas, keliling := hitungPersegi(4)
	fmt.Println("Luas:", luas, "| Keliling:", keliling)
}
