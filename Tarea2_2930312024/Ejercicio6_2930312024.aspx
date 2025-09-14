<%@ Page Title="Ejercicio 6" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ejercicio6_2930312024.aspx.cs" Inherits="Tarea2_2930312024.Ejercicio6_2930312024" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-10">
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h3 class="mb-0">Tablas de Multiplicar</h3>
                    </div>
                    <div class="card-body text-center">
                        <h4>Seleccione un número para ver su tabla de multiplicar:</h4>
                        
                        <table class="table table-bordered mx-auto" style="width: auto;">
                            <tbody>
                                <tr>
                                    <td><asp:ImageButton ID="img1" runat="server" ImageUrl="~/Images/1.png" OnClick="imgNumero_Click" CommandArgument="1" /></td>
                                    <td><asp:ImageButton ID="img2" runat="server" ImageUrl="~/Images/2.png" OnClick="imgNumero_Click" CommandArgument="2" /></td>
                                    <td><asp:ImageButton ID="img3" runat="server" ImageUrl="~/Images/3.png" OnClick="imgNumero_Click" CommandArgument="3" /></td>
                                    <td><asp:ImageButton ID="img4" runat="server" ImageUrl="~/Images/4.jpg" OnClick="imgNumero_Click" CommandArgument="4" /></td>
                                    <td><asp:ImageButton ID="img5" runat="server" ImageUrl="~/Images/5.png" OnClick="imgNumero_Click" CommandArgument="5" /></td>
                                </tr>
                                <tr>
                                    <td><asp:ImageButton ID="img6" runat="server" ImageUrl="~/Images/6.jpg" OnClick="imgNumero_Click" CommandArgument="6" /></td>
                                    <td><asp:ImageButton ID="img7" runat="server" ImageUrl="~/Images/7.png" OnClick="imgNumero_Click" CommandArgument="7" /></td>
                                    <td><asp:ImageButton ID="img8" runat="server" ImageUrl="~/Images/8.jpg" OnClick="imgNumero_Click" CommandArgument="8" /></td>
                                    <td><asp:ImageButton ID="img9" runat="server" ImageUrl="~/Images/9.jpg" OnClick="imgNumero_Click" CommandArgument="9" /></td>
                                    <td><asp:ImageButton ID="img10" runat="server" ImageUrl="~/Images/10.jpg" OnClick="imgNumero_Click" CommandArgument="10" /></td>
                                </tr>
                            </tbody>
                        </table>

                        <asp:Panel ID="pnlTablaMultiplicar" runat="server" Visible="false" CssClass="mt-4">
                            <h4>Tabla de multiplicar del <asp:Label ID="lblNumeroSeleccionado" runat="server"></asp:Label></h4>
                            <asp:Literal ID="litTabla" runat="server"></asp:Literal>
                        </asp:Panel>
                        
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>