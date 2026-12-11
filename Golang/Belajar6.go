package main

import "fmt"

func main() {
	a := 10
	b := 3

	fmt.Println("Tambah:", a+b)
	fmt.Println("Sisa Bagi (Modulus):", a%b)
	fmt.Println("Apakah a > b?", a > b)

	lulusUjian := true
	absenBagus := false
	fmt.Println("Naik Kelas (AND):", lulusUjian && absenBagus)
	fmt.Println("Dapat Toleransi (OR):", lulusUjian || absenBagus)
}
