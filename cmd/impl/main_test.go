package main

import "testing"

func Test_Banner(t *testing.T) {
	want := "impl.uz 0.0.0-dev: Every click sends an impulse - free link shortener & live analytics"

	got := banner("0.0.0-dev")

	if got!= want{
		t.Errorf("banner(%q) = %q, want %q, 0.0.0-dev", got, want, want)
	}
}
