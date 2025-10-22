public with sharing class BankController {

    // Method to get account by account number
    public BankAccount__c getAccount(String accountNumber) {
        List<BankAccount__c> accounts = [
            SELECT Name, AccountNumber__c, Balance__c, AccountType__c
            FROM BankAccount__c
            WHERE AccountNumber__c =:accountNumber
            LIMIT 1
        ];

        if (!accounts.isEmpty()) {
            return accounts[0];
        }
        return null;
    }

    // Method to get account balance
  public double getBalance(String accountNo){

   		double balance=0.0;

        BankAccount account=getAccount(accountNo);

       if(account!=null) 

       		balance=account.balance;  //if foundAccount is null then we will get NullPointerException

       else

           //throw create object of exception class.

           throw new AccountNotFoundException('Invalid Account Number'); 

       return balance;

   }

 public class AccountNotFoundException extends Exception {}

public class BankExecution {
    public static void execute() {
        try {
            Bank bank = new Bank();
            System.debug('Available Balance: ' + bank.getBalance('120'));
        } catch (Exception exp) {
            System.debug(exp.getMessage());
        }
    }
}




    // Method to deposit amount
    public Boolean deposit(String accountNumber, Double amount) {
        BankAccount__c acc = getAccount(accountNumber);
        if (acc != null) {
            acc.Balance__c += amount;
            update acc;
            System.debug('Deposit successful. New balance: ' + acc.Balance__c);
            return true;
        }
        System.debug('Account not found.');
        return false;
    }

    // Method to withdraw amount
    public Boolean withdraw(String accountNumber, Double amount) {
        BankAccount__c acc = getAccount(accountNumber);
        if (acc != null) {
            if (acc.Balance__c >= amount) {
                acc.Balance__c -= amount;
                update acc;
                System.debug('Withdrawal successful. New balance: ' + acc.Balance__c);
                return true;
            } else {
                System.debug('Insufficient balance.');
            }
        } else {
            System.debug('Account not found.');
        }
        return false;
    }
}
