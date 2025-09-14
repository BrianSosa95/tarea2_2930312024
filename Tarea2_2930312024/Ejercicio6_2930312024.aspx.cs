using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_2930312024
{
    public partial class Ejercicio6_2930312024 : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlTablaMultiplicar.Visible = false;
            }
        }

        protected void imgNumero_Click(object sender, ImageClickEventArgs e)
        {
            pnlTablaMultiplicar.Visible = false;
            litTabla.Text = string.Empty;

            ImageButton btn = (ImageButton)sender;
            int numero = int.Parse(btn.CommandArgument);

            string tablaHtml = "<table class='table table-bordered table-striped mx-auto' style='width: 300px;'><tbody>";
            for (int i = 1; i <= 10; i++)
            {
                tablaHtml += $"<tr><td>{numero} x {i}</td><td>=</td><td>{numero * i}</td></tr>";
            }
            tablaHtml += "</tbody></table>";

            lblNumeroSeleccionado.Text = numero.ToString();
            litTabla.Text = tablaHtml;
            pnlTablaMultiplicar.Visible = true;
        }
    }
}