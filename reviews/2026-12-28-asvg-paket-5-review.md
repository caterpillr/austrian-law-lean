# Review: ASVG Paket 5 (§§ 59 bis 84e), Commit daa9744d9

Inoffiziell, keine Rechtsauskunft. Nur gelesen: kein Bau, kein Gate, keine Mutation.

**Zahl je Klasse: K1 5, K2 0, K3 4, K4 4.**

## K1: falsches Rechtsergebnis

### K1-1 § 60 Abs 1: RS0115819 falsch umgesetzt (`ASVG/Lohnabzug60.lean`, `nachzahlungAbzug`, `abzugZulaessig`; Frage; Befund)
Rechtssatz im Volltext: »Aus § 60 Abs 1 ASVG ergeben sich keinerlei Beschränkungen für den Abzug der auf nachzuzahlendes Entgelt entfallenden Sozialversicherungsbeträge. Was hingegen die dem Arbeitnehmer bereits zugeflossenen Entgelte betrifft, kann vom nachzuzahlenden Entgelt nicht mehr als ein nicht periodenkongruenter […] Sozialversicherungsbeitrag in Abzug gebracht werden, und dieser eine Beitrag auch nur, wenn die nachträgliche Entrichtung nicht vom Dienstgeber verschuldet worden ist.«
Das Modell und der Dateikopf lassen den ersten Satz weg. Folge: Bei einer Lohnnachzahlung (etwa zwölf Monate Überstunden) sagt `nachzahlungAbzug` `nein`, sobald mehr als zwei Zeiträume betroffen sind, und bei Verschulden immer `nein`; `abzugZulaessig` sagt bei Verschulden nach der nächsten Zahlung ebenfalls `nein`. Richtig ist: Der auf das nachgezahlte Entgelt selbst entfallende Beitrag ist unbeschränkt abziehbar. So auch OGH 9 ObA 222/93 (24. 11. 1993): Wird mit der verspäteten Entgeltzahlung der darauf entfallende Anteil abgezogen, »kommt es zu keiner Belastung des laufenden Entgelts durch einen nicht periodenkongruent vorgenommenen Abzug«.
Außerdem: `nachzahlungAbzug .nein 0 L Z` verneint sogar den Abzug des laufenden Beitrags, und bei Verschulden widerspricht die Funktion `abzugZulaessig`, wenn noch rechtzeitig (nächste Zahlung) abgezogen wird.
Dasselbe steht falsch im neuen Punkt in `site/befunde.md` und in `frage_nachtraeglicher_abzug` („Auch ohne Verschulden … höchstens … zwei Lohnzeiträume“, „Sonst verliert er das Recht“).
Vorschlag: Eingabe, ob der Beitrag auf das gerade nachgezahlte Entgelt entfällt (dann `ja`); die Grenze und die Verschuldensfrage nur für bereits abzugsfrei ausgezahltes Entgelt. Frage und Befund anpassen.

### K1-2 § 68 Abs 1 Satz 2: verspätete Meldung kann die Frist verkürzen (`ASVG/Verjaehrung68.lean`, `fristbeginn`)
„so beginnt die Verjährungsfrist erst mit dem Tage der Meldung zu laufen.“ `.verspaetet am` liefert `am`, auch wenn `am` vor der Fälligkeit liegt (Anmeldefrist endet vor Arbeitsantritt, Fälligkeit erst am Monatsende). Beispiel: fällig 31. 1. 2026, verspätet gemeldet 5. 1. 2026: Am 20. 1. 2029 antwortet das Modell `nein`, obwohl die drei Jahre ab Fälligkeit noch laufen.
Vorschlag: der spätere der beiden Tage.

### K1-3 § 59 Abs 1: Zinssatz für Jahre bis 2016 falsch (`ASVG/Verzugszinsen59.lean`, `zinssatzBp`)
Die Funktion rechnet für jedes Jahr Basiszinssatz plus vier Punkte. Die Fassungen vom 1. 7. 2016 und 31. 12. 2016 (NOR40124929) nennen „acht Prozentpunkten“. Rückstände aus dieser Zeit erhalten den halben Aufschlag.
Vorschlag: Vorfassung samt Übergangsrecht rechnen oder davor `none`.

