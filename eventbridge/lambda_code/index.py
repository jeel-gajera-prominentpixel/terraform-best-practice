import json
import logging
import os
from datetime import datetime

# Configure logging
logger = logging.getLogger()
log_level = os.environ.get('LOG_LEVEL', 'INFO')
logger.setLevel(log_level)

def handler(event, context):
    """
    Lambda function triggered by EventBridge Scheduler every 2 minutes.
    
    Args:
        event: EventBridge Scheduler event payload
        context: Lambda context object
        
    Returns:
        dict: Response with status code and message
    """
    
    logger.info(f"Function invoked at: {datetime.utcnow().isoformat()}Z")
    logger.info(f"Event received: {json.dumps(event, default=str)}")
    
    try:
        # Extract information from the event
        environment = os.environ.get('ENVIRONMENT', 'unknown')
        function_name = context.function_name
        request_id = context.request_id
        
        logger.info(f"Environment: {environment}")
        logger.info(f"Function Name: {function_name}")
        logger.info(f"Request ID: {request_id}")
        
        # Your business logic here
        result = execute_scheduled_task(event)
        
        logger.info(f"Task completed successfully: {result}")
        
        return {
            'statusCode': 200,
            'body': json.dumps({
                'message': 'Scheduled task executed successfully',
                'timestamp': datetime.utcnow().isoformat() + 'Z',
                'environment': environment,
                'requestId': request_id,
                'result': result
            })
        }
        
    except Exception as e:
        logger.error(f"Error executing scheduled task: {str(e)}", exc_info=True)
        
        return {
            'statusCode': 500,
            'body': json.dumps({
                'message': 'Error executing scheduled task',
                'error': str(e),
                'timestamp': datetime.utcnow().isoformat() + 'Z'
            })
        }


def execute_scheduled_task(event):
    """
    Main business logic for the scheduled task.
    Replace this with your actual implementation.
    
    Args:
        event: The event data from EventBridge Scheduler
        
    Returns:
        dict: Result of the task execution
    """
    logger.info("Executing scheduled task...")
    
    # Example task: Process some data
    # Replace this with your actual business logic
    processed_items = []
    
    for i in range(5):
        item = {
            'id': f'item-{i}',
            'status': 'processed',
            'timestamp': datetime.utcnow().isoformat() + 'Z'
        }
        processed_items.append(item)
        logger.debug(f"Processed item: {item}")
    
    result = {
        'task': 'scheduled_processing',
        'items_processed': len(processed_items),
        'status': 'completed',
        'items': processed_items
    }
    
    return result


# For local testing
if __name__ == "__main__":
    # Simulate Lambda context
    class MockContext:
        def __init__(self):
            self.function_name = "test-function"
            self.request_id = "test-request-123"
    
    # Test event from EventBridge Scheduler
    test_event = {
        "version": "0",
        "id": "test-event-id-123",
        "detail-type": "Scheduled Event",
        "source": "aws.scheduler",
        "time": datetime.utcnow().isoformat() + 'Z',
        "region": "us-east-1",
        "resources": []
    }
    
    # Execute handler
    response = handler(test_event, MockContext())
    print(json.dumps(response, indent=2))
