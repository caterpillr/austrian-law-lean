# Review: Kulturförderung Tirol, Vorarlberg, Oberösterreich (1. 1. 2027)

**Urteil: noch nicht abgabereif.** 3 Funde Klasse 1, 6 Klasse 2, 9 Klasse 3, 3 Klasse 4. Zahlen, Quoren und Schwellen (1 %, 1,5 %, 5,5 Mio, 50 %, Hälfte, zwei Drittel, Funktionsperioden nach § 13 Abs 5) stimmen. Geprüft gegen die Volltexte im Zwischenspeicher; nicht gebaut.

## Klasse 1
1. `TirKulturFG`/`VlbgKulturFG` `zusageMoeglich`, `zusageZeitig`: § 14b Abs 4 bzw. § 12 Abs 3 verlangen die Zusage „vor der Einfuhr“. `zusageMoeglich` liest `einfuhr` nicht und sagt bei Zusage 1.2.2027, Einfuhr 1.1.2027 `ja`; `zusageZeitig` gibt auch nach dem Einfuhrtag `offen`. Fix: in `zusageZeitig` `einfuhr < zusageTag` → `.nein` (gleicher Tag `offen`) und in `zusageMoeglich` mit `Wertung.und` einbeziehen; Beispiele anpassen.
2. `TirKulturFG.zusageMoeglich` (`bundeszustaendig`): § 14a Abs 2 Satz 1 sagt nur, der Abschnitt „berührt nicht die Zuständigkeiten des Bundes“; ausgeschlossen sind ausdrücklich nur Ausstellungen der Bundesmuseen. Eine Ausstellung in einem denkmalgeschützten Haus (`bundeszustaendig := .ja`) ergibt `nein`. Fix: Feld und die zwei Zweige streichen, Vorbehalt in den Docstring; Befund 2 („eine Bundeszuständigkeit schließt … aus“) streichen.
3. `OoeKulturFG.wiederbestellungZulaessig`: § 9 Abs 2 beschränkt nur die Wiederbestellung „für die unmittelbar folgende Funktionsperiode“. Nach zwei Perioden und einer Pause sagt das Modell `some false`. Fix: Eingabe `perioden` als unmittelbar aufeinanderfolgende Perioden bis jetzt (nach einer Pause 0); Docstring, Lesart und Befund „ohne Rücksicht auf Pausen“ ändern.

## Klasse 2
4. `VlbgKulturFG.dauerInnerhalbEinesJahres`: § 12 Abs 3 sagt „für ein Jahr“ ohne „ab der Einfuhr“. Zusage 1.2.2027, Einfuhr 1.3.2027, Ende 15.2.2028: `ja`, bei Lauf ab Erteilung `nein`. Fix: Parameter `zusageTag`; `ja` nur bis Vortag von `zusageTag`+1 Jahr, bis Jahrestag der Einfuhr `offen`, danach `nein`; als Lesart in den Kopf.
5. `TirKulturFG.umlaufBeschlossenFestgestellt`: Der Vorbehalt der Geschäftsordnung (§ 12 Abs 4, „für einzelne Angelegenheiten nichts anderes“) fehlt; bei abweichender Mehrheit trotzdem `true`. Fix: Parameter `goAbweichend`, dann `false` (nicht festgestellt).
6. Dieselbe Funktion ohne Stichtag: Abs 5 gibt es erst seit 1.1.2024 (`LTI40029232` kennt keinen Umlauf); der Kopf sagt, davor sage das Modul nichts. Fix: `stichtag`, davor `false`.
7. `TirKulturFG.richtwertCent`: § 6 gilt nur für Neu- und Zubauten von Gebäuden des Landes, die öffentlichen Zwecken dienen; jedes Gebäude bekommt `some`. Fix: Eingabe `landesbauOeffentlich : Bool`, sonst `none`.
8. `frage_kf_tir_immunitaet`: „Ja“ fällt beim Bundesmuseum (§ 14a Abs 2; in Innsbruck nach allgemeinem Wissen möglich) und bei Antrag nach der Einfuhr. Fix: Frage um „keine Ausstellung eines Bundesmuseums, vor der Einfuhr“ ergänzen.
9. `uebergabe.json` `befund`: „an Antrag, öffentliches Interesse und Erklärung gebunden … (Tirol und Vorarlberg)“; die Erklärung verlangt nur Vorarlberg. Fix: „in Vorarlberg zusätzlich an eine Erklärung“.

