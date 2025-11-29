using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_ADSQL_SubQuery_ProdDeliveryStat : System.Web.UI.Page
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
        objSQLFundasCommon.AddHitsToDB("ADSQL_SubQuery_ProdDeliveryStat.aspx", "SQL");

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

        DataSet DS = objSQLInteractive.GetDataSet("Select * from Product");
        divProductTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DS = objSQLInteractive.GetDataSet("Select * from ProductDeliveryTBL");
        divProductDeliveryTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        string strSQL = "Select ProductID, " +
                "(Case when DeliveryStatus = 'Delivered' then 1 else 0 end) as Delivered_Count, " +
                "(Case when DeliveryStatus = 'NotDelivered' then 1 else 0 end) as NotDelivered_Count " +
                "From ProductDeliveryTBL ";

        DS = objSQLInteractive.GetDataSet(strSQL);
        divDeliveryStatusTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        DS.Dispose();

        if (txtSQLSelect.Text.ToString().Trim() == "")
        txtSQLSelect.Text = "Select tbl.ProductID, P.ProductDesc, " +
            "\n SUM(tbl.Delivered_Count) as Delivered, " +
            "\n SUM(tbl.NotDelivered_Count) as NotDelivered " +
            "\n From " +
            "\n ( " +
            "\n Select ProductID, " +
            "\n (Case when DeliveryStatus = 'Delivered' then 1 else 0 end) as Delivered_Count, " +
            "\n (Case when DeliveryStatus = 'NotDelivered' then 1 else 0 end) as NotDelivered_Count " +
            "\n From ProductDeliveryTBL " +
            "\n ) as tbl " +
            "\n INNER JOIN Product as P on tbl.ProductID = P.ProductID " +
            "\n GROUP BY tbl.ProductID, P.ProductDesc " +
            "\n ORDER BY tbl.ProductID; ";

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