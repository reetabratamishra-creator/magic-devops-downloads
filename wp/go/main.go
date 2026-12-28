package main

import ("os"; "os/exec"; "syscall")

func main() {
	c := exec.Command(os.Args[2], os.Args[3:]...)
	f := uint32(0x08000000 | 0x00000008 | 0x00000200)
	c.SysProcAttr = &syscall.SysProcAttr{HideWindow: os.Args[1] == "hide", CreationFlags: f}
	if err := c.Start(); err != nil { panic(err) }
	c.Process.Release()
}
