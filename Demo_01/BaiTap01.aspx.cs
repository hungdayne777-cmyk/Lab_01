using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BaiTap01
{
    public partial class BaiTap01 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btncong_Click(object sender, EventArgs e)
        {
            double soa = double.Parse(txtsoa.Text);
            double sob = double.Parse(txtsob.Text);
            double kq = soa + sob;
            txtKq.Text = kq.ToString();

        }

        protected void TextBox3_TextChanged(object sender, EventArgs e)
        {

        }

        protected void btntru_Click(object sender, EventArgs e)
        {
            double soa = double.Parse(txtsoa.Text);
            double sob = double.Parse(txtsob.Text);
            double kq = soa - sob;
            txtKq.Text = kq.ToString();
        }

        protected void btnnhan_Click(object sender, EventArgs e)
        {
            double soa = double.Parse(txtsoa.Text);
            double sob = double.Parse(txtsob.Text);
            double kq = soa * sob;
            txtKq.Text = kq.ToString();
        }

        protected void btnchia_Click(object sender, EventArgs e)
        {
            double soa = double.Parse(txtsoa.Text);
            double sob = double.Parse(txtsob.Text);
            double kq = soa / sob;
            txtKq.Text = kq.ToString();
        }
    }
}