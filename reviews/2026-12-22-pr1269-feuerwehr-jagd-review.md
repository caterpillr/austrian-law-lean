# Review PR #1269, Teil A: Feuerwehr und Jagd (zweiter Leser, 22. Dezember 2026)

Umfang: `WrFwG`, `TirLFG`, `SbgFwG`, `BgldFwG`, `SbgJagdG`, `KtnJG`, `WrJagdG`, `Fragen/Feuerwehr`, `Fragen/Jagdgesetze`,
`Faelle/Feuerwehreinsatz` samt `stand/`, `reviews/` und den berührten Stellen in `site/`. Nichts gebaut, nichts geändert.

## Ergebnis

K1: 4, K2: 1, K3: 4, K4: 6.

## K1: falsches Rechtsergebnis

Zu K1-1 bis K1-3: Maßstab ist die Konvention des Repositories (`Grundlagen/Lebensalter.lean`): Ein Lebensjahr ist „mit Ablauf
des Vortags“ des Geburtstags vollendet (VwGH 95/08/0240), so rechnet auch `BDG.Ruhestand.vollendungstag`. Wo das Gesetz an den
**Monat oder das Jahr** der Vollendung anknüpft, verschiebt sich das Ergebnis für am Monatsersten bzw. am 1. Jänner Geborene
um einen Monat bzw. ein Jahr. Die neuen Module nehmen stillschweigend Monat bzw. Jahr des Geburtstags. Unter der Gegenlesart
(VwGH 84/03/0354, Ende des Geburtstags) wäre ihr Ergebnis richtig; dann muss die Lesart ausgewiesen und der Unterschied
gezeigt werden, beides fehlt.

### K1-1 `TirLFG/Mitglieder.lean:141` (`aktivdienstLetzterTag`, ebenso `:165` `reserveLetzterTag`, `:204` `amtsende`, Satz `:148`)
Normtext § 17 Abs 1 Satz 1 LFG 2001: „Der aktive Dienst eines Mitgliedes einer Feuerwehr endet jedenfalls mit dem Ablauf des
Jahres, in dem es das 65. Lebensjahr vollendet.“
Geboren am 1. Jänner 1962: Das 65. Lebensjahr ist mit Ablauf des 31. Dezember 2026 vollendet, der aktive Dienst endet also am
31. Dezember 2026. Das Modell liefert den 31. Dezember 2027; `aktivdienst_jahresende` behauptet das allgemein.
Vorschlag: Jahr von `vortag (geburtstag geburt 65)` nehmen, Reserve und Amtsende daran hängen, Grenztest 1. Jänner / 2. Jänner,
Satz und Modulkopf nachziehen.

### K1-2 `BgldFwG/Mitglieder.lean:199` (`jugendUebertrittSpaetestens`, Satz `:209`)
Normtext § 41 Abs 4 Satz 2 Bgld. FwG 2019: „Jugendliche treten spätestens mit 1. Jänner des der Vollendung des 16. Lebensjahres
folgenden Jahres in den Aktivstand über“.
Geboren am 1. Jänner 2010: vollendet mit Ablauf des 31. Dezember 2025, folgendes Jahr 2026, also spätestens 1. Jänner 2026.
`jugend_uebertritt_beispiele` hält 1. Jänner 2027 fest.
Vorschlag wie K1-1.

### K1-3 `BgldFwG/Mitglieder.lean:123` (`reserveUebertritt`) und `Faelle/Feuerwehreinsatz.lean:66`
Normtext § 41 Abs 5: „Aktive Feuerwehrmitglieder treten mit Ablauf des der Vollendung des 70. Lebensjahres folgenden Monats in
den Reservestand über.“
Geboren am 1. Juni 1962 (Person im Fall): vollendet mit Ablauf des 31. Mai 2032, folgender Monat Juni, Übertritt mit Ablauf
des 30. Juni 2032. Der Fall beweist den 31. Juli 2032. Ebenso 1. April 1956: richtig 30. April 2026, Modell 31. Mai 2026.
Die Grenze für `aufnahme … = offen` verschiebt sich mit.
Vorschlag: Monat von `vortag (geburtstag geburt 70)`; Grenztest Monatserster / Monatszweiter; Fall berichtigen.

