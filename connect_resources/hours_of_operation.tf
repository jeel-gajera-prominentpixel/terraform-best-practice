resource "aws_connect_hours_of_operation" "aws_connect_hours" {
  instance_id = "e3ecf444-46cb-4dc7-907e-2b2a97ac87f3"
  name        = "Business Hours aws"
  description = "Monday and Tuesday 9am to 5pm"
  time_zone   = "America/New_York"

  config {
    day = "MONDAY"
    start_time {
      hours   = 9
      minutes = 0
    }
    end_time {
      hours   = 17
      minutes = 0
    }
  }

  config {
    day = "TUESDAY"
    start_time {
      hours   = 9
      minutes = 0
    }
    end_time {
      hours   = 17
      minutes = 0
    }
  }

}


resource "awscc_connect_hours_of_operation" "awscc_connect_hours" {
  instance_arn = "arn:aws:connect:us-east-1:501046919017:instance/e3ecf444-46cb-4dc7-907e-2b2a97ac87f3"
  name         = "Business Hours awscc"
  description  = "Monday and Tuesday 9am to 5pm"
  time_zone    = "America/New_York"

  config = [
    {
      day = "MONDAY"
      start_time = {
        hours   = 9
        minutes = 0
      }
      end_time = {
        hours   = 17
        minutes = 0
      }
    },
    {
      day = "TUESDAY"
      start_time = {
        hours   = 9
        minutes = 0
      }
      end_time = {
        hours   = 17
        minutes = 0
      }
    }
  ]

}