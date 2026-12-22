# Bericht: Fristen in ganzen Monaten, 22. 12. 2026

Branch `fristen-ganze-monate`. Fünf Fristen des Zivilrechts rechneten mit ganzen Monaten oder Monatsnummern. Eine Handlung bis zu einem Monat nach dem Ende galt so als rechtzeitig. Der PR rechnet sie in Kalendertagen, mit `Grundlagen.MaterielleFrist` bzw. `Grundlagen.Fristende`. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Umgestellte Fristen

| Norm | Definition | Freier Endtag | Hemmung behauptet | Übergangsrecht |
|---|---|---|---|---|
| § 16 Abs 8 MRG, auch über §§ 12a, 45, 46, 46a | `MRG/Mietzins.geltendmachungRechtzeitig`, eine Funktion für alle drei Module | rückt (Folgerung) | nach dem Ende `offen` (§ 1497 ABGB analog, 5 Ob 232/02g, 5 Ob 79/02g) | siehe unten |
| § 13 PHG | `PHG/Haftung.erloschen` | bis zum nächsten Werktag `offen` | keine Eingabe beim Erlöschen | Verkehr nach dem 9. 12. 2026: nach dem Ende `offen` (Richtlinie (EU) 2024/2853); vor dem 1. 7. 1988: kein Anspruch nach dem PHG (§ 19) |
| § 13 PHG in der Fassung vor 1994 (Verjährung) | `PHG/Haftung.zehnJahreVerjaehrungGewahrt` | rückt (RS0017550) | nach dem Ende `offen` | Verkehr vor dem 1. 1. 1994 (§ 19a Abs 2) |
| § 1489 ABGB | `ABGB/VerjaehrungSchadenersatz.klageRechtzeitig` | rückt (RS0017550) | nach dem Ende `offen` | war schon im Modul |
| § 25 Abs 3 GSpG | `GSpG/Spielbank.klagefristGewahrt` | rückt (Folgerung) | nach dem Ende `offen` | drei Jahre für Verluste ab 20. 7. 2010; davor siehe unten |
| § 200 Abs 1 Z 5 ABGB | `ABGB/AdoptionEnde.fuenfJahreEingehalten` | `offen` | verspäteter Antrag `offen` | gleicher Wortlaut in § 184 alt |
| § 201 Abs 1 Z 1 ABGB | `ABGB/AdoptionEnde.antragBinnenJahresfrist` | rückt (Folgerung) | nach dem Ende `offen` | gleicher Wortlaut in § 184a alt |

„Folgerung“ heißt: Aus der Regel für materielle Fristen abgeleitet; eine Entscheidung zu einem freien Endtag gerade bei dieser Norm fand sich nicht.

Das grobe Monatsmodell in `ABGB/Schadenersatz` (`Verjaehrungsfall`, `klagefrist`, `verjaehrt`) ist gestrichen. Alle Aufrufer nutzen jetzt `klageRechtzeitig`.

### § 16 Abs 8 MRG

* **Befristung:** Die Verlängerung gilt auch bei einer nicht durchsetzbaren Befristung (5 Ob 211/22y, RS0134476). Die Eingabe fragt nur, ob eine Befristung vereinbart ist.
* **Beginn:** Bei Vereinbarungen vor dem 1. 3. 1994 läuft die Frist ab diesem Tag (5 Ob 94/98d).
* **Übergang am 1. 7. 2000 (Abweichung vom Plan):** Geplant war `offen` für jede Vereinbarung vor diesem Tag. § 49c Abs 9 MRG und 5 Ob 19/00f erlauben mehr: Lief die Dreijahresfrist am 1. 7. 2000 noch und dauerte das Mietverhältnis über den 30. 6. 2000 hinaus, gilt Satz 3 in der heutigen Fassung. 5 Ob 19/00f betrifft die gleichlautende Klausel der Novelle 1997; für 2000 ist es eine Folgerung. Sonst bleibt es `offen`, wenn die Fassungen verschieden ausgehen. Grenztage auf beiden Seiten stehen in `geltendmachung_uebergang_2000`.
* **Fassung 1994:** Ihre Verlängerung um sechs Monate kommt nur in Betracht, wenn das Mietverhältnis vor dem 1. 3. 1997 endete (§ 49b Abs 13 MRG, 5 Ob 19/00f; `geltendmachung_fassung_1994`).
* **Keine Befristung** ist eine Vereinbarung ohne bestimmbaren Endtermin (5 Ob 55/26p).

### § 13 PHG

* **Entschieden** hat 4 Ob 199/22a nur, dass die Hemmung nach § 2 des 1. COVID-19-JuBG auf die zehn Jahre nicht anzuwenden ist. Dass jede Hemmung ausscheidet, steht in der Begründung. Zum freien Endtag sagt die Entscheidung nichts.
* **Freier Endtag:** Der Dateikopf nennt beide Argumente (§ 14 PHG mit § 903 ABGB und EuFrÜb gegen Art 11 der Richtlinie 85/374/EWG) und begründet, warum es bei `offen` bleibt.

