<%@ Page Title="Notas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="notas_2930312024.aspx.cs" Inherits="Tarea2_2930312024.notas_2930312024" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h3 class="mb-0">Evaluación de Notas</h3>
                    </div>
                    <div class="card-body">
                        <h4>Alumno: <asp:Label ID="lblAlumno" runat="server"></asp:Label></h4>
                        <table class="table table-bordered table-striped">
                            <thead class="bg-light">
                                <tr>
                                    <th>Evaluación</th>
                                    <th>Nota</th>
                                    <th>Porcentaje</th>
                                    <th>Puntos Ganados</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>E1</td>
                                    <td><asp:Label ID="lblNota1" runat="server"></asp:Label></td>
                                    <td>20%</td>
                                    <td><asp:Label ID="lblPuntos1" runat="server"></asp:Label></td>
                                </tr>
                                <tr>
                                    <td>E2</td>
                                    <td><asp:Label ID="lblNota2" runat="server"></asp:Label></td>
                                    <td>20%</td>
                                    <td><asp:Label ID="lblPuntos2" runat="server"></asp:Label></td>
                                </tr>
                                <tr>
                                    <td>E3</td>
                                    <td><asp:Label ID="lblNota3" runat="server"></asp:Label></td>
                                    <td>20%</td>
                                    <td><asp:Label ID="lblPuntos3" runat="server"></asp:Label></td>
                                </tr>
                                <tr>
                                    <td>E4</td>
                                    <td><asp:Label ID="lblNota4" runat="server"></asp:Label></td>
                                    <td>20%</td>
                                    <td><asp:Label ID="lblPuntos4" runat="server"></asp:Label></td>
                                </tr>
                                <tr>
                                    <td>E5</td>
                                    <td><asp:Label ID="lblNota5" runat="server"></asp:Label></td>
                                    <td>20%</td>
                                    <td><asp:Label ID="lblPuntos5" runat="server"></asp:Label></td>
                                </tr>
                                <tr class="table-primary">
                                    <td colspan="3"><strong>Nota final</strong></td>
                                    <td><asp:Label ID="lblNotaFinal" runat="server"></asp:Label></td>
                                </tr>
                            </tbody>
                        </table>
                        <asp:HyperLink ID="hlVolver" runat="server" NavigateUrl="~/leernotas_2930312024.aspx" CssClass="btn btn-secondary">Volver al Formulario</asp:HyperLink>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>