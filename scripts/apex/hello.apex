BankController controlObj = new BankController();
System.debug('Available Balance: ' + controlObj.getBalance('123'));

System.debug('Deposit Flag: ' + controlObj.deposit('123',20000));
System.debug('Available Balance: ' + controlObj.getBalance('123'));

Bulkification.deleteTrainee();

