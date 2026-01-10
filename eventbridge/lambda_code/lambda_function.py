import json
import logging
from datetime import datetime

logger = logging.getLogger()
logger.setLevel(logging.INFO)

def handler(event, context):
    """
    Lambda function triggered by EventBridge every 2 minutes
    
    Args:
        event: EventBridge event payload
        context: Lambda context object
    
    Returns:
        dict: Response with status code and message
    """
    
    logger.info(f"Lambda invoked at: {datetime.now().isoformat()}")
    logger.info(f"Event received: {json.dumps(event)}")
    
    # Your business logic here
    # Example: Process data, call APIs, update databases, etc.
    
    try:
        # Extract information from EventBridge event
        event_time = event.get('time', 'N/A')
        event_source = event.get('source', 'N/A')
        
        logger.info(f"Event Source: {event_source}")
        logger.info(f"Event Time: {event_time}")
        
        # Perform your scheduled task
        result = perform_scheduled_task()
        
        return {
            'statusCode': 200,
            'body': json.dumps({
                'message': 'Scheduled task completed successfully',
                'timestamp': datetime.now().isoformat(),
                'result': result
            })
        }
        
    except Exception as e:
        logger.error(f"Error processing event: {str(e)}")
        return {
            'statusCode': 500,
            'body': json.dumps({
                'message': 'Error processing scheduled task',
                'error': str(e)
            })
        }

def perform_scheduled_task():
    """
    Your actual scheduled task logic
    Replace this with your business logic
    """
    logger.info("Performing scheduled task...")
    
    # Example task
    task_result = {
        'task': 'example_task',
        'status': 'completed',
        'processed_items': 42
    }
    
    return task_result

# For local testing
if __name__ == "__main__":
    test_event = {
        "version": "0",
        "id": "test-event-id",
        "detail-type": "Scheduled Event",
        "source": "aws.events",
        "time": datetime.now().isoformat()
    }
    
    result = handler(test_event, None)
    print(json.dumps(result, indent=2))
