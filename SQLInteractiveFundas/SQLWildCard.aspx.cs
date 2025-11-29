using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class SQLInteractiveFundas_SQLWildCard : System.Web.UI.Page
{   
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLWildCard.aspx", "SQL");


        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject();
        objSQLFundasCommon = null;
        //-----------------------------------------------------------
        // Show all employees 
        clsSQLInteractive objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundMadeEasyData");


        DataSet CDS = objSQLInteractive.GetDataSet("Select EmployeeID,EmployeeName,DateOfBirth,DesignationID,DeptID,City,Salary from Employees");
        divEMPTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        CDS.Dispose();
      
        //-----------------------------------------------------------
        // Show all employees  using _

        DataSet FDS = objSQLInteractive.GetDataSet("Select EmployeeID,EmployeeName,DateOfBirth,city, Salary from Employees where EmployeeName like '__n%'");
        divLikeTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(FDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        FDS.Dispose();
      
        //-----------------------------------------------------------
        // Show all employees  using [range]
    
        DataSet GDS = objSQLInteractive.GetDataSet("Select EmployeeID,EmployeeName,DateOfBirth,city, salary from Employees where EmployeeName  like '[a-r]%'");
        divRangeTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(GDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        GDS.Dispose();
     
        //-----------------------------------------------------------
        // Show all employees  using Exclude [range]
      
        DataSet HDS = objSQLInteractive.GetDataSet("Select EmployeeID,EmployeeName,DateOfBirth,city, salary from Employees where EmployeeName  like '[^a-r]%'");
        divNotRangeTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(HDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        HDS.Dispose();
        objSQLInteractive.DisposeObjects();
        objSQLInteractive = null;

    }
}