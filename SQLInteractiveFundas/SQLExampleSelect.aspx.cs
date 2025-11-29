using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class SQLExampleSelect : System.Web.UI.Page
{
    SqlConnection Conn;
    clsSQLInteractive objSQLInteractive;

    protected void Page_Load(object sender, EventArgs e)
    {

        string ConStr = ConfigurationSettings.AppSettings["ConStrSample"].ToString();
        Conn = new SqlConnection(ConStr);
        Conn.Open();
        
        objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundasMadeEasy");

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLExampleSelect.aspx", "SQL");

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null;
        //-----------------------------------------------------------

        //Make the Label "Data in the Table" Invisible on load.
        h2.Visible = false;

        if (Session["strTBLName"] == null)
        {
            Response.Redirect("SQLExampleInsert.aspx?Msg='Data Not Found'");
        }

        //txtSQLSelect.Text = "Select * from " + Session["strTBLName"].ToString() + ";";

        string strSQL = "Select * from " + Session["strTBLName"].ToString() + ";";

        DataSet DS = objSQLInteractive.GetDataSet(strSQL);
        //divGridViewResult.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);
        divEmpData.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DS.Dispose();

        //if (!Page.IsPostBack)
        //{

        //    h2.Visible = true;
        //}

        if (!Page.IsPostBack)
        {
            Conn.Close();
            objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
        }
    }
    
    protected void BtnSubmitForSelect_Click(object sender, EventArgs e)
    {
        try
        {
            //Check to allow only the SQL Keyword under discussion.
            //Select Statement
            if (txtSQLSelect.Text.ToString().Trim() != "")
            {
                if (objSQLInteractive.CheckForKeyWords(9, txtSQLSelect.Text) == true)
                {

                    //Cmd.Dispose();
                    if (CheckIfData())
                    {
                        string strSQL = txtSQLSelect.Text.ToString().Trim();

                        DataSet DS = objSQLInteractive.GetDataSet(strSQL);
                        divGridViewResult.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

                        DS.Dispose(); Conn.Close();

                        h2.Visible = true;

                    }
                    else
                    {
                        Conn.Close();
                        Response.Redirect("SQLExampleInsert.aspx?Msg='Data Not Found'");
                    }
                }
                else
                {
                    txtSQLSelect.Text = "SQL Statement is not valid, only Select Statement allowed";

                    h2.Visible = false;
                }
            }
            else
            {
                txtSQLSelect.Text = "Copy and Paste the SQL Shown above, to Execute SQL";

                h2.Visible = false;

            }

        }
        catch (Exception Ex)
        {
            txtSQLSelect.Text = Ex.Message;

            //string strError = Ex.Message;
            //int intCheckForString = strError.IndexOf("ExecuteReader: CommandText property has not been initialized");

            //if (intCheckForString != -1)
            //    txtSQLSelect.Text = "Copy and Paste the SQL Shown above, to Execute SQL";

            h2.Visible = false;
            divGridViewResult.InnerHtml = "";
        }

        //Close DB Connection
        Conn.Close();

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
    }

    Boolean CheckIfData()
    {
        SqlCommand Cmd = new SqlCommand();

        Cmd.CommandText = "Select Count(EmployeeID) from " + Session["strTBLName"].ToString();
        Cmd.Connection = Conn;
        var strData = Cmd.ExecuteScalar();
        Cmd.Dispose();

        //txtSQLUpdate.Text = numRows + " Rows Affected";
        if (strData != null)
            if ((int)strData != 0)
                return true;

        return false;

    }


}