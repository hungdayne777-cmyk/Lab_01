<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DonDatHang.aspx.cs" Inherits="Demo_01.DonDatHang" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 485px;
        }
        .auto-style2 {
            height: 26px;
        }
        .auto-style3 {
            height: 33px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center" cellpadding="2" cellspacing="0" class="auto-style1">
                <tr>
                    <td colspan="2" style="text-align: center; color: #FFFFFF; font-weight: 700; background-color: #FF0066">ĐƠN ĐẶT HÀNG&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">Khách hàng</td>
                    <td class="auto-style2">
                        <asp:TextBox ID="txtKhach" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Địa chỉ</td>
                    <td>
                        <asp:TextBox ID="txtDiachi" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Mã số thuế</td>
                    <td>
                        <asp:TextBox ID="txtThue" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td style="font-weight: 700; color: #FF0066">Chọn các loại bánh sau:</td>
                    <td style="font-weight: 700; color: #FF0066">Danh sách bánh được đặt:</td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <asp:DropDownList ID="dlloai" runat="server">
                            <asp:ListItem Selected="True">---Chọn Loại Bánh---</asp:ListItem>
                            <asp:ListItem>Hamberger</asp:ListItem>
                            <asp:ListItem>Donut</asp:ListItem>
                            <asp:ListItem>Bánh Mì</asp:ListItem>
                            <asp:ListItem>Bánh bông lan</asp:ListItem>
                            <asp:ListItem>Bánh Sinh Nhật</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td class="auto-style2">
                        <asp:ListBox ID="lbdat" runat="server" Width="204px" SelectionMode="Multiple">
                            <asp:ListItem>Hamberger(150)</asp:ListItem>
                            <asp:ListItem>Donut(500)</asp:ListItem>
                            <asp:ListItem>Bánh sinh nhật(1000)</asp:ListItem>
                        </asp:ListBox>
                        <asp:ImageButton ID="ibtXoa" runat="server" style="text-align: right; height: 16px;" ImageUrl="~/Images/delete.gif" OnClick="ibtXoa_Click" />
                    </td>
                </tr>
                <tr>
                    <td>Số lượng
                        <asp:TextBox ID="txtSoluong" runat="server" Width="104px"></asp:TextBox>
                        cái</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3" style= "text-align: center;">
                        <asp:Button ID="btThem" runat="server" Text="&gt;" Width="86px" BackColor="White" ForeColor="#FF3399" style="font-weight: 700; color: #FFFFFF; background-color: #FF0066" OnClick="btThem_Click" />
                    </td>
                    <td class="auto-style3"></td>
                </tr>
                <tr>
                    <td colspan="2" style="text-align: center;">
                        <asp:Button ID="btIn" runat="server" Text="In Đơn Đặt Hàng" Width="189px" BackColor="#FF0066" ForeColor="White" style="font-weight: 700" OnClick="btIn_Click" />
                    </td>
                </tr>
                <tr>
                    <td colspan="2" style="text-align: left;">
                        <asp:Label ID="lblHoadon" runat="server" style="color: #FF0066"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
