package generals

import (
	"os"
	"path/filepath"
)

func SetSysPath(hi string) string {
	a, b := filepath.Abs(hi)
	if b != nil {
		return hi
	}
	return a
}

var rootPath = os.Getenv("NETBREAKER_ROOT")

func init() {
	if rootPath == "" {
		rootPath = "/"
	}
	EnvPath = Paths{SystemPath: SetSysPath(rootPath)}
}

var EnvPath Paths
