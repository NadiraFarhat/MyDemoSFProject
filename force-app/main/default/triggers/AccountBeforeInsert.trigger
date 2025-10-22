trigger AccountBeforeInsert on Account (before insert, before update) {
    // Loop through all Account records in the trigger context
    for (Account acc : Trigger.new) {
        // Append ' & Co' to the Account Name
        acc.Name = acc.Name + ' & Co';
    }
    
    System.debug('Before Insert/Update Trigger on Account');
}