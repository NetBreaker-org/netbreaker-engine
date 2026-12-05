package conn

import (
	"fmt"
	"time"

	configloaders "github.com/NetBreaker-org/netbreaker-engine/main/configLoaders"
)

// write general APIs for all types of connections; ie Custom, gRPC, UDS,RDMA, DPDK,,,,   whatever bitchhhhh
func PatchIPBList(instanceName string, value []string) {
	done := make(chan string, 1)

	go configloaders.AppendIPBlackList(instanceName, value)

	for {
		select {
		case res := <-done:
			// Goroutine finished! Print the response
			fmt.Println("Goroutine says:", res)
		default:
			// Goroutine isn't done yet; keep doing main work
			fmt.Println("Main task working...")
			time.Sleep(500 * time.Millisecond)
		}
	}
}
