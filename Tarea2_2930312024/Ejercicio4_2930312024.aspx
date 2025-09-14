<%@ Page Title="Ejercicio 4" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ejercicio4_2930312024.aspx.cs" Inherits="Tarea2_2930312024.Ejercicio4_2930312024" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h3 class="mb-0">Cálculo de Descuento por Valor de Compra</h3>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <label for="txtMontoCompra" class="form-label">Monto de la Compra ($):</label>
                            <asp:TextBox ID="txtMontoCompra" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                        </div>
                        <div class="d-grid mb-3">
                            <asp:Button ID="btnCalcular" runat="server" Text="Calcular Descuento" CssClass="btn btn-success" OnClick="btnCalcular_Click" />
                        </div>
                        
                        <div class="mt-4 p-3 bg-light rounded" id="divResultados" runat="server" visible="false">
                            <h4 class="text-primary">Resultados del Descuento:</h4>
                            <p><strong>Valor a Descontar:</strong> <asp:Label ID="lblValorDescuento" runat="server"></asp:Label></p>
                            <p><strong>Total a Pagar:</strong> <asp:Label ID="lblTotalPagar" runat="server"></asp:Label></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>