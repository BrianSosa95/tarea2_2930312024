<%@ Page Title="Ejercicio 3" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ejercicio3_2930312024.aspx.cs" Inherits="Tarea2_2930312024.Ejercicio3_2930312024" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h3 class="mb-0">Cálculo de Descuento por Cantidad de Artículos</h3>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <label for="txtCantidadArticulos" class="form-label">Cantidad de Artículos:</label>
                            <asp:TextBox ID="txtCantidadArticulos" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <label for="txtTotalSinDescuento" class="form-label">Total a Pagar sin Descuento ($):</label>
                            <asp:TextBox ID="txtTotalSinDescuento" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                        </div>
                        <div class="d-grid mb-3">
                            <asp:Button ID="btnCalcular" runat="server" Text="Calcular Descuento" CssClass="btn btn-success" OnClick="btnCalcular_Click" />
                        </div>
                        
                        <div class="mt-4 p-3 bg-light rounded" id="divResultados" runat="server" visible="false">
                            <h4 class="text-primary">Resultados del Cálculo:</h4>
                            <p><strong>Descuento Aplicado:</strong> <asp:Label ID="lblDescuento" runat="server"></asp:Label></p>
                            <p><strong>Total a Pagar con Descuento:</strong> <asp:Label ID="lblTotalConDescuento" runat="server"></asp:Label></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>