# Lab 3 — Exercice final • Salutations en Bash

Les branches modifient la même ligne de `hello.sh`. La fonction `hello` utilise son premier argument pour sélectionner le message. Sans argument, elle choisit `hello`. Une valeur inconnue produit une aide et le code de sortie 2.

## Vérifier le résultat dans Git Bash

```bash
./hello.sh hello    # Bonjour du Lab – version Hello
./hello.sh goodbye  # Au revoir du Lab – version Goodbye
./test_hello.sh
git log --graph --oneline --all
```

## Reproduire le travail dans un répertoire neuf

Chaque bloc reprend le précédent. Les commentaires indiquent les fichiers à créer ou modifier avant de les ajouter à Git.

### 1. Préparer la branche stable

```bash
git init -b main my-git-lab   # Créer le dépôt avec main comme branche stable
cd my-git-lab
git config user.name "Votre Nom"    # Identifier les commits de ce projet
git config user.email "votre-adresse@example.com"
echo "# Lab 3 — my-git-lab" > README.md
echo '*.sh text eol=lf' > .gitattributes  # Conserver les fins de ligne Bash sous Windows
git add README.md .gitattributes
git commit -m "docs: initialiser le README et fixer les fins de ligne Bash"
# Créer hello.sh avec une fonction hello qui affiche « Bonjour du Lab! »
git add --chmod=+x hello.sh
git commit -m "feat: ajouter le message initial"
git switch -c develop   # Isoler le travail d’intégration
```

### 2. Partir du même commit pour les deux variantes

```bash
git switch -c feat-hello
# Dans hello.sh, faire afficher « Bonjour du Lab – version Hello » par hello
git add --chmod=+x hello.sh   # Enregistrer le droit d’exécution
git commit -m "feat: ajouter le message de feat-hello"
git switch -c feat-goodbye develop   # Repartir de develop sans la première variante
# Dans hello.sh, faire afficher « Au revoir du Lab – version Goodbye » par hello
git add --chmod=+x hello.sh
git commit -m "feat: ajouter le message de feat-goodbye"
git switch develop
git merge --ff-only feat-hello   # Avancer develop sans commit supplémentaire
git merge feat-goodbye   # Déclencher le conflit
git status --short
cat hello.sh       # Examiner les versions entre les marqueurs
```

### 3. Résoudre et tester

Git indique `UU hello.sh` car les deux branches ont modifié le fichier existant. La résolution `688bfdd` remplace les deux lignes concurrentes par un `case` sur le premier argument. La condition sur `BASH_SOURCE` permet de charger la fonction avec `source` sans afficher de message supplémentaire.

```bash
# Retirer les marqueurs et appliquer la résolution visible dans le script final
git add --chmod=+x hello.sh
git diff --cached --check    # Détecter les marqueurs oubliés
git commit -m "fix: combiner les deux messages et résoudre le conflit"
# Créer le script de test fourni dans ce dépôt
bash -n hello.sh            # Contrôler la syntaxe Bash
bash -n test_hello.sh
./test_hello.sh              # Comparer les sorties aux textes attendus
git add --chmod=+x test_hello.sh
git commit -m "test: vérifier les fonctions et les scripts exécutables"
git add README.md           # Enregistrer ce compte rendu
git commit -m "docs: expliquer les commandes et la résolution"
```

### 4. Publier et examiner les changements

Créer un dépôt GitHub vide du même nom et adapter le compte dans la commande suivante.

```bash
git remote add origin "https://github.com/VOTRE_COMPTE/$(basename "$PWD").git"
git push -u origin main   # Publier la branche stable en premier
git push -u origin --all  # Publier develop et les deux branches de fonctionnalité
git branch -vv            # Contrôler le suivi des branches
git diff --check main develop
git diff --stat main develop
```

Dans GitHub, ouvrir une Pull Request de `develop` vers `main`. Relire les scripts et les résultats des tests. Choisir **Create a merge commit** pour conserver les deux historiques. Après la fusion, vérifier la copie locale.

```bash
git switch main
git pull --ff-only origin main  # Récupérer le commit créé par GitHub
git diff --exit-code develop main  # Une sortie vide indique des fichiers identiques
git status --short              # Vérifier que le répertoire est propre
git log --graph --oneline --all # Retrouver les branches et les fusions
```
