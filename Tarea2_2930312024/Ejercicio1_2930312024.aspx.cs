using System;
using System.Web.UI;
using System.Globalization;

namespace Tarea2_2930312024
{
    public partial class Ejercicio1_2930312024 : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCalcular_Click(object sender, EventArgs e)
        {

            divResultados.Visible = false;

            if (decimal.TryParse(txtMonto.Text, out decimal monto))
            {
                decimal porcentajeDescuento = 0.0m;


                if (monto >= 1.0m && monto <= 100.0m)
                {
                    porcentajeDescuento = 0.10m;
                }
                else if (monto > 100.0m && monto <= 400.0m)
                {
                    porcentajeDescuento = 0.15m;
                }
                else if (monto > 400.0m && monto <= 600.0m)
                {
                    porcentajeDescuento = 0.20m;
                }
                else if (monto > 600.0m)
                {
                    porcentajeDescuento = 0.25m;
                }

                decimal montoDescuento = monto * porcentajeDescuento;
                decimal totalPagar = monto - montoDescuento;

                CultureInfo culture = new CultureInfo("en-US");

                lblMontoComprado.Text = monto.ToString("C2", culture);
                lblPorcentajeDescuento.Text = (porcentajeDescuento * 100).ToString("F0") + "%";
                lblMontoDescuento.Text = montoDescuento.ToString("C2", culture);
                lblTotalPagar.Text = totalPagar.ToString("C2", culture);


                divResultados.Visible = true;
            }
            else
            {

                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Por favor, ingrese un monto válido.');", true);
            }
        }
    }
}