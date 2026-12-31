package conn

import (
	"fmt"

	configloaders "github.com/NetBreaker-org/netbreaker-engine/main/configLoaders"
)

// write general APIs for all types of connections; ie Custom IP stack, gRPC, UDS, RDMA, DPDK,,,,   whatever bitchhhhh
func PatchIPBList(instanceName string, value []string, done chan string) {

	go configloaders.AppendIPBlackList(instanceName, value, done) //sends "executed"/"decomposed"

	for res := range done {
		fmt.Println("Received:", res)
		if res == "executed" {

		}
	}
}
