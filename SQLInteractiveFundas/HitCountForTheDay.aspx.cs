using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class HitCountForTheDay : System.Web.UI.Page
{
    clsSQLInteractive objSQLInteractive;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["LearnerID"] == null)
        {
            Response.Redirect("LoginTutorial.aspx");
        }

        //if (Session["LearnerID"].ToString().ToLower() == "jayaprakash.jayaraman@yahoo.com")
        //{
            //Connect to DB
            objSQLInteractive = new clsSQLInteractive();
            objSQLInteractive.OpenDBConnection("FundMadeEasyData");
        // }
        //else
        //    Response.Redirect("LoginTutorial.aspx");

        if (!Page.IsPostBack)
        {
            string strSQL = "Select Tutorial, WebpageName, CONVERT(VARCHAR(15), HitDate, 106) HitDate, ClientIP," +
                " ViewCount from ImpressionTBL where HitDate = '" + DateTime.Now.ToString("dd-MMM-yyyy") + "'";

            if (txtClientIP.Text.ToString().Trim() != "")
            {
                string strData = txtClientIP.Text.ToString().Trim();
                string [] strSplit = strData.Split(',');

                string strClientIP = "";
                if (strData.IndexOf(',') != -1)
                {                    

                    for (int i = 0; i < strSplit.Length; i++)
                        strClientIP += "'" + strSplit[i].ToString().Trim() + "',";

                    strClientIP = strClientIP.Substring(0, strClientIP.Length - 1);
                }
                else
                    strClientIP = "'" + strData.ToString().Trim() + "'";

                strSQL += " and Client IP in (" + strClientIP + ")";

            }

            string strSQLFinal = strSQL + " Order By Tutorial, ClientIP, ViewCount Desc";

            //Response.Write(strSQLFinal + "<br><br>");

            DataSet DS = objSQLInteractive.GetDataSet(strSQLFinal);

            string strHTMLResult =  objSQLInteractive.GenerateResultInHTML(DS);

            divHitCountFortheDay.InnerHtml = strHTMLResult;

            //int intViewCount = objSQLInteractive.GetDataForColumn("SUM(ViewCount)", "ImpressionTBL", "HitDate", DateTime.Now.ToString("dd-MMM-yyyy"), "int");

            strSQL = "Select sum(tbl.ViewCount) from (" + strSQL + ") tbl;";

            //int intViewCount = objSQLInteractive.ExecuteSQL(strSQL);

            lblTotalCount.Text = objSQLInteractive.ExecuteSQL(strSQL);

            strSQL = "Select Tutorial, CONVERT(VARCHAR(15), HitDate, 106) HitDate," +
                " sum(ViewCount) ViewCount from ImpressionTBL where HitDate = '" + DateTime.Now.ToString("dd-MMM-yyyy") + "'";

            strSQLFinal = strSQL + " Group By Tutorial, HitDate";

            strSQLFinal += " Order By ViewCount Desc, Tutorial";

            DS = objSQLInteractive.GetDataSet(strSQLFinal);

            strHTMLResult = objSQLInteractive.GenerateResultInHTML(DS);

            divTutorialWiseHits.InnerHtml = strHTMLResult;

            objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
        }

        lblDateTime.Text = DateTime.Now.ToString("dd-MMM-yyyy HH:MM tt");

        btnClearData.Enabled = false;

        lblErrorMsg.Text = "";
    }


    protected void btnGetHitCount_Click(object sender, EventArgs e)
    {

        if (txtHitDate.Text.ToString().Trim() != "")
        {
            string strSQL = "Select Tutorial, WebpageName, CONVERT(VARCHAR(15), HitDate, 106) HitDate, ClientIP, " +
                                "ViewCount from ImpressionTBL where HitDate = '" + txtHitDate.Text.ToString().Trim() + "'";

            string strClientIP = "";

            if (txtClientIP.Text.ToString().Trim() != "")
            {
                string strData = txtClientIP.Text.ToString().Trim();
                string[] strSplit = strData.Split(',');
                
                if (strData.IndexOf(',') != -1)
                { 
                    for (int i = 0; i < strSplit.Length; i++)
                        strClientIP += "'" + strSplit[i].ToString().Trim() + "',";

                    strClientIP = strClientIP.Substring(0, strClientIP.Length - 1);
                }
                else
                    strClientIP = "'" + strData.ToString().Trim() + "'";

                strSQL += " and ClientIP in (" + strClientIP + ")";
                    
            }

            string strSQLFinal = strSQL + " Order By Tutorial, ClientIP, ViewCount Desc";

            //Response.Write(strSQLFinal + "<br><br>");

            DataSet DS = objSQLInteractive.GetDataSet(strSQLFinal);

            string strHTMLResult = objSQLInteractive.GenerateResultInHTML(DS);

            divHitCountFortheDay.InnerHtml = strHTMLResult;

            //int intViewCount = objSQLInteractive.GetDataForColumn("SUM(ViewCount)", "ImpressionTBL", "HitDate", txtHitDate.Text.ToString().Trim(), "int");

            strSQL = "Select sum(tbl.ViewCount) from (" + strSQL + ") tbl;";

            //int intViewCount = objSQLInteractive.ExecuteSQL(strSQL);

            lblTotalCount.Text = objSQLInteractive.ExecuteSQL(strSQL);

            strSQL = "Select Tutorial, CONVERT(VARCHAR(15), HitDate, 106) HitDate," +
                " sum(ViewCount) ViewCount from ImpressionTBL where HitDate = '" + txtHitDate.Text.ToString().Trim() + "'";

            if (txtClientIP.Text.ToString().Trim() != "")
                strSQL += " and ClientIP in (" + strClientIP + ")";

            strSQLFinal = strSQL + " Group By Tutorial, HitDate";

            strSQLFinal += " Order By ViewCount Desc, Tutorial";

            DS = objSQLInteractive.GetDataSet(strSQLFinal);

            strHTMLResult = objSQLInteractive.GenerateResultInHTML(DS);

            divTutorialWiseHits.InnerHtml = strHTMLResult;

        }
        else
            lblErrorMsg.Text = "Error: Hit Date is Mandatory. Choose a Date.";

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;

        //btnClearData.Enabled = true;
    }

    protected void btnClearData_Click(object sender, EventArgs e)
    {
        try
        {
            //objSQLInteractive = new clsSQLInteractive();

            //objSQLInteractive.OpenDBConnection("FundMadeEasyData");

            //objSQLInteractive.ClearData();

            objSQLInteractive.DisposeObjects(); objSQLInteractive = null;

            divHitCountFortheDay.InnerHtml = "";
        }
        catch (Exception ex)
        {
            lblErrorMsg.Text = ex.Message;
        }
    }
}