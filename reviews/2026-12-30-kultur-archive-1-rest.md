# Review: Kulturförderung, Archive und Museen (K-LMG, K-KulturFG, KuKuFöG 2005)

Geprüft: `AustrianLawLean/KLMG/Museum.lean`, `AustrianLawLean/KKFG/Foerderung.lean`, `AustrianLawLean/StmkKuKuFG/Foerderung.lean`,
`AustrianLawLean/Fragen/Kultur.lean`. Methode: zwei Schritte, zuerst nur Gesetzestext und Fragen, danach der Modellcode. Der Reviewer
war ein frischer Unteragent und hat nichts geändert. Vorbehalt des Reviewers: Die Fragendatei war dem Reviewer in Schritt 1 nicht
völlig unbekannt.

## Befunde

### Klasse 1 (falsches Ergebnis)
* [1] KLMG/Museum.lean, `entlehnungLage`: § 8 Abs 4 verlangt nur lit b bis d; das Modell prüfte vorher auch lit a.
* [1] KLMG/Museum.lean, `entlehnungLage`: § 8 Abs 4 gilt nur für Ausstellungszwecke; ein Feld für den Zweck fehlte.
* [1] StmkKuKuFG/Foerderung.lean, `kuratoriumslage`: bei genau 3.500 Euro besteht die Pflicht nach § 6 Abs 2 („ab 3.500 Euro“); das „kann“ in Abs 1 ist eine Befugnis.
* [1] KKFG/Foerderung.lean, `dauerInnerhalbEinesJahres`: die Jahresfrist des § 17 endete am Tag vor dem Jahrestag; am Jahrestag ist die Antwort offen.
* [1] KKFG/Foerderung.lean, `antragRechtzeitig`: der COVID-Zweig machte jede verspätete Eingabe offen, auch wenn die Frist vor dem 22. März 2020 endete.
* [1] StmkKuKuFG/Foerderung.lean, `mitteilungInFrist`: ein Fristende auf Samstag, Sonntag oder Feiertag wurde fest als versäumt gewertet.

### Klasse 2
* [2] KKFG: §§ 14 und 17 gelten seit 2011-09-27; die Funktionen hatten keinen Stichtag.
* [2] KKFG, `antragRechtzeitig`: eine Rückwärtsfrist auf Samstag oder Sonntag wurde fest entschieden.
* [2] StmkKuKuFG: § 6 Abs 3 Satz 1 (Vorbegutachtung mehrjähriger Ansuchen) war nicht als nicht modelliert gekennzeichnet.
* [2] KKFG: Umschichtung (§ 4 Abs 2 Satz 4) und § 4 Abs 4 nicht abgebildet.
* [2] KLMG: die Leihdauer ging nur in ganzen Jahren.
* [2] KLMG: Fristfunktionen ohne Stichtag für Fassungen vor 2018.
* [2] StmkKuKuFG: § 5 Abs 7 in der Fassung seit 2026-02-27 gilt nach dem Abruf; die Fassung 2017 bis 2026 ist nicht verglichen.

### Klasse 3
* Satznummern in den Zitaten von § 4 Abs 2 K-KulturFG und § 5 Abs 7 KuKuFöG.
* Anl. 1 K-KulturFG: nicht „die Abschnitte 1 und 2“, sondern einzelne Bestimmungen.
* § 4 Abs 1 K-KulturFG ist „Förderungsmaßnahmen“, nicht „Ziele und Bereiche“.
* Rundung in ganzen Cent (1 v. H., Zwölftel): das Gesetz rundet nicht; `unrundet` bleibt.
* Fragen: Wortlaut zu Hochbau des Landes, Umschichtung und § 8 Abs 1.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| KLMG § 8 Abs 4 lit a | behoben: Ausstellungspfad vor der Abs-1-Prüfung; nur lit b bis d |
| KLMG § 8 Abs 4 Zweck | behoben: Feld `ausstellungszweck`; Forschungsleihe `hoechstdauerUeberschritten` (Beispiel) |
| Stmk § 6 Abs 2, 3.500 Euro | behoben: `pflicht` ab 350.000 Cent; Befugnis des Abs 1 daneben; Frage angepasst |
| KKFG § 17 Jahresende | behoben: vor dem Jahrestag `ja`, am Jahrestag `offen`, danach `nein` |
| KKFG COVID-Zweig | behoben: nur Fristen, deren Ende in 22. März bis 30. April 2020 fällt |
| Stmk Wochenende | behoben: Mitteilung bis drei Tage nach dem Ende `offen`; Feiertage nicht gerechnet (Lesart, im Kopf) |
| KKFG Stichtag §§ 14, 17 | behoben: Einfuhr vor 2011-09-27 `offen` |
| KKFG Rückwärtsfrist Wochenende | behoben: Antrag zwischen Freitag und Wochenend-Frist `offen` |
| Stmk § 6 Abs 3 Satz 1 | behoben: als nicht modelliert gekennzeichnet (Tag an der Definition) |
| KKFG § 4 Abs 2 Satz 4, Abs 4 | dokumentiert als offen (Kopf, „Nicht modelliert“) |
| KLMG Leihdauer in Monaten | behoben: `dauerMonate` |
| KLMG Fristen vor 2018 | dokumentiert: Fassung ab 2018, Erstmaltermine 2019 nicht geprüft (Kopf) |
| Stmk § 5 Abs 7 Fassung 2017 | behoben: Stichtag 2026-02-27 für die Frist; Fassung 2017 bis 2026 nicht verglichen |
| Satznummern, Anl. 1, § 4 Abs 1 | behoben |
| Rundung | bewusst unverändert: der Text rundet nicht |
| Fragen (Wortlaut) | behoben: Hochbau des Landes, Umschichtung offen, § 8 Abs 1 genannt |
| Nicht modelliert erheblich | § 15 Abs 5 und § 17 Abs 4 K-LMG nun als Funktionen modelliert; § 15 K-KulturFG (Form) und § 16 (Unwiderruflichkeit) dokumentiert |
