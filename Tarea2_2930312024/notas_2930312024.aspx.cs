using System;
using System.Web.UI;
using System.Web.UI.WebControls; 

namespace Tarea2_2930312024
{
    public partial class notas_2930312024 : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["NombreAlumno"] != null)
                {
                    lblAlumno.Text = Session["NombreAlumno"].ToString();

                    decimal notaFinal = 0.0m;
                    decimal[] notas = new decimal[5];
                    Label[] lblNotas = { lblNota1, lblNota2, lblNota3, lblNota4, lblNota5 };
                    Label[] lblPuntos = { lblPuntos1, lblPuntos2, lblPuntos3, lblPuntos4, lblPuntos5 };

                    notas[0] = decimal.Parse(Session["Nota1"].ToString());
                    notas[1] = decimal.Parse(Session["Nota2"].ToString());
                    notas[2] = decimal.Parse(Session["Nota3"].ToString());
                    notas[3] = decimal.Parse(Session["Nota4"].ToString());
                    notas[4] = decimal.Parse(Session["Nota5"].ToString());

                    for (int i = 0; i < 5; i++)
                    {
                        decimal puntosGanados = notas[i] * 0.20m;
                        notaFinal += puntosGanados;

                        lblNotas[i].Text = notas[i].ToString();
                        lblPuntos[i].Text = puntosGanados.ToString("F2");
                    }

                    lblNotaFinal.Text = notaFinal.ToString("F2");
                }
                else
                {
                    Response.Redirect("leernotas_2930312024.aspx");
                }
            }
        }
    }
}