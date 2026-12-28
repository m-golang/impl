package main

import "fmt"

var version = "0.0.0-dev"

func main() {
	fmt.Println(banner(version))
}

func banner(v string) string {
	return "impl.uz " + v + ": Every click sends an impulse - free link shortener & live analytics"
}
