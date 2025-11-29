using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_ADSQL_CASEStatement : System.Web.UI.Page
{
    //SqlConnection Conn;
    clsSQLInteractive objSQLInteractive;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["LearnerID"] == null)
        {
            //Response.Redirect("LoginTutorial.aspx");
        }

        //Update Hit Count
        //----------------------------------------------
        objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundMadeEasyData");

        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("ADSQL_CASEStatement.aspx", "SQL");

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null;
        //-----------------------------------------------------------

        //Welcome Message after Login
        //clsSQLFundasMenu objSQLLeftMenu = new clsSQLFundasMenu();
        //divWelcomeMessage.InnerHtml = objSQLLeftMenu.SQLInteractiveWelcome(Session["LearnerID"].ToString());

        //Make the Label "Data in the Table" Invisible on load.
        h2.Visible = false;

        DataSet DS = objSQLInteractive.GetDataSet("Select * from ProfileInfo");
        divProfileInfoTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        string strSQL = "Select DATEDIFF(yyyy, DateOfBirth, GETDATE()) as Age , " +
                "(Case When PersonsSex = 'Male' then 1 else 0 End) as MaleCount, " +
                "(Case When PersonsSex = 'Female' then 1 else 0 End) as FemaleCount " +
                "From ProfileInfo ";

        DS = objSQLInteractive.GetDataSet(strSQL);
        divPersonsSexTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DS.Dispose();

        if (txtSQLSelect.Text.ToString().Trim() == "")
        txtSQLSelect.Text = "Select tbl.Age, " +
            "\n SUM(tbl.MaleCount) as MaleCount, " +
            "\n SUM(tbl.FemaleCount) as FemaleCount, " +
            "\n (SUM(tbl.MaleCount) + SUM(tbl.FemaleCount)) as TotalCount " +
            "\n From " +
            "\n ( " +
            "\n Select DATEDIFF(yyyy, DateOfBirth, GETDATE()) as Age , " +
            "\n (Case When PersonsSex = 'Male' then 1 else 0 End) as MaleCount, " +
            "\n (Case When PersonsSex = 'Female' then 1 else 0 End) as FemaleCount " +
            "\n From ProfileInfo " +
            "\n )as tbl " +
            "\n Group By tbl.Age; ";

        if (!Page.IsPostBack)
        {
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

                    string strSQL = txtSQLSelect.Text.ToString().Trim();

                    DataSet DS = objSQLInteractive.GetDataSet(strSQL);

                    divGridViewResult.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

                    DS.Dispose();

                    h2.Visible = true;

                }
                else
                {
                    txtSQLSelect.Text = "SQL Statement is not valid, only Select Statement allowed";

                    h2.Visible = false;
                    divGridViewResult.InnerHtml = "";
                }
            }
            else
            {
                txtSQLSelect.Text = "Copy and Paste the SQL Shown above, to Execute SQL";

                h2.Visible = false;
                divGridViewResult.InnerHtml = "";
            }
        }
        catch (Exception Ex)
        {
            txtSQLSelect.Text = Ex.Message;

            h2.Visible = false;
            divGridViewResult.InnerHtml = "";

        }

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
    }

}