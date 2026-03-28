using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.Text;

namespace PrimeTime
{
    [ServiceContract]
    public interface IService1
    {
        [OperationContract]
        string LoginCheck(string uname, string pwd);

        // 1. Get Balance
        [OperationContract]
        decimal GetBalance(string accNo);

        // 2. Process Payment (Deduct Money)
        [OperationContract]
        bool ProcessPayment(string accNo, decimal amount, int userId);

        // 3. Deposit Money (Add Money)
        [OperationContract]
        bool DepositMoney(string accNo, decimal amount);

        // 4. Link New Account
        [OperationContract]
        string AddAccount(int userId, string type, string accNo, decimal initialBal);
    }
}