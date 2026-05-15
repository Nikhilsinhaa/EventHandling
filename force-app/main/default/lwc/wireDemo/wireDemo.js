import callApex from '@salesforce/apex/WireDecorator.showMessage';
import Contact_Department from '@salesforce/schema/Contact.Department';
import Contact_Name from '@salesforce/schema/Contact.Name';
import Contact_Phone from '@salesforce/schema/Contact.Phone';
import { getFieldValue, getRecord } from 'lightning/uiRecordApi';
import { api, LightningElement, wire } from 'lwc';

export default class WireDemo extends LightningElement {
    @api message;
    @api recordId;
    @wire(callApex)
    wireData({error, data}){
        if(data){
            this.message = data;
        }else if(error){
            this.message = error;
        }
    }
    @wire(getRecord,{recordId:'$recordId', fields:[Contact_Name, Contact_Phone, Contact_Department]})
    record;

    get name(){
        return this.record.data ?getFieldValue(this.record.data,Contact_Name):'NA';
    }
    get phone(){
        return this.record.data ?getFieldValue(this.record.data,Contact_Phone):'NA';
    }
    get department(){
        return this.record.data ?getFieldValue(this.record.data,Contact_Department):'NA';
    }
}