### K1-4 `SbgJagdG/Jagdkarte.lean:136–145` (`verurteilungsGrund`, Satz `verurteilung_oder_und`)
Normtext § 44 Abs 1 Z 1: „… gerichtlich verurteilt worden sind, wenn die Strafe nicht getilgt ist oder die Verurteilung nicht
der beschränkten Auskunft aus dem Strafregister unterliegt“.
§ 1 Abs 2 Tilgungsgesetz 1972: „Mit der Tilgung einer Verurteilung erlöschen alle nachteiligen Folgen, die kraft Gesetzes mit
der Verurteilung verbunden sind, soweit sie nicht in dem Verlust besonderer auf Wahl, Verleihung oder Ernennung beruhender
Rechte bestehen.“ Abs 4 Satz 1: Der Verurteilte gilt fortan als gerichtlich unbescholten (vorbehaltlich anderer ungetilgter
Verurteilungen). Abs 5: Eine getilgte Verurteilung wird in keine Auskunft aufgenommen.
Das Modell liefert für eine getilgte, nicht beschränkt beauskunftete Verurteilung (`true false false`) `offen`, also für den
Normalfall einer getilgten Verurteilung (nach der Tilgung gibt es keine Auskunft, die sie „beschränken“ könnte). Richtig ist:
kein Verweigerungsgrund nach Z 1. Die wörtliche „oder“-Lesart hieße sonst, dass eine getilgte Verurteilung für immer sperrt.
Vorschlag: `!nichtGetilgt` (getilgt) → `nein` mit § 1 TilgG als Beleg; `offen` nur für „nicht getilgt, aber beschränkte
Auskunft“. Satz, Befund, Modulkopf und Modultabelle anpassen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 `BgldFwG/Kosten.lean:138–141` (`entschaedigungsantragRechtzeitig`)
Normtext § 65 Abs 1 Satz 2: „Anträge auf Entschädigung sind bei der Standortgemeinde innerhalb eines Jahres unter Anschluss der
erforderlichen Nachweise und Belege einzubringen.“
Der Fristbeginn fehlt im Wortlaut. Das Modell setzt „Ende des Einsatzes“ fest und antwortet nach diesem Tag `nein`
(`antrag_fristen_grenzen`). Die Lesart ist benannt, aber weder als Parameter noch mit einem Trennungssatz gegen eine andere
(etwa Beginn mit Entstehen oder Bekanntwerden des Verdienstentgangs) geführt (AGENTS.md, offene Lesarten).
Vorschlag: zweite Lesart rechnen und bei Abweichung `offen`, oder Fristbeginn als Eingabe.

## K3: fehlende Prüfung

### K3-1 `SbgJagdG/Jagdkarte.lean:128`, `KtnJG/Jagdkarte.lean`, `WrJagdG/Jagdkarte.lean` (Zeiträume)
§ 44 Abs 1 Z 3: „auf die Dauer von drei Jahren ab Rechtskraft der (letzten) Bestrafung“; Z 3a: fünf Jahre ab Rechtskraft;
Z 4: „auf die Dauer von fünf Jahren nach Beendung des vorgehaltenen Verhaltens“; ebenso die befristeten Tatbestände in Wien
(§ 53, § 50 Abs 3). Alle sind `Bool`/`Wertung`-Eingaben, „der Aufrufer prüft“. Es gibt weder Rechnung noch Grenztest, obwohl
es rechenbare Regeln sind (CONTRIBUTING, „Eine Rechenregel ist modellierbar“).
Vorschlag: je Zeitraum eine Funktion aus Datum der Rechtskraft bzw. Beendigung und Stichtag, Grenztage beidseitig.

