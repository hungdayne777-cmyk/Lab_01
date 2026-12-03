<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Hello.aspx.cs" Inherits="Demo_01.Hello" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            Nhập họ Tên:
            <asp:TextBox ID="txtHoTen" runat="server" Width="182px" style="font-weight: 700"></asp:TextBox>
            <asp:Button ID="btGui" runat="server" OnClick="btGui_Click" Text="Gửi" BackColor="Red" ForeColor="White" style="font-weight: 700" />
        </div>
        <p>
            <asp:Label ID="lblChao" runat="server" BackColor="Red" ForeColor="White" style="font-weight: 700"></asp:Label>
        </p>
        <p>
            &nbsp;</p>
    </form>
</body>
</html>
