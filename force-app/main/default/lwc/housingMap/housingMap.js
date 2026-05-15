import getHouses from "@saleforce/apex/HouseService.getRecords";
import { LightningElement, wire } from 'lwc';

export default class HousingMap extends LightningElement {
    mapMarkers;
    error;
    @wire(getHouses)
    wiredHouses({error,data}){
        if(data){
            this.mapMarkers = data.map((element) =>{
                return{
                    location:{
                        Street: element.Address__c,
                        City: element.City__c,
                        State: element.state__c
                    },
                    title: element.Name
                };
            });
            this.error = undefined;
        }else if(error){
            this.error = error;
            this.mapMarkers = undefined;
        }
    }

}