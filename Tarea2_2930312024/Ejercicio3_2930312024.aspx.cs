using System;
using System.Globalization;
using System.Web.UI;

namespace Tarea2_2930312024
{
    public partial class Ejercicio3_2930312024 : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
          
            if (!IsPostBack)
            {
                divResultados.Visible = false;
            }
        }

        protected void btnCalcular_Click(object sender, EventArgs e)
        {

            divResultados.Visible = false;

            if (int.TryParse(txtCantidadArticulos.Text, out int cantidad) && decimal.TryParse(txtTotalSinDescuento.Text, out decimal totalSinDescuento))
            {
                decimal porcentajeDescuento = 0.0m;

                if (cantidad >= 1 && cantidad <= 5)
                {
                    porcentajeDescuento = 0.10m;
                }
                else if (cantidad >= 6 && cantidad <= 10)
                {
                    porcentajeDescuento = 0.20m;
                }
                else if (cantidad >= 11 && cantidad <= 15)
                {
                    porcentajeDescuento = 0.30m;
                }
                else if (cantidad >= 16 && cantidad <= 20)
                {
                    porcentajeDescuento = 0.40m;
                }
                else if (cantidad >= 21)
                {
                    porcentajeDescuento = 0.50m;
                }

                decimal montoDescuento = totalSinDescuento * porcentajeDescuento;
                decimal totalConDescuento = totalSinDescuento - montoDescuento;

                CultureInfo culture = new CultureInfo("en-US");

                lblDescuento.Text = montoDescuento.ToString("C2", culture);
                lblTotalConDescuento.Text = totalConDescuento.ToString("C2", culture);

                divResultados.Visible = true;
            }
            else
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Por favor, ingrese valores numéricos válidos.');", true);
            }
        }
    }
}