### K3-2 Entzug der Jagdkarte (alle drei Jagdmodule)
Der Auftrag fragt danach; § 46 (Salzburg), § 39 (Kärnten) und § 54 (Wien) sind als nicht modelliert ausgewiesen. In Salzburg
hat das eine Folge: § 46 Abs 1 Z 3 („gegen den Besitzer ein Waffenverbot gemäß § 12 des Waffengesetzes 1996 ausgesprochen
worden ist“) und Z 2 (entzogene waffenrechtliche Urkunde) stehen nicht in § 44. `voraussetzungen42` liefert bei bestehendem
Waffenverbot `ja`, sofern der Aufrufer es nicht unter `gefahr` erfasst; die Karte wäre sofort zu entziehen.
Vorschlag: §§ 46 Abs 1 Z 2 und 3 als Tatsachen aufnehmen oder wenigstens im Docstring von `voraussetzungen42` und bei `gefahr`
ausdrücklich nennen.

### K3-3 Kein Geltungsbeginn (alle sieben Module)
Keine Funktion nimmt das Datum des Sachverhalts gegen das Inkrafttreten: `BgldFwG.Ebene.periodendauer` und `periodenbeginn`
(`Mitglieder.lean:255`) antworten etwa auch für Wahljahre vor dem 1. Jänner 2020 (damals FWG 1994); `SbgJagdG` erfasst Z 3a
(neu durch LGBl 129/2025) auch für frühere Taten. Die Köpfe nennen nur den Abrufstand.
Vorschlag: je Modul unter „Nicht modelliert“ sagen, ab wann die Fassung gilt und dass davor keine Aussage gemeint ist.

### K3-4 `SbgFwG/Kosten.lean:100` (`tarifErsatz`)
§ 37 Abs 5 Satz 1: „Von demjenigen, der den Einsatz der Feuerwehr verschuldet hat, kann der Ersatz der Kosten verlangt werden,
die nach Abs 3, nach § 39 oder nach § 19 Abs 2 der Salzburger Feuerpolizeiordnung 1973 entstanden sind bzw geleistet wurden.“
`tarifErsatz` hat weder Verschulden noch Kostenart als Eingabe und antwortet beim Tarifbetrag `ja`. Die Voraussetzung, ob
überhaupt Ersatz verlangt werden darf, hat keine Funktion und keinen Test (die Frage setzt sie voraus).
Vorschlag: beide Eingaben ergänzen oder den Namen und Docstring auf „Höhe“ beschränken.

## K4: Text

1. `WrJagdG/Jagdkarte.lean:101`: „heute Erwachsenenvertretung oder Sachwalterschaft“. Die Sachwalterschaft wurde mit 1. Juli
   2018 durch die Erwachsenenvertretung ersetzt. Vorschlag: „oder Sachwalterschaft“ streichen.
2. `KtnJG/Jagdkarte.lean:100–102`: Die Aufzählung zu § 37 Abs 4 lit a („Verbrechen gegen Leib, Leben oder fremdes Vermögen
   sowie Suchtmittel- und Wilderer-Delikte“) lässt die Vergehen weg (gegen Leib und Leben durch unvorsichtige Handhabung von
   Schusswaffen, Eingriff in fremdes Jagd- oder Fischereirecht, sonstige Vergehen gegen fremdes Vermögen) und die Tilgung samt
   Prognose. Der Satz „Der Verweis auf § 37 Abs 4 lit b gilt für Verwaltungsübertretungen, nicht nur für gerichtliche
   Verurteilungen“ ist unverständlich (lit b verlangt eine Bestrafung). Vorschlag: neu fassen.
3. `TirLFG/Mitglieder.lean:64`: § 4 Abs 2 und 3 stehen unter „Nicht modelliert“ (nur Fristen ausgenommen), teilweise sind sie
   aber modelliert (`kassierAlterErfuellt`, `KommandantKandidat.waehlbar`). Vorschlag: Ausnahme genau nennen.
