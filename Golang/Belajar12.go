package main

import "fmt"

type Mobil struct {
	Merk  string
	Tahun int
}

func (m Mobil) infoMobil() {
	fmt.Printf("Mobil %s keluaran tahun %d\n", m.Merk, m.Tahun)
}

func main() {
	avanza := Mobil{Merk: "Toyota Avanza", Tahun: 2023}
	avanza.infoMobil()
}
