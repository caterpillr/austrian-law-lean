# Review: Landes-Öffnungszeitenverordnungen Vbg, NÖ, Stmk, Sbg (23. Dezember 2026)

Unabhängige Prüfung gegen die vier RIS-Texte; ÖZG nicht gelesen; kein Lake-Build.

## Funde (schwerste zuerst)

1. **Kl. 1** `StmkOeffnV.kerzenTag`, `frage_stmk_kerzen_30_oktober`, Beispiel `.kerzen` 30. 10. § 1 Abs 4: „am 30. Oktober, 23. und 24. Dezember, sofern diese Tage auf einen Sonntag fallen, und am 1. November eines jeden Jahres“. Lean: `monat == 10 && tag == 30` ohne Sonntag. Eingabe: Fr 30. 10. 2026 17.30, `.kerzen` → `ja`; die Verordnung erlaubt an diesem Tag nichts. Docstring („auch an einem Werktag“) ist falsch. Ebenso „Kerzen und Grablichter gelten an den genannten Tagen auch an Werktagen“ (gilt nur für 1. 11.).
2. **Kl. 1** `StmkOeffnV.sonnFeiertagErlaubt` `.veranstaltung`. § 7 gilt nur in Bad Aussee/Altaussee/Grundlsee bzw. Expositur Gröbming, Bezirke Murau, Liezen, Murtal, ehem. Bezirk Mariazell. Lean prüft `l.veranstaltung`, nicht `l.gebietsListe`. Eingabe: Sonntag 2026, `veranstaltung := true`, `gebietsListe := false` (etwa Graz) → `ja`. Kopf („§§ 3, 4, 6, 7 … `gebietsListe`“) behauptet das Gegenteil.
3. **Kl. 1** `StmkOeffnV` §§ 1 Abs 4, 4, 5, 6 Z 3, 7: „innerhalb eines Zeitraumes von 8 bis 18 Uhr, begrenzt mit acht Stunden“. Lean gibt jede Minute 8.00–18.00 `ja`, ohne Dauereingabe (Sbg hat `dauerMinuten`). Ein Laden mit 10 Stunden bekommt durchgehend `ja`. Lesart „die acht Stunden sind dann erfüllt“ ist falsch (8 bis 18 Uhr sind 10 Stunden).
4. **Kl. 1** `NOeOeffnV.moFrErlaubt`/`samstagErlaubt`. § 1 Abs 2: „Die Sonderregelungen für den 24. und 31. Dezember … gemäß §§ 6 und 7 Öffnungszeitengesetz 2003 bleiben – unbeschadet der Bestimmungen des § 5 dieser Verordnung – unberührt.“ Lean hat keine Ausnahme für diese Tage. Eingabe: Do 31. 12. 2026 22.00, `festRahmen := true` → `ja`; ebenso Badeplatz 24. 12. 21.30, Süßwaren Sa 20.30. Der Kopf erwähnt § 1 Abs 2 nicht. (Wortlaut § 6 ÖZG nicht gelesen.)
5. **Kl. 1 (PLAUSIBLE)** `SbgOeffnV.sonnFeiertagErlaubt` `.innenstadt*`. § 14 Abs 6: §§ 7 Abs 1, 8 Abs 1 und § 9 in der Fassung LGBl 14/2014 ab 22. 2. 2014. Lean datiert § 7/§ 8, nicht § 9: So 6. 6. 2010, `schutzzone := true` → `ja` aus einer damals nicht geltenden, nicht gelesenen Fassung. Kopf nennt § 9 nicht.
6. **Kl. 2** `VbgOeffnV.samstag` `.campingBadeplatz`. § 4 Abs 2: „an Werktagen bis spätestens 20.00 Uhr“ (Samstag nicht ausgenommen, anders als Abs 1). Lean: immer `offen` (Sa 20. 6. 2026 19.00).
7. **Kl. 2** `VbgOeffnV.samstag` `.suesswaren`/`.naturblumenObst`/Camping. § 3 Abs 4 („Alle Verkaufsstellen …“) und Abs 5 („die Verkaufsstellen“) gelten auch für sie; Abs 3 nimmt nur Abs 1 aus. Lean: `offen` auch bis 18.00.
8. **Kl. 2** `VbgOeffnV.samstag`: § 3 Abs 4 ab „27. Dezember“ bis erster Samstag nach Ostern. Auch der osterunabhängige Teil (27. 12. bis Ende März) fehlt: Sa 9. 1. 2027 17.30, Liste → `offen`.
9. **Kl. 2** `VbgOeffnV`, Kopf „Nicht modelliert“: Camping bei genutzter Woche sei 19.30–21.00 `offen`. Code: `ende` 20.00, also 19.45 → `ja` (richtig nach § 4 Abs 2; der Kopf ist falsch).
10. **Kl. 2** `SbgOeffnV.sonderZeit`. § 5 Z 1: „Verkaufsstellen, soweit sie nicht unter Z 2 oder 3 fallen“. Lean nur `.allgemein`/`.baeckerei`: `.lebensmittel` 24. 12. 10.00 → `offen`, ebenso Camping, Messe u. a. Silvesterartikel (Abs 2 Z 3) fehlen in Typ und Docstring.
11. **Kl. 2** `SbgOeffnV`, Kopf: § 4 Abs 1 Z 1a sei „nicht als Zeitfenster bestimmt“. Z 1a lit a nennt aber bis 23.00 Uhr (Werktag) und 8.00–23.00 (Sonn-/Feiertag), bis 385 m². Regel fehlt. Die Aufzählung Z 1/1a/2/3 ist zudem verrutscht (Zollfreiläden sind Z 3).
12. **Kl. 2** `SbgOeffnV.Lage.sommerzeit` wird nie gelesen (Docstring: Messen „während der Sommerzeit“); Lean nimmt 1. 5.–30. 9. April/Oktober → `offen`, im Kopf nicht genannt.
13. **Kl. 2** `NOeOeffnV`, Beispiel Gebratenes 21. 6. 2026: `offen` nur, weil der Tag vor `gilt` (27. 11. 2026) liegt. Die Jahreszeit ist damit nicht getestet (21. 6. 2027 wäre ein Montag; etwa So 20. 6. 2027 nehmen). „kein Beleg im Winter“ ist unverständlich.
14. **Kl. 2** `StmkOeffnV` § 9: „auch an Sonn- und Feiertagen“ erfasst auch Werktage; Lean: Kastanien werktags 21.00 → `offen` (PLAUSIBLE).
15. **Kl. 3** `StmkOeffnV.sonnFeiertagErlaubt`, Docstring: Winter „endet am Ostermontag“. § 4 Z 2: „ersten Sonntag nach Ostern“. Seckau-Beispiel 12. 4. 2026 liegt nach Ostermontag (6. 4.), nachmittags wäre erlaubt; die April-Lücke fehlt unter „Nicht modelliert“.
16. **Kl. 3** Beispiel-Docstrings ohne Test: Vbg Bäckerei „nicht um 5.29“ (getestet: `.allgemein` 5.59); Sbg Innenstadt „8.00 erlaubt“ und „vor 2008 nichts“ (nicht getestet).
17. **Kl. 3** Unklare Köpfe: Vbg „Befunde“ („nur Zeiten, die über dem Bundesrecht liegen oder es einschränken; nie allein ein Verbot“, unbelegt, § 4 Abs 3 ist eine Grenze); Stmk „§ 1 Abs 1 und 2 … und § 1 Abs 2“; Sbg „ein zweites Zeitfenster“; Sbg § 3 Abs 5 als Grund für das Datum von Abs 1; `frage_noe_frueh_545` fragt 5.30.
18. **Kl. 3** `NOeOeffnV` § 2 Abs 4 Z 1: Bezug von „die im Gelände … gelegen sind“ auch auf Naturblumen ist eine nicht ausgewiesene (vorsichtige) Lesart. `letzteVierSamstageVor24Dez` (Vbg) wird nicht gegen das Datum geprüft (20. 6. mit `true` → `ja` bis 18.00).

