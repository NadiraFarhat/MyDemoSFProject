trigger ContactAfterInsert on Contact (before insert) {
    Contact cont = trigger.new[0];
    Account acc = new Account();
    acc.Name = cont.LastName + ' & Co';
}