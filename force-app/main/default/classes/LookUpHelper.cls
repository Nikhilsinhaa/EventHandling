public class LookUpHelper {
    @AuraEnabled(cacheable = True)
    public static list<Contact> getRecords(string accId){
        List<Contact> conList;
        try{
            if(accId != NULL){
                conList = [Select Id,Name, Phone from Contact where AccountID =:accId];
                return conList;
                
            }else{
                return conList;
            }
            
        }catch(Exception exp){
            throw new AuraHandledException(exp.getMessage());
            
        }
    }
    @AuraEnabled
    public static void deleteContacts(List<Id> contactIds){
        system.debug('contactIds +++'+ contactIds);
        try{
            List<Contact> contactList = [Select Id, Name from Contact where Id IN:contactIds];
            delete contactList;
        }catch(Exception exp){
            throw new AuraHandledException(exp.getMessage());
        }
    }
    
}