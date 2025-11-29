using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class SQLInteractiveFundas_SQLInnerJoin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("SQLInnerJoin.aspx", "SQL");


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
      
        //this.MaintainScrollPositionOnPostBack = true;
        objSQLFundasCommon = null;
        //-----------------------------------------------------------
        // Show all departments 
      
        DataSet FDS = objSQLInteractive.GetDataSet("Select DeptID,DeptName from Department");
        divDeptTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(FDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        FDS.Dispose();
     
        //this.MaintainScrollPositionOnPostBack = true;
        //-----------------------------------------------------------
        // Show cross join 
     
        DataSet HDS = objSQLInteractive.GetDataSet("Select A.EmployeeID,A.EmployeeName,A.DateOfBirth,A.DesignationID,A.City,A.Salary ,B.DeptID,B.DeptName from Employees A Inner Join Department B on A.DeptID=B.DeptID");
        divInnerTbl.InnerHtml = objSQLInteractive.GenerateResultInHTML(HDS);
        //divCustAgainTBL.InnerHtml = objSQLInteractive.GenerateResultInHTML(CDS);

        HDS.Dispose();
        objSQLInteractive.DisposeObjects();
        objSQLInteractive = null;

        //this.MaintainScrollPositionOnPostBack = true;

        
    }
}