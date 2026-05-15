public class ContactTriggerHandler {
    public static void updateAccountDesciption(List<Contact> conList,Map<Id, Contact> oldMap){
        Map<Id, String> accWithUpdatedDecriptionMap = new Map<Id, String>();
        for(Contact con: conList){
            Contact oldCon = oldMap.get(con.Id);
            if(con.Description != oldCon.Description){
                accWithUpdatedDecriptionMap.put(con.AccountId, con.Description);
            }
        }
        if(!accWithUpdatedDecriptionMap.isEmpty()){
            List<Account> accToUpdate = [Select Id from Account where Id IN: accWithUpdatedDecriptionMap.keySet()];
            for(Account acc:accToUpdate){
                acc.description = accWithUpdatedDecriptionMap.get(acc.Id);
            }
            if(!accToUpdate.isEMpty()){
                update accToUpdate;}
        }
    }
    public static void updateContactCount(List<Contact> conList,Map<Id, Contact> oldMap){
        Set<Id> accWithUpdateContactSet = new Set<Id>();
        if(conList != NULL){
            for(Contact con: conList){
                //Insert or Undelete
                if(oldMap == Null && con.AccountId != Null){
                    accWithUpdateContactSet.add(con.AccountId);
                }
                //update and Accounts Ids changed
                else if(oldMap != NULL & con.AccountId != oldMap.get(con.AccountId).AccountId){
                    if(con.AccountId != Null)  accWithUpdateContactSet.add(con.AccountId);                             
                    if(oldMap.get(con.AccountId).AccountId != Null) accWithUpdateContactSet.add(oldMap.get(con.AccountId).AccountId);
                }
            }
        }
        //deletion
        if(conList == NULL && oldMap != NULL){
            for(Contact OldCon : oldMap.values()){
                if(oldCon.AccountId != NULL) accWithUpdateContactSet.add(oldCon.AccountId);
            }
        }
        
        
        
        Map<Id, Integer> totalContactsMap = new Map<Id, Integer>();
        if(!accWithUpdateContactSet.isEMpty()){
            for(AggregateResult arr: [Select Count(Id)totalc, AccountId from Contact where AccountId IN:accWithUpdateContactSet Group By AccountId]){
                Integer totalCount = (Integer)arr.get('totalc');
                Id accId = (Id)arr.get('AccountId');
                totalContactsMap.put(accId,totalCount);
            }
            List<Account> accToUpdate = [Select Id,No_of_Contacts__c from Account where Id IN: accWithUpdateContactSet];
            for(Account acc:accToUpdate){
                acc.No_of_Contacts__c= totalContactsMap.get(acc.Id);
            }
            if(!totalContactsMap.isEmpty()){
                update accToUpdate;
            }
        }
    }
}