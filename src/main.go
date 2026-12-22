package main

import (
	"log"
	"net/http"
)

func serve(route, file string) {
	http.HandleFunc(route, func(w http.ResponseWriter, r *http.Request) {
		http.ServeFile(w, r, file)
	})
}

func main() {
	serve("GET /{$}", "public/index.html")
	serve("GET /styles.css", "public/styles.css")
	serve("GET /scripts.js", "public/scripts.js")
	serve("GET /static/leyenda.jpg", "static/leyenda.jpg")

	log.Fatal(http.ListenAndServe(":7777", nil))
}
