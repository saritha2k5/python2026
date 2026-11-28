pipline{
  agent any
  environment{
    APP_URL='http://127.0.0.1:5001'
  }
  stages{
    stage('Checkout'){
      steps{
        echo 'Fetching Project from Github'
        checkout scm
      }
    }
    stage('Install Dependencies'){
      steps{
        bat 'python -m pip install -r requiremnets.txt'
      }
    }
    stage('Start Flask Application'){
      steps{ dir('Automation/simulator'){
        bat 'start "FlaskApp" /B python app.py'
      }
    }
    }
    statge('Execute API Test'){
      steps { dir('ROBOT_API_Project/tests'){`
        bat 'python -m robot test_2.robot'
      }
    }
  }
}
}        
    
           
          
    
      
