# Novellen Dezember 2026, Paket N2: Zivildienst, Wehrdienst, Freiwilligengesetz

Stand 30. Dezember 2026. Quellen: RIS (CC BY 4.0), BGBl. I Nr. 126/2026 und BGBl. I Nr. 127/2026 (Wehrdienstreformgesetz).
Inoffiziell, keine Rechtsauskunft.

## Inkrafttreten und Übergang

* **ZDG (BGBl. I Nr. 126/2026):** § 76c Abs 41 und 42 nennen als Tag „XX. XXXX. 202X“. Lesart wie bisher bei § 76c Abs 39: Art 49
  Abs 1 B-VG, also seit dem 29. Dezember 2026 (`ZDG.Verlaengerung.abNovelle2026`).
* **Verlängerung auf elf Monate:** erst nach einer Verordnung (weniger als 13 875 Grundwehrdiener in einem Jahr). Die Funktionen
  nehmen den Tag der Verlängerung als Eingabe (`verlaengerungAb`).
* **Wehrrecht (§ 61 Abs 38 WG 2001, § 61 Abs 21 HGG 2001):** Wer vor dem 1. Jänner 2027 erstmals „Tauglich“ war, behält das alte
  Recht, auch bei späterer Einberufung.

## Änderungen

| Gesetz | Stelle | Gilt ab | Was sich ändert | Was angepasst wurde |
|---|---|---|---|---|
| ZDG | § 1 Abs 5 bis 7, § 7b (neu) | 29. 12. 2026 | Verlängerung um zwei Monate durch Verordnung, freiwillige Verlängerung auf Antrag, Teilung | neu `ZDG.Verlaengerung`; Fristen-Seite (Antrag drei Monate vor Dienstende) |
| ZDG | § 7 Abs 2 | 29. 12. 2026 | Mindestdauer sechs statt vier Monate; nach vollem Grundwehrdienst vier statt zwei Monate mehr als die Restübungen | `ZDG.Dauer`, Änderungstest, Fälle, Altersgrenzen |
| ZDG | § 5 Abs 5 | 29. 12. 2026 | Waffenverbot 20 statt 15 Jahre | `ZDG.Zivildiensterklaerung`, Fristen-Seite |
| ZDG | §§ 58, 60, 61, 65; §§ 62, 63 aufgehoben | 29. 12. 2026 | neue Ordnung der Strafen | `ZDG.Strafen` mit Tag der Tat, `Fragen.Zivildienst`, Stand |
| ZDG | §§ 12a, 23a, 23c, 25a, 28 | 29. 12. 2026 | Heranziehung, Dienstfreistellung, ärztliche Untersuchung, Pauschalvergütung | `ZDG.Zuweisung`, `ZDG.Dienstfreistellung`, `ZDG.Bezuege` |
| ZDG | § 12c, § 22 Abs 6 | 29. 12. 2026 | bei Verlängerung zwölf Monate und 2 000 Stunden Freiwilligendienst; Nachweise binnen drei Monaten bzw. einem Monat | `ZDG.Freiwilligendienst`, Fristen-Seite, Befunde |
| ZDG | §§ 4, 38 | 29. 12. 2026 | Leitung und Beschäftigung „dem Wesen des Zivildienstes entsprechend“ | `ZDG.Einrichtung` |
| ZDG | §§ 6b, 8, 9, 12, 21, 21a | 29. 12. 2026 | Erlöschen, Zuweisung, außerordentlicher Zivildienst nach Dienstende | `ZDG.Erloeschen`, `ZDG.Aufschub`, Zitate |
| FreiwG | § 46 | Kundmachung | Übergangsrecht | Zitate, Stand |
| FreiwG | § 7, § 7a (neu), § 27 | 1. 1. 2027 | begründet bis zu 40 Wochenstunden; Ehrenamtsvariante | `FreiwG.Sozialjahr` (Tag als Eingabe), Änderungstest, Stand „bekannt“ |
| FreiwG | § 27a | 1. 1. 2027 | Zuwendungen | `FreiwG.Organisation`, Frage |
| FreiwG | §§ 8, 21, 39 | 1. 1. 2027 | Träger, Schreibweise | Hinweise in den Modulen, Stand „bekannt“ |
| WG 2001 | §§ 20, 21, 23, 45 | 1. 1. 2027 | sechs Monate Grundwehrdienst und ein oder drei Monate Zeitsoldat; 60 Tage Milizübungen; Dienstfreistellung | neu `WG.Grundwehrdienst`, `WG.Wehrpflicht`, Fragen |
| WG 2001 | §§ 10, 19 | 1. 1. 2027 | Aufschub für Chargen, Anteil anderer Dienstleistungen | `WG.Wehrpflicht` |
| HGG 2001 | §§ 3, 5, 61 Abs 21 | 1. 1. 2027 | höhere Grundvergütung, Kaderfunktionsprämie | `HGG.Bezuege`, Änderungstest, Fragen, Befunde |
| HDG 2014 | §§ 23, 80 | 1. 1. 2027 | Verfahrensverweis, Wortlaut | nur Stand „bekannt“ |

