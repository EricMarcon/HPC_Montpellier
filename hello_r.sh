#!/bin/bash
#_______________________________________________________________________________
#    INSTRUCTIONS POUR SLURM
#_______________________________________________________________________________

#SBATCH --job-name=R_Script        # Nom du job
#SBATCH --output=Resultat_R_%j.out # Fichier de sortie standard (%j = ID du job)
#SBATCH --error=Erreur_R_%j.err    # Fichier de sortie d'erreur (%j = ID du job)
#SBATCH --time=00:10:00            # Temps max d'exécution (HH:MM:SS)
#SBATCH --nodes=1                  # Nombre de nœuds requis
#SBATCH --ntasks=1                 # Nombre total de tâches (processus)
#SBATCH --cpus-per-task=4          # Nombre de cœurs CPU par tâche
#SBATCH --mem=2048M                # Mémoire requise par le job (ex: 50 Mo)
#SBATCH --partition=cpu-dedicated  # Partition

#_______________________________________________________________________________
#    COMMANDES À EXÉCUTER PAR LE JOB
#_______________________________________________________________________________

module purge
# Installer R
module load bioinfo-ifb r/4.5.2
# Exécuter le script
Rscript hello_r.R
