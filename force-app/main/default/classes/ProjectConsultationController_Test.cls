@IsTest
private class ProjectConsultationController_Test {

    @TestSetup
    static void setup() {
        insert new List<Project__c>{
            new Project__c(Name = 'Projet publié', Status__c = 'Published', Min_Group_Size__c = 1, Max_Group_Size__c = 3),
            new Project__c(Name = 'Projet brouillon', Status__c = 'Draft', Min_Group_Size__c = 1, Max_Group_Size__c = 3),
            new Project__c(Name = 'Projet en attente', Status__c = 'Pending', Min_Group_Size__c = 1, Max_Group_Size__c = 2)
        };
    }

    @IsTest
    static void returnsOnlyPublishedProjects() {
        Test.startTest();
        List<Project__c> result = ProjectConsultationController.getPublishedProjects();
        Test.stopTest();

        System.assertEquals(1, result.size(), 'Seul le projet publié doit être renvoyé.');
        System.assertEquals('Projet publié', result[0].Name);
    }

    @IsTest
    static void returnsEmptyWhenNoPublishedProject() {
        delete [SELECT Id FROM Project__c WHERE Status__c = 'Published'];

        Test.startTest();
        List<Project__c> result = ProjectConsultationController.getPublishedProjects();
        Test.stopTest();

        System.assertEquals(0, result.size(), 'La liste doit être vide sans projet publié.');
    }
}