4. `WrFwG/Betrieb.lean:214–217`: `ersatzNachWortlaut v = v` ist die Identität; `wortlaut_ne_modell` vergleicht damit eine
   Eingabe mit dem Modell und zeigt keine eigene Rechnung der Gegenlesart. Vorschlag: Gegenlesart mit den Eingaben von
   `ersatzMoeglich` rechnen oder den Satz als ausgewiesen aus Befund und Spannung nehmen.
5. `SbgFwG/Kosten.lean:152`: `strafrahmen_grenze` setzt Aussagen mit `= True`/`= False` gleich und prüft nur die Konstante.
   Vorschlag: als `a ∧ ¬ b` schreiben oder streichen.
6. `TirLFG/Kosten.lean:61` (`reichweiteKm`): Eine nach § 23 Abs 3 unzulässige Anordnung (etwa 40 km) wird still auf 30 km
   gekürzt; der Docstring sagt es. Ob eine überschießende Verordnung bis 30 km gilt, ist nicht geregelt. Vorschlag: `none`.

## Frage 1: Tabellen

Urteil „passt“ heißt: Zitat und Funktion am Wortlaut der Gesamtfassung geprüft. „n. m.“ = nicht modelliert, im Kopf ausgewiesen.

### Wiener Feuerwehrgesetz

| Norm | Funktion | Normtext | Urteil |
|---|---|---|---|
| § 5 Abs 4 (Alter) | `aufnahmealterErfuellt`, `…Eng` | „ein Mindestalter von 17 und ein Höchstalter von 50 Jahren“ | passt, Lesart ausgewiesen (Frage 2) |
| § 5 Abs 4 (Eignung, Verurteilung, Zustimmung) | `aufnahme` | „bis zur Tilgung der Verurteilung nicht als geeignet“ | passt |
| § 8 Abs 3 | `funktionLetzterTag` | Funktionsdauer fünf Jahre | passt; Abberufung n. m. |
| § 12 | `austrittWirksam`, `ausschlussZuVerfuegen` | Austritt, Ausschluss | passt; ehrenvolle Entlassung (Abs 2) n. m. |
| § 14 | Fristen, `naechsteEvaluierungSpaetestens` | vier bzw. acht Wochen, fünf Jahre | passt |
| § 15 | `Hilfeleistung.kosten`, `ersatzMoeglich` | Abs 4 Kostenersatz bei Verschulden oder Missbrauch | passt (Frage 3) |
| § 16 | Strafrahmen | | passt |

### Tiroler Landes-Feuerwehrgesetz 2001

| Norm | Funktion | Normtext | Urteil |
|---|---|---|---|
| § 2 Abs 2 | `mindeststaerkeErfuellt` | „kann nur gebildet werden, wenn …“ | passt (nur notwendig) |
| § 5 Abs 3 lit a | `pflichtalterErfuellt` | „das 60. Lebensjahr überschritten haben“ | passt, Lesart ausgewiesen |
| § 17 | `aktivdienstLetzterTag` u. a. | „in dem es das 65. Lebensjahr vollendet“ | **K1-1** |
| § 4 | Fristen, `kassierAlterErfuellt` | | passt; K4-3 |
| § 23 | `reichweiteKm`, `unentgeltlichePflicht` | 20, angeordnet bis 30 km | passt; K4-6 |
| § 26 | `Anlass.kostenersatz`, `verursacherErsatz` | | passt; Abs 5 (Sondereinsatzmittel) n. m. |
| § 28 | `verdienstentgangAnspruch` | | passt (`none` statt Umkehrschluss) |

### Salzburger Feuerwehrgesetz 2018

