using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

/// <summary>
/// Summary description for clsSQLInteractive
/// </summary>
public class clsSQLInteractive
{  

	public clsSQLInteractive()
	{
		//
		// TODO: Add constructor logic here
		//
	}

    SqlConnection Conn;
    public void OpenDBConnection( string strDBName)
    {

         string ConStr="";

        if(strDBName.ToString().ToLower() == "fundasmadeeasy")
            ConStr = ConfigurationSettings.AppSettings["ConStrSample"].ToString();
        else
            ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();

        Conn = new SqlConnection(ConStr);

        Conn.Open();

   }

    public Boolean CheckForKeyWords(int intSQLToAvoid, string strSQL)
    {
        int intLen1 = strSQL.Length;

        strSQL = strSQL.ToString().Trim();

        int intLen2 = strSQL.Length;

        //get the first word
        if (strSQL.ToString() != "")
        {
            //Check to avoid DDL Statements
            string[] arrString = new string[22];

            arrString[0] = "Grant ";
            arrString[1] = "Revoke ";
            arrString[2] = "Truncate ";
            arrString[3] = "Indexes ";
            arrString[4] = "Create ";
            arrString[5] = "Union1 ";
            arrString[6] = "Delete ";
            arrString[7] = "Insert ";
            arrString[8] = "Update ";
            arrString[9] = "Select ";
            arrString[10] = "View ";
            arrString[11] = "Drop ";
            arrString[12] = "Alter ";
            arrString[13] = "DENY ";
            arrString[14] = "REVERT";
            arrString[15] = "LearnerDetails"; //To restrict access to important tables
            arrString[16] = "LearnerIPs";
            arrString[17] = "ImpressionTBL";
            arrString[18] = "BrowserStatistics";
            arrString[19] = "sysobjects";
            arrString[20] = "INFORMATION_SCHEMA";
            arrString[21] = "sys.";

            //Making the SQL string into lower case
            strSQL = strSQL.ToString().ToLower();

            for (int j = 0; j < arrString.Length; j++)
            {

                if (j != intSQLToAvoid)
                {
                    
                    if (strSQL.IndexOf(arrString[j].ToString().ToLower()) != -1)
                        return false;
                }

            }

            //if (strSQL.IndexOf("Alter ") != -1 && strSQL.IndexOf("Create ") != -1 && strSQL.IndexOf("Drop ") != -1)
            //    return false;

            string[] arrSQLString = strSQL.Split(';');


            //int num = arrString.Length;

            for (int i = 0; i < arrSQLString.Length; i++)
            {

                //int intkeyWordString = arrString[i].IndexOf("Insert ");
                if (arrSQLString[i].Length > 10)
                {
                    string strQuery = arrSQLString[i].ToString();
                    int intkeyWordString = strQuery.IndexOf(arrString[intSQLToAvoid].ToString().ToLower());

                    //&& intkeyWordString > 10
                    if (intkeyWordString == -1) return false;
                }
            }

            //To check if "Select Into" has been used.
            if (arrString[intSQLToAvoid].ToString().ToLower() == "select ")
            {
                for (int i = 0; i < arrSQLString.Length; i++)
                {

                    //int intkeyWordString = arrString[i].IndexOf("Insert ");
                    if (arrSQLString[i].Length > 10)
                    {
                        string strQuery = arrSQLString[i].ToString();
                        int intkeyWordString1 = strQuery.IndexOf(arrString[intSQLToAvoid].ToString().ToLower());

                        //&& intkeyWordString > 10
                        //if (intkeyWordString1 == -1) return false;

                        int intkeyWordString2 = strQuery.IndexOf("into ");

                        //If You Find "into " string returns false
                        if (intkeyWordString1 != -1 && intkeyWordString2 != -1) return false;

                    }
                }
            }
        }
        return true;
    }

    public DataSet GetDataSet(string SQL)
    {
        //SqlConnection conn = new SqlConnection(ConnectionString);
        SqlDataAdapter da = new SqlDataAdapter();
        SqlCommand cmd = Conn.CreateCommand();
        cmd.CommandText = SQL;
        da.SelectCommand = cmd;
        DataSet ds = new DataSet();

        //conn.Open();
        da.Fill(ds);
        //conn.Close();

        return ds;
    }

