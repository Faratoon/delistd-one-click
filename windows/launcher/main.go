// Delistd one-click launcher for Windows: starts the server inside WSL,
// waits until it answers, then opens the browser. No console window.
package main

import (
	"os/exec"
	"syscall"
	"time"
	"unsafe"
)

const (
	distro   = "Ubuntu-24.04"
	startCmd = "~/delistd-start.sh"
	url      = "http://localhost:8080"
)

var (
	user32      = syscall.NewLazyDLL("user32.dll")
	messageBoxW = user32.NewProc("MessageBoxW")
)

func msgBox(title, text string, flags uint32) {
	t, _ := syscall.UTF16PtrFromString(title)
	b, _ := syscall.UTF16PtrFromString(text)
	messageBoxW.Call(0, uintptr(unsafe.Pointer(b)), uintptr(unsafe.Pointer(t)), uintptr(flags))
}

func hidden(cmd *exec.Cmd) {
	cmd.SysProcAttr = &syscall.SysProcAttr{HideWindow: true, CreationFlags: 0x08000000} // CREATE_NO_WINDOW
}

func main() {
	c := exec.Command("wsl.exe", "-d", distro, "-e", "bash", "-lc", startCmd)
	hidden(c)
	if err := c.Run(); err != nil {
		if ee, ok := err.(*exec.ExitError); ok && ee.ExitCode() == 0 {
			// fine
		} else {
			msgBox("Delistd", "Server-ku ma soo bixin.\n\nFur log-ga:\n\\\\wsl.localhost\\"+distro+"\\home\\faro1212\\.delistd-serve.log", 0x10)
			return
		}
	}
	time.Sleep(300 * time.Millisecond)
	o := exec.Command("rundll32", "url.dll,FileProtocolHandler", url)
	hidden(o)
	_ = o.Start()
}
