trigger AccountTrigger on Account (after update) {
    AccountTriggerHandler.preventRecursion(Trigger.new);
    if(Trigger.isAfter && Trigger.isUpdate){
        AccountTriggerHandler.updateContactPhone(Trigger.new, Trigger.oldMap);
    }
}