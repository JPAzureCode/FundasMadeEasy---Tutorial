using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_FindDetailsAboutUser : System.Web.UI.Page
{
    clsSQLInteractive objSQLInteractive;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["LearnerID"] == null)
        {
            Response.Redirect("LoginTutorial.aspx");
        }

        if (Session["LearnerID"].ToString().ToLower() == "jayaprakash.jayaraman@yahoo.com")
        {
            //Connect to DB
            objSQLInteractive = new clsSQLInteractive();
            objSQLInteractive.OpenDBConnection("FundMadeEasyData");
        }
        else
            Response.Redirect("LoginTutorial.aspx");

        if (!Page.IsPostBack)
        {
            objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        //Select LD.LearnerID, LD.CreationDate as JoinDate, LD.FirstName, LD.LastName, 
        //LD.EmailID, LD.Password, LD.City,
        //(Select Country.Country from Country where Country.CountryID = LD.Country ) as Country
        //from LearnerDetails LD
        //Where FirstName like 'Raja%'

        string strSQL = "Select LD.LearnerID, LD.CreationDate as JoinDate, LD.FirstName, LD.LastName, LD.EmailID, LD.Password, LD.City," +
                            " (Select Country.Country from Country where Country.CountryID = LD.Country ) as Country, " +
                            " (case when LD.Activated = 'Y' then 'Yes' " +
                            " when LD.Activated = 'N' then 'No' " + 
                            " when IsNull(LD.Activated,'0') = '0' then 'No'  end) as Activated " +
                            " from LearnerDetails LD ";

        string strSQLWhere = "";
        if (txtFirstName.Text.ToString().Trim() != "")
            strSQLWhere = "Where FirstName like '%" + txtFirstName.Text.ToString().Trim() + "%'";

        if (txtLastName.Text.ToString().Trim() != "" && strSQLWhere != "")
            strSQLWhere += " and LastName like '%" + txtLastName.Text.ToString().Trim() + "%'";
        else if (txtLastName.Text.ToString().Trim() != "" )
            strSQLWhere = "Where LastName like '%" + txtLastName.Text.ToString().Trim() + "%'";

        if (txtJoinDate.Text.ToString().Trim() != "" && strSQLWhere != "")
            strSQLWhere += " and CreationDate = '" + txtJoinDate.Text.ToString().Trim() + "'";
        else if (txtJoinDate.Text.ToString().Trim() != "")
            strSQLWhere = "Where CreationDate = '" + txtJoinDate.Text.ToString().Trim() + "'";

        strSQL += strSQLWhere;

        if (strSQLWhere != "")
        {
            DataSet DS = objSQLInteractive.GetDataSet(strSQL);

            string strHTMLResult = objSQLInteractive.GenerateResultInHTML(DS);

            divPeopleList.InnerHtml = strHTMLResult;

            //int intViewCount = objSQLInteractive.GetDataForColumn("SUM(ViewCount)", "ImpressionTBL", "HitDate", txtHitDate.Text.ToString().Trim(), "int");

            //lblTotalCount.Text = intViewCount.ToString();
        }

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;

    }
}