### § 25 Abs 3 GSpG

* **Fassungen:** sechs Monate bis 19. 7. 2010, drei Jahre seit 20. 7. 2010 (BGBl. I Nr. 54/2010). Der VfGH hob die sechs Monate in der Fassung BGBl. I Nr. 105/2005 auf (G 162/07); seit 1. 1. 2009 standen sie wieder im Gesetz.
* **Folgerung:** Waren die sechs Monate vor dem 20. 7. 2010 abgelaufen, bleibt es dabei. Liefen sie noch, ist das Ergebnis zwischen den beiden Fristen `offen`. § 60 GSpG regelt den Übergang nicht. Verluste vor 2009 sind `offen`.

### § 200 ABGB

Der Wortlaut sagt nicht, ob der Antrag oder die Entscheidung in den fünf Jahren liegen muss. `ja` gibt es nur, wenn beide darin liegen, `nein`, wenn schon der Antrag zu spät kommt. Die Materialien von 1960 sind nicht gelesen.

## Geänderte Ergebnisse in Fragen und Fällen

| Stelle | Vorher | Nachher |
|---|---|---|
| `Praxisfaelle/MietzinsPraeklusion` (Praxisfall 10), nicht durchsetzbare Befristung | „Nein“, präkludiert | **„Ja“**, rechtzeitig (5 Ob 211/22y). „Nein“ gilt nur für den von Anfang an unbefristeten Vertrag. |
| `Fragen/Produkthaftung.frage_zehn_jahre` | „Nein“, in Monatsnummern | „Nein“, mit Daten; neu der Hinweis auf einen Anspruch aus Verschulden |
| `Faelle/Akkubrand.akku_elf_jahre` | Monate 0, 8, 20, 130, 135 | Kalenderdaten, Ergebnis gleich |
| `Fragen/Schadenersatz.frage_verjaehrung` | „Nein“ im 37. Monat, letzter Monat der 36. | „Nein“ am 25. 7. 2029; letzter Tag 16. 7. 2029; Vorbehalt der Hemmung |
| `Faelle/HundUndFahrrad.leon_verjaehrung` | Klage bis Monat 36 | Klage bis Montag, 16. 7. 2029 |
| `Fragen/Adoption.frage_muendlich_widerruf` | „Nein“ nach 72, möglich nach 48 Monaten | „Nein“ bei Antrag 2026; neu `offen`, wenn der Antrag rechtzeitig war und die Entscheidung nach den fünf Jahren fällt |
| `Faelle/Altbauwohnung.mia_zuviel` | 43 Monate | Kalenderdaten, Ergebnis gleich |

`Faelle/Geldboerse` ist nur im Text angepasst. `Faelle/Stiefkindadoption` und `Faelle/Wirtshausautomat` nutzen die geänderten Fristen nicht.

## Falsche Ergebnisse, für den nächsten PR

Diese acht Stellen prüfen `n ≤ vollendete Jahre` oder Monate. Schon am letzten Tag der Frist melden sie „verjährt“ oder „erloschen“, obwohl die Handlung an diesem Tag noch rechtzeitig ist. Sie kommen vor den übrigen in einen eigenen PR und sind hier nicht geändert.

| Stelle | Norm |
|---|---|
| `ABGB/Anweisung.lean:197` | § 1403 Abs 2 ABGB, drei Jahre |
| `ABGB/BuergschaftErloeschen.lean:116` | § 1363 ABGB, dreißig Jahre |
| `ABGB/BuergschaftErloeschen.lean:199` | § 1367 ABGB, drei Jahre |
| `ABGB/Leibrente.lean:151` | drei Jahre, RS0122297 |
| `ABGB/VerjaehrungAusnahmen.lean:144` | § 1484 ABGB, dreißig Jahre |
| `ABGB/VerjaehrungPfandDienstbarkeit.lean:150` | § 1488 ABGB, drei Jahre |
| `EKEG/Eigenkapitalersatz.lean:354` | § 14 Abs 3 EKEG, fünf Jahre |
| `UVG/Hoehe.lean:284` | § 22 Abs 4 UVG, drei Jahre |

## Weitere Fristen in ganzen Monaten oder Jahren (nur Liste)

Gefunden mit einer Suche nach `Nat`-Eingaben, deren Name Monate oder Jahre nennt; die Treffer sind am Code gelesen, nicht am Gesetz. Zählt die Eingabe vollendete Monate, ist die Handlung im Modell bis zu einen Monat zu lang rechtzeitig. Nicht aufgenommen sind Kündigungsfristen nach Dienstjahren, Mindest- und Höchstdauern, Wartezeiten und Tarifstufen.

**Handlung in der Frist (`monate ≤ n`):**

