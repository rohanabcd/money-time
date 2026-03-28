using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.Text;
using System.Data;
using System.Data.SqlClient;

namespace PrimeTime
{
    public class Service1 : IService1
    {
        Concls ob = new Concls();

        public string LoginCheck(string uname, string pwd)
        {
            string q = "select User_type from Login where User_name='" + uname + "' and Password='" + pwd + "'";
            string type = ob.fn_scalar(q);
            return type;
        }

        // 1. Get Balance
        public decimal GetBalance(string accNo)
        {
            string q = "select Balance_amount from Account where Acc_no='" + accNo + "'";
            string bal = ob.fn_scalar(q);
            if (!string.IsNullOrEmpty(bal))
            {
                return Convert.ToDecimal(bal);
            }
            return 0;
        }

        // 2. Process Payment (Deduct)
        public bool ProcessPayment(string accNo, decimal amount, int userId)
        {
            // Verify user owns account AND has balance
            string q = "select Balance_amount from Account where Acc_no='" + accNo + "' and User_id=" + userId;
            string balStr = ob.fn_scalar(q);

            if (!string.IsNullOrEmpty(balStr))
            {
                decimal currentBal = Convert.ToDecimal(balStr);
                if (currentBal >= amount)
                {
                    decimal newBal = currentBal - amount;
                    string update = "update Account set Balance_amount=" + newBal + " where Acc_no='" + accNo + "'";
                    int i = ob.fn_nonquery(update);
                    return i == 1; // Success
                }
            }
            return false; // Fail
        }

        // 3. Deposit Money (Add)
        public bool DepositMoney(string accNo, decimal amount)
        {
            string update = "update Account set Balance_amount = Balance_amount + " + amount + " where Acc_no='" + accNo + "'";
            int i = ob.fn_nonquery(update);
            return i == 1;
        }

        // 4. Add New Account
        public string AddAccount(int userId, string type, string accNo, decimal initialBal)
        {
            // Check if account already exists
            string check = "select count(*) from Account where Acc_no='" + accNo + "'";
            string count = ob.fn_scalar(check);

            if (count != "0")
            {
                return "Duplicate";
            }

            string ins = "insert into Account values(" + userId + ",'" + type + "','" + accNo + "'," + initialBal + ")";
            int i = ob.fn_nonquery(ins);

            return i == 1 ? "Success" : "Error";
        }
    }
}