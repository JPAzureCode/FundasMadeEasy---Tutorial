using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

/// <summary>
/// Summary description for clsHTMLPreview
/// </summary>
public class clsHTMLPreview
{
    SqlConnection Conn;
	public clsHTMLPreview()
	{
        //Open DB Connection
        string ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();

        Conn = new SqlConnection(ConStr);

        Conn.Open();

    }

    //public void OpenDBConnection()
    //{
    //    //Open DB Connection
    //    string ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();

    //    Conn = new SqlConnection(ConStr);

    //    Conn.Open();

    //}

    public void UpdateHTMLtoDB(string strHTMLData, string strTBLName, string strColumnName)
    {
        //limit the HTML data to 995 characters
        if (strHTMLData.Length > 995)
            strHTMLData = strHTMLData.Substring(0, 995);

        //Replace Single quote
        strHTMLData = strHTMLData.Replace("'", " ");

        //Replace semicolon
        //strHTMLData = strHTMLData.Replace(";", " ");

        //Updating the Database
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = Conn;
        
        cmd.CommandText = "Update " + strTBLName + " Set " + strColumnName + " = '" + strHTMLData.ToString() + "'";

        cmd.ExecuteNonQuery();

        cmd.Dispose();

    }

    public void UpdateHTMLtoDB(string strHTMLData, string strTBLName, string strColumnName, int intLength)
    {
        intLength = intLength - 5;

        //limit the HTML data to  characters
        if (strHTMLData.Length > intLength)
            strHTMLData = strHTMLData.Substring(0, intLength);

        //Replace Single quote
        strHTMLData = strHTMLData.Replace("'", " ");

        //Replace semicolon
        //strHTMLData = strHTMLData.Replace(";", " ");

        //Updating the Database
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = Conn;

        cmd.CommandText = "Update " + strTBLName + " Set " + strColumnName + " = '" + strHTMLData.ToString() + "'";

        cmd.ExecuteNonQuery();

        cmd.Dispose();

    }

    public string RetrieveHTMLfromDB(string strTBLName, string strColumnName)
    {
        //Retrieving HTML from DB
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = Conn;

        cmd.CommandText = "Select " + strColumnName + " from " + strTBLName;

        SqlDataReader dataReader = cmd.ExecuteReader();

        string strHTMLfromDB = "";
        if (dataReader.Read())
        {
            strHTMLfromDB = dataReader[strColumnName].ToString();

        }

        dataReader.Close();

        cmd.CommandText = "Update " + strTBLName + " Set " + strColumnName + " = ' '";

        cmd.ExecuteNonQuery();

        cmd.Dispose();

        return strHTMLfromDB;
    }

    public void UpdateDefaultHTML(string strDefaultTBLName, string strDefaultColumnName, string strData)
    {
        //Update Default text for Iframes
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = Conn;

        cmd.CommandText = "Update " + strDefaultTBLName + " Set " + strDefaultColumnName + " = '" + strData.ToString().Trim()  + "'";

        cmd.ExecuteNonQuery();

        cmd.Dispose();

    }

    public string RetrieveDefaultHTMLfromDB(string strDefaultTBLName, string strDefaultColumnName)
    {
        //Retrieving HTML from DB
        SqlCommand cmd = new SqlCommand();
        cmd.Connection = Conn;

        cmd.CommandText = "Select " + strDefaultColumnName + " from " + strDefaultTBLName;

        SqlDataReader dataReader = cmd.ExecuteReader();

        string strHTMLfromDB = "";
        if (dataReader.Read())
        {
            strHTMLfromDB = dataReader[strDefaultColumnName].ToString();

        }

        dataReader.Close();

        cmd.Dispose();

        return strHTMLfromDB;
    }

    public void DisposeDBConnection()
    {
        Conn.Close();

        Conn = null;

    }
}