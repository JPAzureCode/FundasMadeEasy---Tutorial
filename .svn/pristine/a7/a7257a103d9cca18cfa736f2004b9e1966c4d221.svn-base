using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class SQLInteractiveFundas_LocationBasedPercentage : System.Web.UI.Page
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

        //if (!Page.IsPostBack)
        //{
        //    objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
        //}

        //select tbl2.City, tbl2.Country, tbl2.CountOfUsers, CONVERT(Varchar(10), CONVERT(tinyint, tbl2.Percentage)) + '%' Percentage
        //from
        //(Select LD.City, (Select Country.Country from Country where Country.CountryID = LD.Country) Country, 
        //COUNT(LD.City) CountOfUsers, 
        //ROUND(CONVERT(decimal, COUNT(LD.City))/ tbl.TotalCount, 2) * 100  Percentage
        //from LearnerDetails LD, (Select count(Country) TotalCount From LearnerDetails) tbl
        //GROUP BY LD.City, LD.Country, tbl.TotalCount ) tbl2

        string strSQL = "select tbl2.City, tbl2.Country, tbl2.CountOfUsers, CONVERT(Varchar(10), CONVERT(tinyint, tbl2.Percentage)) + '%' Percentage " +
                        "From (" +
                        "Select LD.City, (Select Country.Country from Country where Country.CountryID = LD.Country) Country, " +
                        "COUNT(LD.City) CountOfUsers, ROUND(CONVERT(numeric(18,3), COUNT(LD.City))/tbl.TotalCount, 2) * 100 Percentage " +
                        "from LearnerDetails LD, (Select count(Country) TotalCount From LearnerDetails) tbl " +
                        "GROUP BY LD.City, LD.Country, tbl.TotalCount) tbl2";

        DataSet DS = objSQLInteractive.GetDataSet(strSQL);

        string strHTMLResult = objSQLInteractive.GenerateResultInHTML(DS);

        divCityBasedPercent.InnerHtml = strHTMLResult;

        strSQL = "select  tbl2.Country, tbl2.CountOfUsers, CONVERT(Varchar(10), CONVERT(tinyint, tbl2.Percentage)) + '%' Percentage " +
                                "From (" +
                                "Select  (Select Country.Country from Country where Country.CountryID = LD.Country) Country, " +
                                "COUNT(LD.Country) CountOfUsers, ROUND(CONVERT(numeric(18,3), COUNT(LD.Country))/tbl.TotalCount, 2) * 100 Percentage " +
                                "from LearnerDetails LD, (Select count(Country) TotalCount From LearnerDetails) tbl " +
                                "GROUP BY LD.Country, tbl.TotalCount) tbl2";

        DS = objSQLInteractive.GetDataSet(strSQL);

        strHTMLResult = objSQLInteractive.GenerateResultInHTML(DS); 
        
        divCountryBasedPercent.InnerHtml = strHTMLResult;

        DS.Dispose();
        //int intViewCount = objSQLInteractive.GetDataForColumn("SUM(ViewCount)", "ImpressionTBL", "HitDate", txtHitDate.Text.ToString().Trim(), "int");

        //lblTotalCount.Text = intViewCount.ToString();

        objSQLInteractive.DisposeObjects(); objSQLInteractive = null;

    }


}