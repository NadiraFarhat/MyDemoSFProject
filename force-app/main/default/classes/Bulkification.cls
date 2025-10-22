public with sharing class Bulkification {

    public static void insertTrainee(){

        List<Trainee1__c> trainees=new List<Trainee1__c>();

        for(Integer i=1;i<=200;i++){

            trainees.add(new Trainee1__c(Name='Trainee-'+i,Email__c='Trainee-'+i+'@gmail.com'));

        }

        //insert trainees;

        Database.saveResult[] result=Database.insert(trainees,true);

        for(Database.saveResult res:result){

            if(res.isSuccess()){

                System.debug('Success: '+res.getId());

            }else{

                for(Database.Error err: res.getErrors()){

                    System.debug(err.getMessage());

                }

            }

        }
  

 

    }
    public static void deleteTrainee(){
        List<Trainee__c> trainees=[SELECT Name,Email__c FROM Trainee__c WHERE Name!='Raj'];
        delete trainees; //Database.delete(trainees,false);
    }

}