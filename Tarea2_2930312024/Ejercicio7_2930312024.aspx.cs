using System;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace Tarea2_2930312024
{
    public partial class Ejercicio7_2930312024 : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            GenerarBotones();

            if (!IsPostBack)
            {
                pnlTablaMultiplicar.Visible = false;
            }
        }

        private void GenerarBotones()
        {
            for (int i = 1; i <= 100; i++)
            {
                Button btnNumero = new Button
                {
                    ID = "btn" + i,
                    Text = i.ToString(),
                    CssClass = "btn btn-primary",
                    CommandArgument = i.ToString()
                };

                btnNumero.Click += new EventHandler(btnNumero_Click);

                divBotonesContainer.Controls.Add(btnNumero);
            }
        }

        protected void btnNumero_Click(object sender, EventArgs e)
        {
            pnlTablaMultiplicar.Visible = false;
            litTabla.Text = string.Empty;

            Button btn = (Button)sender;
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