/**
 * GPMS-2 : Consulter les projets de fin d'études disponibles.
 * Ne renvoie que les projets Publiés. Les brouillons et les projets en attente restent invisibles.
 * WITH USER_MODE applique les permissions de l'utilisateur connecté (objet et champs).
 */
public with sharing class ProjectConsultationController {

    @AuraEnabled(cacheable=true)
    public static List<Project__c> getPublishedProjects() {
        return [
            SELECT Id, Name, Description__c, Objectives__c,
                   Min_Group_Size__c, Max_Group_Size__c
            FROM Project__c
            WHERE Status__c = 'Published'
            WITH USER_MODE
            ORDER BY Name
        ];
    }
}
