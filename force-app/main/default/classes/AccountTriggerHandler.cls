public class AccountTriggerHandler {
    public static boolean checkRecursion = true;
    public static void preventRecursion(List<Account> accList){
        if(AccountTriggerHandler.checkRecursion){
            AccountTriggerHandler.checkRecursion = false;
            
            List<Account> accountsToUpdate = new List<Account>();
            for(Account acc: accList){
                Account a = new Account(Id = acc.Id);
                Datetime now = Datetime.now();
                String gmtString = now.formatGmt('yyyy-MM-dd HH:mm:ss');
                a.Last_Modified_By_Trigger__c = gmtString;
                accountsToUpdate.add(a);
            }
            if(!accountsToUpdate.isEMpty()){
                update accountsToUpdate;}
        }
    }
    public static void updateContactPhone(List<Account> accList, Map<Id, Account> oldMap){
        Map<Id, String> accWithUpdatedPhoneMap = new Map<Id, String>();
        for(Account acc: accList){
            Account oldAcc = oldMap.get(acc.Id);
            if(oldAcc.Phone != acc.Phone){
                accWithUpdatedPhoneMap.put(acc.Id, acc.Phone);
            }
        }
        if(!accWithUpdatedPhoneMap.isEmpty()){
            List<Contact> contactsToUpdate = [Select Id , AccountId, Phone from Contact where AccountId IN: accWithUpdatedPhoneMap.keySet()];
                
            for(Contact con: contactsToUpdate){
                con.Phone = accWithUpdatedPhoneMap.get(con.AccountId);
            }
            if(!contactsToUpdate.isEmpty()){
                update contactsToUpdate;
            }
        }
    }
}