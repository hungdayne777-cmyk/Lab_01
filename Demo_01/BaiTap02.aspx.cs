using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab_01
{
    public partial class BaiTap02 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btGui_Click(object sender, EventArgs e)
        {
            string hoTen = txtHoten.Text;
            string ngaySinh = DateTime.Parse(txtNgaysinh.Text).ToString("dd/MM/yyyy");
            string gioiTinh = radNam.Checked ? "Nam" : "Nữ";
            string trinhDo = dlTrinhdo.SelectedIndex == 0 ? "" : dlTrinhdo.SelectedItem.Text;
            string ngheNghiep = lbNghenghiep.SelectedIndex >= 0 ? lbNghenghiep.SelectedItem.Text : "";
            List<string> dsSoThich = new List<string>();
            foreach (ListItem item in chklSothich.Items)
            {
                if (item.Selected)
                {
                    dsSoThich.Add(item.Text);
                }

            }
            string soThich = string.Join(", ", dsSoThich);
            string ketQua = "<ul>";

            ketQua += "<li>Họ tên: <b>" + hoTen + "</b></li>";
            ketQua += "<li>Ngày sinh: <b>" + ngaySinh + "</b></li>";
            ketQua += "<li>Giới tính: <b>" + gioiTinh + "</b></li>";
            ketQua += "<li>Trình độ: <b>" + trinhDo + "</b></li>";
            ketQua += "<li>Nghề nghiệp: <b>" + ngheNghiep + "</b></li>";



            if (fuHinh.HasFile)
            {
                string tenFile = fuHinh.FileName;
                string duongDan = Server.MapPath("~/Uploads/" + tenFile);

                fuHinh.SaveAs(duongDan);
                ketQua += string.Format("<li>Ảnh: <img src='/Uploads/{0}' </li>",tenFile);



            }
            ketQua += "<li>Sở thích: <b>" + soThich + "</b></li>";

            ketQua += "</ul>";


            lblThongtin.Text = ketQua;
        }
            protected void btLamlai_Click(object sender, EventArgs e)
        {
            lblThongtin.Text = "";
            txtHoten.Text = "";
            txtNgaysinh.Text = "";
            radNam.Checked = true;
            dlTrinhdo.SelectedIndex = -1;
            lbNghenghiep.SelectedIndex = -1;
            chklSothich.SelectedIndex = -1;
         
        }

        protected void dlTrinhdo_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}