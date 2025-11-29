using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Drawing;
using System.Web.Services;

public partial class SampleCode_StatisticsOfUsers : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        System.Web.HttpBrowserCapabilities browser = Request.Browser;
        string s = "Browser Capabilities\n<br>"
            + "Type = " + browser.Type + "\n<br>"
            + "Name = " + browser.Browser + "\n<br>"
            + "Version = " + browser.Version + "\n<br>"
            + "Major Version = " + browser.MajorVersion + "\n<br>"
            + "Minor Version = " + browser.MinorVersion + "\n<br>"
            + "Platform = " + browser.Platform + "\n<br>"
            + "Is Beta = " + browser.Beta + "\n<br>"
            + "Is Crawler = " + browser.Crawler + "\n<br>"
            + "Is AOL = " + browser.AOL + "\n<br>"
            + "Is Win16 = " + browser.Win16 + "\n<br>"
            + "Is Win32 = " + browser.Win32 + "\n<br>"
            + "Supports Frames = " + browser.Frames + "\n<br>"
            + "Supports Tables = " + browser.Tables + "\n<br>"
            + "Supports Cookies = " + browser.Cookies + "\n<br>"
            + "Supports VBScript = " + browser.VBScript + "\n<br>"
            + "Supports JavaScript = " +
                browser.EcmaScriptVersion.ToString() + "\n<br>"
            + "Supports Java Applets = " + browser.JavaApplets + "\n<br>"
            + "Supports ActiveX Controls = " + browser.ActiveXControls
                  + "\n<br>";

        Response.Write(s + "<br><br>");

        Response.Write("OS : " + Environment.OSVersion.ToString() + "<br><br>");

        Response.Write("OS : " + getOSInfo() + "<br><br>");

        //Screen Resolution
        
    }


    protected void btnGetScreenResolution_Click(object sender, EventArgs e)
    {
        Response.Write(string.Format("Your screen available size is {0} by {1}", ScreenResolution.Width, ScreenResolution.Height));
    }

    public static Size ScreenResolution
    {   
        get
        {
            return (Size)HttpContext.Current.Session["ScreenResolution"];
        }
        set
        {
            HttpContext.Current.Session["ScreenResolution"]=value;
        }

    }

    [WebMethod()]
    public static void setResolution(int width, int height)
    {        
        ScreenResolution = new Size(width, height);
    }

    string getOSInfo()
    {
        //Get Operating system information.
        OperatingSystem os = Environment.OSVersion;
        //Get version information about the os.
        Version vs = os.Version;

        //Variable to hold our return value
        string operatingSystem = "";

        if (os.Platform == PlatformID.Win32Windows)
        {
            //This is a pre-NT version of Windows
            switch (vs.Minor)
            {
                case 0:
                    operatingSystem = "95";
                    break;
                case 10:
                    if (vs.Revision.ToString() == "2222A")
                        operatingSystem = "98SE";
                    else
                        operatingSystem = "98";
                    break;
                case 90:
                    operatingSystem = "Me";
                    break;
                default:
                    break;
            }
        }
        else if (os.Platform == PlatformID.Win32NT)
        {
            switch (vs.Major)
            {
                case 3:
                    operatingSystem = "NT 3.51";
                    break;
                case 4:
                    operatingSystem = "NT 4.0";
                    break;
                case 5:
                    if (vs.Minor == 0)
                        operatingSystem = "2000";
                    else
                        operatingSystem = "XP";
                    break;
                case 6:
                    if (vs.Minor == 0)
                        operatingSystem = "Vista";
                    else
                        operatingSystem = "7";
                    break;
                default:
                    break;
            }
        }
        //Make sure we actually got something in our OS check
        //We don't want to just return " Service Pack 2" or " 32-bit"
        //That information is useless without the OS version.
        if (operatingSystem != "")
        {
            //Got something.  Let's prepend "Windows" and get more info.
            operatingSystem = "Windows " + operatingSystem;
            //See if there's a service pack installed.
            if (os.ServicePack != "")
            {
                //Append it to the OS name.  i.e. "Windows XP Service Pack 3"
                operatingSystem += " " + os.ServicePack;
            }
            //Append the OS architecture.  i.e. "Windows XP Service Pack 3 32-bit"
            //operatingSystem += " " + getOSArchitecture().ToString() + "-bit";
        }
        //Return the information we've gathered.
        return operatingSystem;
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        Response.Write("<br>" + GetClientIP() + "<br>");
    }

    public string GetClientIP()
    {
        string result = string.Empty;
        string ip = HttpContext.Current.Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
        if (!string.IsNullOrEmpty(ip))
        {
            string[] ipRange = ip.Split(',');
            int le = ipRange.Length - 1;
            result = ipRange[0];
        }
        else
        {
            result = HttpContext.Current.Request.ServerVariables["REMOTE_ADDR"];
        }

        return result;
    }
}