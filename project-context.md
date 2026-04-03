# 📚 PROJET API BIBLIOTHÈQUE PERSONNELLE - DOCUMENTATION COMPLÈTE

---

# 📋 PARTIE 1 : CONSIGNES DU MODULE (RÉFÉRENCE)

## 🎯 Introduction générale

Bienvenue dans l'atelier final de votre module back-end : pendant trois jours, vous allez réinvestir l'ensemble des compétences acquises lors de ces neuf séances pour aller plus loin dans votre projet personnel. Ce travail vous permettra de renforcer votre posture professionnelle, de relier besoins métier et solutions techniques, et de produire un module concret prêt à enrichir votre portfolio.

### Objectif global

(Re)créer ou enrichir un module autonome de votre projet personnel, en explicitant vos besoins métier et en mettant en œuvre une réponse technique professionnelle, robuste, sécurisée et documentée.

### Ce qui est attendu

- **Une identification claire du besoin métier :** écrire en introduction ce que doit permettre le module, pourquoi il est utile, pour qui et dans quel contexte (aspect DDD).
- **Un choix et une réalisation technique cohérente :** chaque techno, pattern ou mesure de sécurité retenu doit être justifié au regard de vos besoins (le back-end DOIT répondre aux cas d'usage métier).
- **La mise en pratique, de façon visible, de toutes les notions abordées lors des cours :**
  - Architecture et numérique responsable
  - Développement TDD/agilité
  - Sécurité (disponibilité, résilience, accès, data)
  - Authentification/autorisation
  - Base de données, droits et modélisation
  - ORM / migrations / performance
  - Design et sécurisation d'API
  - Culture tech (PR vs trunk-based, refactoring, performance)
  - Exploitation cloud
- **Une capacité à relier explicitement chaque choix technique à un besoin métier ou contexte d'usage (corrélation).**

### Contexte

Ce n'est pas un simple exercice technique ou de restitution académique : il s'agit de démontrer que vous savez penser :
- "Quel est mon problème métier ?"
- "Quelles solutions techniques dois-je prioriser ?"
- "Pourquoi ce choix plutôt qu'un autre ?"

### Au menu de ces 3 jours

- Définir ou reformuler clairement votre besoin métier (en quelques lignes structurées, validées avec le formateur ou en peer review rapide)
- Construire, refaire ou refondre un module technique clé, en documentant vos décisions à chaque étape
- Mettre en avant, à chaque fois qu'une notion du cours est mobilisée, le lien entre besoin business, choix d'architecture, compromis et résultat
- (Si possible) Documenter le tout clairement
- Livrer un module que vous pourrez présenter ou déployer concrètement, par exemple en cloud.

---

## 📝 Guide pour ne rien oublier

### Avant de commencer

- Relisez la consigne : vérifiez que votre objectif métier est clair (utilité, public cible, valeur ajoutée attendue).
- Listez vos besoins métiers et les fonctionnalités attendues du module.
- Pensez à l'échelle métier et technique : pas besoin de tout couvrir, mais il faut que la solution soit cohérente, réaliste et argumentée.

### Plan d'action

- Formulez le besoin métier : un ou deux paragraphes maximum pour présenter le problème à résoudre et la cible utilisateur.
- Découpez votre module en fonctionnalités métiers ou techniques (ex : gestion des droits, reporting, workflow, etc.) *Astuce : pensez à la simplicité (KISS), n'implémentez que ce qui est justifié.*

### Pour chaque fonctionnalité

- Donnez le(s) cas d'usage précis (scénarios réels).
- Justifiez les choix techniques : pourquoi tel contrôleur, tel design pattern, tel type de sécurité ou de stockage ?
- Séparez clairement la logique métier (DDD) de l'implémentation technique.

### Mettez en place vos outils et méthodes agiles

- Rédigez au moins deux ou trois tests unitaires (cycle TDD) sur les cas critiques, en pensant à bien séparer le code métier du code de dépendance (votre contrôleur appelle le service de DB et le service métier pour éviter d'avoir à mock la BDD).
- Utilisez un gestionnaire de code source : git, branches, commits propres.
- Signez vos commits, ouvrez une mini-PR (même en solo, pour l'auto-review !) si vous choisissez le modèle GitHubFlow.

### Sécurité et performance

- Protégez les accès (gestion des rôles, droits minimalistes, authentification contrôlée). Vous pouvez par ailleurs prévoir d'utiliser l'AD Azure (Azure Entra ou AD B2C) !
- Prévoyez des logs et, si possible, des métriques pour le monitoring.
- Montrez où et comment vous évitez les problèmes de performance (requêtes, caches, async).

### Base de données et ORM

- Modélisez proprement : tables, relations, contraintes.
- Documentez les migrations et la gestion des versions du schéma (éviter N+1, utiliser les outils ORM efficacement).

### API et documentation

- Exposez vos endpoints principaux (OpenAPI ou équivalent) avec exemples d'appels.
- Précisez les contrats (inputs/outputs, pagination, filtrage, gestion des erreurs, API sécurisée).

### Cloud et déploiement

- Préparez au moins une stratégie de déploiement (même fictive) et une option de monitoring sur un cloud grand public (Azure conseillé puisque vous avez vos comptes, free tier possible).
- Expliquez en quoi votre architecture prévue assure disponibilité & redondance (même de façon simple).

### Documentation finale

- Rédigez une documentation propre au contexte métier (un schéma MCD est une bonne idée, en Merise ou en UML, ou d'autres schémas si vous sentez que vos use cases nécessitent d'aller plus loin).
- Ajoutez, à chaque grosse décision technique, une ligne de justification (liée au besoin métier ou technique évoqué en début de fiche).

---

## 🚀 Astuces pour optimiser votre temps

- **Démarrez petit :** Visez un MVP (Minimum Viable Product) qui marche. Ne complexifiez que si c'est vraiment utile.
- **Soyez explicite :** Affichez clairement vos hypothèses et limites. Il vaut mieux un module simple mais bien justifié et documenté qu'un code compliqué bâclé.
- **Automatisez là où c'est possible :** Utilisez les scripts d'initialisation, générez la doc (Swagger, ORM), exploitez les modèles d'app cloud pour déployer vite.
- **Testez au fur et à mesure** plutôt qu'à la fin, pour gagner du temps sur le debug.
- **Demandez de l'aide rapidement :** Si vous êtes bloquée plus de 20 minutes, exposez votre problème à une camarade ou au formateur.
- **Lisez vos logs/erreurs avec attention :** Ne cherchez pas 2 heures sans diagnostiquer ni réessayer.
- **Conservez des traces régulières de vos avancées :** Notes, commits, captures d'écran pour justifier et expliquer vos choix (utile en rendu et pour la soutenance RNCP à terme).
- **Reliez toujours vos choix techniques au besoin métier :** Chaque fois que vous hésitez, revenez à votre cas d'usage initial.

---

## ⚠️ Points de vigilance

- **N'ajoutez pas de "features inutiles" :** Tout ce qui n'apporte pas de valeur métier claire est à proscrire.
- **Ne sous-estimez pas la sécurité :** Défaut d'authentification, droits trop larges, accès non protégés… sont des fautes professionnelles. Ce projet est l'occasion de travailler votre posture d'ingénierie.
- **Ne délaissez pas la documentation :** Prévoyez 10–15% du temps le dernier jour pour relire, corriger et rendre vos docs, mais pensez surtout à tout documenter du début à la fin !
- **Attention à la cohérence globale :** Justifiez chaque "pivot", chaque mise à l'échelle, chaque raccourci technique. Mieux vaut moins, mais bien fait et argumenté.

---

## ✅ Checklist de rendu du module

### 1. Introduction claire et structurée

- Besoins métier explicités : utilité, public cible, valeur ajoutée attendue
- Périmètre fonctionnel précis (ce que couvre le module, ce qui n'est pas géré)

### 2. Liste des fonctionnalités

Avec cas d'usage réels et justification métier pour chaque élément

### 3. Choix techniques argumentés

Pour chaque fonctionnalité :
- Design pattern et architecture (projection DDD, découpage, etc.)
- Sécurité (auth, droits, confidentialité)
- Performance (requêtes, caches, async…)
- Adéquation choix technique / besoin métier

### 4. Qualité du code

- Découpage lisible, code commenté si nécessaire (jamais redondant)
- Commits propres et réguliers (avec explications), PR ou revue même en solo le cas échéant
- Respect des bonnes pratiques clean code / KISS

### 5. Prise en compte de l'agilité et des tests

- Tests unitaires et (si pertinent) tests d'intégration sur les points critiques
- Cycle TDD visible sur au moins une fonctionnalité clé (test, code, refacto)

### 6. Base de données et ORM

- Modélisation claire (schéma MCD ou UML selon besoin)
- Migrations documentées, gestion des versions, justification des choix anti N+1
- Gestion des droits, utilisateurs et rôles au niveau base

### 7. API et documentation

- Contrats d'API documentés (ex : OpenAPI/Swagger)
- Exemples d'appels, gestion des erreurs, pagination et filtrage si pertinent
- Sécurisation des endpoints

### 8. Cloud et déploiement

- Stratégie claire et (si possible) réalisation/test de déploiement sur Azure
- Justification sur la disponibilité & redondance même simple
- Monitoring/logging, même basique

### 9. Documentation finale propre

- README métier & tech à jour
- Schémas (BDD, architecture, user flows…)
- Justification courte pour chaque grosse décision technique (liée au besoin métier)

### 10. Respect des ASTUCES & POINTS DE VIGILANCE

- MVP d'abord, automatisation et tests, documentation au fil de l'eau
- Explicitation des choix, pas de "code zombie", respect du temps imparti

---

## 🗓️ Exemple de planning sur 3 jours

### Jour 1

- **Matin :** Reformulation du besoin métier, découpage en fonctionnalités, validation avec le formateur. Début de la modélisation (BDD, schémas, use cases)
- **Après-midi :** Premier prototype (MVP), mise en place du repo, choix du workflow git, premiers tests unitaires sur le cœur métier

### Jour 2

- Développement progressif des fonctionnalités principales : itérations courtes, TDD/agilité, commits réguliers
- Montée en sécurité, droits, première documentation API (Swagger…)
- Tests de performance (requêtes, ORM), ajout de logs et monitoring de base
- **Fin de journée :** Démonstration interne ou peer review, détection des points bloquants

### Jour 3

- **Matin :** Finalisation Cloud/déploiement, ajustements sécurité et performance. Poussée finale sur la documentation, schémas (BDD, archi, user flows)
- **Après-midi :** Révision globale, relecture sur les objectifs initiaux (checklist à la main), corrections de dernière minute. Rendu final et préparation de la soutenance orale/démonstration

---
---

# 📚 PARTIE 2 : VOTRE PROJET - API BIBLIOTHÈQUE PERSONNELLE

---

## 🎯 1. INTRODUCTION & BESOIN MÉTIER

### Problème identifié

Les lecteurs accumulent des livres sans pouvoir suivre efficacement leur collection. Ils perdent la trace de leurs lectures en cours, oublient ce qu'ils ont prêté ou emprunté, et n'ont pas de vision centralisée de leur bibliothèque personnelle.

### Solution proposée

Une API REST permettant de :
- Gérer sa bibliothèque personnelle (ajout, suppression de livres)
- Suivre l'état de lecture de chaque livre (à lire / en cours / terminé)
- Gérer les prêts entre utilisateurs de manière traçable (qui a quoi, depuis quand, retour prévu)

### Public cible

Lecteurs individuels souhaitant organiser leur collection personnelle et partager leurs livres avec leurs proches (amis, famille, collègues).

### Valeur ajoutée

- **Centralisation :** toute ma bibliothèque en un seul endroit
- **Traçabilité :** ne plus jamais oublier un livre prêté
- **Suivi :** progression de lecture, historique
- **Partage responsable :** prêts encadrés avec dates de retour

---

## 📦 2. PÉRIMÈTRE FONCTIONNEL (MVP)

### ✅ DANS LE SCOPE (fonctionnalités implémentées)

**Gestion des utilisateurs :**
- Inscription (email + mot de passe)
- Connexion (authentification JWT)

**Gestion des livres :**
- Ajouter un livre à ma bibliothèque (titre, auteur, ISBN optionnel)
- Voir mes livres (avec filtres par statut ou auteur)
- Changer le statut de lecture : à lire / en cours / terminé
- Supprimer un livre de ma bibliothèque

**Gestion des prêts :**
- Prêter un livre à un autre utilisateur (avec date de retour prévue)
- Voir mes livres prêtés (je suis le prêteur)
- Voir mes livres empruntés (je suis l'emprunteur)
- Marquer un prêt comme rendu (prêteur uniquement)

### ❌ HORS SCOPE (non implémenté dans le MVP)

- Interface front-end (documentation Swagger uniquement)
- Import automatique depuis APIs externes (Google Books, etc.)
- Système de notation/avis sur les livres
- Recommandations algorithmiques entre utilisateurs
- Notifications automatiques de rappel de retour
- Statistiques avancées (graphiques, tendances, etc.)

### Justification du périmètre

Le MVP se concentre sur les fonctionnalités essentielles permettant de valider le besoin métier et de démontrer toutes les compétences techniques du module (auth, BDD, API, sécurité, cloud). Les fonctionnalités hors scope seront ajoutées en V2 selon les retours utilisateurs.

---

## 🗂️ 3. MODÉLISATION BASE DE DONNÉES

### Schéma relationnel

```
┌─────────────────────┐
│       USERS         │
├─────────────────────┤
│ id (PK)             │
│ email (UQ, NOT NULL)│
│ password_digest     │
│   (NOT NULL)        │
│ username            │
│ created_at          │
│ updated_at          │
└─────────────────────┘
         │
         │ 1
         │
         │ N
         ▼
┌──────────────────────┐       N       ┌─────────────────────┐
│    USER_BOOKS        │◄──────────────│       BOOKS         │
├──────────────────────┤               ├─────────────────────┤
│ id (PK)              │               │ id (PK)             │
│ user_id (FK, INDEX)  │               │ title (NOT NULL)    │
│ book_id (FK, INDEX)  │               │ author (NOT NULL)   │
│ status (enum)        │               │ isbn (UQ, INDEX)    │
│   DEFAULT: to_read   │               │ pages               │
│ started_reading_at   │               │ created_at          │
│ finished_reading_at  │               │ updated_at          │
│ created_at           │               └─────────────────────┘
│ updated_at           │
│ UNIQUE(user_id,      │
│        book_id)      │
└──────────────────────┘
         │
         │ 1
         │
         │ N
         ▼
┌────────────────────────────────┐
│          LOANS                 │
├────────────────────────────────┤
│ id (PK)                        │
│ user_book_id (FK, INDEX)       │
│ lender_id (FK → Users, INDEX)  │
│ borrower_id (FK → Users, INDEX)│
│ loaned_at (NOT NULL)           │
│ expected_return_date           │
│   (NOT NULL)                   │
│ returned_at (NULLABLE)         │
│ status (enum)                  │
│   DEFAULT: active              │
│ created_at                     │
│ updated_at                     │
└────────────────────────────────┘
```

### Entités détaillées

#### USERS

- `id` : SERIAL PRIMARY KEY
- `email` : VARCHAR(255) UNIQUE NOT NULL
- `password_digest` : VARCHAR(255) NOT NULL (hash bcrypt)
- `username` : VARCHAR(100)
- `created_at`, `updated_at` : TIMESTAMP

**Indexes :**
- PRIMARY KEY sur `id`
- UNIQUE INDEX sur `email`

**Justification métier :** Un utilisateur = un compte unique identifié par email. Le username est optionnel pour personnalisation future.

#### BOOKS

- `id` : SERIAL PRIMARY KEY
- `title` : VARCHAR(255) NOT NULL
- `author` : VARCHAR(255) NOT NULL
- `isbn` : VARCHAR(20) UNIQUE (si présent)
- `pages` : INTEGER (optionnel)
- `created_at`, `updated_at` : TIMESTAMP

**Indexes :**
- PRIMARY KEY sur `id`
- UNIQUE INDEX sur `isbn` (si présent)
- INDEX sur `author` (pour recherche)

**Justification métier :** Table partagée entre tous les utilisateurs. Si deux users possèdent "1984" de Orwell, il n'y a qu'un seul enregistrement `Book` mais deux `UserBooks`. Évite les doublons et facilite les statistiques globales futures.

#### USER_BOOKS (table de liaison enrichie)

- `id` : SERIAL PRIMARY KEY
- `user_id` : INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE
- `book_id` : INTEGER NOT NULL REFERENCES books(id) ON DELETE CASCADE
- `status` : ENUM('to_read', 'reading', 'finished') DEFAULT 'to_read'
- `started_reading_at` : DATE (nullable, rempli automatiquement au passage à 'reading')
- `finished_reading_at` : DATE (nullable, rempli automatiquement au passage à 'finished')
- `created_at`, `updated_at` : TIMESTAMP

**Contraintes :**
- UNIQUE(user_id, book_id) : un user ne peut pas avoir deux fois le même livre
- CHECK : status IN ('to_read', 'reading', 'finished')

**Indexes :**
- PRIMARY KEY sur `id`
- INDEX sur `user_id` (requêtes fréquentes)
- INDEX sur `status` (filtrage)
- UNIQUE INDEX sur `(user_id, book_id)`

**Justification métier :** C'est la "possession" d'un livre par un utilisateur. Séparer Book (entité abstraite) et UserBook (relation personnelle) permet de tracker l'état de lecture propre à chaque utilisateur.

#### LOANS

- `id` : SERIAL PRIMARY KEY
- `user_book_id` : INTEGER NOT NULL REFERENCES user_books(id) ON DELETE CASCADE
- `lender_id` : INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE
- `borrower_id` : INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE
- `loaned_at` : TIMESTAMP NOT NULL
- `expected_return_date` : DATE NOT NULL
- `returned_at` : TIMESTAMP (nullable)
- `status` : ENUM('active', 'returned') DEFAULT 'active'
- `created_at`, `updated_at` : TIMESTAMP

**Contraintes :**
- CHECK : lender_id != borrower_id (on ne peut pas se prêter à soi-même)
- CHECK : expected_return_date > loaned_at
- CHECK : status IN ('active', 'returned')

**Indexes :**
- PRIMARY KEY sur `id`
- INDEX sur `lender_id` (requêtes "mes prêts")
- INDEX sur `borrower_id` (requêtes "mes emprunts")
- INDEX sur `status` (filtrage prêts actifs)

**Justification métier :** Traçabilité complète des prêts. Un loan est lié à un UserBook (donc à un propriétaire précis), un prêteur et un emprunteur. L'historique est conservé même après retour (returned_at).

### Relations Active Record (Rails)

```ruby
# app/models/user.rb
class User < ApplicationRecord
  has_secure_password
  
  has_many :user_books, dependent: :destroy
  has_many :books, through: :user_books
  has_many :loans_as_lender, class_name: 'Loan', foreign_key: 'lender_id'
  has_many :loans_as_borrower, class_name: 'Loan', foreign_key: 'borrower_id'
  
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end

# app/models/book.rb
class Book < ApplicationRecord
  has_many :user_books, dependent: :destroy
  has_many :users, through: :user_books
  
  validates :title, :author, presence: true
  validates :isbn, uniqueness: true, allow_nil: true
end

# app/models/user_book.rb
class UserBook < ApplicationRecord
  belongs_to :user
  belongs_to :book
  has_many :loans, dependent: :destroy
  
  enum status: { to_read: 0, reading: 1, finished: 2 }
  
  validates :status, presence: true
  validates :user_id, uniqueness: { scope: :book_id, message: "already has this book" }
  
  before_update :set_reading_dates
  
  private
  
  def set_reading_dates
    if status_changed?(to: :reading) && started_reading_at.nil?
      self.started_reading_at = Date.current
    end
    
    if status_changed?(to: :finished) && finished_reading_at.nil?
      self.finished_reading_at = Date.current
    end
  end
end

# app/models/loan.rb
class Loan < ApplicationRecord
  belongs_to :user_book
  belongs_to :lender, class_name: 'User'
  belongs_to :borrower, class_name: 'User'
  
  enum status: { active: 0, returned: 1 }
  
  validates :loaned_at, :expected_return_date, presence: true
  validate :book_belongs_to_lender
  validate :book_not_already_loaned
  validate :lender_and_borrower_different
  
  private
  
  def book_belongs_to_lender
    unless user_book.user_id == lender_id
      errors.add(:base, "You can only loan your own books")
    end
  end
  
  def book_not_already_loaned
    if user_book.loans.active.where.not(id: id).exists?
      errors.add(:base, "This book is already loaned to someone")
    end
  end
  
  def lender_and_borrower_different
    if lender_id == borrower_id
      errors.add(:base, "You cannot loan a book to yourself")
    end
  end
end
```

---

## 🔐 4. SÉCURITÉ & AUTORISATION

### Authentification

**Technologie :** JWT (JSON Web Token)

**Flux d'authentification :**
1. User POST /register avec email + password
2. Backend hash le password avec bcrypt (12 rounds)
3. Backend crée le User en BDD
4. Backend génère un JWT signé (expiration 24h)
5. Frontend stocke le token (localStorage ou cookie httpOnly)
6. Pour chaque requête authentifiée, Frontend envoie `Authorization: Bearer <token>`
7. Backend vérifie la signature et l'expiration du token
8. Backend charge le `current_user` depuis le payload du token

**Justification métier :** JWT permet une authentification stateless (scalable, pas de session serveur). Le token contient l'ID user, donc pas de requête BDD pour chaque vérification d'auth.

**Justification sécurité :** Bcrypt avec 12 rounds est le standard pour hasher les passwords (résistant aux rainbow tables et brute force). JWT signé empêche la falsification des tokens.

### Autorisation (règles métier)

**Principe général :** Un utilisateur ne peut accéder qu'à SES données.

**Règles détaillées :**

| Ressource | Action | Règle d'autorisation |
|-----------|--------|----------------------|
| **Books** | Index (GET) | User voit uniquement SES UserBooks |
| **Books** | Create (POST) | Tout user authentifié peut ajouter un livre |
| **Books** | Update status (PATCH) | User peut modifier uniquement SES UserBooks |
| **Books** | Delete (DELETE) | User peut supprimer uniquement SES UserBooks (si non prêté) |
| **Loans** | Create (POST) | User peut prêter uniquement SES livres (user_book.user_id == current_user.id) |
| **Loans** | Index lent (GET) | User voit les loans où il est lender |
| **Loans** | Index borrowed (GET) | User voit les loans où il est borrower |
| **Loans** | Return (PATCH) | Seul le LENDER peut marquer comme rendu |

**Implémentation (exemple) :**

```ruby
# app/controllers/api/library/v1/books_controller.rb
class Api::Library::V1::BooksController < Api::Library::V1::BaseController
  before_action :authenticate_user!
  before_action :set_user_book, only: [:update, :destroy, :status]
  before_action :authorize_owner!, only: [:update, :destroy, :status]
  
  def index
    @user_books = current_user.user_books.includes(:book)
    # Filtrage, etc.
  end
  
  private
  
  def set_user_book
    @user_book = current_user.user_books.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: 'Book not found' }, status: :not_found
  end
  
  def authorize_owner!
    unless @user_book.user_id == current_user.id
      render json: { error: 'Forbidden' }, status: :forbidden
    end
  end
end
```

**Justification métier :** Isolation des données par utilisateur. Un user ne doit jamais voir ou modifier les livres d'un autre user.

**Justification sécurité :** Prévient les attaques IDOR (Insecure Direct Object Reference). Même si un attaquant devine l'ID d'un UserBook, il ne peut pas y accéder s'il n'en est pas propriétaire.

### Droits Base de Données

**Utilisateur applicatif Rails :**
- **Droits :** SELECT, INSERT, UPDATE, DELETE sur les tables users, books, user_books, loans
- **Pas de droits :** DROP, ALTER, TRUNCATE (migrations gérées par un user admin séparé)
- **Principe du moindre privilège :** L'app ne peut faire QUE ce dont elle a besoin

**Justification sécurité :** Si l'app est compromise (injection SQL réussie malgré les protections), l'attaquant ne peut pas détruire le schéma.

### Protection contre les vulnérabilités courantes

| Vulnérabilité | Protection mise en place |
|---------------|--------------------------|
| **Injection SQL** | Active Record (parameterized queries automatiques) |
| **XSS** | API JSON uniquement (pas de rendu HTML) |
| **CSRF** | API stateless (pas de cookies de session) |
| **Brute force login** | Rate limiting (Rack::Attack) |
| **Exposition de données sensibles** | `password_digest` jamais sérialisé, credentials Rails pour secrets |
| **IDOR** | Vérification ownership dans tous les contrôleurs |
| **JWT theft** | Expiration 24h, HTTPS obligatoire en prod |

---

## 🛠️ 5. STACK TECHNIQUE COMPLÈTE

| Composant | Technologie | Version | Justification |
|-----------|-------------|---------|---------------|
| **Framework** | Ruby on Rails | 7.x | Framework full-stack mature, convention over configuration, productivité élevée |
| **Langage** | Ruby | 3.2+ | Langage expressif, syntaxe claire, écosystème riche |
| **Mode** | API only | - | Pas de vues, génère uniquement du JSON (léger, rapide) |
| **ORM** | Active Record | (intégré Rails) | ORM natif Rails, migrations versionnées, relations intuitives |
| **Base de données** | PostgreSQL | 14+ | BDD relationnelle robuste, contraintes d'intégrité, performante |
| **Validation** | Dry-validation | 1.10+ | Contrats de validation séparés des modèles (Single Responsibility) |
| **Serialization** | Custom Serializers | - | Pattern maison (ou ActiveModel::Serializers), contrôle total du format JSON |
| **Authentification** | JWT | - | Gem `jwt` + `bcrypt`, auth stateless scalable |
| **Documentation API** | OpenAPI 3.0 + Swagger UI | - | Gem `rswag`, doc interactive testable |
| **Tests** | RSpec | 3.12+ | Framework de test expressif, DSL lisible |
| **Fixtures** | FactoryBot | 6.2+ | Création de données de test flexible |
| **Coverage** | SimpleCov | - | Mesure de couverture de code |
| **Linter** | Rubocop | - | Respect des conventions Ruby/Rails |
| **Security audit** | Brakeman | - | Détection de vulnérabilités statiques |
| **N+1 detection** | Bullet | - | Détection de requêtes sous-optimales |
| **Versioning** | Git | - | Commits signés, branches, PR |
| **Hébergement** | Azure App Service | - | PaaS managed, déploiement simplifié |
| **Base de données prod** | Azure Database for PostgreSQL | - | BDD managée, backups automatiques |
| **Monitoring** | Azure Application Insights | - | Logs, métriques, alertes |
| **CI/CD** | GitHub Actions | - | Tests automatiques, déploiement continu |

### Gems principales (Gemfile)

```ruby
source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.2.2'

# Core
gem 'rails', '~> 7.0.8'
gem 'pg', '~> 1.5'
gem 'puma', '~> 6.0'

# Authentication
gem 'bcrypt', '~> 3.1.7'
gem 'jwt', '~> 2.7'

# Validation
gem 'dry-validation', '~> 1.10'

# API Documentation
gem 'rswag', '~> 2.11'
gem 'rswag-ui', '~> 2.11'

# Security
gem 'rack-attack', '~> 6.7' # Rate limiting
gem 'rack-cors', '~> 2.0'   # CORS pour front futur

# Performance
gem 'bootsnap', require: false

# Windows timezone data
gem 'tzinfo-data', platforms: %i[mingw mswin x64_mingw jruby]

group :development, :test do
  gem 'rspec-rails', '~> 6.0'
  gem 'factory_bot_rails', '~> 6.2'
  gem 'faker', '~> 3.2'
  gem 'pry-rails', '~> 0.3'
  gem 'rubocop', require: false
  gem 'rubocop-rails', require: false
  gem 'brakeman', require: false
end

group :test do
  gem 'shoulda-matchers', '~> 5.3'
  gem 'database_cleaner-active_record', '~> 2.1'
  gem 'simplecov', require: false
  gem 'bullet', '~> 7.1'
end

group :development do
  gem 'annotate', '~> 3.2'
  gem 'letter_opener', '~> 1.8' # Pour tester les emails en local
end
```

---

## 📡 6. ENDPOINTS API & PAYLOADS

### Base URL

```
Local: http://localhost:3000
Production: https://library-api-pauline.azurewebsites.net
```

### Versioning

Tous les endpoints sont préfixés par `/api/library/v1/`

**Justification :** Permet d'évoluer l'API sans breaking changes (V2 future avec `/api/library/v2/`).

### 🔐 AUTHENTICATION

#### POST /api/library/v1/register

**Request Body:**

```json
{
  "user": {
    "email": "pauline@example.com",
    "username": "pauline_reads",
    "password": "SecurePass123!",
    "password_confirmation": "SecurePass123!"
  }
}
```

**Response (201 Created):**

```json
{
  "user": {
    "id": 1,
    "email": "pauline@example.com",
    "username": "pauline_reads",
    "created_at": "2026-03-18T10:15:00.000Z"
  },
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

**Response (422 Unprocessable Entity):**

```json
{
  "errors": {
    "email": ["has already been taken"],
    "password": ["is too short (minimum is 8 characters)"]
  }
}
```

#### POST /api/library/v1/login

**Request Body:**

```json
{
  "email": "pauline@example.com",
  "password": "SecurePass123!"
}
```

**Response (200 OK):**

```json
{
  "user": {
    "id": 1,
    "email": "pauline@example.com",
    "username": "pauline_reads"
  },
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

**Response (401 Unauthorized):**

```json
{
  "error": "Invalid email or password"
}
```

### 📚 BOOKS

#### GET /api/library/v1/books

**Headers:**

```
Authorization: Bearer <token>
```

**Query Parameters (optionnels):**

```
?status=reading
?author=Orwell
```

**Response (200 OK):**

```json
{
  "books": [
    {
      "id": 1,
      "title": "1984",
      "author": "George Orwell",
      "isbn": "978-0451524935",
      "pages": 328,
      "status": "reading",
      "started_reading_at": "2026-03-10",
      "finished_reading_at": null,
      "added_at": "2026-03-05T14:20:00.000Z"
    }
  ],
  "meta": {
    "total": 1
  }
}
```

#### POST /api/library/v1/books

**Headers:**

```
Authorization: Bearer <token>
Content-Type: application/json
```

**Request Body:**

```json
{
  "book": {
    "title": "Harry Potter à l'école des sorciers",
    "author": "J.K. Rowling",
    "isbn": "978-2070584628",
    "pages": 320,
    "status": "to_read"
  }
}
```

**Response (201 Created):**

```json
{
  "book": {
    "id": 3,
    "title": "Harry Potter à l'école des sorciers",
    "author": "J.K. Rowling",
    "isbn": "978-2070584628",
    "pages": 320,
    "status": "to_read",
    "started_reading_at": null,
    "finished_reading_at": null,
    "added_at": "2026-03-18T10:15:30.000Z"
  }
}
```

**Response (422 Unprocessable Entity):**

```json
{
  "errors": {
    "title": ["can't be blank"],
    "author": ["can't be blank"]
  }
}
```

#### PATCH /api/library/v1/books/:id/status

**Headers:**

```
Authorization: Bearer <token>
Content-Type: application/json
```

**Request Body:**

```json
{
  "status": "reading"
}
```

**Response (200 OK):**

```json
{
  "book": {
    "id": 3,
    "title": "Harry Potter à l'école des sorciers",
    "author": "J.K. Rowling",
    "isbn": "978-2070584628",
    "pages": 320,
    "status": "reading",
    "started_reading_at": "2026-03-18",
    "finished_reading_at": null,
    "added_at": "2026-03-18T10:15:30.000Z"
  }
}
```

**Response (403 Forbidden):**

```json
{
  "error": "You don't have permission to modify this book"
}
```

#### DELETE /api/library/v1/books/:id

**Headers:**

```
Authorization: Bearer <token>
```

**Response (204 No Content)** : pas de body

**Response (422 Unprocessable Entity - livre prêté):**

```json
{
  "error": "Cannot delete a book that is currently loaned"
}
```

### 📤 LOANS

#### POST /api/library/v1/loans

**Headers:**

```
Authorization: Bearer <token>
Content-Type: application/json
```

**Request Body:**

```json
{
  "loan": {
    "user_book_id": 3,
    "borrower_id": 5,
    "expected_return_date": "2026-04-15"
  }
}
```

**Response (201 Created):**

```json
{
  "loan": {
    "id": 1,
    "book": {
      "title": "Harry Potter à l'école des sorciers",
      "author": "J.K. Rowling"
    },
    "lender": {
      "id": 1,
      "username": "pauline_reads"
    },
    "borrower": {
      "id": 5,
      "username": "marie_books"
    },
    "loaned_at": "2026-03-18T10:30:00.000Z",
    "expected_return_date": "2026-04-15",
    "returned_at": null,
    "status": "active"
  }
}
```

**Response (422 Unprocessable Entity - pas ton livre):**

```json
{
  "error": "You can only loan your own books"
}
```

**Response (422 Unprocessable Entity - déjà prêté):**

```json
{
  "error": "This book is already loaned to someone"
}
```

#### GET /api/library/v1/loans/lent

**Headers:**

```
Authorization: Bearer <token>
```

**Query Parameters (optionnels):**

```
?status=active
```

**Response (200 OK):**

```json
{
  "loans": [
    {
      "id": 1,
      "book": {
        "title": "Harry Potter à l'école des sorciers",
        "author": "J.K. Rowling"
      },
      "borrower": {
        "id": 5,
        "username": "marie_books",
        "email": "marie@example.com"
      },
      "loaned_at": "2026-03-18T10:30:00.000Z",
      "expected_return_date": "2026-04-15",
      "returned_at": null,
      "status": "active",
      "overdue": false
    }
  ],
  "meta": {
    "total": 1,
    "active": 1,
    "overdue": 0
  }
}
```

#### GET /api/library/v1/loans/borrowed

**Headers:**

```
Authorization: Bearer <token>
```

**Response (200 OK):**

```json
{
  "loans": [
    {
      "id": 3,
      "book": {
        "title": "Le Seigneur des Anneaux",
        "author": "J.R.R. Tolkien"
      },
      "lender": {
        "id": 8,
        "username": "alice_lit",
        "email": "alice@example.com"
      },
      "loaned_at": "2026-03-01T09:00:00.000Z",
      "expected_return_date": "2026-03-30",
      "returned_at": null,
      "status": "active",
      "overdue": false
    }
  ],
  "meta": {
    "total": 1,
    "active": 1,
    "overdue": 0
  }
}
```

#### PATCH /api/library/v1/loans/:id/return

**Headers:**

```
Authorization: Bearer <token>
```

**Request Body (vide ou optionnel):**

```json
{}
```

**Response (200 OK):**

```json
{
  "loan": {
    "id": 1,
    "book": {
      "title": "Harry Potter à l'école des sorciers",
      "author": "J.K. Rowling"
    },
    "borrower": {
      "id": 5,
      "username": "marie_books"
    },
    "loaned_at": "2026-03-18T10:30:00.000Z",
    "expected_return_date": "2026-04-15",
    "returned_at": "2026-03-18T11:00:00.000Z",
    "status": "returned"
  }
}
```

**Response (403 Forbidden - pas le lender):**

```json
{
  "error": "Only the lender can mark this loan as returned"
}
```

### ⚠️ ERREURS COMMUNES

#### 401 Unauthorized

```json
{
  "error": "Unauthorized",
  "message": "You must be logged in to access this resource"
}
```

#### 404 Not Found

```json
{
  "error": "Not Found",
  "message": "The requested resource does not exist"
}
```

#### 500 Internal Server Error

```json
{
  "error": "Internal Server Error",
  "message": "Something went wrong. Please try again later."
}
```

---

## 🎯 7. CAS D'USAGE MÉTIER DÉTAILLÉS

### CU1 : Inscription d'un nouvel utilisateur

**Acteur :** Visiteur anonyme  
**Pré-condition :** Aucune

**Scénario nominal :**
1. Le visiteur envoie POST /register avec email + password
2. Le système vérifie que l'email n'existe pas déjà
3. Le système hash le password avec bcrypt (12 rounds)
4. Le système crée l'enregistrement User en BDD
5. Le système génère un JWT valide 24h
6. Le système retourne 201 Created avec user + token

**Scénario alternatif 1 (email déjà existant) :**
- Étape 2 : Email déjà pris → 422 Unprocessable Entity avec message d'erreur

**Scénario alternatif 2 (password trop court) :**
- Étape 2 : Validation échoue → 422 Unprocessable Entity

**Justification technique :**
- Validation Dry-validation pour séparer la logique de validation des modèles
- Bcrypt pour sécuriser les passwords (impossible de récupérer le password en clair même si BDD compromise)
- JWT pour auth stateless (scalable, pas de session serveur)

**Justification métier :**
- Créer un compte = point d'entrée obligatoire pour utiliser l'app
- Email unique = identifiant fiable

### CU2 : Ajouter un livre à ma bibliothèque

**Acteur :** Utilisateur authentifié  
**Pré-condition :** User possède un token JWT valide

**Scénario nominal :**
1. User envoie POST /books avec title, author, isbn, pages, status
2. Système valide les données (title et author obligatoires)
3. Système cherche si le Book existe déjà (find_or_create_by sur isbn ou title+author)
4. Système crée un UserBook lié au User et au Book avec status donné
5. Système retourne 201 Created avec le livre sérialisé

**Scénario alternatif 1 (livre déjà dans ma bibliothèque) :**
- Étape 4 : Contrainte UNIQUE(user_id, book_id) échoue → 409 Conflict

**Scénario alternatif 2 (données invalides) :**
- Étape 2 : Validation échoue → 422 Unprocessable Entity

**Justification technique :**
- Table Book partagée : évite doublons, facilite stats globales futures
- Table UserBook : relation personnelle, permet de tracker l'état de lecture propre à chaque user
- find_or_create_by : réutilise un Book existant ou en crée un nouveau

**Justification métier :**
- User doit pouvoir ajouter n'importe quel livre rapidement
- Séparation Book/UserBook permet de savoir qui possède quoi sans dupliquer les infos du livre

### CU3 : Changer le statut d'un livre (to_read → reading → finished)

**Acteur :** Utilisateur authentifié (propriétaire du livre)  
**Pré-condition :** User possède le UserBook dans sa bibliothèque

**Scénario nominal :**
1. User envoie PATCH /books/:id/status avec status=reading
2. Système vérifie que le UserBook appartient au user (ownership)
3. Système met à jour le status du UserBook
4. Système déclenche le callback before_update qui remplit started_reading_at automatiquement
5. Système retourne 200 OK avec le livre mis à jour

**Scénario alternatif 1 (pas le propriétaire) :**
- Étape 2 : Ownership échoue → 403 Forbidden

**Scénario alternatif 2 (statut invalide) :**
- Étape 2 : Validation échoue → 422 Unprocessable Entity

**Justification technique :**
- Callback Active Record : logique métier (remplir les dates) encapsulée dans le modèle, pas dans le contrôleur
- Enum status : garantit que seules les valeurs autorisées sont acceptées (type-safe)

**Justification métier :**
- Suivi de progression : savoir quand j'ai commencé/fini un livre
- Historique : statistiques futures (temps de lecture, livres lus par mois, etc.)

### CU4 : Prêter un livre à un autre utilisateur

**Acteur :** Utilisateur authentifié (propriétaire du livre)  
**Pré-condition :** User possède le UserBook, livre non déjà prêté

**Scénario nominal :**
1. User envoie POST /loans avec user_book_id, borrower_id, expected_return_date
2. Système vérifie que le UserBook appartient au user (lender)
3. Système vérifie que le livre n'est pas déjà prêté (status=active)
4. Système vérifie que borrower_id existe et est différent du lender
5. Système crée le Loan avec status=active
6. Système retourne 201 Created avec le prêt sérialisé

**Scénario alternatif 1 (pas le propriétaire) :**
- Étape 2 : Ownership échoue → 422 Unprocessable Entity "You can only loan your own books"

**Scénario alternatif 2 (livre déjà prêté) :**
- Étape 3 : Livre déjà en prêt actif → 422 Unprocessable Entity "This book is already loaned"

**Scénario alternatif 3 (borrower inexistant) :**
- Étape 4 : Foreign key échoue → 422 Unprocessable Entity

**Justification technique :**
- Service LoanService : logique métier complexe isolée du contrôleur (testable en TDD)
- Validations multiples : garantir l'intégrité métier (ownership, disponibilité)
- Foreign keys BDD : garantir l'intégrité référentielle

**Justification métier :**
- Traçabilité : savoir qui a quoi, depuis quand, retour prévu quand
- Éviter les oublis : ne plus perdre de livres prêtés

### CU5 : Marquer un prêt comme rendu

**Acteur :** Utilisateur authentifié (prêteur uniquement)  
**Pré-condition :** Loan existe et status=active

**Scénario nominal :**
1. User (lender) envoie PATCH /loans/:id/return
2. Système vérifie que le user est bien le lender du prêt
3. Système met à jour returned_at et status=returned
4. Système retourne 200 OK avec le prêt mis à jour

**Scénario alternatif 1 (pas le lender) :**
- Étape 2 : Authorization échoue → 403 Forbidden "Only the lender can mark as returned"

**Scénario alternatif 2 (déjà rendu) :**
- Étape 2 : status=returned → 422 Unprocessable Entity "Already returned"

**Justification technique :**
- Authorization au niveau controller : vérification explicite du lender_id
- Soft delete (pas de DELETE, juste changement de status) : historique conservé

**Justification métier :**
- Seul le prêteur peut confirmer le retour (pas l'emprunteur, pour éviter les abus)
- Historique complet : stats futures (durée moyenne de prêt, emprunteurs fiables, etc.)

---

## 📊 8. JUSTIFICATIONS TECHNIQUES PAR BESOIN MÉTIER

| Besoin métier | Choix technique | Justification détaillée |
|---------------|-----------------|-------------------------|
| **Gérer ma bibliothèque personnelle** | Tables séparées `books` et `user_books` | Sépare l'entité abstraite (Book) de la possession personnelle (UserBook). Évite doublons, permet partage futur entre users, facilite stats globales. |
| **Suivre mon état de lecture** | Enum `status` + callbacks Active Record | Transitions d'état claires (to_read/reading/finished). Callbacks remplissent automatiquement started_reading_at et finished_reading_at → logique métier encapsulée, pas de code dupliqué dans les contrôleurs. |
| **Prêter mes livres de façon traçable** | Table `loans` avec lender/borrower | Traçabilité complète : qui a quoi, depuis quand, retour prévu. Historique conservé (status=returned). Permet statistiques futures (taux de retour, emprunteurs fiables). |
| **Sécuriser mes données** | JWT + autorisations controller + ownership | Auth stateless (scalable). Vérification ownership sur chaque action sensible → prévient IDOR. User ne voit jamais les données d'un autre user. |
| **Éviter de perdre mes livres** | Champ `expected_return_date` + champ calculé `overdue` | Visibilité sur les prêts en retard. Base pour futures notifications/relances automatiques. |
| **Performance (recherche dans ma bibliothèque)** | `.includes(:book)` dans queries + indexes | Évite N+1 queries (charge books en une seule requête SQL). Indexes sur user_id, status, author accélèrent les filtres. |
| **Documentation claire de l'API** | OpenAPI 3 + Swagger UI (rswag) | Contrat API standard, testable via UI interactive. Documentation toujours à jour (générée depuis specs). Utilisable par un front futur sans ambiguïté. |
| **Évolutivité de l'API** | Namespace versioning (`/api/library/v1/`) | Permet d'ajouter une V2 sans breaking changes. Les clients existants continuent de fonctionner. |
| **Fiabilité du déploiement** | Azure App Service + PostgreSQL managé + Application Insights | PaaS managed : pas de gestion serveur. Backups automatiques, scalabilité horizontale. Logs et métriques centralisés pour debug. |
| **Qualité du code** | RSpec + FactoryBot + Rubocop + Brakeman | Tests automatiques (coverage > 85%). Conventions respectées (Rubocop). Vulnérabilités détectées (Brakeman). Garantit la maintenabilité. |

---

## 🗓️ 9. FEUILLE DE ROUTE DÉTAILLÉE (3 JOURS)

### 📅 JOUR 1 : Fondations & Modélisation

#### Matin (9h-12h30) - 3h30

**9h00-9h30 (30min) : Setup initial**
- [ ] Créer le repo GitHub
- [ ] `rails new library-api --api --database=postgresql`
- [ ] Configurer PostgreSQL local (database.yml)
- [ ] Premier commit : "Initial Rails setup"

**9h30-10h30 (1h) : Modélisation BDD**
- [ ] Dessiner le schéma MCD/UML complet (users, books, user_books, loans)
- [ ] Identifier les relations (has_many, belongs_to, through)
- [ ] Identifier les contraintes (UNIQUE, NOT NULL, CHECK, FK)
- [ ] Identifier les indexes nécessaires
- [ ] **Validation :** peer review ou avec formateur

**10h30-11h00 (30min) : Installation des gems**
- [ ] Ajouter toutes les gems au Gemfile (bcrypt, jwt, dry-validation, rswag, rspec, factory_bot, etc.)
- [ ] `bundle install`
- [ ] Setup RSpec : `rails generate rspec:install`
- [ ] Commit : "Add gems and configure RSpec"

**11h00-12h30 (1h30) : Migrations**
- [ ] `rails g migration CreateUsers email:string username:string password_digest:string`
- [ ] `rails g migration CreateBooks title:string author:string isbn:string pages:integer`
- [ ] `rails g migration CreateUserBooks user:references book:references status:integer started_reading_at:date finished_reading_at:date`
- [ ] `rails g migration CreateLoans user_book:references lender:references borrower:references loaned_at:datetime expected_return_date:date returned_at:datetime status:integer`
- [ ] Éditer les migrations pour ajouter indexes, contraintes, NOT NULL
- [ ] `rails db:create db:migrate`
- [ ] Commit : "Add database migrations"

#### Après-midi (14h-18h) - 4h

**14h00-15h30 (1h30) : Modèles Active Record**
- [ ] Créer `app/models/user.rb` (has_secure_password, associations, validations)
- [ ] Créer `app/models/book.rb` (associations, validations)
- [ ] Créer `app/models/user_book.rb` (associations, enum, validations, callbacks)
- [ ] Créer `app/models/loan.rb` (associations, enum, validations custom)
- [ ] Commit : "Add models with associations and validations"

**15h30-17h00 (1h30) : Tests modèles (TDD)**
- [ ] Setup FactoryBot : créer `spec/factories/users.rb`
- [ ] Setup FactoryBot : créer `spec/factories/books.rb`
- [ ] Setup FactoryBot : créer `spec/factories/user_books.rb`
- [ ] Setup FactoryBot : créer `spec/factories/loans.rb`
- [ ] `spec/models/user_spec.rb` : tester validations (email unique, password presence)
- [ ] `spec/models/book_spec.rb` : tester validations (title/author presence)
- [ ] `spec/models/user_book_spec.rb` : tester enum, callback dates, contrainte unique
- [ ] `spec/models/loan_spec.rb` : tester validations custom (ownership, pas déjà prêté, lender != borrower)
- [ ] `bundle exec rspec` → tout au vert ✅
- [ ] Commit : "Add model specs and factories"

**17h00-18h00 (1h) : Seeds & documentation initiale**
- [ ] `db/seeds.rb` : créer 3 users, 10 books, 5 user_books, 2 loans
- [ ] `rails db:seed`
- [ ] Vérifier en console : `User.count`, `Book.count`, etc.
- [ ] Créer `README.md` : section "Setup local" avec instructions
- [ ] Créer `docs/ARCHITECTURE.md` : coller le schéma BDD
- [ ] Commit : "Add seeds and initial documentation"

**Livrable Jour 1 :**
- ✅ Schéma BDD finalisé et documenté
- ✅ Migrations fonctionnelles
- ✅ Modèles avec associations, validations, callbacks
- ✅ Tests modèles (coverage > 90%)
- ✅ Seeds de données de test

---

### 📅 JOUR 2 : API & Logique Métier

#### Matin (9h-12h30) - 3h30

**9h00-10h00 (1h) : Authentification JWT**
- [ ] Créer `app/services/json_web_token.rb` (encode/decode)
- [ ] Créer `app/controllers/concerns/authenticable.rb` (authenticate_user!, current_user)
- [ ] Créer `app/controllers/api/library/v1/base_controller.rb` (include Authenticable)
- [ ] Créer `app/controllers/api/library/v1/registration_controller.rb` (POST /register)
- [ ] Créer `app/controllers/api/library/v1/authentication_controller.rb` (POST /login)
- [ ] Configurer routes : `namespace :api do namespace :library do namespace :v1 do ...`
- [ ] Tests request : `spec/requests/api/library/v1/registration_spec.rb`
- [ ] Tests request : `spec/requests/api/library/v1/authentication_spec.rb`
- [ ] `bundle exec rspec` → tests auth au vert ✅
- [ ] Commit : "Add JWT authentication"

**10h00-11h30 (1h30) : API Books - CRUD (TDD)**
- [ ] Créer `app/contracts/api/library/v1/books/create_contract.rb` (Dry-validation)
- [ ] Créer `app/contracts/api/library/v1/books/index_contract.rb`
- [ ] Créer `app/serializers/api/library/v1/book_serializer.rb`
- [ ] Créer `app/controllers/api/library/v1/books_controller.rb` (index, create, destroy)
- [ ] Tests request : `spec/requests/api/library/v1/books_spec.rb`
  - [ ] Test GET /books (retourne uniquement mes livres)
  - [ ] Test GET /books?status=reading (filtrage)
  - [ ] Test POST /books (création)
  - [ ] Test POST /books (erreur validation)
  - [ ] Test POST /books (erreur doublon)
  - [ ] Test DELETE /books/:id (suppression)
  - [ ] Test DELETE /books/:id (403 si pas le propriétaire)
- [ ] `bundle exec rspec` → tests books au vert ✅
- [ ] Commit : "Add Books API endpoints"

**11h30-12h30 (1h) : API Books - Changement de statut**
- [ ] Ajouter route PATCH /books/:id/status
- [ ] Ajouter action `status` dans BooksController
- [ ] Créer contrat StatusContract (valider enum)
- [ ] Tests request : changement de statut, vérif dates auto-remplies
- [ ] `bundle exec rspec` → vert ✅
- [ ] Commit : "Add book status endpoint"

#### Après-midi (14h-18h) - 4h

**14h00-16h00 (2h) : API Loans - Logique de prêt (TDD)**
- [ ] Créer `app/services/library/loan_service.rb` (logique métier isolée)
  - [ ] Méthode `create_loan(user_book, borrower, expected_return_date)` avec validations
  - [ ] Tests unitaires : `spec/services/library/loan_service_spec.rb`
    - [ ] Test nominal : prêt créé avec succès
    - [ ] Test échec : livre pas au lender
    - [ ] Test échec : livre déjà prêté
    - [ ] Test échec : lender == borrower
- [ ] Créer `app/contracts/api/library/v1/loans/create_contract.rb`
- [ ] Créer `app/serializers/api/library/v1/loan_serializer.rb`
- [ ] Créer `app/controllers/api/library/v1/loans_controller.rb` (create, lent, borrowed, return)
- [ ] Tests request : `spec/requests/api/library/v1/loans_spec.rb`
  - [ ] Test POST /loans (création)
  - [ ] Test POST /loans (erreur pas ton livre)
  - [ ] Test POST /loans (erreur déjà prêté)
  - [ ] Test GET /loans/lent
  - [ ] Test GET /loans/borrowed
  - [ ] Test PATCH /loans/:id/return (succès lender)
  - [ ] Test PATCH /loans/:id/return (403 si pas lender)
- [ ] `bundle exec rspec` → vert ✅
- [ ] Commit : "Add Loans API with LoanService (TDD)"

**16h00-17h00 (1h) : Sécurité & autorisations**
- [ ] Ajouter `before_action :authorize_owner!` partout où nécessaire
- [ ] Tests de sécurité : user A essaie d'accéder au livre de user B → 403
- [ ] Tests de sécurité : user A essaie de marquer comme rendu le prêt de user B → 403
- [ ] `bundle exec rspec` → vert ✅
- [ ] Commit : "Add authorization checks"

**17h00-18h00 (1h) : Performance & optimisation**
- [ ] Installer Bullet : `gem 'bullet'`, configurer
- [ ] Ajouter `.includes(:book)` dans BooksController#index
- [ ] Ajouter `.includes(:book, :lender, :borrower)` dans LoansController
- [ ] Ajouter indexes manquants si détectés
- [ ] Lancer Bullet en test : vérifier aucun N+1
- [ ] Commit : "Optimize queries (N+1 prevention)"

**Livrable Jour 2 :**
- ✅ API complète et fonctionnelle (auth, books, loans)
- ✅ Tests d'intégration complets (coverage > 90%)
- ✅ Authentification JWT sécurisée
- ✅ Autorisations strictes (ownership)
- ✅ Performance optimisée (pas de N+1)

---

### 📅 JOUR 3 : Documentation, Déploiement & Finalisation

#### Matin (9h-12h30) - 3h30

**9h00-10h30 (1h30) : Documentation OpenAPI (Swagger)**
- [ ] Créer `public/api/library/v1/openapi-library.yml`
- [ ] Documenter tous les endpoints (paths, parameters, requestBody, responses, examples)
- [ ] Configurer rswag : `config/initializers/rswag_ui.rb`
- [ ] Monter Swagger UI : `mount Rswag::Ui::Engine => '/api-docs'`
- [ ] Tester en local : http://localhost:3000/api-docs
- [ ] Commit : "Add OpenAPI documentation and Swagger UI"

**10h30-11h30 (1h) : Sécurité (audit)**
- [ ] Installer Rubocop : `bundle exec rubocop` → corriger erreurs critiques
- [ ] Installer Brakeman : `bundle exec brakeman` → corriger vulnérabilités
- [ ] Configurer Rack::Attack (rate limiting) : `config/initializers/rack_attack.rb`
- [ ] Configurer CORS : `config/initializers/cors.rb` (pour front futur)
- [ ] Commit : "Add security measures (Rubocop, Brakeman, rate limiting)"

**11h30-12h30 (1h) : Préparation au déploiement Azure**
- [ ] Configurer `config/database.yml` pour production (DATABASE_URL env var)
- [ ] Créer `config/credentials.yml.enc` : `rails credentials:edit` → ajouter JWT_SECRET
- [ ] Créer `.env.example` avec variables nécessaires
- [ ] Documenter dans `docs/DEPLOYMENT.md` : instructions Azure
- [ ] Commit : "Prepare for Azure deployment"

#### Après-midi (14h-18h) - 4h

**14h00-15h30 (1h30) : Déploiement Azure**
- [ ] Se connecter au portail Azure
- [ ] Créer App Service (Linux, Ruby 3.2)
- [ ] Créer Azure Database for PostgreSQL (Flexible Server, tier gratuit)
- [ ] Configurer les variables d'environnement (DATABASE_URL, RAILS_MASTER_KEY)
- [ ] Déployer via GitHub Actions ou `az webapp up`
- [ ] Lancer migrations en prod : `rails db:migrate RAILS_ENV=production`
- [ ] Lancer seeds en prod (optionnel) : `rails db:seed RAILS_ENV=production`
- [ ] Tester endpoints en prod (Postman ou curl)
- [ ] Configurer Application Insights : logs, métriques
- [ ] Commit : "Deploy to Azure"

**15h30-17h00 (1h30) : Documentation finale**
- [ ] Finaliser `README.md` :
  - [ ] Description du projet (besoin métier, valeur ajoutée)
  - [ ] Stack technique
  - [ ] Setup local (étapes détaillées)
  - [ ] Lancer les tests
  - [ ] Lancer l'app en local
  - [ ] Accéder à Swagger
  - [ ] Déploiement Azure
  - [ ] URL de prod
- [ ] Finaliser `docs/ARCHITECTURE.md` :
  - [ ] Schéma BDD (PNG ou PDF)
  - [ ] Schéma architecture applicative (Controllers → Services → Models)
  - [ ] User flows principaux (diagrammes de séquence si temps)
- [ ] Créer `docs/JUSTIFICATIONS.md` :
  - [ ] Tableau : Besoin métier → Choix technique → Justification
  - [ ] Section sur chaque grosse décision (auth JWT, séparation Book/UserBook, LoanService, etc.)
- [ ] Commit : "Finalize documentation"

**17h00-18h00 (1h) : Relecture & corrections finales**
- [ ] Relire checklist de rendu point par point
- [ ] Vérifier que tous les tests passent : `bundle exec rspec`
- [ ] Vérifier coverage : `open coverage/index.html`
- [ ] Vérifier Rubocop : `bundle exec rubocop` → aucune offense critique
- [ ] Vérifier Brakeman : `bundle exec brakeman` → aucune vulnérabilité
- [ ] Tester tous les endpoints en prod (Swagger)
- [ ] Captures d'écran : Swagger UI, Azure portal, logs Application Insights
- [ ] Derniers commits : "Final fixes and polish"
- [ ] Tag de version : `git tag v1.0.0 && git push --tags`

**Livrable Jour 3 :**
- ✅ Documentation OpenAPI complète
- ✅ Application déployée sur Azure (accessible publiquement)
- ✅ README exhaustif
- ✅ Dossier de justifications techniques
- ✅ Captures d'écran
- ✅ Projet prêt pour soutenance

---

## ✅ 10. CHECKLIST FINALE DE RENDU

### 1. Introduction & besoin métier ✅

- [x] Besoin métier explicité (utilité, public cible, valeur ajoutée)
- [x] Périmètre fonctionnel précis (in/out scope)
- [x] Contexte DDD (séparation entités métier)

### 2. Fonctionnalités avec cas d'usage ✅

- [x] CU1 : Inscription/Connexion
- [x] CU2 : Ajouter un livre
- [x] CU3 : Changer statut de lecture
- [x] CU4 : Prêter un livre
- [x] CU5 : Marquer un prêt comme rendu
- [x] Justification métier pour chaque feature

### 3. Choix techniques argumentés ✅

- [x] Architecture DDD (Users/Books/UserBooks/Loans)
- [x] Pattern MVC Rails avec services métier (LoanService)
- [x] Sécurité (JWT, autorisations, validation)
- [x] Performance (`.includes`, indexes)
- [x] Tableau justifications : besoin → choix → justification

### 4. Qualité du code ✅

- [x] Découpage clair (controllers/models/services/serializers/contracts)
- [x] Commits réguliers et explicites
- [x] Convention over configuration (Rails)
- [x] Pas de code mort, pas de redondance

### 5. Agilité & Tests (TDD) ✅

- [x] Tests unitaires RSpec sur modèles
- [x] Tests de requêtes (request specs) sur endpoints
- [x] Cycle TDD sur LoanService (test → code → refacto)
- [x] Factories FactoryBot pour fixtures
- [x] Coverage > 85%

### 6. Base de données & ORM ✅

- [x] Modélisation claire (schéma MCD/UML)
- [x] Migrations documentées et versionnées
- [x] Relations Active Record (has_many, belongs_to, through)
- [x] Éviter N+1 (`.includes`)
- [x] Indexes sur colonnes critiques
- [x] Contraintes BDD (UNIQUE, NOT NULL, FK, CHECK)

### 7. API & Documentation ✅

- [x] Contrats d'API (OpenAPI/Swagger)
- [x] Exemples d'appels pour chaque endpoint
- [x] Gestion des erreurs (statuts HTTP, messages clairs)
- [x] Sécurisation des endpoints (JWT requis)
- [x] Versioning (`/api/library/v1/`)

### 8. Cloud & Déploiement ✅

- [x] Déploiement sur Azure App Service
- [x] Base PostgreSQL sur Azure
- [x] Logs/monitoring (Application Insights)
- [x] Stratégie de disponibilité documentée
- [x] URL publique accessible

### 9. Documentation finale ✅

- [x] README métier + tech
- [x] Schéma BDD (MCD ou UML)
- [x] Schéma architecture applicative
- [x] Justifications des choix techniques
- [x] Instructions de setup local et déploiement

### 10. Respect des bonnes pratiques ✅

- [x] MVP d'abord (pas de features inutiles)
- [x] Tests au fur et à mesure
- [x] Documentation continue (pas à la fin)
- [x] Pas de "code zombie"
- [x] Explicitation de tous les choix

---

## 🎓 11. POINTS DE DIFFÉRENCIATION (pour briller)

**Ce qui fera la différence dans ton rendu :**

1. **TDD rigoureux**
   - Cycle Red-Green-Refactor documenté sur LoanService
   - Tests avant code, pas après
   - Coverage > 90%

2. **Service métier isolé**
   - `LoanService` : logique complexe hors du contrôleur
   - Testable indépendamment
   - Réutilisable (console, jobs futurs)

3. **Gestion d'erreurs professionnelle**
   - Codes HTTP cohérents (401, 403, 404, 422, 500)
   - Messages clairs et exploitables
   - Format JSON uniforme

4. **Monitoring Azure**
   - Application Insights configuré
   - Logs structurés
   - Métriques custom (optionnel mais +++)

5. **Documentation irréprochable**
   - README exhaustif
   - Swagger complet avec exemples
   - Schémas clairs (BDD, architecture)
   - Justifications techniques liées au métier à chaque étape

6. **Performance optimisée**
   - Aucun N+1 (vérifié avec Bullet)
   - Indexes pertinents
   - Benchmarks (optionnel)

7. **Sécurité au top**
   - Brakeman : 0 vulnérabilité
   - Rubocop : respect conventions
   - Rate limiting (Rack::Attack)
   - HTTPS en prod

8. **Git professionnel**
   - Commits atomiques et signés
   - Messages explicites
   - Branches + PR (même en solo)
   - Tag de version

---

## 🚀 12. COMMANDES ESSENTIELLES (CHEAT SHEET)

```bash
# Setup initial
rails new library-api --api --database=postgresql
cd library-api
bundle add bcrypt jwt rswag dry-validation rack-attack rack-cors

# Setup tests
bundle add rspec-rails factory_bot_rails faker shoulda-matchers database_cleaner-active_record simplecov bullet --group test
rails generate rspec:install

# Créer migrations
rails g migration CreateUsers email:string username:string password_digest:string
rails g migration CreateBooks title:string author:string isbn:string pages:integer
rails g migration CreateUserBooks user:references book:references status:integer started_reading_at:date finished_reading_at:date
rails g migration CreateLoans user_book:references lender:references borrower:references loaned_at:datetime expected_return_date:date returned_at:datetime status:integer

# Lancer migrations
rails db:create
rails db:migrate
rails db:seed

# Lancer tests
bundle exec rspec
bundle exec rspec --format documentation

# Linter & sécurité
bundle exec rubocop
bundle exec rubocop -a  # auto-correct
bundle exec brakeman

# Lancer serveur
rails s

# Console
rails c

# Routes
rails routes | grep books

# Coverage
open coverage/index.html

# Déploiement Azure (exemple CLI)
az login
az group create --name library-api-rg --location westeurope
az postgres flexible-server create --resource-group library-api-rg --name library-db-pauline --admin-user adminuser --admin-password SecurePass123! --sku-name Standard_B1ms --tier Burstable --storage-size 32
az webapp up --name library-api-pauline --runtime "RUBY:3.2" --resource-group library-api-rg

# Migrations en prod
RAILS_ENV=production rails db:migrate

# Git
git add .
git commit -m "feat: add books API endpoints"
git push origin main
git tag v1.0.0
git push --tags
```

---

## 📌 13. RESSOURCES & RÉFÉRENCES

### Documentation officielle

- Rails Guides : https://guides.rubyonrails.org/
- Rails API : https://api.rubyonrails.org/
- PostgreSQL : https://www.postgresql.org/docs/
- JWT : https://jwt.io/
- OpenAPI 3 : https://swagger.io/specification/

### Gems utiles

- RSpec : https://rspec.info/
- FactoryBot : https://github.com/thoughtbot/factory_bot
- Dry-validation : https://dry-rb.org/gems/dry-validation/
- Rswag : https://github.com/rswag/rswag
- Brakeman : https://brakemanscanner.org/

### Azure

- Azure CLI : https://learn.microsoft.com/cli/azure/
- Azure App Service : https://azure.microsoft.com/services/app-service/
- Azure PostgreSQL : https://azure.microsoft.com/services/postgresql/

---

**🎯 Voilà ! Tu as maintenant TOUT le contexte pour ton projet. Copie-colle ce document dans Cursor et démarre ton code. Bon courage ! 🚀**