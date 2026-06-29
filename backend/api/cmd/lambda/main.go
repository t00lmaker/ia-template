package main

import (
	"github.com/aws/aws-lambda-go/lambda"
	"github.com/autovalor/api/internal/handler"
)

func main() {
	lambda.Start(handler.Handle)
}
