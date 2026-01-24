import json
import boto3
import os
from datetime import datetime

# Initialize SNS client
sns_client = boto3.client("sns")


def lambda_handler(event, context):
    """
    Lambda function to send email notification when triggered by EventBridge Scheduler
    SNS Topic ARN is passed via environment variable
    """

    print("=== Lambda Execution Started ===")
    print(f"Event: {json.dumps(event)}")
    print(f"Context: {context}")

    # Get SNS Topic ARN from environment variable
    sns_topic_arn = os.environ.get("SNS_TOPIC_ARN")

    print(f"SNS_TOPIC_ARN from environment: {sns_topic_arn}")

    if not sns_topic_arn:
        error_msg = "ERROR: SNS_TOPIC_ARN environment variable not set"
        print(error_msg)
        return {"statusCode": 500, "body": json.dumps("SNS_TOPIC_ARN not configured")}

    # Get current timestamp
    current_time = datetime.utcnow().strftime("%Y-%m-%d %H:%M:%S UTC")

    # Prepare email notification
    subject = "✅ EventBridge Schedule Triggered Successfully"

    message = f"""
Hello,

Your EventBridge Scheduler has successfully triggered the Lambda function! 🎉

Details:
---------
⏰ Trigger Time: {current_time}
🔧 Function Name: {context.function_name}
📝 Request ID: {context.request_id}
🎯 Event Source: EventBridge Scheduler
🌍 AWS Region: {os.environ.get('AWS_REGION', 'N/A')}

Event Payload:
{json.dumps(event, indent=2)}

Status: ✅ Your EventBridge Schedule is working perfectly fine!

---
This is an automated email notification from your AWS Lambda function.
    """

    print(f"Attempting to publish to SNS topic: {sns_topic_arn}")
    print(f"Subject: {subject}")
    print(f"Message length: {len(message)} characters")

    try:
        # Send email notification via SNS
        response = sns_client.publish(TopicArn=sns_topic_arn, Subject=subject, Message=message)

        print(f"✅ SNS Publish Response: {json.dumps(response, default=str)}")
        print(f"✅ Email notification sent successfully!")
        print(f"MessageId: {response['MessageId']}")
        print(f"SNS Topic: {sns_topic_arn}")

        return {
            "statusCode": 200,
            "body": json.dumps(
                {"message": "Email notification sent successfully", "messageId": response["MessageId"], "timestamp": current_time, "snsTopicArn": sns_topic_arn}
            ),
        }

    except sns_client.exceptions.NotFoundException as e:
        error_msg = f"❌ SNS Topic not found: {str(e)}"
        print(error_msg)
        return {"statusCode": 404, "body": json.dumps({"error": str(e), "message": "SNS Topic not found", "topicArn": sns_topic_arn})}

    except sns_client.exceptions.AuthorizationErrorException as e:
        error_msg = f"❌ Authorization error - Lambda doesn't have permission to publish to SNS: {str(e)}"
        print(error_msg)
        return {"statusCode": 403, "body": json.dumps({"error": str(e), "message": "Lambda lacks permission to publish to SNS topic", "topicArn": sns_topic_arn})}

    except Exception as e:
        error_msg = f"❌ Error sending email notification: {str(e)}"
        print(error_msg)
        print(f"Exception type: {type(e).__name__}")
        import traceback

        print(f"Traceback: {traceback.format_exc()}")

        return {"statusCode": 500, "body": json.dumps({"error": str(e), "errorType": type(e).__name__, "message": "Failed to send email notification"})}