| Norm | Funktion | Normtext | Urteil |
|---|---|---|---|
| § 3 | Ortsklassen, `einordnung` | zwei von drei Parametern | passt |
| § 5 Abs 3, 6, 9 | `jugendFruehestens`, `ueberstellungGeboten`, `wiederaufnahmeAntragFruehestens` | „das 70. Lebensjahr vollendet hat“ | passt |
| § 5 Abs 8, § 7 Abs 3 | keine | Ausschluss bei Verurteilung | n. m. (der Auftrag fragt danach) |
| § 7 Abs 1 lit a | `aktivalterErfuellt` | 15 bis 70 | passt |
| §§ 9, 10 | Wahl, Fristen | | passt |
| §§ 34, 39, 43 | `pflicht…`, `kostentraeger`, `verdienstentgangAnspruch`, Strafe | | passt; K4-5 |
| § 37 Abs 5 | `tarifErsatz` | s. K3-4 | **K3-4** |

### Burgenländisches Feuerwehrgesetz 2019

| Norm | Funktion | Normtext | Urteil |
|---|---|---|---|
| § 24 Abs 1 | `antragsberechtigt` | zehn Personen | passt |
| § 41 Abs 3 | `aktivalterErfuellt`, `Verurteilung.schliesstAus`, `aufnahme` | „mehr als einjährigen“, „mehr als sechsmonatigen unbedingten“ | passt; Tilgung n. m. |
| § 41 Abs 4, 5 | `jugendUebertrittSpaetestens`, `reserveUebertritt` | | **K1-2, K1-3** |
| § 41 Abs 8, 10 | `austrittWirksam`, `bescheinigungAktuell` | | passt, Lesarten ausgewiesen |
| § 41 Abs 9 | keine | Ausschluss durch Bescheid | n. m. |
| §§ 68, 69, 89 | Perioden, Wählbarkeit | | passt; K3-3 |
| §§ 64, 82 | `kostenfolge`, Ersatz, Strafe | | passt |
| § 65 | Antragsfristen | s. K2-1 | **K2-1** |

Haftpflicht/Versicherung: `versicherungssummeAusreichend` (Grenze beidseitig) passt.

### Salzburger Jagdgesetz 1993

| Norm | Funktion | Normtext | Urteil |
|---|---|---|---|
| § 42 Abs 2, 4 | `tatsachenErfuellt`, `voraussetzungen42`, `begleitpflicht` | 16 Jahre, Eignung, Waffenausnahme, Jahresbeitrag | passt |
| § 43 Abs 1 (Prüfung) | Feld `eignung` | Jagdprüfungszeugnis | passt; Ersatzprüfungen n. m. |
| § 44 Abs 1 Z 1 | `verurteilungsGrund` | s. K1-4 | **K1-4** |
| § 44 Abs 1 Z 2 bis 5 | `verweigerung` | | passt; K3-1 |
| § 41 Abs 2, § 48 | `Geltung.tage`, `gastkarte` | ein Tag oder zwei Wochen; 18 Jahre | passt; Haftpflicht n. m. |
| § 46 | keine | Entzug | **K3-2** |

### Kärntner Jagdgesetz 2000

| Norm | Funktion | Normtext | Urteil |
|---|---|---|---|
| § 37 Abs 1 | `jagdkarte` | „auf Antrag eine Jagdkarte auszustellen“ | passt |
| § 37 Abs 4 | `keinesfallsNichtVerlaesslich` (+ Varianten) | lit a „solange die Verurteilung nicht getilgt ist“; lit b | passt, Lesarten ausgewiesen; K4-2 |
| § 38 Abs 1 | `altersOk`, Tatsache `ausschliessungFakten` | | passt |
| § 38a (Gültigkeit, Haftpflicht), § 39 (Entzug) | keine | | n. m.; K3-2 |
| § 40 | `gastberechtigt`, `Geltung.tage` | drei Tage oder zwei Wochen | passt |

### Wiener Jagdgesetz

