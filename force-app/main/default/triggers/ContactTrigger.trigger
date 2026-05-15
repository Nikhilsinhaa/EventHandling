trigger ContactTrigger on Contact (after update, after insert, after delete) {
    if(trigger.isUpdate){
        ContactTriggerHandler.updateContactCount(Trigger.new, Trigger.oldMap);
        ContactTriggerHandler.updateAccountDesciption(Trigger.new, Trigger.oldMap);
        
    }
    if(trigger.isInsert){
        ContactTriggerHandler.updateContactCount(Trigger.new, NULL);
    }
    if(trigger.isDelete){
        ContactTriggerHandler.updateContactCount(Trigger.old, Trigger.oldMap);
    }
}