### K1-4 § 70 Abs 2 Satz 2: APG-Fall bei nicht ganzjähriger Versicherung (`ASVG/Rueckforderung69.lean`, `ueberschreitung`, `apgHoechstgrundlage`)
„die für die Erstattung maßgebliche Jahreshöchstbeitragsgrundlage – auf Antrag der versicherten Person – abweichend von § 12 Abs. 1 zweiter Satz APG aus der Summe der monatlichen Höchstbeitragsgrundlagen zu bilden.“ Ohne Antrag gilt für APG-Versicherte (ab Jahrgang 1955, also praktisch alle Erwerbstätigen) das 420fache der täglichen Höchstbeitragsgrundlage. `ueberschreitung` rechnet immer mit den Monaten, `pvErstattung` hängt ohne APG-Eingabe daran: bei Teiljahr ohne Antrag zu hohe Erstattung. `apgHoechstgrundlage` gibt in diesem Fall und beim ganzen Jahr `none`, obwohl § 12 Abs 1 APG die Zahl nennt.
Vorschlag: eine Funktion für die maßgebliche Grenze (APG, ganzes Jahr, Antrag), aus der die Überschreitung der Pensionsversicherung abgeleitet wird.

### K1-5 §§ 76, 76a: Grenzen nicht eingehalten (`ASVG/BeitraegeFreiwillig76.lean`)
* `herabgesetzteBgl`: § 76 Abs 2 erlaubt nur eine „niedrigeren als der im Abs. 1 Z 1 genannten Beitragsgrundlage“. `max (max beantragt z2) unterhalt` hat keine Obergrenze: beantragt 30 000 bei Z 1 = 24 956 liefert 30 000.
* `herabgesetzteBglWeiter .nein`: gibt die ermittelte Grundlage auch unter dem Mindestbetrag zurück; § 76a Abs 3: „darf … nicht unterschreiten“. Keine andere Funktion wendet den Mindestbetrag auf die ermittelte Grundlage an.

## K3: fehlende Prüfung

### K3-1 § 67a: keine Antwort vor dem 31. 12. 2025 (`Auftraggeberhaftung67a.haftungssatzProzent`)
Der Stichtag ist nur der Tag vor der Novelle, kein Rechtsereignis: eine Zahlung am 31. 12. 2025 ergibt 20 %, am 30. 12. 2025 nichts. Die Vorfassungen NOR40211045 (Stand 2020) und NOR40218979 nennen ebenfalls 20 %; § 821 ändert nur auf 32 % bei Überlassung. Außerdem sperrt der Stichtag nur Satz und Befreiung, die übrigen Regeln antworten ohne Datum.
Vorschlag: die Vorfassungen Absatz für Absatz lesen und ab ihrem Inkrafttreten (2009) 20 % rechnen.

### K3-2 § 76 Abs 1 Z 3: Der Zweifel trifft nicht zu, Jahreswerte fehlen
22,14 € ab 2013 mit den Aufwertungszahlen fortgeschrieben (1,028; 1,022; 1,027; 1,024; 1,024; …; 1,073) ergibt genau die Werte der Anm. 2: 2017 25,05 € … 2026 34,81 €, alle zehn Jahre. Die Fassung 2013 nennt 22,76 € (= 22,14 × 1,028). Anm. 2 gilt also für Z 2 und Z 3 (Selbstversicherte nach § 16 Abs 2a und 2b). Die Aussage in Modul und Paketbericht „Für Z 3 gibt es keine Werte“ ist zu streichen, die Werte sind zu rechnen.

### K3-3 Unvollständige Lagen
* § 68 Abs 1 Satz 5: Die Hemmung braucht ein Ende; ein noch anhängiges Verfahren („solange“) ist nicht eingebbar (anders `rueckforderungOffen` mit `Option`). Lässt man es weg, kommt fälschlich `nein`.
* §§ 59, 64: § 733 ASVG (verzugszinsenfreie Stundung und keine Eintreibung für Februar bis April 2020) wird weder gerechnet noch genannt.

### K3-4 Übersichtsseite Fristen: naheliegende Zeilen fehlen
* § 78 Abs 2 Satz 2: Höherversicherungsbeiträge zur Pensionsversicherung spätestens am 31. Dezember (schon gerechnet).
* § 68a Abs 1: Nachentrichtung verjährter Pensionsbeiträge beantragen bis zum Pensionsstichtag.
* § 64 Abs 3: Mahnung der Kasse, zwei Wochen ab Zustellung (kleine Betriebe, Selbstversicherte).

