using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class SQLExample : System.Web.UI.Page
{
    SqlConnection Conn;
    protected void Page_Load(object sender, EventArgs e)
    {

        string ConStr = ConfigurationSettings.AppSettings["ConStrSample"].ToString();

        Conn = new SqlConnection(ConStr);

        Conn.Open();

        if (Session["strTBLName"] == null)
        {
            Random rnd = new Random();

            int intRndNum = rnd.Next(099, 999);

            //string strDate = DateTime.Now.ToString("dd-MMM-yyyy HH:MM:ss");

            string strDate = DateTime.Now.ToString("ddMMMyyyyHHMMss");

            string strTableName = "Employee" + intRndNum.ToString() +  strDate.ToString();

            //Add to Session
            Session.Add("strTBLName", strTableName);

            CreateTBL(strTableName);
        }
    }

    void CreateTBL(string strTBLName)
    {
        string strSQL = "CREATE TABLE [dbo].[" + strTBLName + "]( " +
                        " [EmployeeID] [varchar](50) primary key NOT NULL, " +
                        " [FirstName] [varchar](50) NOT NULL, " +
                        " [LastName] [varchar](50) NOT NULL, " +
                        " [DateOfBirth] [datetime] NULL, " +
                        " [Qualification] [varchar](50) NULL, " +
                        " [Country] [varchar](50) NULL) ";

        try
        {
            
                SqlCommand Cmd = new SqlCommand();

                Cmd.CommandText = strSQL;
                Cmd.Connection = Conn;
                int numRows = Cmd.ExecuteNonQuery();

                //txtSQL1.Text = numRows + " Rows Affected";

                Cmd.Dispose();
           

        }
        catch (Exception Ex)
        {
            lblMessage.Text = Ex.Message;
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        { 
            //Check to allow only the SQL Keyword under discussion.
            //Insert Statement
            if (CheckForKeyWords(7, txtSQLInsert.Text) == true)
            {
                SqlCommand Cmd = new SqlCommand();

                Cmd.CommandText = txtSQLInsert.Text.ToString().Trim();
                Cmd.Connection = Conn;
                int numRows = Cmd.ExecuteNonQuery();

                txtSQLInsert.Text = numRows + " Rows Affected";

                Cmd.Dispose();
            }
            else
            {
                txtSQLInsert.Text = "SQL Statement is not valid, only insert Statement allowed";
            }

        }
        catch (Exception Ex)
        {
            txtSQLInsert.Text = Ex.Message;
        }
        finally
        {
            string strSQL = "Select EmployeeID, FirstName, LastName,CONVERT(VARCHAR(15), DateOfBirth, 106) DateOfBirth, " +
                " Qualification, Country from " + Session["strTBLName"].ToString();
            DataSet DS = GetDataSet(strSQL);

            GridViewSQLinsert.DataSource = DS;
            GridViewSQLinsert.DataBind();

            DS.Dispose();
        }
    }

    public Boolean CheckForKeyWords(int intSQLToAvoid, string strSQL)
    {
         
        //get the first word

        if (strSQL.ToString() != "")
        {
            //Check to avoid DDL Statements
            string[] arrString = new string[12];

            arrString[0] = "Grant ";
            arrString[1] = "Revoke ";
            arrString[2] = "Truncate ";
            arrString[3] = "Indexes ";
            arrString[4] = "Create ";
            arrString[5] = "Union ";
            arrString[6] = "Delete ";
            arrString[7] = "Insert ";
            arrString[8] = "Update ";
            arrString[9] = "Select ";
            arrString[10] = "View ";
            arrString[11] = "Drop ";

            for (int j = 0; j < arrString.Length; j++)
            {

                if (j != intSQLToAvoid)
                {
                    
                    if (strSQL.IndexOf(arrString[j]) != -1)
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
                if (arrSQLString[i].Length > 25)
                {
                    string strQuery = arrSQLString[i].ToString();
                    int intkeyWordString = strQuery.IndexOf(arrString[intSQLToAvoid]);

                    //&& intkeyWordString > 10
                    if (intkeyWordString == -1 ) return false;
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


    protected void btnSubmitData_Click(object sender, EventArgs e)
    {
        try
        {
            //Check to allow only the SQL Keyword under discussion.
            //Update Statement
            if (CheckForKeyWords(8, txtSQLUpdate.Text) == true)
            {

                SqlCommand Cmd = new SqlCommand();

                Cmd.CommandText = txtSQLUpdate.Text.ToString().Trim();
                Cmd.Connection = Conn;
                int numRows = Cmd.ExecuteNonQuery();

                txtSQLUpdate.Text = numRows + " Rows Affected";

                Cmd.Dispose();
            }
            else
            {
                txtSQLUpdate.Text = "SQL Statement is not valid, only Update Statement allowed";
            }

        }
        catch (Exception Ex)
        {
            txtSQLUpdate.Text = Ex.Message;
        }
        finally
        {
            string strSQL = "Select EmployeeID, FirstName, LastName,CONVERT(VARCHAR(15), DateOfBirth, 106) DateOfBirth, " +
                " Qualification, Country from " + Session["strTBLName"].ToString();
            DataSet DS = GetDataSet(strSQL);

            GridViewSQLUpdate.DataSource = DS;
            GridViewSQLUpdate.DataBind();

            DS.Dispose();
        }
        
    }
    protected void BtnSubmitForSelect_Click(object sender, EventArgs e)
    {
        try
        {
            //Check to allow only the SQL Keyword under discussion.
            //Select Statement
            if (CheckForKeyWords(9, txtSQLSelect.Text) == true)
            {

                //SqlCommand Cmd = new SqlCommand();

                //Cmd.CommandText = txtSQLSelect.Text.ToString().Trim();
                //Cmd.Connection = Conn;
                //int numRows = Cmd.ExecuteNonQuery();

                //txtSQLSelect.Text = numRows + " Rows Affected";

                //Cmd.Dispose();

                string strSQL = txtSQLSelect.Text.ToString().Trim();
                DataSet DS = GetDataSet(strSQL);

                GridViewSQLSelect.DataSource = DS;
                GridViewSQLSelect.DataBind();

                DS.Dispose();
            }
            else
            {
                txtSQLSelect.Text = "SQL Statement is not valid, only Select Statement allowed";
            }

        }
        catch (Exception Ex)
        {
            txtSQLSelect.Text = Ex.Message;
        }
 
    }
    protected void btnForDelete_Click(object sender, EventArgs e)
    {
        try
        {
            //Check to allow only the SQL Keyword under discussion.
            //Update Statement
            if (CheckForKeyWords(6, txtSQLDelete.Text) == true)
            {

                SqlCommand Cmd = new SqlCommand();

                Cmd.CommandText = txtSQLDelete.Text.ToString().Trim();
                Cmd.Connection = Conn;
                int numRows = Cmd.ExecuteNonQuery();

                txtSQLDelete.Text = numRows + " Rows Affected";

                Cmd.Dispose();
            }
            else
            {
                txtSQLDelete.Text = "SQL Statement is not valid, only Update Statement allowed";
            }

        }
        catch (Exception Ex)
        {
            txtSQLDelete.Text = Ex.Message;
        }
        finally
        {
            string strSQL = "Select EmployeeID, FirstName, LastName,CONVERT(VARCHAR(15), DateOfBirth, 106) DateOfBirth, " +
                " Qualification, Country from " + Session["strTBLName"].ToString();
            DataSet DS = GetDataSet(strSQL);

            GridViewSQLDelete.DataSource = DS;
            GridViewSQLDelete.DataBind();

            DS.Dispose();
        }
        
    }

    //protected override void OnUnload(EventArgs e)
    //{
    //    try
    //    {

    //        SqlCommand Cmd = new SqlCommand();

    //        Cmd.CommandText = "Drop table [" + Session["strTBLName"].ToString() + "]";
    //        Cmd.Connection = Conn;
    //        int numRows = Cmd.ExecuteNonQuery();

    //        //txtSQL1.Text = numRows + " Rows Affected";

    //        Cmd.Dispose();


    //    }
    //    catch (Exception Ex)
    //    {
    //        lblMessage.Text = Ex.Message;
    //    }
    //}


}