using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_HitCountPerPage : System.Web.UI.Page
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
    
            string[] arrMonth = arrMonth = new string[] { "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" };

            string strFromDate = "1-" + arrMonth[DateTime.Now.Month - 1] + "-" + DateTime.Now.Year;
            string strToDate = DateTime.DaysInMonth(DateTime.Now.Year, DateTime.Now.Month) + "-" + arrMonth[DateTime.Now.Month - 1] + DateTime.Now.Year;

            txtFromDate.Text = strFromDate;
            txtToDate.Text = strToDate;

            /*
            Select Tutorial, WebpageName, sum(viewCount) Hitcount from ImpressionTBL 
            where HitDate >= '1-Nov-2013' and HitDate <= '30-Nov-2013'
            Group By WebpageName, Tutorial
            Order by Tutorial, Hitcount desc */

            string strSQL = "Select Tutorial, WebpageName, sum(viewCount) Hitcount from ImpressionTBL " +
                            "where HitDate >= '" + txtFromDate.Text.ToString().Trim() + "' and HitDate <= '" + txtToDate.Text.ToString().Trim() + "' " +
                            "Group By WebpageName, Tutorial ";

            string strSQLTotalCount = "Select sum(tbl.Hitcount) from (" + strSQL + ") tbl;";

            strSQL += "Order by Tutorial, Hitcount desc";
            DataSet DS = objSQLInteractive.GetDataSet(strSQL);

            
            //strSQL = "Select sum(tbl.ViewCount) from (" + strSQL + ") tbl;";

            //int intViewCount = objSQLInteractive.ExecuteSQL(strSQL);

            lblTotalCount.Text = objSQLInteractive.ExecuteSQL(strSQLTotalCount);

            divGetHitCountPerPage.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

            //strSQL = "Select CONVERT(VARCHAR(15), HitDate, 106) HitDate, Sum(viewCount) Hitcount " +
            //                " from ImpressionTBL " +
            //                " where HitDate >= '" + txtFromDate.Text.ToString().Trim() + "' and HitDate <= '" + txtToDate.Text.ToString().Trim() + "'" +
            //                " Group By HitDate " +
            //                " Order By HitDate ";

            //DS = objSQLInteractive.GetDataSet(strSQL);

            //divGetHitCountPerDay.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);


            objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
        }

        lblDateTime.Text = DateTime.Now.ToString("dd-MMM-yyyy HH:MM tt");

        //btnClearData.Enabled = false;
    }


    protected void btnGetHitPerPage_Click(object sender, EventArgs e)
    {

        if (txtFromDate.Text.ToString().Trim() != "" && txtToDate.Text.ToString().Trim() != "")
        {

            //string strSQL = "Select Max(tbl.Hitcount) MaxCount , Min(tbl.Hitcount) MinCount , Sum(tbl.Hitcount) TotalHitCount, Avg(tbl.Hitcount) AveragePerDay " +
            //    "from " +
            //    "(Select HitDate, Sum(viewCount) Hitcount " +
            //    " from ImpressionTBL " +
            //    " where HitDate >= '" + txtFromDate.Text.ToString().Trim() + "' and HitDate <= '" + txtToDate.Text.ToString().Trim() + "'" +
            //    " Group By HitDate) tbl";            

            string strSQL = "Select Tutorial, WebpageName, sum(viewCount) Hitcount from ImpressionTBL " +
                            "where HitDate >= '" + txtFromDate.Text.ToString().Trim() + "' and HitDate <= '" + txtToDate.Text.ToString().Trim() + "' " +
                            "Group By WebpageName, Tutorial ";

            string strSQLTotalCount = "Select sum(tbl.Hitcount) from (" + strSQL + ") tbl;";

            strSQL += "Order by Tutorial, Hitcount desc";
            DataSet DS = objSQLInteractive.GetDataSet(strSQL);

            lblTotalCount.Text = objSQLInteractive.ExecuteSQL(strSQLTotalCount);

            divGetHitCountPerPage.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

            //strSQL = "Select HitDate, Sum(viewCount) Hitcount " +
            //                " from ImpressionTBL " +
            //                " where HitDate >= '" + txtFromDate.Text.ToString().Trim() + "' and HitDate <= '" + txtToDate.Text.ToString().Trim() + "'" +
            //                " Group By HitDate " +
            //                " Order By HitDate ";

            //DS = objSQLInteractive.GetDataSet(strSQL);

            //divGetHitCountPerDay.InnerHtml = objSQLInteractive.GenerateResultInHTML(DS);

        }
        else
            lblErrorMsg.Text = "From and To Hit Dates are Mandatory.";

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;

        //btnClearData.Enabled = true;
    }
}