| Norm | Funktion | Normtext | Urteil |
|---|---|---|---|
| § 50, § 51 | `landesjagdkarte`, `gastberechtigt`, `gastGeltungTage` | zwei Wochen | passt |
| § 53 Abs 1 | `altersUnzulaessig`, `tatsachenVerweigern`, `verweigerung` | Unmündige, unter 16, Verurteilungen, Übertretungen | passt; K3-1, K4-1 |
| § 54 | keine | Entzug | n. m.; K3-2 |

## Frage 2: Altersgrenzen

* Wien: „Höchstalter von 50 Jahren“ lässt beide Lesarten zu. Modell: zulässig bis zum Tag vor dem 51. Geburtstag; die engere
  (bis zum Tag vor dem 50.) ist als Funktion und Satz (`hoechstalter_lesarten`) geführt, die Frage sagt „Offen nach dem
  Wortlaut“. Grenztage von 17 und 51 sind beidseitig geprüft. Keine Beanstandung.
* Salzburg 15/70, Burgenland 16, Jagd 16/18: am Geburtstag erreicht bzw. überschritten, am Vortag nicht. Das entspricht der
  Konvention (95/08/0240). Unter 84/03/0354 träte der Rechtsverlust bei Höchstgrenzen erst mit Ende des Geburtstags ein.
* Monats- und Jahresanknüpfungen: K1-1 bis K1-3.

## Frage 3: § 15 Abs 4 W-FWG und VwGH 83/05/0009

Im RIS gibt es zu 83/05/0009 nur den Rechtssatz, keinen Volltext; „im Volltext“ war nicht prüfbar. Der Rechtssatz trägt die
Aussage, wie der Modulkopf sie wiedergibt. Die abrufbare Vorfassung (Stand 1. Jänner 2002) stimmt in Abs 2 und Abs 4 Satz 1
mit der heutigen überein; Fassungen davor (LGBl 16/1957 bis 2001) liefert das RIS nicht. 0539/79 (Volltext) wendet § 15 Abs 4
idF 1957 auf einen Brand an und betrifft die Haftung des Dienstgebers. Die Übernahme ist vertretbar; dass die Fassung der
Entscheidung nicht verglichen werden konnte, sollte im Kopf stehen, falls es dort noch fehlt. `KtnFwG`, `NOeFwG`, `OoeFwG`,
`StmkFwG`, `VbgFwG` enthalten nur Dienstpflichten, keinen Kostenersatz: kein Widerspruch möglich.

## Frage 4: Jagd, Verweigerungsgründe und Rechtsprechung

* Verurteilungen und Tilgung: K1-4 (Salzburg); Kärnten lit a mit Tilgung und Prognose in der Tatsache `litA`; Wien Tilgung in
  der Eingabe. Waffenverbot: Kärnten in § 38 Abs 1 lit i erfasst, Salzburg s. K3-2.
* § 37 Abs 4 lit b K-JG: Hauptlesart (Prognose nur beim Wiederholungs- und Waffengesetzfall) und Gegenlesarten sind mit
  Trennungssätzen geführt. Keine Beanstandung.
* VwGH-Treffer (`--anzahl 50`, Normen und Suchworte) angesehen. Nicht ausgewertet waren: Ra 2019/03/0151 (Entziehung ohne
  Strafcharakter), 2010/03/0032 (wie 2011/03/0067 X01), 2003/03/0035 X04 (Unionsrecht), 87/03/0041 (wie 87/03/0038),
  AW 2004/03/0026 (Disziplinarstrafe), 85/03/0128 (Verzicht, Mitgliedschaft), 0639/68 (Pächterpflicht, Gesetz 1961), 2047/75
  und 1420/66 (Gesetz 1946; 1420/66: keine Beschränkung der Verweigerung auf besonders schwere Fälle, Verjährung nach § 31
  VStG gilt für den Entzug nicht). Keine ändert ein Modellergebnis.
