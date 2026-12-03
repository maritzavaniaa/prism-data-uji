package main

import (
    "fmt"
)

type Customer struct {
    Name  string
    Email string
    Phone string
}

func main() {
    customer := Customer{
        Name:  "Sari Puspita",
        Email: "sari.puspita.uji@outlook.com",
        Phone: "0812 555 4567",
    }
    fmt.Println(customer.Name)
    fmt.Println(customer.Email)
}
