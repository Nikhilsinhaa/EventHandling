import deleteContacts from '@salesforce/apex/LookUpHelper.deleteContacts';
import callApex from '@salesforce/apex/LookUpHelper.getRecords';
import { LightningElement } from 'lwc';

export default class ShowAccountLookup extends LightningElement {
    columns = [{label : 'Name', fieldName : 'Name'},
                {label: 'Phone', fieldName : 'Phone'}
    ];
    accountId;
    contactList;
    selectedContactIds = [];
    showTable = false;
    handleChange(event){
        this.accountId = event.detail.recordId;
        console.log('+++++this.accountId');
        this.contactList =[];
        this.showTable = false;
        if(this.accountId){
            this.callImperative(event);
        }
    }
    handleRowSelection(event){
        this.selectedContactIds = event.detail.selectedRows.map(row => row.Id);
    }
    handleDelete(){
        if(this.selectedContactIds.length>0){
            deleteContacts({contactIds : this.selectedContactIds});
        }
        
    }
    async callImperative(event){
        try{
            const result = await callApex({accId : this.accountId});
            this.contactList = result;
            this.showTable = true;
        }catch(error){
            this.contactList = undefined;
            this.showTable = false;
        }
    }
    //Imperative Appraoch
    /*callImperative(event){
        callApex({accId : this.accountId})
        .then(result=>{
            this.contactList = result;
            this.showTable = true;
        })
        .catch(error=>{
            this.contactList = undefined;
            this.showTable = false;
            console.error('Wire error:', error);
        })
    }*/

    //Declarative Approach
    /*
    @wire(callApex,{accId : '$accountId'})
    wireData({error,data}){
        if(data){
            this.contactList = data;
            this.showTable = true;
        }else if(error){
            this.contactList = undefined;
            this.showTable = false;
            console.error('Wire error:', error);
        }
    };
    */
}