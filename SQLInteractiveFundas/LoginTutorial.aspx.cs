using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

using System.Data;
using System.Data.SqlClient;

using System.Web.Mail;

public partial class LoginTutorial : System.Web.UI.Page
{
    SqlConnection Conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        string ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();
        Conn = new SqlConnection(ConStr);
        Conn.Open();

        //Update Hit Count
        //----------------------------------------------
        clsSQLInteractive objSQLInteractive = new clsSQLInteractive();
        objSQLInteractive.OpenDBConnection("FundMadeEasyData");

        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("LoginTutorial.aspx", "SQL");

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null; 
        //-----------------------------------------------------------

        if (!Page.IsPostBack)
        {
            string strSQL = "Select CountryID, Country From Country";
            DataSet DS = objSQLInteractive.GetDataSet(strSQL);

            ddlCountry.DataSource = AddSelectToDropDown(DS, "CountryID", "Country");
            ddlCountry.DataValueField = "CountryID";
            ddlCountry.DataTextField = "Country";
            ddlCountry.DataBind();

            Conn.Close();
            objSQLInteractive.DisposeObjects(); objSQLInteractive = null;
        }

        //txtLoginID.Attributes.Add("onkeydown", "DisableDefaultKey();");
        //txtPassword.Attributes.Add("onkeydown", "DisableDefaultKey();");

