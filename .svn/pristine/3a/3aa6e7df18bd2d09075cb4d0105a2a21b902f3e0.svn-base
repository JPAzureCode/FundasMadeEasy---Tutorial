using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_HitCountPerDay : System.Web.UI.Page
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
        //}
        //else
        //    Response.Redirect("LoginTutorial.aspx");

        if (!Page.IsPostBack)
        {
            //string strSQL = "Select Tutorial, WebpageName, CONVERT(VARCHAR(15), HitDate, 106) HitDate, ClientIP, " +
            //                    "ViewCount from ImpressionTBL where HitDate = '" + DateTime.Now.ToString("dd-MMM-yyyy") + "'";
            string [] arrMonth = arrMonth = new string[] {"Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec" };

            string strFromDate = "1-" + arrMonth[DateTime.Now.Month - 1] + "-" + DateTime.Now.Year;
            string strToDate = DateTime.DaysInMonth(DateTime.Now.Year, DateTime.Now.Month) + "-" + arrMonth[DateTime.Now.Month - 1] + DateTime.Now.Year;

            txtFromDate.Text = strFromDate;
            txtToDate.Text = strToDate;

            string strSQL = "Select Max(tbl.Hitcount) MaxCount , Min(tbl.Hitcount) MinCount , Sum(tbl.Hitcount) TotalHitCount, Avg(tbl.Hitcount) AveragePerDay " +
                            "from " +
                            "(Select HitDate, Sum(viewCount) Hitcount " +
                            " from ImpressionTBL " +
                            " where HitDate >= '" + txtFromDate.Text.ToString().Trim() + "' and HitDate <= '" + txtToDate.Text.ToString().Trim()  + "'" +
                            " Group By HitDate) tbl";

            //if (txtClientIP.Text.ToString().Trim() != "")
            //{
            //    string strData = txtClientIP.Text.ToString().Trim();
            //    string[] strSplit = strData.Split(',');

            //    string strClientIP = "";

            //    for (int i = 0; i < strSplit.Length; i++)
            //        strClientIP += "'" + strSplit[i].ToString() + "',";

            //    strClientIP = strClientIP.Substring(0, strClientIP.Length - 1);

            //    strSQL += " and Client IP in (" + strClientIP + ")";

            //}

            //strSQL += " Order By Tutorial, ClientIP, ViewCount Desc";

            DataSet DS = objSQLInteractive.GetDataSet(strSQL);

            divGetMaxMinAndTotal.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

            strSQL = "Select CONVERT(VARCHAR(15), HitDate, 106) HitDate, Sum(viewCount) Hitcount " +
                            " from ImpressionTBL " +
                            " where HitDate >= '" + txtFromDate.Text.ToString().Trim() + "' and HitDate <= '" + txtToDate.Text.ToString().Trim() + "'" +
                            " Group By HitDate " +
                            " Order By HitDate "; 

            DS = objSQLInteractive.GetDataSet(strSQL);

            divGetHitCountPerDay.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

            //divHitCountFortheDay.InnerHtml = strHTMLResult;

            //int intViewCount = objSQLInteractive.GetDataForColumn("SUM(ViewCount)", "ImpressionTBL", "HitDate", DateTime.Now.ToString("dd-MMM-yyyy"), "int");

            //lblTotalCount.Text = intViewCount.ToString();

            objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
        }

        lblDateTime.Text = DateTime.Now.ToString("dd-MMM-yyyy HH:MM tt");

        //btnClearData.Enabled = false;
    }


    protected void btnGetHitPerDay_Click(object sender, EventArgs e)
    {

        if (txtFromDate.Text.ToString().Trim() != "" && txtToDate.Text.ToString().Trim() != "")
        {
            //string strSQL = "Select Tutorial, WebpageName, CONVERT(VARCHAR(15), HitDate, 106) HitDate, ClientIP, " +
            //                    "ViewCount from ImpressionTBL where HitDate = '" + txtHitDate.Text.ToString().Trim() + "'";

            string strSQL = "Select Max(tbl.Hitcount) MaxCount , Min(tbl.Hitcount) MinCount , Sum(tbl.Hitcount) TotalHitCount, Avg(tbl.Hitcount) AveragePerDay " +
                "from " +
                "(Select HitDate, Sum(viewCount) Hitcount " +
                " from ImpressionTBL " +
                " where HitDate >= '" + txtFromDate.Text.ToString().Trim() + "' and HitDate <= '" + txtToDate.Text.ToString().Trim() + "'" +
                " Group By HitDate) tbl";

            //if (txtClientIP.Text.ToString().Trim() != "")
            //{
            //    string strData = txtClientIP.Text.ToString().Trim();
            //    string[] strSplit = strData.Split(',');

            //    string strClientIP = "";

            //    for (int i = 0; i < strSplit.Length; i++)
            //        strClientIP += "'" + strSplit[i].ToString() + "',";

            //    strClientIP = strClientIP.Substring(0, strClientIP.Length - 1);

            //    strSQL += " and ClientIP in (" + strClientIP + ")";

            //}

            //strSQL += " Order By Tutorial, ViewCount Desc";

            DataSet DS = objSQLInteractive.GetDataSet(strSQL);

            divGetMaxMinAndTotal.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

            strSQL = "Select CONVERT(VARCHAR(15), HitDate, 106), Sum(viewCount) Hitcount " +
                            " from ImpressionTBL " +
                            " where HitDate >= '" + txtFromDate.Text.ToString().Trim() + "' and HitDate <= '" + txtToDate.Text.ToString().Trim() + "'" +
                            " Group By HitDate " +
                            " Order By HitDate ";

            DS = objSQLInteractive.GetDataSet(strSQL);

            divGetHitCountPerDay.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

            //DataSet DS = objSQLInteractive.GetDataSet(strSQL);

            //string strHTMLResult = objSQLInteractive.GenerateResultInHTML(DS);

            //divHitCountFortheDay.InnerHtml = strHTMLResult;

            //int intViewCount = objSQLInteractive.GetDataForColumn("SUM(ViewCount)", "ImpressionTBL", "HitDate", txtHitDate.Text.ToString().Trim(), "int");

            //lblTotalCount.Text = intViewCount.ToString();


        }
        else
            lblErrorMsg.Text = "From and To Hit Dates are Mandatory.";

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;

        //btnClearData.Enabled = true;
    }

}