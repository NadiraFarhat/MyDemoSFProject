trigger SendEmailTrigger on Contact (after insert, after delete) {
    if (Trigger.isInsert) {
        Integer recordCount = Trigger.new.size();
        
        // Call a utility method from EmailManager class
        EmailManager.sendEmail(
            'nadirafarhat770730@agentforce.com', 
            'Contact Record Update', 
            recordCount + ' contact(s) were inserted.'
        );
    }
    else if (Trigger.isDelete) {
        Integer recordCount = Trigger.old.size();
        
        // Call a utility method from EmailManager class
        EmailManager.sendEmail(
            'nadirafarhat770730@agentforce.com', 
            'Contact Record Deletion', 
            recordCount + ' contact(s) were deleted.'
        );
    }
}