        //body1.Attributes.Add("onsubmit", "DisableDefaultKey();");
        //form1.Attributes.Add("onsubmit", "DisableDefaultKey();");
    }

    public DataTable AddSelectToDropDown(DataSet DSNew, string Column1, string Column2)
    {
        DataTable NewTable = new DataTable("tblAddData");
        //NewTable.Columns.Add("DepartmentID");
        //NewTable.Columns.Add("DeptDescription");
        NewTable.Columns.Add(Column1);
        NewTable.Columns.Add(Column2);

        NewTable.Rows.Add(0, "Select");

        int rowCount = 0;
        foreach (DataRow row in DSNew.Tables[0].Rows)
        {
            NewTable.Rows.Add(DSNew.Tables[0].Rows[rowCount].ItemArray[0].ToString(),
                                            DSNew.Tables[0].Rows[rowCount].ItemArray[1].ToString());
            rowCount++;
        }

        return NewTable;
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        if (txtLoginID.Text.ToString().Trim() != "" && txtPassword.Text.ToString().Trim() != "")
        {
            try
            {
                SqlCommand Cmd = new SqlCommand();

                Cmd.CommandText = "Select EmailID from LearnerDetails Where EmailID = '" + txtLoginID.Text.ToString().Trim() + "'" +
                                        " and Password = '" + txtPassword.Text.ToString().Trim() + "'" +
                                        " and Activated = 'Y'";
                Cmd.Connection = Conn;

                var objLoginID = Cmd.ExecuteScalar();

                string strLoginID = "";

                if (objLoginID != null)
                    strLoginID = (string)objLoginID;

                if (strLoginID.ToString().ToLower() == txtLoginID.Text.ToString().Trim().ToLower())
                {
                    Session.Add("LearnerID", txtLoginID.Text.ToString().Trim());

                    Conn.Close();

                    string PrimaryLoginID = "Jayaprakash.Jayaraman@yahoo.com";
                    //Response.Redirect("LearnerDashBoard.aspx");
                    if(strLoginID.ToString().ToLower() == PrimaryLoginID.ToString().ToLower())
                        Response.Redirect("WebsiteAnalysisPage.aspx");
                    else
                        Response.Redirect("WebAnalysis.aspx");

                }
                else
                    lblErrorMsg.Text = "Enter a Valid LoginID/Password";

                Cmd.Dispose();
                
            }
            catch (Exception Ex)
            {
                lblErrorMsg.Text = Ex.Message;
            }
        }
        else
            lblErrorMsg.Text = "Enter a Valid LoginID/Password";

        //closing DB Connection
        Conn.Close();
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        //Boolean boolTemp = CheckMandatory();

        if (CheckMandatory() == true)
        {
            //SqlTransaction Tran = Conn.BeginTransaction();
            try
            {
                //int intAge = 0;
                //string strSex = "";

                //if (txtAge.Text.ToString().Trim() != "")
                //{
                //    intAge = Convert.ToInt32(txtAge.Text.ToString().Trim());

                //}

                //if (ddlSex.SelectedValue != "S")
                //    strSex = ddlSex.SelectedValue.ToString();
                //else
                //    strSex = "";
                //Tran = Conn.BeginTransaction();

                string strActivationCode = CreateActivationCode();

                //Age, Sex,
                string strSQL = "Insert into LearnerDetails (FirstName, LastName, EmailID, Password, City, Country, ActivationCode,CreationDate) " +
                                    " Values('" + txtFirstName.Text.ToString().Trim() + "', '" +
                                                txtLastName.Text.ToString().Trim() + "', '" +
                                                txtEmailID.Text.ToString().Trim() + "', '" +
                                                txtPassword2.Text.ToString().Trim() + "', '" +
                                                txtCity.Text.ToString().Trim() + "', " +
                                                ddlCountry.SelectedValue + ", '" +
                                                strActivationCode + "','" +
                                                DateTime.Now.ToString("dd-MMM-yyyy") + "')";

                //intAge + ", '" + strSex + "', '" +

                SqlCommand Cmd = new SqlCommand();

                //Cmd.CommandText = strSQL;
                //Cmd.Connection = Conn;
                //Cmd.Transaction = Tran;
                //int numRows = Cmd.ExecuteNonQuery();

                //Response.Write("Registered Successfully, Check Your Email and Activate Your Account.<br />Welcome to the World of SQL.");
                //lblErrorMsg.Text = "Registered Successfully, Check Your Email and Activate Your Account.<br />Welcome to the World of SQL.";

                //SendMailToLearner(strActivationCode);

                Cmd.Dispose();

                //Commit Transaction
                //Tran.Commit();

                Conn.Close();

                Response.Redirect("RegisteredUserConfirmation.aspx");
            }
            catch (Exception Ex)
            {
                //Tran.Rollback();
                lblErrorMsg.Text = Ex.Message;
            }

            Conn.Close();
        }
    }

    Boolean CheckMandatory()
    {
        if (txtFirstName.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "First Name is Mandatory";
            return false;
        }
        else if (txtLastName.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "Last Name is Mandatory";
            return false;
        }

        else if (txtEmailID.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "Email ID is Mandatory";
            return false;
        }
        else if (CheckEmail() == true)
        {
            lblErrorMsg.Text = "Email ID is already Used";
            return false;
        }
        else if (txtPassword2.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "Password is Mandatory";
            return false;
        }

        else if (txtConfirmPassword.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "Confirm Password is Mandatory";
            return false;
        }
        else if (txtConfirmPassword.Text.ToString().Trim() != txtPassword2.Text.ToString().Trim())
        {
            lblErrorMsg.Text = "Password and Confirm Password do not Match";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
            return false;
        }

        else if (txtCity.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "City is Mandatory";
            return false;
        }
        else if (ddlCountry.SelectedValue == "0")
        {
            lblErrorMsg.Text = "Country Information is Mandatory";
            return false;
        }

        return true;
    }

    Boolean CheckEmail()
    {
        SqlCommand Cmd = new SqlCommand();

        Cmd.CommandText = "Select EmailID From LearnerDetails where EmailID = '" + txtEmailID.Text.ToString().Trim() + "'";
        Cmd.Connection = Conn;

        SqlDataReader rd = Cmd.ExecuteReader();

        if (rd.Read())
        {
            rd.Close();
            return true;    //Exists
        }
        else
        {
            rd.Close();
            return false;   //Deos not Exists
        }
    }

    Boolean SendMailToLearner(string strActivationCode)
    {

        const string SERVER = "relay-hosting.secureserver.net";
        MailMessage oMail = new System.Web.Mail.MailMessage();
        oMail.From = "DoNotReply@FundasMadeEasy.com";
        oMail.To = txtEmailID.Text.ToString().Trim();
        //oMail.To = "Jayaprakash.Jayaraman@yahoo.com"; 
        oMail.Subject = "Activate Your SQL Fundas Account";
        oMail.BodyFormat = MailFormat.Html; // enumeration
        oMail.Priority = MailPriority.High; // enumeration

        string strEmailBody = "<html>" +
                                 "<title>Activate Your SQL Fundas Account</title>" +
                                 "<head></head>" +
                                 "<body>" +

                                 "<table style='border:1px solid #ccc;width:400px' cellpadding='0'>" +
                                 "<tbody>" +
                                 "<tr>" +
                                 "<td style='background:#eee;background-image:-ms-linear-gradient(bottom,#ddd 0%,#fff 100%);background-image:-moz-linear-gradient(bottom,#ddd 0%,#fff 100%);background-image:-o-linear-gradient(bottom,#ddd 0%,#fff 100%);background-image:-webkit-linear-gradient(bottom,#ddd 0%,#fff 100%);background-image:linear-gradient(to top,#ddd 0%,#fff 100%);vertical-align:middle;display:block' height='70' valign='middle' width='100%' align='center'>" +
                                 "<span style='color:#4C0000;display:block;font-family:Calibri,Arial Narrow,verdana,Arial,sans-serif;font-size:24px;font-style:normal;margin:0;min-height:70px;line-height:70px;font-weight:bold;text-align:center;vertical-align:top;width:100%'>" +
                                 "Activate Your SQL Fundas Account" +
                                 "</span>" +
                                 "</td>" +
                                 "</tr>" +
                                 "<tr> " +
                                 "<td style='color:#35201d;font-family:Calibri,Arial Narrow,verdana,Arial,sans-serif;font-size:12px;font-weight:normal;padding:20px 15px'>" +
                                 "<p style='line-height:25px'> Hi " + txtFirstName.Text.ToString().Trim() + ",</p>" +
                                 "<p style='line-height:25px'>Click on the Activate Button to Enable Your SQL Fundas Account.</p>" +
                                 "<br /><br />" +

                                 "<p style='background:#3c860b;border:0;width:135px;text-align:center; font-weight:bold;line-height:18px'>" +
                                 "<a href=" + "'http://www.FundasMadeEasy.com/SQLInteractiveFundas/ActivateByURL.aspx?ActCode=" + strActivationCode + "' target='_blank'>" +
                                 "<font style='text-decoration:none' size='3' color='white'> Activate </font></a></p> " + "<br /><br />" +

                                 "<p style='line-height:25px'>Here are your login details. Keep it safe.</p>" +
                                 "<table style='border:1px solid #ccc;width:400px;margin:10px 0;font-family:Arial,sans-serif;font-size:12px;font-weight:normal;text-align:center;color:#35201d' cellpadding='5' cellspacing='0'>" +
                                 "<tr style='background-color:#eee'>" +
                                 "<td style='font-weight:bold; border:1px solid #ccc'>Your Login ID: </td>" +
                                 "<td style='border:1px solid #ccc'>" +

                                  txtEmailID.Text.ToString().Trim() + "<br />" + "</td>" +
                                 "</tr>" +
                                 "<tbody>" +
                                 "<tr>" +
                                 "<td style='font-weight:bold; border:1px solid #ccc'>Password:</td>" +
                                 "<td style='border:1px solid #ccc'>" +

                                  txtPassword2.Text.ToString().Trim() + "<br /><br />" +
                                 "</td>" +
                                 "</tr>" +
                                 "</tbody>" +
                                 "</table>" +
                                 "<p></p> " +
                                 "<p><b>Note:</b>" +
                                 "<br>If you are not able to activate your Account using the above button, use the activation code and the URL given below.." + "<br /><br />" + "The Activation Code:" +

                                 "<font size='2' color='blue'>" +

                                 strActivationCode + "<br /><br />" + "</font>" +
                                 "</p>" +
                                 "<p> URL:   <a href='http://www.FundasMadeEasy.com/SQLInteractiveFundas/ActivateAccount.aspx' target='blank'>http://www.FundasMadeEasy.com/SQLInteractiveFundas/ActivateAccount.aspx</a><br><br>" +
                                 "</p>" +
                                 "<p></p>" +
                                 "</td>" +
                                 "</tr>" +
                                 "</tbody>" +
                                 "</table>" +
                                 "</body>" +
                                 "</html>";



        // "Hi, Click on the Link Shown Below to activate Your SQL Fundas Account <br /><br />" +
        //"http://www.FundasMadeEasy.com/ActivateByURL.aspx?ActCode=" + strActivationCode + "<br /><br />" +
        //"Your Loginid: " + txtEmailID.Text.ToString().Trim() + "<br />" +
        //"Password: " + txtPassword.Text.ToString().Trim() + "<br /><br />" +
        //"If You are not able to activate use the URL shown below and the Activation Code: " + strActivationCode + "<br /><br />" +
        //"http://www.FundasMadeEasy.com/ActivateAccount.aspx";


        oMail.Body = strEmailBody;
        SmtpMail.SmtpServer = SERVER;
        SmtpMail.Send(oMail);
        oMail = null; // free up resources

        return true;
    }

    Boolean SendMailToLearnerXXX(string strActivationCode)
    {

        const string SERVER = "relay-hosting.secureserver.net";
        MailMessage oMail = new System.Web.Mail.MailMessage();
        oMail.From = "DoNotReply@FundasMadeEasy.com";
        oMail.To = "Jayaprakash.Jayaraman@yahoo.com";
        oMail.Subject = "Activate Your SQL Fundas Account";
        oMail.BodyFormat = MailFormat.Html; // enumeration
        oMail.Priority = MailPriority.High; // enumeration

        string strEmailBody = "Hi, Click on the Link Shown Below to activate Your SQL Fundas Account <br /><br />" +
                                 "http://www.FundasMadeEasy.com/ActivateByURL.aspx?ActCode=" + strActivationCode + "<br /><br />" +
                                 "Your Loginid: " + txtEmailID.Text.ToString().Trim() + "<br />" +
                                 "Password: " + txtPassword.Text.ToString().Trim() + "<br /><br />" +
                                 "If You are not able to activate use the URL shown below and the Activation Code: " + strActivationCode + "<br /><br />" +
                                 "http://www.FundasMadeEasy.com/ActivateAccount.aspx";
        oMail.Body = strEmailBody;
        SmtpMail.SmtpServer = SERVER;
        SmtpMail.Send(oMail);
        oMail = null; // free up resources

        return true;
    }

    string CreateActivationCode()
    {
        Random rnd = new Random();

        int intRndNum = rnd.Next(099, 999999);

        //string strDate = DateTime.Now.ToString("dd-MMM-yyyy HH:MM:ss");

        string strDate = DateTime.Now.ToString("ddMMMyyyyHHMMss");

        string strActivationCode = intRndNum.ToString() + strDate;

        return strActivationCode;
    }

}