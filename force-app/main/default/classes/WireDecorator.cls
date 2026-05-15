public class WireDecorator {
    @AuraEnabled(Cacheable = true)
    public static string showMessage(){
        system.debug('Hi we Are Learning Wire Decorator');
        return 'This message is from Apex class';
    }

}