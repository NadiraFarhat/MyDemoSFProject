trigger PositionTrigger on Position__c (before insert,before delete) {

              /*System.debug('New: '+Trigger.New);

    System.debug('Old: '+Trigger.Old);

    System.debug('NewMap: '+Trigger.NewMap);

    System.debug('OldMap: '+Trigger.OldMap);*/

    /*

    List<Position__c> newPositions=Trigger.New;

    for(Position__c pos:newPositions){

        pos.status__c='New';

    } */

    if(Trigger.isBefore){

        if(Trigger.isInsert){

            PositionTriggerHandler.updateStatus(Trigger.New);

        }

        if(Trigger.isUpdate){

           

        }

        if(Trigger.isDelete){

            PositionTriggerHandler.preventDelete(Trigger.Old);

        }

    }

    if(Trigger.isAfter){

       

    }

      

    

}