| Stelle | Norm |
|---|---|
| `AVRAG/Betriebsuebergang.lean:199`, `:212` | § 3 AVRAG |
| `AsylG/Aufenthaltsberechtigung.lean:507` | Verlängerung, 36 Monate |
| `DMSG/Strafen.lean:248` | § 37 Abs 9 DMSG |
| `DSGVO/Betroffenenrechte.lean:170`, `:220` | Art 12 DSGVO |
| `GmbHG/Gesellschafter.lean:143` | § 35 GmbHG |
| `MeldeG/Meldepflicht.lean:393` | § 11 MeldeG |
| `NAG/Titel.lean:260` | § 20 NAG |
| `TKG/Entgelt.lean:194`, `:204`; `TKG/Wechsel.lean:136`, `:144` | TKG 2021 |
| `TSchG/Hundehaltung.lean:117` | Kennzeichnung, drei Monate |
| `UG/Pruefungen.lean:164` | § 77 UG |
| `UStG/Rechnung.lean:323` | § 11 UStG |
| `VGG/Garantie.lean:185`, `VGG/Frist.lean:187` | §§ 9a, 11 VGG |
| `WGG/Eigentum.lean:284`, `:346`, `:449`, `:452`; `WGG/Entgelt.lean:440` | WGG; `Entgelt` rechnet dieselbe Verlängerung wie § 16 Abs 8 MRG |
| `ABGB/Gesellschaft.lean:245`, `UGB/Personengesellschaften.lean:246` | Nachhaftung, fünf Jahre |

**Ablauf der Frist (`n < monate`):**

| Stelle | Norm |
|---|---|
| `AngG/Arbeitsvertrag.lean:435`, `UrlG/Anspruch.lean:225` | § 4 Abs 5 UrlG |
| `AussStrG/Verlassenschaftsverfahren.lean:305` | § 158 Abs 2 AußStrG |
| `BMSVG/Abfertigung.lean:231` | § 17 BMSVG |
| `DMSG/Veraenderung.lean:309` | § 5 DMSG |
| `SbgCampG/Begriff.lean:82` | fünf Jahre |
| `VerG/Organe.lean:141` | § 2 Abs 3 VerG |
| `WRG/Bewilligung.lean:160` | Unterbrechung, 36 Monate |
| `ZaDiG/NichtAutorisiert.lean:426` | § 65 ZaDiG |

## Prüfungen

Die Tabelle gilt für den Stand vor dem Review (Commit 62198b28). Danach neu geprüft, nach dem Merge von main (dbedd9b7): Build der geänderten Module und ihrer direkten Aufrufer (24 Module, `--wfail`) grün. `mutiere.py` für die nach dem Review geänderten Definitionen in GSpG, PHG und MRG: 97 Mutanten, 88 gültig, alle getötet. `check_sources.sh --ohne-tests` in Ordnung. Gate, voller Build und Link-Check sind nicht gelaufen.

| Prüfung | Ergebnis |
|---|---|
| Build der geänderten und aller davon abhängigen Module (226), `--wfail`, nach dem Merge von main (b199777a) | grün |
| `mutiere.py`, geänderte Definitionen | 163 Mutanten, 149 gültig, 134 getötet, 15 überlebt. 13 davon ändern nur die Daten des Beispielfalls `unfallJuli`. Zwei in `fristbeginnAbs8` sind gleichwertig: Am 1. 3. 1994 liefern beide Zweige denselben Tag. |
| `stellen.py --streng` | 0 Fehler |
| `hinweise.py` | 0 Fehler, 2 Hinweise zu Satznamen |
| `zitate.py`, geänderte Module | 20 Zitate nicht gefunden, alle standen schon vorher auf main |
| `check_sources.sh --ohne-tests`, `module_erzeugen.py --pruefen` | in Ordnung |
| Gate, voller Build, Link-Check der Webseite | nicht gelaufen |

## Nach dem unabhängigen Review geändert

Das Review fand ein falsches Ergebnis: § 25 Abs 3 GSpG rechnete die drei Jahre schon für Verluste ab 1. 1. 2009, sie gelten erst ab 20. 7. 2010. Alle Punkte sind am Normtext nachgelesen und umgesetzt:

* § 25 Abs 3 GSpG: Fassungskette und Übergang (oben).
* § 16 Abs 8 MRG: `offen` nach der Fassung 1994 nur noch bei einem Ende vor dem 1. 3. 1997; Eigentumswohnung im Altbau, Endtermin und die offene Frage aus 5 Ob 211/22y (Randzahl 49) berichtigt.
* § 13 PHG: frühere Fassung als Verjährung mit Eingabe der Hemmung; § 19 und die Richtlinie (EU) 2024/2853 aufgenommen.
* § 1489 ABGB: Der mit dem Monatsmodell gestrichene Satz zur späteren Kenntnis gilt jetzt im Kalendermodell (`spaetere_kenntnis_nie_frueher`).
* `site/befunde.md`: zwei Verweise auf gestrichene Sätze umgestellt.

## Gate

Volles Gate am 22. 12. 2026 auf 52487caf: alle Prüfungen grün; Negativkontrollen übersprungen, weil kein Prüfcode geändert ist.
