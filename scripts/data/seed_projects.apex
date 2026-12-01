// بيانات تجريبية لـ Sprint 1 (GPMS-2)
// تشغيل: sf apex run --file scripts/data/seed_projects.apex --target-org gpms-dev
// أو الصق المحتوى في Developer Console > Debug > Open Execute Anonymous Window

List<Project__c> samples = new List<Project__c>{
    new Project__c(Name = 'Système de recommandation e-commerce', Description__c = 'Projet de recommandation basé sur l’historique.', Objectives__c = 'Concevoir et évaluer un moteur de recommandation.', Status__c = 'Published', Min_Group_Size__c = 1, Max_Group_Size__c = 3),
    new Project__c(Name = 'Application mobile de santé', Description__c = 'Suivi d’activité physique et rappels.', Objectives__c = 'Développer une application multiplateforme.', Status__c = 'Published', Min_Group_Size__c = 2, Max_Group_Size__c = 4),
    new Project__c(Name = 'Plateforme IoT domotique', Description__c = 'Brouillon en cours de rédaction.', Objectives__c = 'Non défini.', Status__c = 'Draft', Min_Group_Size__c = 1, Max_Group_Size__c = 3),
    new Project__c(Name = 'Outil d’analyse de sentiments', Description__c = 'En attente de validation administrative.', Objectives__c = 'Analyser des avis en arabe et en français.', Status__c = 'Pending', Min_Group_Size__c = 1, Max_Group_Size__c = 2)
};
insert samples;
System.debug('Inserted ' + samples.size() + ' sample projects.');
