using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Demo_01
{
    public partial class DonDatHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btThem_Click(object sender, EventArgs e)
        {
            string tenBanh = dlloai.SelectedItem.Text;
            int soLuong = int.Parse(txtSoluong.Text);
            ListItem daTonTai = null;
            foreach (ListItem item in lbdat.Items)
            {
                string banhTrongList = item.Text.Split('(')[0].Trim();
                if (banhTrongList == tenBanh)
                {
                    daTonTai = item;
                    break;
                }
            }

            if (daTonTai != null)
            {
                string[] arr = daTonTai.Text.Split(new char[] { '(', ')' });
                int soLuongCu = int.Parse(arr[1].Trim());
                daTonTai.Text = string.Format("{0} ({1})", tenBanh, soLuongCu + soLuong);
            }
            else
            {
                lbdat.Items.Add(string.Format("{0} ({1})", tenBanh, soLuong));
            }
        }

        protected void btIn_Click(object sender, EventArgs e)
        {
            string hoTen = txtKhach.Text;
            string diaChi = txtDiachi.Text;
            string Thue = txtThue.Text;
         

            string ketQua = "";

            ketQua += "<div style='width: 520px; border: 1px solid #d9534f; padding: 16px 20px; font-family: Arial, sans-serif; background: #fff;'>";
            ketQua += "<div style='text-align: center; font-weight: bold; font-size: 18px; margin-bottom: 14px;'>HÓA ĐƠN ĐẶT HÀNG</div>";

            ketQua += "<div style='margin-bottom: 14px; line-height: 1.6; font-style: italic;'>";
            ketQua += "<div><b style='font-style: normal;'>Khách hàng:</b> " + hoTen + "</div>";
            ketQua += "<div><b style='font-style: normal;'>Địa chỉ:</b> " + diaChi + "</div>";
            ketQua += "<div><b style='font-style: normal;'>Mã số thuế:</b> " + Thue + "</div>";
            ketQua += "</div>";

            ketQua += "<div style='font-weight: bold; margin-bottom: 6px;'>Đặt các loại bánh sau:</div>";

            ketQua += "<table style='width: 100%; border-collapse: collapse; border: 1px solid #c5b39b; font-size: 15px;'>";
            foreach (ListItem item in lbdat.Items)
            {
                string[] arr = item.Text.Split(new char[] { '(', ')' });
                ketQua += "<tr>";
                ketQua += string.Format("<td> {0} </td>", arr[0]);
                ketQua += string.Format("<td>"+ arr[1]+"</td>", arr[0]);
                ketQua += "</tr>";
            }


            lblHoadon.Text = ketQua;
        }

        protected void ibtXoa_Click(object sender, ImageClickEventArgs e)
        {

            for (int i = lbdat.Items.Count - 1; i >= 0; i--)
            {
                if (lbdat.Items[i].Selected)
                {
                    lbdat.Items.RemoveAt(i);
                }
            }
        }
    }
}