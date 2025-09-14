using System;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_2930312024
{
    public partial class Ejercicio5_2930312024 : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            divResultados.Visible = false;
        }

        protected void btnCalcular_Click(object sender, EventArgs e)
        {
            string nombreAlumno = txtAlumno.Text;


            TextBox[] txtNotas = { txtE1, txtE2, txtE3, txtE4, txtE5 };
            Label[] lblNotas = { lblNota1, lblNota2, lblNota3, lblNota4, lblNota5 };
            Label[] lblPuntos = { lblPuntos1, lblPuntos2, lblPuntos3, lblPuntos4, lblPuntos5 };

            decimal notaFinal = 0.0m;
            bool todasLasNotasValidas = true;


            for (int i = 0; i < 5; i++)
            {
                if (decimal.TryParse(txtNotas[i].Text, out decimal nota))
                {
                    decimal puntosGanados = nota * 0.20m;
                    notaFinal += puntosGanados;
                    lblNotas[i].Text = nota.ToString();
                    lblPuntos[i].Text = puntosGanados.ToString("F2");
                }
                else
                {
                    todasLasNotasValidas = false;
                    break;
                }
            }


            if (todasLasNotasValidas)
            {
                lblAlumno.Text = nombreAlumno;
                lblNotaFinal.Text = notaFinal.ToString("F2");
                divResultados.Visible = true;
            }
            else
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Por favor, ingrese notas válidas en todos los campos.');", true);
            }
        }
    }
}