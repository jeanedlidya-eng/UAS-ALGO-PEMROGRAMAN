package main

import "fmt"

type BangunDatar interface {
	Luas() float64
}

type Persegi struct {
	Sisi float64
}

func (p Persegi) Luas() float64 {
	return p.Sisi * p.Sisi
}

type Lingkaran struct {
	JariJari float64
}

func (l Lingkaran) Luas() float64 {
	return 3.14 * l.JariJari * l.JariJari
}

func cetakLuas(b BangunDatar) {
	fmt.Println("Luas Bangun Datar:", b.Luas())
}

func main() {
	p := Persegi{Sisi: 5}
	l := Lingkaran{JariJari: 7}

	cetakLuas(p)
	cetakLuas(l)
}
