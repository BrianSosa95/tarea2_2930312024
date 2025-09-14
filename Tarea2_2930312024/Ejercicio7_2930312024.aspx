<%@ Page Title="Ejercicio 7" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ejercicio7_2930312024.aspx.cs" Inherits="Tarea2_2930312024.Ejercicio7_2930312024" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-10">
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h3 class="mb-0">Tablas de Multiplicar del 1 al 100</h3>
                    </div>
                    <div class="card-body text-center">
                        <h4>Seleccione un número para ver su tabla de multiplicar:</h4>

                        <div id="divBotonesContainer" runat="server" class="mt-3 button-grid">
                            </div>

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