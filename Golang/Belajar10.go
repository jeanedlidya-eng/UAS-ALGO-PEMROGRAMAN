package main

import "fmt"

func main() {
	var buah [3]string = [3]string{"Apel", "Jeruk", "Mangga"}
	fmt.Println("Array:", buah)

	bahasa := []string{"Go", "Python"}
	bahasa = append(bahasa, "JavaScript")
	fmt.Println("Slice:", bahasa)

	mahasiswa := map[string]string{
		"nama":    "Ahmad",
		"jurusan": "Teknik Informatika",
	}
	fmt.Println("Map Nama:", mahasiswa["nama"])
}
