def lambda_handler(event, context):
    # Example: log the incoming event
    print("Received event:", event)

    # Return a simple response
    return {
        'statusCode': 200,
        'body': 'Hello from Lambda!'
    }
