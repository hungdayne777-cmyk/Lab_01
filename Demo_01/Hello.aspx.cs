using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Demo_01
{
    public partial class Hello : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btGui_Click(object sender, EventArgs e)
        {
            string hoTen = txtHoTen.Text;
            lblChao.Text = "Xin Chào bạn " + hoTen + " đén với ASP.NET"; 
        }
    }
}