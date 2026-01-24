import json
import boto3
import os
from datetime import datetime

def lambda_handler(event, context):
    """
    Lambda function to send email notification via SNS
    """

    # Initialize SNS client
    sns_client = boto3.client("sns")

    # Get SNS Topic ARN from environment variable
    sns_topic_arn = os.environ.get("SNS_TOPIC_ARN")

    # Log for debugging
    print(f"SNS Topic ARN: {sns_topic_arn}")
    print(f"Event: {json.dumps(event)}")

    if not sns_topic_arn:
        print("ERROR: SNS_TOPIC_ARN not set")
        return {"statusCode": 500, "body": json.dumps("SNS_TOPIC_ARN not configured")}

    # Get current time
    current_time = datetime.utcnow().strftime("%Y-%m-%d %H:%M:%S UTC")

    # Email subject
    subject = "EventBridge Schedule Triggered Successfully"

    # Email message - NOTE: Using context.aws_request_id (not context.request_id)
    message = f"""Hello,

Your EventBridge Scheduler has successfully triggered the Lambda function!

Details:
--------
Trigger Time: {current_time}
Function Name: {context.function_name}
Request ID: {context.aws_request_id}
Event Source: EventBridge Scheduler

Event Data:
{json.dumps(event, indent=2)}

Status: Your EventBridge Schedule is working perfectly!

---
Automated notification from AWS Lambda
"""

    try:
        # Publish to SNS
        response = sns_client.publish(TopicArn=sns_topic_arn, Subject=subject, Message=message)

        print(f"SUCCESS! MessageId: {response['MessageId']}")

        return {"statusCode": 200, "body": json.dumps({"message": "Email sent successfully", "messageId": response["MessageId"]})}

    except Exception as e:
        print(f"ERROR: {str(e)}")
        return {"statusCode": 500, "body": json.dumps({"error": str(e)})}
