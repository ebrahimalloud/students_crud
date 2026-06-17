# CRUD-STUDENTS — Application Web de Gestion des Étudiants

## Présentation

C'est un mini-projet universitaire : une application web complète pour gérer des étudiants (CRUD).
Voici ce qui était demandé dans le cours :

**Fonctionnalités :**
- Afficher la liste des étudiants
- Ajouter un nouvel étudiant
- Modifier les informations d'un étudiant
- Supprimer un étudiant

**Technologies utilisées (exactement comme demandé dans le cours) :**
- Servlet + JSP + JSTL
- Pattern DAO + interface
- JDBC
- MySQL

**Autres contraintes :**
- Interface en arabe (RTL, `dir="rtl" lang="ar"`)
- Commentaires en anglais dans le code (pour que ce soit plus simple à lire)
- Pas besoin d'installer Tomcat — un serveur intégré démarre avec une seule commande
- Code simple, facile à comprendre pour un débutant

---

## Structure du projet

```
CRUD-STUDENTS/
├── pom.xml                            Configuration Maven + plugin du serveur intégré
├── database/setup.sql                 À exécuter dans MySQL avant de lancer l'application
└── src/main/
    ├── java/students/                 Tous les fichiers Java, dans un seul package
    │   ├── Student.java               Le modèle de données (id, prénom, nom, email, âge)
    │   ├── StudentDAO.java            Interface : la liste des actions possibles sur un étudiant
    │   ├── StudentDAOImpl.java        Implémentation : les vraies requêtes SQL
    │   ├── DBConnection.java          Ouvre la connexion vers MySQL
    │   └── StudentServlet.java        Contrôleur : reçoit les requêtes, appelle le DAO, ouvre la JSP
    └── webapp/
        ├── index.jsp                  Redirige vers /students?action=list
        └── WEB-INF/
            ├── web.xml                Filtre UTF-8 (nécessaire pour le texte en arabe)
            └── views/
                ├── list.jsp           Affiche tous les étudiants dans un tableau
                ├── add.jsp            Formulaire vide pour ajouter un étudiant
                └── edit.jsp           Formulaire pré-rempli pour modifier un étudiant
```

---

## Comment l'application fonctionne (MVC + DAO)

```
Le navigateur clique sur un lien ou envoie un formulaire
        ↓
StudentServlet.java  →  lit ?action=list / add / edit / delete
        ↓
StudentDAOImpl.java  →  exécute la requête SQL (SELECT / INSERT / UPDATE / DELETE)
        ↓
DBConnection.java    →  se connecte à MySQL
        ↓
Page JSP (list / add / edit)  →  affiche le résultat à l'utilisateur, en arabe
```

---

## Installation

### 1. Pré-requis sur cette machine
- Java 21 — installé dans `C:\Program Files\Java\jdk-21.0.11`
- Maven 3.9.6 — installé dans `C:\Users\Brahim Alloud\tools\apache-maven-3.9.6` (dans le PATH)
- MySQL 8 — doit tourner sur le port 3306

### 2. Création de la base de données
Ouvrir MySQL Workbench et exécuter le fichier `database/setup.sql`.
Cela crée la base `students_db` et la table `students`.

### 3. Vérifier le mot de passe
Ouvrir `src/main/java/students/DBConnection.java` et vérifier :
```java
private static final String USERNAME = "root";
private static final String PASSWORD = "root";
```

### 4. Lancer l'application (pas besoin de Tomcat)
Ouvrir un terminal dans le dossier du projet et taper :
```
mvn cargo:run
```
Maven télécharge un serveur intégré tout seul et démarre l'application.

### 5. Ouvrir dans le navigateur
```
http://localhost:8080/students
```

### Arrêter l'application
Appuyer sur `Ctrl + C` dans le terminal.

---

## Table MySQL

```sql
CREATE TABLE students (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(150) NOT NULL UNIQUE,
    age        INT NOT NULL
);
```

---

## Liste des URLs

| Ce que tu veux faire          | URL                                                 |
|--------------------------------|------------------------------------------------------|
| Voir tous les étudiants        | http://localhost:8080/students                      |
| Ajouter un étudiant            | http://localhost:8080/students?action=add            |
| Modifier un étudiant (id=3)    | http://localhost:8080/students?action=edit&id=3       |
| Supprimer un étudiant (id=3)   | http://localhost:8080/students?action=delete&id=3     |

---

## Auteur

Brahim Alloud
