<%@ Page Title="Ejercicio 2" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ejercicio2_2930312024.aspx.cs" Inherits="Tarea2_2930312024.Ejercicio2_2930312024" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h3 class="mb-0">Cálculo de Salario Neto</h3>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <label for="txtSalario" class="form-label">Salario Bruto ($):</label>
                            <asp:TextBox ID="txtSalario" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                        </div>
                        <div class="d-grid mb-3">
                            <asp:Button ID="btnCalcular" runat="server" Text="Calcular Salario Neto" CssClass="btn btn-success" OnClick="btnCalcular_Click" />
                        </div>
                        
                        <div class="mt-4 p-3 bg-light rounded" id="divResultados" runat="server" visible="false">
                            <h4 class="text-primary">Resumen de Descuentos y Salario:</h4>
                            <p><strong>Salario Bruto:</strong> <asp:Label ID="lblSalarioBruto" runat="server"></asp:Label></p>
                            <p><strong>Descuento ISSS (3%):</strong> <asp:Label ID="lblDescuentoISSS" runat="server"></asp:Label></p>
                            <p><strong>Descuento Renta (10%):</strong> <asp:Label ID="lblDescuentoRenta" runat="server"></asp:Label></p>
                            <p><strong>Descuento AFP (5%):</strong> <asp:Label ID="lblDescuentoAFP" runat="server"></asp:Label></p>
                            <p><strong>Descuento Seguro (4% o 6%):</strong> <asp:Label ID="lblDescuentoSeguro" runat="server"></asp:Label></p>
                            <hr />
                            <h5 class="text-danger"><strong>Salario Neto:</strong> <asp:Label ID="lblSalarioNeto" runat="server"></asp:Label></h5>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>