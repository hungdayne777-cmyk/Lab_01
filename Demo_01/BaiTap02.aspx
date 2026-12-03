<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BaiTap02.aspx.cs" Inherits="Lab_01.BaiTap02" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 483px;
        }
        .auto-style2 {
            text-align: center;
            height: 23px;
            background-color: #000000;
        }
        .auto-style3 {
            color: #FFFFFF;
            background-color: #000000;
        }
        .auto-style4 {
            height: 23px;
        }
        .auto-style5 {
            text-align: left;
        }
        .auto-style6 {
            margin-left: 0px;
            margin-right: 0px;
        }
        .auto-style7 {
            height: 23px;
            text-align: center;
            color: #FFFFFF;
            background-color: #FF0000;
        }
        .auto-style8 {
            height: 30px;
        }
        .auto-style9 {
            color: #FF0000;
        }
        .auto-style10 {
            height: 25px;
        }
        .auto-style11 {
            height: 29px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center" cellpadding="2" cellspacing="0" class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="2"><strong><span class="auto-style3">ĐĂNG KÝ THÔNG TIN&nbsp;</span></strong></td>
                </tr>
                <tr>
                    <td>Họ và tên</td>
                    <td>
                        <asp:TextBox ID="txtHoten" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Ngày sinh</td>
                    <td>
                        <asp:TextBox ID="txtNgaysinh" runat="server" TextMode="Date"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style10">Giới tính</td>
                    <td class="auto-style10">
                        <asp:RadioButton ID="radNam" runat="server" GroupName="GT" Text="Nam" />
                        <asp:RadioButton ID="radNu" runat="server" GroupName="GT" Text="Nữ" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">Trình độ</td>
                    <td class="auto-style4">
                        <asp:DropDownList ID="dlTrinhdo" runat="server" OnSelectedIndexChanged="dlTrinhdo_SelectedIndexChanged">
                            <asp:ListItem Selected="True">---Chọn Trình Độ---</asp:ListItem>
                            <asp:ListItem>Trung cấp</asp:ListItem>
                            <asp:ListItem>Cao đẳng</asp:ListItem>
                            <asp:ListItem>Đại học</asp:ListItem>
                            <asp:ListItem>Thạc sĩ</asp:ListItem>
                            <asp:ListItem>Tiến sĩ</asp:ListItem>
                            <asp:ListItem>Khác</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>Nghề nghiệp</td>
                    <td>
                        <asp:ListBox ID="lbNghenghiep" runat="server">
                            <asp:ListItem Value="Kỹ sư">Kỹ sư</asp:ListItem>
                            <asp:ListItem>Lập trình viên</asp:ListItem>
                            <asp:ListItem>Kế toán</asp:ListItem>
                            <asp:ListItem>Bác sĩ</asp:ListItem>
                            <asp:ListItem>Giáo viên</asp:ListItem>
                            <asp:ListItem>Kiến trúc sư</asp:ListItem>
                            <asp:ListItem>Sinh viên</asp:ListItem>
                            <asp:ListItem>Khác</asp:ListItem>
                        </asp:ListBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style11">Hình</td>
                    <td class="auto-style11">
                        <asp:FileUpload ID="fuHinh" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">Sở thich</td>
                    <td>
                        <asp:CheckBoxList ID="chklSothich" runat="server" CssClass="auto-style6">
                            <asp:ListItem>Chơi game</asp:ListItem>
                            <asp:ListItem>Nghe nhạc</asp:ListItem>
                            <asp:ListItem>Xem phim</asp:ListItem>
                            <asp:ListItem>Du lịch</asp:ListItem>
                            <asp:ListItem>Mua sắm</asp:ListItem>
                        </asp:CheckBoxList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style8"></td>
                    <td class="auto-style8">
                        <asp:Button ID="btGui" runat="server" Text="Gửi" OnClick="btGui_Click" style="font-weight: 700; color: #FFFFFF; background-color: #FF0000" />
                        <asp:Button ID="btLamlai" runat="server" Text="Làm Lại" style="font-weight: 700; color: #FFFFFF; background-color: #0000FF" OnClick="btLamlai_Click" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7" colspan="2"><strong>KẾT QUẢ ĐĂNG KÝ</strong></td>
                </tr>
                <tr>
                    <td colspan="2"><strong>
                        <asp:Label ID="lblThongtin" runat="server" CssClass="auto-style9"></asp:Label>
                        </strong></td>
                </tr>
                <tr>
                    <td colspan="2">
                        <img id="imgHinh" runat="server" alt="" src="" style="width: 109px" /></td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
