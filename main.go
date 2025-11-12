package main

import (
	"log"
	"os"
)

func main() {
	store, err := NewPostgresStore()
	if err != nil {
		log.Fatal(err)
	}
	if err := store.init(); err != nil {
		log.Fatal(err)
	}
	port := os.Getenv("APP_PORT")
	if port == "" {
		port = "3000"
	}
	server := NewAPI(":"+port, store)

	// Start the Server
	server.Start()
}