§ 69 Abs 5 (Anfrage der Kasse) und § 70 Abs 5 Satz 3 (Aufwertung im Karenzfall) sind zu Recht nachrangig.

## K4: Text

1. `frage_auftraggeberhaftung`: Es fehlen „gleichzeitig mit der Zahlung“ bei der Überweisung, dass erst nach erfolgloser Exekution oder Insolvenz gehaftet wird (Abs 2 Satz 3), und dass eine private Bauherrschaft, die nichts weitergibt, nicht so haftet. Die klare Antwort gehört an den Anfang.
2. `frage_wie_lange_nachfordern`: Unterbrechung durch Maßnahmen der Kasse (Frist läuft neu) und die zwei Jahre zur Einforderung fehlen.
3. `Lohnabzug60.zahlweise`: toter Parameter `_rechtsmittel`; `asvg_anordnungOhneAufschub61` gilt damit leer (`rfl`).
4. Paketbericht/Dateikopf: „im Volltext“ meint bei den RS-Nummern den Rechtssatztext; der Kopf von `Rueckforderung69` sagt „ab den Beitragsjahren 2019“, gerechnet werden nur 2026 und 2027.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `fristbeginn`, `verzugszinsenGeschuldet`, `geaenderterSatzBp`, `zinsgrundlageAbgerundet`, `nachlass` | § 59 | stimmt |
| `zinssatzBp` | § 59 Abs 1 | K1-3 |
| `abzugZulaessig`, `nachzahlungAbzug` | § 60 Abs 1 | K1-1 |
| `einzugsweg`, `sonderbeitragAbzugZulaessig`, `bekanntgabeErfuellt` | §§ 60, 61 | stimmt |
| `ausweisVollstaendig` bis `anfechtbarHoechstens` | §§ 64, 65 | stimmt |
| `solidarhaftungAus` bis `vertreterHaftungsbetrag` | § 67 | stimmt; nie Haftung aus dem Rückstand allein |
| `haftungshoechstbetrag`, `haftungEntfaellt` | § 67a | Rechnung stimmt, Zeitgrenze K3-1 |
| übrige Funktionen | §§ 67a, 67b, 67e | stimmt |
| `fristbeginn` | § 68 Abs 1 | K1-2 |
| `feststellungsJahre`, `fristende`, `einforderungNochMoeglich`, Pfandrecht, § 68a | §§ 68, 68a | stimmt (Hemmung K3-3) |
| `rueckforderungOffen`, `rueckforderungAusgeschlossen`, Abs 3, Abs 6 | § 69 | stimmt |
| `ueberschreitung`, `apgHoechstgrundlage` | § 70 | K1-4 |
| `pvErstattung`, Karenz, `kvErstattung`, `erstattungsfrist`, § 70b | §§ 70 bis 70b | stimmt |
| `herabgesetzteBgl`, `herabgesetzteBglWeiter` | §§ 76, 76a | K1-5 |
| übrige Funktionen, Jahreswerte Z 1, Z 2 | §§ 73a bis 79 | stimmt; Z 3 siehe K3-2 |

Fristen-Zeile zu § 69: stimmt. Übrige Fragen (zwei Jobs, Betriebsübernahme, Geschäftsführung, Mahnung, Zurückfordern) und der Befund zu § 67 Abs 10: kein Fund.
Werkzeuge: `stellen.py --streng` (acht Module) 0 Fehler; `hinweise.py --nur-fehler` 0 Fehler; `zitate.py` für fünf Module mit Rechtsprechung OK.

## Nicht geprüft

Kein Bau; `kernlogik.py`, `check_sources.sh` und die Testskripte nicht gelaufen. §§ 62, 63, 75, 75a, 79a bis 84e nur nach dem Bericht (Rahmen). Die übrigen Entscheidungen außer RS0115819 und 9 ObA 222/93 nicht inhaltlich nachgelesen. 2027er Höchstbeitragsgrundlage nur am Beleg im vorhandenen Modul (BGBl. II Nr. 386/2026 dort genannt).