* 99/03/0407 (§ 44 Abs 1 Z 2, geistige Mängel) und 96/03/0371 (Z 5, Bindung an das Ehrengericht) haben Volltexte im RIS; der
  Kopf sagt, sie seien nicht gelesen. 96/03/0371 stützt Z 5 und könnte genannt werden.

## Frage 5: Zeiträume an den Grenztagen

Nachgerechnet: Wien 2. 2. 2026 + 28/56 Tage = 2. 3./30. 3.; 27. 11. + 28 = 25. 12. (dann `offen` am 28. 12.); Tirol 30. 11.
2026 + 3 Monate = 28. 2. 2027 (Sonntag, 1. 3. `offen`); Salzburg 14./25. 3. 2026 und 26. 12. 2026; Burgenland 10. 6. 2027,
24. 6. 2026, 25. 12. 2026. Alle passen. Ohne Rechnung sind die Jagdfristen (K3-1).

## A bis E

* **A, Übergangsrecht:** Tirol ohne Übergangsbestimmungen (ausgewiesen); Salzburg FwG § 44 und JG §§ 161, 164, Kärnten
  Anlage 1, Burgenland §§ 88, 89 stimmen mit den Angaben überein. Lücke: K3-3.
* **B:** K2-1, K3-4, K4-4 bis K4-6. Gleiche Satznamen in verschiedenen Namensräumen kommen im Projekt vielfach vor; nicht
  gewertet.
* **C:** Zitierte Rechtssätze entsprechen den Wiedergaben (Ra 2020/03/0128 L01 bis L03, Ra 2023/03/0081, Ra 2021/03/0157,
  86/03/0171, 96/20/0405, 2003/03/0035, 2011/03/0067, 2000/03/0154, 81/03/0201, 87/03/0038, 2012/06/0172, KLVwG-1467/7/2020).
  2012/06/0172 entscheidet darüber hinaus, dass der Kostenersatz nach dem FWG 1994 ein zivilrechtlicher Anspruch ist
  (ordentliche Gerichte); das könnte der Kopf dazusagen.
* **D:** Kein lokaler Pfad, kein Privatname im Diff gefunden. `CORRECTIONS.md`: nur neue Module, kein geändertes Ergebnis.
  Keines der sieben Gesetze hat eine Gesetzesseite (nach AGENTS.md bei Landesgesetzen zulässig, die Tabelle zeigt sie ohne
  Link; nachholbar mit `gesetze_gliederung.py`).
* **E:** `stellen.py --streng`: 0 Fehler. `hinweise.py`: 5 Fehler im Bestand, kein Treffer in den geprüften Verzeichnissen.
  `zitate.py --offline` (geänderte Dateien): OK, aber Dokumente ohne Zwischenspeicher bleiben ungeprüft. `zitate_gate.py`,
  `check_sources.sh --ohne-tests`, `kernlogik.py`: ohne Fehler.

## Nicht geprüft

* Kein Bau, keine Beweise nachgerechnet (vorgegeben), keine Mutation.
* Lean-Zitate nur gegen die Gesamtfassung vom 22. 12. 2026 gelesen, nicht gegen die Dokumentnummern aus `stand/`.
* Volltexte zu 83/05/0009 und 86/03/0171 (nicht abrufbar); von den LVwG-Entscheidungen Kärnten nur Stichproben.
* „Nichts gefunden“-Vermerke zur Feuerwehr: Stichprobe beim VwGH mit vier Suchwortabfragen (Tirol, Salzburg, Burgenland); der
  einzige inhaltliche Treffer, 2002/06/0036 (FeuerwehrG Tir 2001 § 8), betrifft keine modellierte Bestimmung. OGH nicht neu
  gesucht. Landesverwaltungsgericht Wien zur Jagdkarte nur mit einer Abfrage.
* Die Verfassungs- und Waffenrechtsnormen, auf die die Jagdgesetze verweisen (außer Tilgungsgesetz § 1).
* Darstellung der Webseite (nicht gebaut).
