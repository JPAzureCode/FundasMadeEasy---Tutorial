using System;
using System.Collections.Generic;
using System.Collections;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

public partial class DropAllTables : System.Web.UI.Page
{
    SqlConnection Conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        //string strTBL = Request.QueryString["TBL"].ToString();

        try
        {
            if (Session["LearnerID"] == null)
            {
                Response.Redirect("LoginTutorial.aspx");
            }

            if (Session["LearnerID"].ToString().ToLower() == "jayaprakash.jayaraman@yahoo.com")
            {
                string ConStr = ConfigurationSettings.AppSettings["ConStrSample"].ToString();

                //SqlConnection Conn;

                Conn = new SqlConnection(ConStr);

                Conn.Open();


                SqlCommand Cmd1 = new SqlCommand();

                string strSQL = "Select TABLE_NAME from INFORMATION_SCHEMA.TABLES where TABLE_TYPE = 'BASE TABLE'";

                Cmd1.CommandText = strSQL;
                Cmd1.Connection = Conn;

                ArrayList ArrList = new ArrayList();

                SqlDataReader rd = Cmd1.ExecuteReader();

                //Code to Drop all Tables that were created 4 Hours Before.
                while (rd.Read())
                {
                    string strTableName = rd["TABLE_NAME"].ToString();

                    try
                    {
                        if (strTableName.Length >= 26)
                        {
                            if (strTableName.Substring(0, 8).ToString().ToLower() == "employee")
                            {
                                string strData = strTableName.Substring(11, 11).ToString().ToLower();

                                if (DateTime.Now.ToString("ddMMMyyyy").ToString().ToLower() == strData.Substring(0, 9))
                                {
                                    if ((Convert.ToInt32(DateTime.Now.ToString("HH").ToString()) - 4) > Convert.ToInt32(strData.Substring(9, 2)))
                                        //DropTable(strTableName);
                                        ArrList.Add(strTableName);
                                }
                                else
                                {
                                    //DropTable(strTableName);
                                    ArrList.Add(strTableName);
                                }
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = ex.Message;

                    }
                }

                //Close DataReader
                rd.Close();

                //Drop all Tables in the Array List
                DropTable(ArrList);

                Conn.Close();
                Conn.Dispose();

                lblMessage.Text = "Dropped " + ArrList.Count + " Tables.";

            } //Checking the Session
            else
            {
                lblMessage.Text = "Not Authorised to Execute this Web Page";
            }
            //}//Check if the Session LearnerID exists.
            //else
            //{
            //    lblMessage.Text = "Not Authorised to Execute this Web Page";
            //}
        }
        catch (Exception Ex)
        { 
            lblMessage.Text = Ex.Message;
        }
    }

    void DropTable(ArrayList List)
    {
        SqlCommand Cmd = new SqlCommand();

        for (int i = 0; i < List.Count; i++)
        {

            Cmd.CommandText = "Drop table [" + (string) List[i] + "]";
            Cmd.Connection = Conn;
            int numRows = Cmd.ExecuteNonQuery();

            //txtSQL1.Text = numRows + " Rows Affected";
        }

        Cmd.Dispose();

    }
}