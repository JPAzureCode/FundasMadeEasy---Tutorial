using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Web.Mail;

public partial class AboutUs_ContactUs : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        //Update Hit Count
        //----------------------------------------------
        clsSQLFundasCommon objSQLFundasCommon = new clsSQLFundasCommon();
        objSQLFundasCommon.AddHitsToDB("ContactUs.aspx", "SQL");

        if (Session["BrowserStats"] == null)
        {
            System.Web.HttpBrowserCapabilities browser = Request.Browser;
            objSQLFundasCommon.UpdateBrowserStatistics(browser);

            Session["BrowserStats"] = browser.Type;
        }

        objSQLFundasCommon.DisposeObject(); objSQLFundasCommon = null;
        //-----------------------------------------------------------

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            if (ValidateForm())
            {
                SendMailPassword();

                clearTextBox();

                lblErrorMsg.Text = "Your email has been sent. Thank You!";

                Response.Redirect("SentMailConfirmation.aspx");
            }
        }
        catch (Exception Ex)
        {
            lblErrorMsg.Text = "Please type a proper EmailID";
        }
    }

    Boolean ValidateForm()
    {
        if (txtContactName.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "Please type Your Name.";
            return false;
        }
        else if (txtContactEmailID.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "Please type Your EmailID";
            return false;
        }
        else if (txtSubject.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "Please type the Subject";
            return false;
        }
        else if (txtContactMessage.Text.ToString().Trim() == "")
        {
            lblErrorMsg.Text = "Please type Your Message";
            return false;
        }

        return true;
    }

    void clearTextBox()
    {
        lblErrorMsg.Text = "";

        txtContactName.Text = "";
        txtContactEmailID.Text = "";
        txtSubject.Text = "";
        txtContactMessage.Text = "";
    }

    Boolean SendMailPassword()
    {

        const string SERVER = "relay-hosting.secureserver.net";
        MailMessage oMail = new System.Web.Mail.MailMessage();
        oMail.From = txtContactEmailID.Text.ToString().Trim();
        oMail.To = "AdmFunda@gmail.com";
        //oMail.To = "Jayaprakash.Jayaraman@yahoo.com";
        oMail.Subject = txtSubject.Text.ToString().Trim();
        oMail.BodyFormat = MailFormat.Html; // enumeration
        oMail.Priority = MailPriority.High; // enumeration

        string strEmailBody = txtContactMessage.Text.ToString().Trim();

        oMail.Body = strEmailBody;
        SmtpMail.SmtpServer = SERVER;
        SmtpMail.Send(oMail);
        oMail = null; // free up resources

        return true;
    }

}