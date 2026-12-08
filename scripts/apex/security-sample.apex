// Preparación administrativa de dos casos temporales. Sin notificaciones.
System.assert(FeatureManagement.checkPermission('P04_Administrar'),'Falta autorización administrativa.');
List<Account> clients=[SELECT Id,AccountNumber,P04_Posventa__c FROM Account WHERE AccountNumber IN ('P04-S03-DEMO-A','P04-S03-DEMO-B') WITH USER_MODE];
System.assertEquals(2,clients.size(),'Debe existir la muestra original de posventa.');
for(Account a:clients)a.P04_Posventa__c=true;
update as user clients;
System.assertEquals(0,[SELECT COUNT() FROM Case WHERE (Subject LIKE 'P04 S04 TEMP %' OR Subject LIKE 'Prueba de acceso: %')
    AND Account.AccountNumber='P04-S03-DEMO-A' AND RecordTypeId=:P04Integridad.CASO WITH USER_MODE],'Ya existe una muestra temporal; no duplicarla.');
List<Asset> products=[SELECT Id,AccountId,ContactId FROM Asset WHERE Name IN ('P04 DEMO - Impresora N1','Impresora N1 (ficticia)')
    AND Account.AccountNumber='P04-S03-DEMO-A' AND RecordTypeId=:P04Integridad.PRODUCTO WITH USER_MODE];
System.assertEquals(1,products.size(),'Debe existir un único producto Norte de la muestra original.');
Asset asset=products[0];
List<Case> cases=new List<Case>();
for(String subject:new List<String>{'Prueba de acceso: caso propio (ficticio)','Prueba de acceso: caso de equipo (ficticio)'}){
 Case c=new Case(Subject=subject,RecordTypeId=P04Integridad.CASO,AccountId=asset.AccountId,
     ContactId=asset.ContactId,AssetId=asset.Id,Status='P04_Nuevo',Origin='Web',P04_FechaIncidencia__c=Date.today());
 Database.DMLOptions options=new Database.DMLOptions();options.EmailHeader.triggerUserEmail=false;options.EmailHeader.triggerAutoResponseEmail=false;options.EmailHeader.triggerOtherEmail=false;c.setOptions(options);cases.add(c);
}
insert as user cases;
System.debug(LoggingLevel.ERROR,'P04_SECURITY_SAMPLE='+JSON.serialize(new Map<String,Object>{'ownCase'=>cases[0].Id,'teamCase'=>cases[1].Id,'account'=>asset.AccountId,'contact'=>asset.ContactId,'asset'=>asset.Id}));