    public string GenerateResultInHTML(DataSet DS)
    {
        int intNumRows = DS.Tables[0].Rows.Count;
        int intNumColumns = DS.Tables[0].Columns.Count;

        string strHTML;

        //width='" + ( 15 * intNumColumns) + "'
        strHTML = "\n\t<table border=" + Convert.ToChar(34) + "1" + Convert.ToChar(34) + " cellpadding=" + Convert.ToChar(34) + "5" + Convert.ToChar(34) +
            " style=" + Convert.ToChar(34) + "border-color: #086D9C;border-collapse:collapse;" + Convert.ToChar(34) + " >\n";
        strHTML = strHTML + "\t\t<tr class="  + Convert.ToChar(34) + "tableheader" + Convert.ToChar(34) + ">\n";

        for (int k = 0; k < intNumColumns; k++)
        {
            strHTML = strHTML + "\t\t\t<td class=" + Convert.ToChar(34) + "tablerows" + Convert.ToChar(34) + ">" + DS.Tables[0].Columns[k].ColumnName + "</td>\n";
        }

        strHTML = strHTML + "\t\t</tr>\n";
        if (intNumRows != 0)
        {
            for (int i = 0; i < intNumRows; i++)
            {
                strHTML = strHTML + "\t\t<tr>\n";

                for (int j = 0; j < intNumColumns; j++)
                {
                    if (DS.Tables[0].Rows[i][j].ToString() != "")
                    {
                        if (DS.Tables[0].Rows[i][j].GetType().ToString() == "System.Byte" ||
                            DS.Tables[0].Rows[i][j].GetType().ToString() == "System.Int16" || 
                            DS.Tables[0].Rows[i][j].GetType().ToString() == "System.Int32" || 
                            DS.Tables[0].Rows[i][j].GetType().ToString() == "System.Decimal")
                            strHTML = strHTML + "\t\t\t<td align=" + Convert.ToChar(34) + "center" + Convert.ToChar(34) + " class=" + Convert.ToChar(34) + "tablerows" + Convert.ToChar(34) + ">" + DS.Tables[0].Rows[i][j] + "</td>\n";
                        else
                            strHTML = strHTML + "\t\t\t<td align=" + Convert.ToChar(34) + "left" + Convert.ToChar(34) + " class=" + Convert.ToChar(34) + "tablerows" + Convert.ToChar(34) + ">" + DS.Tables[0].Rows[i][j] + "</td>\n";
                    }
                    else
                        strHTML = strHTML + "\t\t\t<td align=" + Convert.ToChar(34) + "center" + Convert.ToChar(34) + " class=" + Convert.ToChar(34) + "tablerows" + Convert.ToChar(34) + ">NULL</td>\n";
                }

                strHTML = strHTML + "\t\t</tr>\n";
            }
        }
        else
        {
            strHTML = strHTML + "\t\t<tr>\n";

            for (int j = 0; j < intNumColumns; j++)
            {
                strHTML = strHTML + "\t\t\t<td class=" + Convert.ToChar(34) + "tablerows" + Convert.ToChar(34) + ">" + "NULL" + "</td>\n";
            }

            strHTML = strHTML + "\t\t</tr>\n";
        }
        strHTML = strHTML + "\t</table>\n\t";

        return strHTML;

    }

    public string GenerateResultInHTML(DataSet DS, string strDataType)
    {
        int intNumRows = DS.Tables[0].Rows.Count;
        int intNumColumns = DS.Tables[0].Columns.Count;

        string strHTML;

        //width='" + ( 15 * intNumColumns) + "'
        strHTML = "<table border='1' cellpadding='5' >\n";
        strHTML = strHTML + "\t<tr class='TableHeader'>\n";

        for (int k = 0; k < intNumColumns; k++)
        {
            strHTML = strHTML + "<td><div>" + DS.Tables[0].Columns[k].ColumnName + "</div></td>";
        }

        strHTML = strHTML + "</tr>";
        if (intNumRows != 0)
        {
            for (int i = 0; i < intNumRows; i++)
            {
                strHTML = strHTML + "<tr>";

                for (int j = 0; j < intNumColumns; j++)
                {
                    strHTML = strHTML + "<td class='TableRows'>" + DS.Tables[0].Rows[i][j] + "</td>";
                }

                strHTML = strHTML + "</tr>";
            }
        }
        else
        {
            strHTML = strHTML + "<tr>";

            for (int j = 0; j < intNumColumns; j++)
            {
                strHTML = strHTML + "<td class='TableRows'>" + "null" + "</td>";
            }

            strHTML = strHTML + "</tr>";
        }
        strHTML = strHTML + "</table>";

        return strHTML;

    }

    public String GetDataForColumn(string strColumnName, string strTBLName, string strConditionColumn, string strConditionValue)
    {
        SqlCommand Cmd = new SqlCommand();

        Cmd.CommandText = "Select " + strColumnName + " from " + strTBLName + " where " + strConditionColumn + " = '" + strConditionValue + "'";
                                
        Cmd.Connection = Conn;
        var strData = Cmd.ExecuteScalar();

        //txtSQLInsert.Text = numRows + " Rows Affected";
        if (strData != null)
        {

            Cmd.Dispose();
            return (string)strData;
        }
        else
        {

            Cmd.Dispose();
            return "";
        }      
    }

    public int GetDataForColumn(string strColumnName, string strTBLName, string strConditionColumn, string strConditionValue, string strDataType)
    {
        SqlCommand Cmd = new SqlCommand();

        Cmd.CommandText = "Select " + strColumnName + " from " + strTBLName + " where " + strConditionColumn + " = '" + strConditionValue + "'";

        Cmd.Connection = Conn;
        var strData = Cmd.ExecuteScalar();

        //txtSQLInsert.Text = numRows + " Rows Affected";
        if (strData != null)
        {

            Cmd.Dispose();
            return (int)strData;
        }
        else
        {

            Cmd.Dispose();
            return 0;
        }
    }

    public string ExecuteSQL(string strSQL)
    {
        SqlCommand Cmd = new SqlCommand();

        //Cmd.CommandText = "Select " + strColumnName + " from " + strTBLName + " where " + strConditionColumn + " = '" + strConditionValue + "'";
        Cmd.CommandText = strSQL;

        Cmd.Connection = Conn;
        var strData = Cmd.ExecuteScalar();

        //txtSQLInsert.Text = numRows + " Rows Affected";
        if (strData != null)
        {

            Cmd.Dispose();
            return strData.ToString();
        }
        else
        {

            Cmd.Dispose();
            return "0";
        }

    }

    public void ClearData()
    {

            SqlCommand Cmd = new SqlCommand();


            Cmd.CommandText = "Delete ImpressionTBL";

            Cmd.Connection = Conn;
            Cmd.ExecuteNonQuery();
 
    }

    public string GetWelcomeName(string strLearnerEmailID)
    {
        return GetDataForColumn("FirstName", "LearnerDetails", "EmailID", strLearnerEmailID);
    }

    public void DisposeObjects()
    {
        //Closing DB Connection
        Conn.Close();

        Conn = null;
    }
}