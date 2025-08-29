import json
import boto3
import os

sns_client = boto3.client('sns')
SNS_TOPIC_ARN = os.environ['SNS_TOPIC_ARN']

def lambda_handler(event, context):
    print("Received event:", json.dumps(event))
    # Send notification
    message = f"S3 event received: {json.dumps(event)}"
    sns_client.publish(
        TopicArn=SNS_TOPIC_ARN,
        Message=message,
        Subject="S3 → Lambda → SNS"
    )
    return {"status": "ok"}