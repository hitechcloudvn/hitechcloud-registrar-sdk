// Example: credentials come from HITECHCLOUD_REGISTRAR_KEY.
package main

import (
	"context"
	"fmt"
	"log"

	registrar "github.com/hitechcloudvn/hitechcloud-registrar-sdk/go"
)

func main() {
	client, err := registrar.NewClient(registrar.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.System.Health(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
