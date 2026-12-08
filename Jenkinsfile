pipeline {
    agent { label 'vivo-device' }

    environment {
        DEVICE_UDID = '192.168.0.104:5555'
    }

    stages {
        stage('Connect Phone') {
            steps {
                bat 'adb connect %DEVICE_UDID%'
            }
        }

        stage('Run Appium & Robot') {
            steps {
                bat '''
                    taskkill /F /IM node.exe 2>nul || exit /b 0
                    start /B appium --allow-cors --session-override --port 4723
                    timeout /t 5 /nobreak >nul
                    robot -v UDID:%DEVICE_UDID% --outputdir results TestCases/
                '''
            }
        }
    }

    post {
        always {
            bat 'taskkill /F /IM node.exe 2>nul || exit /b 0'
            robot outputPath: 'results',
                  logFileName: 'log.html',
                  reportFileName: 'report.html',
                  outputFileName: 'output.xml'
        }
    }
}