## Klasse 3
10. `beschluss` (Tir, Vlbg), `umlauf…`: Beschlussfähigkeit wird nicht geprüft (`beschluss 1 1` = `ja`). Fix: im Docstring als Annahme nennen.
11. `TirKulturFG.beschluss`, Kopf: „Vorfassung nicht gelesen“; `LTI40029232.txt` liegt im Zwischenspeicher, Abs 2 und 3 alt sind wortgleich. Fix: lesen, Stichtag 1.9.2010 für Quorum und Beschluss.
12. `richtwertCent`: `none` bei nicht durch 100 teilbaren Cent. Fix: Betrag als `Rat` oder Vergleich `100 * aufwand` mit `baukosten`.
13. `VlbgKulturFG.gilt_ab_amtszeit`: § 8 Abs 5 (`LVB40004759`) gilt seit 1.8.2009, der Kopf („Geltungsbeginn“) nennt auch dafür 2019. Fix: Text richtigstellen (nur die § 13-Fassung ist von 2019).
14. Vlbg Tags `p13/abs1`, `p13/abs2` beschreiben falschen Inhalt (Abs 1 Inkrafttreten, Abs 2 Außerkrafttreten). „§ 9 … Verordnung ohne Zahl“ ist falsch: § 9 Abs 3 übernimmt § 8 Abs 5. Fix: Texte berichtigen, `bestellungZulaessig` auch für § 9 nennen.
15. Tir `p12/abs1` „Verfahren ohne Rechnung“ und OÖ zu § 11: Tir hat mindestens zwei Sitzungen jährlich und Einberufung binnen zwei Wochen, OÖ § 11 Abs 6 hat Quorum und Mehrheit. Fix: Grund „nicht modelliert, rechenbar“.
16. `OoeKulturFG.wettbewerbPflicht`: Euro-Betrag ab 26.7.2000 beantwortet, Stand 2000/2001 ungeprüft (Euro erst 2002). Fix: Stichtag 1.1.2002, davor `offen`.
17. `frage_kf_ooe_ablehnung`: „Kann er sich wehren? Nein“ ist weiter als der Satz. Fix: „Kann er sie nach dem Oö. KulturFG anfechten?“.
18. `uebergabe.json` `offen`: „Rechtsprechung zur Immunität nicht gesucht“ widerspricht den Modulköpfen. Fix: „gesucht, kein Treffer“.

## Klasse 4
19. Befunde Vlbg: „Dort entscheidet das Merkmal des Antrags“ und „Bei gleicher Stimmenlage“ sind unverständlich. Fix: „Vorarlberg nennt keinen Ausschluss“; „Enthaltungen zählen verschieden“.
20. Tir „Nicht modelliert“: § 2 Abs 3 (Förderungen) ist nicht in § 14b Abs 3 (Immunität) „wiederholt“. Fix: Halbsatz streichen.
21. Fragen: Vorarlberg „Das Museum … dass Ihnen“, OÖ-Gemeinde ohne Land, „Ja“ beim Wettbewerb besser „Ja, außer die Landesregierung sieht ab“. `PR.md`: es sind sieben Fragen, nicht „sechs, zwei je Land“; Satz „Prüfblatt: fehlt“ ist überholt.

## Offene Punkte aus PR.md
Falsche Antwort: Zusage nach der Einfuhr (1), Bundeszuständigkeit (2), Jahresgrenze Vorarlberg (4), Stichtag Umlauf (6), Tir § 6 Abs 1 (7). Harmlos: „insbesondere“ § 14b Abs 2 (Wertung ist Eingabe); § 9 Abs 3 (nur Begründung, 14); übrige Funktionen ohne Stichtag (Quorum Tir seit 2010 wortgleich; Form, Jahresfrist, § 4a Abs 4 sind Hilfsregeln, im Kopf so sagen); nicht modellierte Fristen (nur Begründungen, 15); OÖ § 4a Abs 1 (Bausummen des Landes sind die Eingabe); § 5 Abs 7 Satz 1; Zeitraum fest/gleitend; Niederösterreich.

## Erledigung

| Befund | Was geschah |
|---|---|
| 1 | Behoben: nach der Einfuhr `nein`, am Tag selbst `offen`; `zusageMoeglich` liest `zusageZeitig`. |
| 2 | Behoben: Feld und Zweig für die Bundeszuständigkeit entfernt, Vorbehalt als Lesart, Befund geändert. |
| 3 | Behoben: Eingabe zählt die unmittelbar aufeinanderfolgenden Perioden; Docstring und Befund geändert. |
| 4 | Behoben: Jahresfrist mit Zusagetag, dazwischen `offen`; Lesart im Kopf. |
| 5, 6 | Behoben: Umlauf mit Vorbehalt der Geschäftsordnung und Stichtag 2024-01-01. |
| 7 | Behoben: Eingabe für den öffentlichen Zwecken dienenden Landesbau. |
| 8 | Behoben: Frage nennt Bundesmuseum und Zeitpunkt vor der Einfuhr. |
| 9 | Behoben im Befundeintrag (`site/beitraege/befunde/APneu.md`). |
| 10 | Behoben: Beschlussfähigkeit als Voraussetzung im Docstring. |
| 11 | Behoben: Vorfassung von § 12 genannt; Quorum und Mehrheit ab 2010-09-01. |
| 12 | Nicht geändert: ohne Rundungsregel bleibt `none` die ehrliche Antwort. |
| 13, 14 | Behoben: Geltungsbeginn, Tags zu § 13 und Satz zu § 9. |
| 15 | Behoben: „nicht modelliert, rechenbar“. |
| 16 | Behoben: Wettbewerbspflicht erst ab 2002-01-01. |
| 17 | Behoben: Frage fragt nach der Anfechtung nach diesem Gesetz. |
| 18 | Betrifft nur eine Arbeitsdatei, nicht den Beitrag. |
| 19, 20, 21 | Behoben. |
