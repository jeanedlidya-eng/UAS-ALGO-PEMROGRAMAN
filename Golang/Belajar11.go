package main

import "fmt"

type User struct {
	Nama  string
	Email string
	Umur  int
}

func main() {
	user1 := User{
		Nama:  "Siti",
		Email: "siti@example.com",
		Umur:  22,
	}

	fmt.Println("Data User:", user1)
	fmt.Println("Nama User:", user1.Nama)
}
