# Guide d'utilisation de RuboCop

## 🎯 Installation

La configuration RuboCop est maintenant en place !

RuboCop version : **1.81.6**

Les gems installées :

- `rubocop-rails-omakase` - Style Omakase de Rails (inclut rubocop et rubocop-rails)
- `rubocop-rspec` - Règles spécifiques pour RSpec

## 📋 Commandes utiles

### Via bin/rubocop

```bash
# Analyser tout le code
bin/rubocop

# Analyser un fichier ou dossier spécifique
bin/rubocop app/models/user.rb
bin/rubocop app/controllers/

# Auto-corriger les violations (safe)
bin/rubocop -a

# Auto-corriger toutes les violations (safe + unsafe)
bin/rubocop -A

# Générer un fichier .rubocop_todo.yml avec violations existantes
bin/rubocop --auto-gen-config

# Lister les cops (règles) actifs
bin/rubocop --show-cops

# Voir la version
bin/rubocop --version
```

### Via Rake tasks

```bash
# Analyser tout le code
bin/rake rubocop

# Auto-corriger (safe)
bin/rake rubocop:auto_correct

# Auto-corriger tout (safe + unsafe)
bin/rake rubocop:auto_correct_all

# Générer .rubocop_todo.yml
bin/rake rubocop:auto_gen_config

# Analyser uniquement les fichiers modifiés (git)
bin/rake rubocop:changed
```

## 📁 Configuration

### Fichiers créés

- **`.rubocop.yml`** - Configuration principale

  - Hérite de `rubocop-rails-omakase` (style Omakase de Rails)
  - Personnalisations pour votre projet
  - Exclusions (db/schema.rb, bin/, vendor/, etc.)

- **`.rubocop_todo.yml`** - Violations existantes à corriger progressivement

  - Généré automatiquement avec `--auto-gen-config`
  - Permet d'introduire RuboCop dans un projet existant

- **`.editorconfig`** - Configuration d'éditeur pour cohérence

  - Indentation, encodage, fin de ligne
  - Compatible avec la plupart des éditeurs

- **`lib/tasks/rubocop.rake`** - Tâches Rake personnalisées

- **`.github/workflows/rubocop.yml`** - CI GitHub Actions (si nécessaire)

### Règles personnalisées actuelles

```yaml
# Méthodes plus longues autorisées
Metrics/MethodLength: 15 lignes (specs exclues)

# Blocs plus longs dans specs/config/db
Metrics/BlockLength: specs, config, db exclus

# Classes plus longues
Metrics/ClassLength: 150 lignes (specs exclues)

# Lignes plus longues
Layout/LineLength: 120 caractères

# Documentation optionnelle
Style/Documentation: désactivé

# Strings avec guillemets doubles par défaut
Style/StringLiterals: double_quotes

# Rails specifics
Rails/I18nLocaleTexts: désactivé
Rails/SkipsModelValidations: désactivé dans specs
```

## 🔧 Intégration dans votre workflow

### Git pre-commit hook (optionnel)

Créer `.git/hooks/pre-commit` :

```bash
#!/bin/sh
changed_files=$(git diff --cached --name-only --diff-filter=ACM | grep '\.rb$')
if [ -n "$changed_files" ]; then
  bin/rubocop $changed_files
fi
```

Puis rendre exécutable :

```bash
chmod +x .git/hooks/pre-commit
```

### CI/CD (GitHub Actions)

Le fichier `.github/workflows/rubocop.yml` est déjà créé et lancera RuboCop sur chaque push/PR.

### VS Code

Installez l'extension **Ruby LSP** ou **RuboCop** pour avoir les violations en temps réel dans l'éditeur.

### Autres éditeurs

- **RubyMine/IntelliJ** : Support natif de RuboCop
- **Sublime Text** : Package SublimeLinter-rubocop
- **Vim/Neovim** : Plugin ALE ou COC

## 📚 Ressources

- [Documentation RuboCop](https://docs.rubocop.org/)
- [RuboCop Rails](https://docs.rubocop.org/rubocop-rails/)
- [RuboCop RSpec](https://docs.rubocop.org/rubocop-rspec/)
- [Style Guide Ruby](https://rubystyle.guide/)
- [Style Guide Rails](https://rails.rubystyle.guide/)

## 🚀 Prochaines étapes

1. **Exécutez** `bin/rubocop` pour voir l'état actuel (✅ 22 fichiers, 0 violations)
2. **Configurez** votre éditeur pour afficher les violations en temps réel
3. **Ajoutez** le hook pre-commit si vous le souhaitez
4. **Personnalisez** `.rubocop.yml` selon vos préférences d'équipe

## 💡 Conseils

- Lancez `bin/rubocop` régulièrement pendant le développement
- Utilisez `bin/rubocop -a` pour corriger automatiquement les problèmes simples
- Commitez souvent les corrections RuboCop séparément des features
- Discutez en équipe des règles à activer/désactiver
- Ne surchargez pas RuboCop : désactivez les règles qui ne vous conviennent pas