## Sonst
- `nein` entsteht nur in `NOeOeffnV.flaeche` (bestätigt am Code). Grenzen 800/801 richtig.
- Die „…“-Zitate sind wortgetreu (Auslassungen markiert); kein Fund.
- Nicht allein aus den Verordnungen beantwortbar: Ladenschluss eines gewöhnlichen Ladens Mo in NÖ und Stmk, Sa vor 18 Uhr in NÖ/Stmk, Sonntagsverbot (alles ÖZG), 24./31. 12. außerhalb Sbg.
- Geprüft und für richtig befunden (per Hand, nicht gebaut): alle Sätze und Fragen für Vbg; NÖ (außer der Aussagekraft des Juni-Beispiels); Sbg; Stmk außer `frage_stmk_kerzen_30_oktober` und den beiden `.kerzen`-Beispielen am 30. 10. (sie folgen dem Code, nicht § 1 Abs 4). Wochentage nachgerechnet.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 Stmk § 1 Abs 4 (30. 10.) | Satzbau als Lesart benannt; Frage auf Sonntag 1. 11. 2026 umgestellt (ja unter beiden Lesarten) |
| 2 Stmk § 7 Gebiete | `l.gebietsListe` in `veranstaltung` eingefügt; Kopf korrigiert |
| 3 Stmk „begrenzt mit acht Stunden“ | Eingabe `dauerMinuten`, Grenze 480 Min. in allen Acht-Stunden-Regeln; Kopf korrigiert |
| 4 NÖ 24./31. 12. | Ergebnis `offen` an diesen Tagen (§ 1 Abs 2 als Vorbehalt); Kopf ergänzt |
| 5 Sbg § 9 Datierung | Stichtag 22. 2. 2014 für Innenstadt; Beispiel 2010 `offen` |
| 6 Vbg Camping Samstag | § 4 Abs 2 gilt für Samstag (Lesart), 6 bis 20 Uhr; Beispiele |
| 7 Vbg Süßwaren/Natur/Obst Samstag | Abs 4 und 5 (bis 18 Uhr) angewendet; Abs 1 ausgenommen |
| 8 Vbg 27. 12. bis März | Zeitraum 27. 12. bis 27. 3. (ohne Ostern) eingefügt |
| 9 Vbg Kopf Camping | Kopf korrigiert: bis 20 Uhr ja, 20 bis 21 Uhr offen |
| 10 Sbg § 5 Art der Ware | Z 2/Z 3 vor Z 1: Lebensmittel 24. 12. 6 bis 14 Uhr; 31. 12. Lebensmittel 6 bis 18 Uhr |
| 11 Sbg § 4 Z 1a | Kopf korrigiert: Regel nicht modelliert, mit Grenzen (385 m², 23 Uhr) benannt |
| 12 Sbg `sommerzeit` | Publikumsmesse liest jetzt die Eingabe `sommerzeit` |
| 13 NÖ Juni-Beispiel | auf Sonntag 20. 6. 2027 (nach `gilt`) umgestellt |
| 14 Stmk § 9 Werktage | Lesart im Kopf benannt; Werktage bleiben `offen` (kein Nein) |
| 15 Stmk Ostern | April bleibt `offen` (kein Nein), dokumentiert unter „Nicht modelliert“; Beispiel nicht geändert |
| 16 Docstrings ohne Test | Tests ergänzt: Vbg 5.29 offen, Sbg 8.00 ja und 2010 offen |
| 17 unklare Köpfe | Vbg-Befund umformuliert (Satz `nie_nein`), Stmk-Überschrift korrigiert |
| 18 NÖ § 2 Abs 4 Lesart, Vbg Stichtag-Eingabe | Lesart im Kopf der Eingabe-Felder benannt; nicht gegen Datum geprüft (dokumentiert) |
