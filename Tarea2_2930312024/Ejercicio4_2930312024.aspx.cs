using System;
using System.Globalization;
using System.Web.UI;

namespace Tarea2_2930312024
{
    public partial class Ejercicio4_2930312024 : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnCalcular_Click(object sender, EventArgs e)
        {
            divResultados.Visible = false;

            if (decimal.TryParse(txtMontoCompra.Text, out decimal montoCompra))
            {
                decimal porcentajeDescuento = 0.0m;

                if (montoCompra >= 0.01m && montoCompra <= 1000.00m)
                {
                    porcentajeDescuento = 0.10m;
                }
                else if (montoCompra >= 1000.01m && montoCompra <= 3000.00m)
                {
                    porcentajeDescuento = 0.20m;
                }
                else if (montoCompra > 3000.00m)
                {
                    porcentajeDescuento = 0.30m;
                }

                decimal valorDescuento = montoCompra * porcentajeDescuento;
                decimal totalPagar = montoCompra - valorDescuento;

                CultureInfo culture = new CultureInfo("en-US");

                lblValorDescuento.Text = valorDescuento.ToString("C2", culture);
                lblTotalPagar.Text = totalPagar.ToString("C2", culture);

                divResultados.Visible = true;
            }
            else
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Por favor, ingrese un monto de compra válido.');", true);
            }
        }
    }
}