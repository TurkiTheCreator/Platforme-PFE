# Jalons du PFE – PFE - Plateforme de cybersécurité hospitalière

Début du projet : **23/11/2026** · Fin prévue : **30/03/2027** (S19)

| Jalon | Date | Semaine | Dépend de | Critère de validation |
|---|---|---|---|---|
| J1 : CDC et architecture validés | 23/12/2026 | S5 | tâches 1.2, 1.3 | Cahier des charges validé par l'encadrant ; architecture, modèle de données, API et maquettes approuvés. |
| J2 : Laboratoire opérationnel | 07/01/2027 | S7 | tâches 2.4, 2.3 | VM accessibles, réseau segmenté, zone d'attaque isolée, snapshots de référence disponibles. |
| J3 : MVP Monitoring fonctionnel | 21/01/2027 | S9 | tâches 3.4, 4.2, 5.1 | Un agent Windows et un agent Linux remontent métriques et logs ; ils sont visibles dans le dashboard. |
| J4 : Security Engine fonctionnel | 29/01/2027 | S10 | tâches 4.3, 4.4 | Règles évaluées, alertes générées, CVE corrélées à l'inventaire, RBAC/MFA/audit actifs. |
| J5 : Dashboard fonctionnel | 29/01/2027 | S10 | tâches 5.2, 5.3 | Toutes les vues opérationnelles sur données réelles. |
| J6 : Backup et Response opérationnels | 03/02/2027 | S11 | tâches 6.2, 6.3, 4.5 | Sauvegardes restaurées avec succès ; actions de réponse validées en laboratoire. |
| J7 : Intégration complète | 25/02/2027 | S14 | tâches 7.2 | Tous les composants fonctionnent ensemble dans le laboratoire. |
| J8 : Tests terminés | 15/03/2027 | S17 | tâches 7.6 | Scénarios exécutés, anomalies critiques corrigées, résultats consignés. |
| J9 : Livraison et soutenance prêtes | 30/03/2027 | S19 | tâches 8.6 | Rapport, code, documentation et démonstration livrés ; soutenance répétée. |

## Légende des couleurs

- Couleurs : bleu = Agent & Monitoring
- violet = Backend & Security Engine
- vert = Dashboard
- orange = Infrastructure & Backup
- rouge = Intégration & Tests
- gris = Documentation
- doré (losange) = Jalon
- bleu foncé = Phase.

## Phases

| Phase | Début | Fin | Semaines |
|---|---|---|---|
| Phase 1 : Analyse des besoins et conception | 23/11/2026 | 22/12/2026 | S1–S5 |
| Phase 2 : Infrastructure et laboratoire | 17/12/2026 | 06/01/2027 | S4–S7 |
| Phase 3 : Agent de monitoring et détection | 17/12/2026 | 29/01/2027 | S4–S10 |
| Phase 4 : Backend & Security Engine | 17/12/2026 | 02/02/2027 | S4–S11 |
| Phase 5 : Dashboard | 23/12/2026 | 28/01/2027 | S5–S10 |
| Phase 6 : Backup & Disaster Recovery | 07/01/2027 | 02/02/2027 | S7–S11 |
| Phase 7 : Intégration et tests | 03/02/2027 | 12/03/2027 | S11–S16 |
| Phase 8 : Documentation et soutenance | 17/12/2026 | 29/03/2027 | S4–S19 |
