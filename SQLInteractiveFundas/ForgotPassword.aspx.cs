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

public partial class ForgotPassword : System.Web.UI.Page
{
    SqlConnection Conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        string ConStr = ConfigurationSettings.AppSettings["ConStrSQL"].ToString();
        Conn = new SqlConnection(ConStr);
        Conn.Open();

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("ForgotPassword.aspx", "SQL");
        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null; 
        //-----------------------------------------------------------

        if (!Page.IsPostBack)
        {
            Conn.Close();
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (CheckEmail(txtEmailID.Text.ToString().Trim())) //If True, EmailID exists
        {
            SqlCommand Cmd = new SqlCommand();

            Cmd.CommandText = "Select password From LearnerDetails where EmailID = '" + txtEmailID.Text.ToString().Trim() + "'";
            Cmd.Connection = Conn;

            SqlDataReader rd = Cmd.ExecuteReader();

            if (rd.Read())
            {
                SendMailPassword(rd["Password"].ToString());
            }

            rd.Close();

            //Closing DB Connection
            Conn.Close();

            Response.Redirect("ForgotPasswordConfirmation.aspx");
        }
        else
            lblErrorMsg.Text = "Not a Valid EmailID";

        //Closing DB Connection
        Conn.Close();
    }

    Boolean SendMailPassword(string strPassword)
    {

        const string SERVER = "relay-hosting.secureserver.net";
        MailMessage oMail = new System.Web.Mail.MailMessage();
        oMail.From = "DoNotReply@FundasMadeEasy.com";
        oMail.To = txtEmailID.Text.ToString().Trim();
        //oMail.To = "Jayaprakash.Jayaraman@yahoo.com";
        oMail.Subject = "Your SQL Fundas Account Password";
        oMail.BodyFormat = MailFormat.Html; // enumeration
        oMail.Priority = MailPriority.High; // enumeration

        string strEmailBody = "Hi, Your SQL Fundas Account Details<br /><br />" +
                                 
                                 "<b>Your Loginid:</b> " + txtEmailID.Text.ToString().Trim() + "<br />" +
                                 "<b>Password:</b> " + strPassword + "<br /><br />";

        oMail.Body = strEmailBody;
        SmtpMail.SmtpServer = SERVER;
        SmtpMail.Send(oMail);
        oMail = null; // free up resources

        return true;
    }

    Boolean CheckEmail(string strEmailID)
    {
        SqlCommand Cmd = new SqlCommand();

        Cmd.CommandText = "Select EmailID From LearnerDetails where EmailID = '" + strEmailID + "'";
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
}