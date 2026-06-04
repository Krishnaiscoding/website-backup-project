pipeline {
    agent any

    stages {

        stage('Show Files') {
            steps {
                sh '''
                pwd
                ls -lah
                '''
            }
        }

        stage('Run Backup') {
            steps {
                sh '''
                chmod +x backup.sh
                ./backup.sh
                '''
            }
        }

        stage('List Backups') {
            steps {
                sh '''
                tree backup || ls -R backup
                '''
            }
        }
    }

    post {
        always {
            archiveArtifacts artifacts: 'backup/**'
        }
    }
}