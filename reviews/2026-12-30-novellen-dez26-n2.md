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

* Der Tag des Inkrafttretens des BGBl. I Nr. 126/2026 ist eine Lesart (`site/fehler/zdg-76c-abs-39-xx-xxxx-202x.md`).
* Abgelaufene Waffenverbote: Ob die neue Frist von 20 Jahren sie wieder aufleben lässt, sagt der Text nicht.
* § 15 Abs 2 Z 4 ZDG nennt weiter den Amts- oder Vertrauensarzt, § 23c spricht anders (Spannung im Modul).
* Die Eurobeträge der Heeresgebühren für 2027 sind noch nicht verordnet; gerechnet wird mit dem Referenzbetrag vom Juli 2026.
* Nicht modelliert: § 22a ZDG; die Änderungen in §§ 24, 52, 56 HGG 2001. Ob vor 2027 Taugliche als freiwillige Zeitsoldaten ab 2027
  noch Monatsprämie oder Einsatzmonatsgeld bekommen, bleibt offen.
* Seite Meldepflichten: keine Zeile zu § 22 Abs 6 ZDG (die Fristen stehen auf der Fristen-Seite).
* Beim Nachziehen am 1. Jänner 2027 (`ris.py stand --nachziehen`) werden die Fassungen von WG, HGG, FreiwG und HDG übernommen; dann
  sind die Stellenzuordnungen (`@key`) zu den neuen Absätzen zu ergänzen (siehe Nacharbeit, K3-1).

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

## Nacharbeit

Zum Review `2026-12-30-novellen-dez26-n2-review.md`. Alle Funde am Normtext nachgelesen; keiner war falsch.

| Fund | Geändert |
|---|---|
| K1-1 | `HGG.Besoldung.erstattung` nimmt den Tag der ersten Tauglichkeit; neue Staffel des § 6 Abs 4 (`faktorNeu`, `rueckSatzJePraemieNeu`, höchstens neun Prämien). Frage und Befund nennen beide Gruppen (3 442,88 € bzw. 3 907,11 €, gerechnet mit dem Referenzbetrag vom Juli 2026). |
| K1-2 | `monatsbezug` (`none` für neu Taugliche), `freiwilligenpraemie`, `einsatzmonatsgeld`, `monatspraemie` nehmen Tag und Tauglichkeit. Zeitsoldaten ab 2027: neu Taugliche `.kein`, vorher Taugliche `.offen` (neuer Fall von `Leistung`), weil § 61 Abs 21 §§ 3 und 6 Abs 1 nicht nennt (Lesart 10). |
| K1-3 | `milizuebungInZweiJahren` mit Tag, Erwerbsstatus und Zustimmung; außerhalb des Satzes keine Grenze aus ihm. |
| K1-4 | `Uebung.freiwillig`; nicht freiwillige Übungen ab 2027 zählen nicht, frühere nur für Anträge bis 31. 12. 2030. Die Fünf-Tage-Schwelle wirkt auf Tage vor 2027 (Lesart 12). |
| K2-1 | `leitungWesensgemaess`, `beschaeftigungWesensgemaess`: `.ja` oder `.offen`. |
| K2-2 | Vorbehalt „militärische Rücksichten“ als `Wertung` in `milizInformationGenuegt` und `ersteMilizuebungZulaessig`. |
| K2-3 | `freiwilligeVerlaengerung` liefert `.nein` oder `.offen`, mit Antritt, Dienstende und Verfügung der Kommission als Eingaben. |
| K3-1 | `ZDG.Verlaengerung`: `@key`/`@nicht-modelliert` für §§ 1, 7b, 12c (`--streng` ohne Fehler). `WG.Grundwehrdienst`: „Nicht modelliert“ ausgefüllt, **ohne** Schlüssel: `stellen.py` prüft gegen den heute geltenden Text, die neuen Absätze (WG §§ 21, 23, 45, 61 Abs 38; ebenso HGG § 61 Abs 21 und 22, FreiwG, HDG) gibt es dort noch nicht oder anders. |
| K3-2 | Drei Fragen in `Fragen.Zivildienst`: elf Monate, freiwillige Verlängerung, Waffenverbot. |
| K4-1 | Fehlerseite um § 76c Abs 41 und 42 ZDG erweitert; Verweise auf der Fristen-Seite und in den Befunden. |
| K4-2, 3, 4, 6 | Beträge 2027/2028 und ab 2029; „Vollzeitäquivalent oder“; Folge beim Zertifikat; „in Österreich“ und verständlicher Satz zur Dienstfreistellung. |
| K4-5 | Notizen im Stand berichtigt; `@key 10005603/p58/abs1` vom alten Recht entfernt. |
| K4-7 | Der neue § 23 WG ersetzt für neu Taugliche den **freiwilligen** Wehrdienst als Zeitsoldat (bisher bis sechs Monate, aus zwingenden Interessen weitere vier). Für vor 2027 Taugliche gilt die alte Fassung weiter (§ 61 Abs 38); sie ist nicht modelliert. |

Übersichtsseiten: drei Zeilen auf der Fristen-Seite (§ 12c Abs 4 ZDG, § 7a FreiwG), eine Zeile auf der Beträge-Seite
(Grundwehrdienst, mit Satz zu den neu Tauglichen), Ergänzung zum Wehrpflichtende auf der Altersgrenzen-Seite.

Mitgezogen: `Faelle.Einrueckung` hat im Sachverhalt jetzt einen Tag der ersten Tauglichkeit (3. März 2025), weil die Antwort
davon abhängt.

Prüfungen: Vollbau mit `--wfail`; Mutation der geänderten Funktionen, es bleiben gleichwertige Mutanten (vertauschte Faktoren;
der Stichtag 1. 9. 2024 in `anspruch`, den die Übungstage ohnehin erzwingen). `stellen.py`: 7 Fehler, alle in `StGB` und `GrEStG`;
`--streng` für `HGG.Besoldung`, `HGG.Bezuege`, `WG.Grundwehrdienst`, `ZDG.Einrichtung`, `ZDG.Verlaengerung` ohne Fehler.
`check_sources.sh`, Übersichtstests, `hinweise.py`, `kernlogik.py`, `zitate_gate.py` ohne Fehler. Kein Gate.
