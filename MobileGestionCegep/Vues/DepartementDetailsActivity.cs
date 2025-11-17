using Android.Content;
using Android.Views;
using AndroidCegep2024.Controleurs;
using AndroidCegep2024.DTOs;
using AndroidCegep2024.Modeles;
using AndroidCegep2024.Utils;
using MobileGestionCegep;

namespace AndroidCegep2024.Vues
{
    /// <summary>
    /// Classe de type Activité pour la gestion d'un Departement.
    /// </summary>
    [Activity(Label = "@strings/app_name")]
    internal class DepartementDetailsActivity : Activity
    {
        /// <summary>
        /// Attribut représentant le paramètre reçut de l'activité précédente.
        /// </summary>
        private string paramNomCegep;

        /// <summary>
        /// Attribut représentant le paramètre reçut de l'activité précédente.
        /// </summary>
        private string paramNomDepartement;

        /// <summary>
        /// Attribut représentant le DTO du Departement.
        /// </summary>
        private DepartementDTO leDepartement;

        /// <summary>
        /// Attribut représentant l'étiquette pour l'affichage du nom du Departement.
        /// </summary>
        private TextView lblNomDepartement;

        /// <summary>
        /// Attribut représentant l'étiquette pour l'affichage du numéros du Departement.
        /// </summary>
        private TextView lblNoDepartement;

        /// <summary>
        /// Attribut représentant l'étiquette pour l'affichage de la Description du Departement.
        /// </summary>
        private TextView lblDescriptionDepartement;

        /// <summary>
        /// Méthode de service appelée lors de la création de l'activité.
        /// </summary>
        /// <param name="savedInstanceState">Etat de l'activité.</param>
        protected override void OnCreate(Bundle savedInstanceState)
        {
            base.OnCreate(savedInstanceState);
            SetContentView(Resource.Layout.DepartementDetails_Activity);

            lblNomDepartement = FindViewById<TextView>(Resource.Id.lblNomDepartementAfficher);
            lblNoDepartement = FindViewById<TextView>(Resource.Id.lblNoDepartementAfficher);
            lblDescriptionDepartement = FindViewById<TextView>(Resource.Id.lblDescriptionDepartementAfficher);

            paramNomCegep = Intent.GetStringExtra("paramNomCegep");
            paramNomDepartement = Intent.GetStringExtra("paramNomDepartement");
        }

        /// <summary>
        /// Méthode de service appelée lors du retour en avant plan de l'activité.
        /// </summary>
        protected override void OnResume()
        {
            base.OnResume();

            RafraichirInterfaceDonnees();
        }

        /// <summary>
        /// Méthode permettant de raffraichir les informations du Departement ...
        /// </summary>
        private void RafraichirInterfaceDonnees()
        {
            try
            {
                leDepartement = CegepControleur.Instance.ObtenirDepartement(paramNomCegep, paramNomDepartement);
                lblNomDepartement.Text = leDepartement.Nom;
                lblNoDepartement.Text = leDepartement.No;
                lblDescriptionDepartement.Text = leDepartement.Description;
            }
            catch (Exception)
            {
                Finish();
            }
        }

        /// <summary>Méthode de service permettant d'initialiser le menu de l'activité principale.</summary>
        /// <param name="menu">Le menu à construire.</param>
        /// <returns>Retourne True si l'optionMenu est bien créé.</returns>
        public override bool OnCreateOptionsMenu(IMenu menu)
        {
            MenuInflater.Inflate(Resource.Menu.DepartementDetails_ActivityMenu, menu);
            return base.OnCreateOptionsMenu(menu);
        }

        /// <summary>Méthode de service permettant de capter l'évènement exécuté lors d'un choix dans le menu.</summary>
        /// <param name="item">L'item selectionner.</param>
        /// <returns>Retourne si une option à été sélectionné avec succès.</returns>
        public override bool OnOptionsItemSelected(IMenuItem item)
        {
            switch (item.ItemId)
            {
                case Resource.Id.Supprimer:
                    try
                    {
                        DialoguesUtils.AfficherMessageOuiNon(this, "Suppression", "Voulez-vous vraiment supprimer le Département ?", (resultat) =>
                        {
                            if (resultat)
                            {
                                CegepControleur.Instance.SupprimerDepartement(paramNomCegep, paramNomDepartement);
                                Finish();
                            }
                        });
                    }
                    catch (Exception ex)
                    {
                        DialoguesUtils.AfficherMessageOK(this, "Erreur", ex.Message);
                    }
                    break;

                case Resource.Id.Retour:
                    Finish();
                    break;
            }
            return base.OnContextItemSelected(item);
        }
    }
}
