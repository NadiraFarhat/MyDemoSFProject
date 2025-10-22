public class PositionTriggerHandler {
 public static void updateStatus(List<Position__c> newPositions){
    for(Position__c pos:newPositions){
        pos.status__c='New';
    }
}

   

    public static void preventDelete(List<Position__c> oldPositions){

        for(Position__c pos:oldPositions){

            if(pos.status__c=='Open')

                pos.addError('Open Positions Should not be deleted');

                              }

    }

}