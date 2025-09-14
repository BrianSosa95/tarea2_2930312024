using System;
using System.Globalization;
using System.Web.UI;

namespace Tarea2_2930312024
{
    public partial class Ejercicio2_2930312024 : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCalcular_Click(object sender, EventArgs e)
        {
            divResultados.Visible = false;

            if (decimal.TryParse(txtSalario.Text, out decimal salarioBruto))
            {
                decimal descuentoISSS = 0.0m;
                decimal descuentoRenta = 0.0m;
                decimal descuentoAFP = 0.0m;
                decimal descuentoSeguro = 0.0m;

                if (salarioBruto > 657.25m)
                {
                    descuentoISSS = salarioBruto * 0.03m;
                }

                if (salarioBruto > 857.15m)
                {
                    descuentoRenta = salarioBruto * 0.10m;
                }

                if (salarioBruto > 450.00m)
                {
                    descuentoAFP = salarioBruto * 0.05m;
                }

                if (salarioBruto < 1000.00m)
                {
                    descuentoSeguro = salarioBruto * 0.04m;
                }
                else
                {
                    descuentoSeguro = salarioBruto * 0.06m;
                }


                decimal salarioNeto = salarioBruto - (descuentoISSS + descuentoRenta + descuentoAFP + descuentoSeguro);


                CultureInfo culture = new CultureInfo("en-US");


                lblSalarioBruto.Text = salarioBruto.ToString("C2", culture);
                lblDescuentoISSS.Text = descuentoISSS.ToString("C2", culture);
                lblDescuentoRenta.Text = descuentoRenta.ToString("C2", culture);
                lblDescuentoAFP.Text = descuentoAFP.ToString("C2", culture);
                lblDescuentoSeguro.Text = descuentoSeguro.ToString("C2", culture);
                lblSalarioNeto.Text = salarioNeto.ToString("C2", culture);

                divResultados.Visible = true;
            }
            else
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Por favor, ingrese un salario válido.');", true);
            }
        }
    }
}