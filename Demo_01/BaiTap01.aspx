<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BaiTap01.aspx.cs" Inherits="BaiTap01.BaiTap01" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 576px;
        }
        .auto-style2 {
            height: 23px;
            background-color: #FF0000;
            text-align: center;
        }
        .auto-style4 {
            text-align: center;
        }
        .auto-style5 {
            text-align: left;
        }
        .auto-style6 {
            width: 25px;
        }
        .auto-style7 {
            font-weight: bold;
        }
        .auto-style8 {
            font-weight: bold;
            margin-left: 0px;
        }
        .auto-style9 {
            text-align: center;
            height: 26px;
        }
        .auto-style10 {
            text-align: left;
            height: 26px;
        }
        .auto-style11 {
            text-align: right;
        }
    </style>
</head>
<body style="width: 579px; height: 124px;">
    <form id="form1" runat="server">
        <div>
            <table cellpadding="2" cellspacing="0" class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="4" style="font-weight: 700; color: white " >TÍNH TOÁN ĐƠN GIẢN</td>
                </tr>
                <tr>
                    <td class="auto-style4" colspan="2"  style="color: red ">Nhập số 1</td>
                    <td class="auto-style5" colspan="2">
                        <asp:TextBox ID="txtsoa" runat="server" Width="98%"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style9" colspan="2" style="color: red ">Nhập số 2</td>
                    <td class="auto-style10" colspan="2">
                        <asp:TextBox ID="txtsob" runat="server" Width="98%"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td><strong>
                        <asp:Button ID="btncong" runat="server" BackColor="Red" CssClass="auto-style7" ForeColor="White" Text="Cộng" OnClick="btncong_Click" Width="71px" />
                        </strong></td>
                    <td class="auto-style6"><strong>
                        <asp:Button ID="btntru" runat="server" BackColor="#3366CC" CssClass="auto-style8" ForeColor="White" Text="Trừ" OnClick="btntru_Click" Width="73px" />
                        </strong></td>
                    <td class="auto-style11"><strong>
                        <asp:Button ID="btnnhan" runat="server" BackColor="#FF9933" CssClass="auto-style7" ForeColor="White" Text="Nhân" OnClick="btnnhan_Click" Width="72px" />
                        </strong></td>
                    <td class="auto-style11"><strong>
                        <asp:Button ID="btnchia" runat="server" BackColor="Black" CssClass="auto-style7" ForeColor="White" Text="Chia" OnClick="btnchia_Click" Width="70px" />
                        </strong></td>
                </tr>
                <tr>
                    <td colspan="2" class="auto-style4">Kết quả</td>
                    <td class="auto-style5" colspan="2">
                        <asp:TextBox ID="txtKq" runat="server" ReadOnly="true" OnTextChanged="TextBox3_TextChanged" Width="98%"></asp:TextBox>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