## Offenes

* Der Tag des Inkrafttretens des BGBl. I Nr. 126/2026 ist eine Lesart; eine eigene Seite unter den Fehlern gibt es dafür noch nicht.
* Abgelaufene Waffenverbote: Ob die neue Frist von 20 Jahren sie wieder aufleben lässt, sagt der Text nicht.
* § 15 Abs 2 Z 4 ZDG nennt weiter den Amts- oder Vertrauensarzt, § 23c spricht anders (Spannung im Modul).
* Die Eurobeträge der Heeresgebühren für 2027 sind noch nicht verordnet; gerechnet wird mit dem Referenzbetrag vom Juli 2026.
* Nicht modelliert: § 22a ZDG; die Zeitsoldaten-Regeln in §§ 3, 6, 9b, 24, 52, 56 HGG 2001.
* Seite Meldepflichten: keine Zeile zu § 22 Abs 6 ZDG (die Fristen stehen auf der Fristen-Seite).
* Beim Nachziehen am 1. Jänner 2027 (`ris.py stand --nachziehen`) werden die Fassungen von WG, HGG, FreiwG und HDG übernommen; die
  Stellenzuordnungen (`@key`) zu den neuen Absätzen fehlen noch, ebenso in den neuen Modulen `ZDG.Verlaengerung` und
  `WG.Grundwehrdienst`.

## Nicht geprüft

* Die Verordnungen zum Zivildienst und zu den Heeresgebühren jenseits der zitierten Beträge.
* Artikel 4 und 5 des Wehrdienstreformgesetzes (Auslandseinsatzgesetz, Militärauszeichnungsgesetz): kein Modul zitiert geänderte Stellen,
  nur über den Stand beurteilt.
* Rechtsprechung zu den neuen Fassungen (es gibt noch keine).
* Die Webseite wurde nicht gebaut und nicht im Browser angesehen.

## Prüfungen

* Vollbau mit `--wfail`, `verify/check_sources.sh` (Exitcode 0), Zitat-, Kernlogik- und Hinweisprüfung ohne neue Fehler.
* `tools/stellen.py`: 7 Fehler, keiner neu (Hauptstand: 20); `--streng` für die geänderten Module ohne Fehler. Die verlangten
  „gesamt 0 Fehler“ sind damit nicht erreicht.
* Mutationen: Überlebende mit Aussagekraft mit Grenzfällen geschlossen. Es bleiben gleichwertige Mutanten (vertauschte Faktoren,
  gleiche Rundung) in `HGG.Bezuege`, `ZDG.Dauer` und `ZDG.Bezuege`; in `FreiwG.Organisation` unterscheidet der 1. Jänner 2027 nur,
  wenn die Verlängerung schon vor 2027 wirksam wäre.
