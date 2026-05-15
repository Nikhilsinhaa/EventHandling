import { api, LightningElement, track } from 'lwc';

export default class DecoratorDemo extends LightningElement {
    @api recordId;
    @track message = 'This is my message for Record';

    handleEvent(event){
        this.message = event.target.value;
    }
}