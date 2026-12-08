// Solo los dos IDs temporales y los ocho originales del archivo privado. Sin borrado por prefijos.
System.assert(FeatureManagement.checkPermission('P04_Administrar'),'Falta autorización administrativa.');
Set<Id> ids=new Set<Id>{'__OWN__','__TEAM__'};
Set<Id> originals=new Set<Id>{'__ACCOUNTA__','__ACCOUNTB__','__CONTACTA__','__CONTACTB__','__ASSETA__','__ASSETB__','__CASEA__','__CASEB__'};
System.assertEquals(2,ids.size(),'Se requieren dos temporales distintos.');
System.assertEquals(8,originals.size(),'Se requieren los ocho originales distintos.');
for(Id id:ids)System.assert(!originals.contains(id),'La limpieza no puede incluir originales.');
System.assertEquals(Id.valueOf('__ACCOUNTA__'),Id.valueOf('__ACCOUNT__'),'Cliente temporal inesperado.');
List<Case> rows=[SELECT Id,Subject,AccountId,Account.AccountNumber,ContactId,AssetId,RecordTypeId FROM Case WHERE Id IN :ids WITH USER_MODE];
System.assertEquals(2,rows.size(),'Deben existir ambos temporales; revisar antes de limpiar.');
for(Case row:rows){
    Boolean expectedSubject=row.Subject!=null&&(row.Subject.startsWith('P04 S04 TEMP ')||row.Subject.startsWith('Prueba de acceso: '));
    System.assert(expectedSubject,'Asunto temporal inesperado.');
    System.assertEquals(Id.valueOf('__ACCOUNT__'),row.AccountId,'Cliente inesperado.');
    System.assertEquals('P04-S03-DEMO-A',row.Account.AccountNumber,'Cliente fuera de muestra.');
    System.assertEquals(Id.valueOf('__CONTACTA__'),row.ContactId,'Contacto temporal inesperado.');
    System.assertEquals(Id.valueOf('__ASSETA__'),row.AssetId,'Producto temporal inesperado.');
    System.assertEquals(P04Integridad.CASO,row.RecordTypeId,'Tipo inesperado.');
}
delete as user rows;
System.assertEquals(0,[SELECT COUNT() FROM Case WHERE Id IN :ids WITH USER_MODE]);
// Cualquier fallo posterior revierte también el borrado en esta misma transacción.
System.assertEquals(2,[SELECT COUNT() FROM Account WHERE Id IN :originals AND AccountNumber IN ('P04-S03-DEMO-A','P04-S03-DEMO-B') WITH USER_MODE],'Revisar clientes originales.');
System.assertEquals(2,[SELECT COUNT() FROM Contact WHERE Id IN :originals AND AccountId IN ('__ACCOUNTA__','__ACCOUNTB__') WITH USER_MODE],'Revisar contactos originales.');
System.assertEquals(2,[SELECT COUNT() FROM Asset WHERE Id IN :originals AND AccountId IN ('__ACCOUNTA__','__ACCOUNTB__') AND RecordTypeId=:P04Integridad.PRODUCTO WITH USER_MODE],'Revisar productos originales.');
System.assertEquals(2,[SELECT COUNT() FROM Case WHERE Id IN :originals AND AccountId IN ('__ACCOUNTA__','__ACCOUNTB__')
    AND ContactId IN ('__CONTACTA__','__CONTACTB__') AND AssetId IN ('__ASSETA__','__ASSETB__') AND RecordTypeId=:P04Integridad.CASO
    AND (Subject LIKE 'P04 DEMO - %' OR Subject IN ('Impresora N1: atasco de papel (ficticio)','Impresora S1: impresión con manchas (ficticio)')) WITH USER_MODE],'Revisar casos originales.');
System.debug(LoggingLevel.ERROR,'P04_SECURITY_CLEANUP_OK');
