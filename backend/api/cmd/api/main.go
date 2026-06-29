package main

import (
	"fmt"
	"log"
	"net/http"
	"os"

	"github.com/autovalor/api/internal/handler"
)

func main() {
	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}

	http.HandleFunc("/", handler.HandleHTTP)

	fmt.Printf("api rodando em :%s\n", port)
	log.Fatal(http.ListenAndServe(":"+port, nil))
}
