# Review PR #1590: Saatgutgesetz 1997 und Düngemittelgesetz 2021

Unabhängige Durchsicht, nur gelesen (nichts gebaut, keine Mutation, kein Gate). Inoffiziell, keine Rechtsauskunft.

| K1 | K2 | K3 | K4 |
| --- | --- | --- | --- |
| 0 | 4 | 5 | 5 |

**Vor dem Merge beheben:** Befunde 1 bis 5 (alle vier K2 und die Meldepflicht-Zeile). Die übrigen sind empfohlen.

## K2

**1. Postlauf: `verspaetet` und „Nein“ ohne Aufgabetag** (`SaatG/Sortenzulassung.lean`, `antragAusgang`, `ausgang`/`einwendungAusgang`; `Fragen/SaatgutDuenger.lean`, `frage_saatgut_verlaengerung`).
§ 60 Abs 3: „Der Antrag ist spätestens zwei Jahre vor Ablauf der Sortenzulassung beim Bundesamt für Ernährungssicherheit einzubringen.“
Die Funktionen kennen nur den Tag des Eingangs und geben danach sicher `verspaetet`. Der Kopf sagt selbst, ob die rechtzeitige Aufgabe zur Post genügt (§ 33 Abs 3 AVG), sei nicht geprüft. Die Frage antwortet trotzdem „Nein“ zum Eingang am 3. Jänner 2035 und hängt an, das Aufgabedatum „wurde nicht geprüft“. Ein zur Frist aufgegebener Antrag kann dann rechtzeitig sein. Der Satz redet außerdem über das Modell.
Vorschlag: Aufgabetag als Eingabe (`Option`); nach dem Ende `offen`, wenn die Aufgabe rechtzeitig oder unbekannt ist. Oder § 33 Abs 3 AVG prüfen und rechnen. Frage: „Das hängt davon ab, wann Sie ihn zur Post gegeben haben.“

**2. Meldepflicht ohne „im geschäftlichen Verkehr“** (`DuengMG/Zulassung.lean`, `meldungVorAufnahme`, `meldungStrafbar`).
§ 16 Satz 1: „Wer beabsichtigt, im geschäftlichen Verkehr Düngeprodukte in Verkehr zu bringen, hat dies vor Aufnahme der Tätigkeit der Behörde …“
`meldungStrafbar false d none` gibt `ja`, ohne dass der geschäftliche Verkehr Eingabe oder genannte Annahme ist (genannt sind nur § 1 Abs 5 und „tatsächlich aufgenommen“). Damit folgt `ja` aus einem unvollständigen Tatbestand, etwa für eine private Abgabe.
Vorschlag: Parameter `geschaeftlich` (ohne Vorgabewert; verneint dann nicht strafbar). In `frage_duenger_meldung`: „Sie beginnen … geschäftlich Dünger zu verkaufen“.

**3. Übergangsrecht: „nicht gelesen“, obwohl lesbar; §§ 74 bis 76 gelten seit 20. Juli 2002 nicht mehr** (`Sortenzulassung.lean`, Kopf und `endeOhneVerlaengerung`).
Das RIS führt sie mit Fassungsdatum 1998 (`NOR12140894` bis `NOR12140896`, außer Kraft mit Ablauf des 19. Juli 2002); in der geltenden Liste fehlen sie. Inhalt:
- § 74 Abs 1 und 2: Die eingetragenen Altsorten „gelten als zugelassene Sorten“; „Die Zulassung gilt bis zum 31. Dezember des vierten Jahres nach Inkrafttreten dieses Bundesgesetzes.“ (also 31. Dezember 2001).
- § 75: Anhängige Anträge werden nach diesem Gesetz erledigt.
- § 76: Bescheide gelten weiter, Abverkauf alter Kennzeichnung zwei Jahre.

Für Zulassungen ab 1998 ändern sie **kein Ergebnis**. Der genannte Grund für `none` trägt aber nicht: Eine Zulassung nach dem neuen Gesetz im 2. Halbjahr 1997 endet nach § 59 Abs 1 am 31. Dezember 2007, das Modell gibt `none`.
Vorschlag: Kopf berichtigen (gelesen, aufgehoben, § 74 Abs 2 nennen); Grenze bei 1997 mit Tagesdatum ab 1. Juli 1997 oder den Grund für 1997 ehrlich nennen.

**4. `subsidiaritaet`: `ja` als „§ 71 gilt“** (`SaatG/Strafen.lean`).
§ 71 Abs 1: „Sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Bestimmungen mit strengerer Strafe bedroht ist, …“
Der Docstring sagt „`ja`, wenn § 71 hier gilt“. Geprüft ist nur, dass er nicht verdrängt wird; ob ein Tatbestand erfüllt ist, bleibt offen.
Vorschlag: „`ja`: § 71 wird nicht verdrängt; der Tatbestand ist damit nicht festgestellt.“

## K3

**5. Übersichtsseiten: „keine Zeile“ hält nicht.** § 16 DMG trifft auch kleine Betriebe (Gärtnerei, Hofladen mit Kompost, Pflanzenerde, Wurmhumus): § 2 Abs 1 Z 6 zählt Kultursubstrate und Wirtschaftsdünger zu den Düngeprodukten, Z 8 auch die unentgeltliche Abgabe im geschäftlichen Verkehr. Das ist eine Meldepflicht im Sinn von PAKET.md § 6, mit bis zu 4 000 € Strafe (§ 19 Abs 1 Z 2).
Vorschläge (höchstens fünf):
1. Meldepflichten: §§ 16, 19 Abs 1 Z 2 DMG, vor Aufnahme, mit Ausnahmen des § 1 Abs 5 (nötig).
2. Fristen: § 60 Abs 3 SaatG, Verlängerung spätestens zwei Jahre vor Ablauf (kleine Erhaltungszüchter).
3. Fristen: § 55 Abs 1 SaatG, Einwendung, „jedermann“, drei Monate (selten; vertretbar wegzulassen).
4. Frage statt Zeile: Saatguttausch unter Privaten. „Inverkehrbringen“ verlangt Vorrätighalten zum Verkauf, Feilhalten, Verkaufen oder Überlassen im geschäftlichen Verkehr (§ 2 Abs 2 SaatG); Ausnahmen in Abs 3 mitprüfen.
5. Frage: Erhaltungssorten als pflanzengenetische Ressource (§ 7 Z 8, § 5 Abs 4 Z 2 SaatG). Nachbau steht nicht in diesen Gesetzen und wurde nicht geprüft.

Beträge-Seite: Die Höchststrafen gehören nach dem Zuschnitt der Seite (jährliche Euro-Beträge) nicht hinein.

**6. § 9 Abs 5 Satz 3 nicht gerechnet, aber mit `@key`** (`zulassungsEnde`). „Die Zulassung erlischt mit dem Ablauf der festgesetzten Frist, spätestens jedoch nach zehn Jahren.“ Bei zwölf Jahren kommt `unzulaessig`, obwohl der Satz das Ende nennt. Vorschlag: Ende nach zehn Jahren ausgeben (eigener Ausgang), sonst `@key …/satz3` streichen. Die Eingabe in ganzen Jahren schließt zudem Befristungen in Monaten oder auf ein Datum aus.

**7. § 60 Abs 4 mit zu schwachem Grund** („Weitergelten bis zur rechtskräftigen Erledigung; kein Datum“). Der Satz hat eine eigene Rechtsfolge und verschiebt das Ende. Vorschlag: Eingabe „Verlängerungsantrag anhängig“; dann kein festes Ende. Ebenso modellierbar: § 71 Abs 3 (zwei Jahre Verfolgungsverjährung; im Repository gibt es Vorbilder in anderen Strafen-Modulen) und § 72 (Verfall mit zwei Ausnahmen, „kein Einfluss auf den Betrag“ ist kein Grund).

**8. Einwendung Frühjahr 2020: `offen` ohne obere Grenze** (`einwendungAusgang`). Bei Veröffentlichung am 15. Jänner 2020 ist auch ein Eingang 2025 `offen`. Selbst bei Neubeginn am 1. Mai 2020 wäre die Dreimonatsfrist im August 2020 abgelaufen. Vorschlag: danach `verspaetet` (mit Werktagsregel).

**9. § 9 Abs 6 als „eigenes Verfahren“ weggelassen.** „Die Zulassung ist von Amts wegen … abzuändern oder aufzuheben, wenn den Zulassungsvoraussetzungen nicht mehr entsprochen wird.“ Das ist eine Pflicht mit Tatbestand. Zusammen mit `zulassungPflicht` leicht zu ergänzen.

## K4

10. `frage_saatgut_strafe`: „weil Sie genetisch verändertes Saatgut verkauft haben“ klingt, als sei jeder Verkauf verboten. § 5 Abs 6 verlangt das Inverkehrbringen „nach den gentechnikrechtlichen Vorschriften“; strafbar ist es „entgegen § 5 Abs. 6“. Vorschlag: „… ohne die gentechnikrechtlichen Vorschriften einzuhalten“.
11. `frage_saatgut_verlaengerung`: Personenkreis fehlt. Den Antrag stellt „der in die Sortenliste eingetragene Züchter“ (§ 60 Abs 1).
12. `site/beitraege/befunde/APneu.md`: „muss zwei Jahre vor ihrem Ablauf eingebracht sein“ → „spätestens zwei Jahre vor“; „Österreich“ fehlt; nicht nur Sonntag, auch Samstag und Feiertage.
13. `Sortenzulassung.lean`, `antragsfrist`: „Gilt für `ablaufJahr ≥ 2`“, die Funktion fängt kleinere Werte nicht ab (Nat-Abschneiden).
14. `SaatG/Strafen.lean`, „Rechtsprechung“: ECLI fehlen, das RIS führt sie: `ECLI:AT:VWGH:1999:1999070086.X00`, `ECLI:AT:VWGH:1999:1999070083.X00`.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `endeOhneVerlaengerung` | § 59 Abs 1 | stimmt („bis zum Ende des zehnten … Kalenderjahres“, keine Unterscheidung nach Kulturart); Vorbehalt Befund 3 |
| `antragsfrist`, `antragAusgang` | § 60 Abs 3 | Frist stimmt; Befund 1 |
| `verlaengerungZulaessig`, `endeNachVerlaengerung` | § 60 Abs 1 | stimmt („um jeweils höchstens zehn Jahre“); Ende zum 31. Dezember ist ausgewiesene Lesart; Befund 7 |
| `letzteAbgabe` | § 59 Abs 2, 3 | stimmt (Z 1 bis 3, „bis längstens 30. Juni des dritten Jahres“; Aufhebung `none`) |
| `einwendungsEnde`, `einwendungAusgang` | § 55 Abs 1 | „jedermann“, „drei Monate nach Veröffentlichung“ stimmt; Befunde 1, 8 |
| `Gruppe.hoechstbetrag` | § 71 Abs 1 Z 1, 2 | stimmt (14 530/21 800; 3 630/7 270; keine Mindeststrafe im Text) |
| `Tatbestand`, `gruppe` | § 71 Abs 1 lit | alle 24 Buchstaben stimmen |
| `hoechststrafe` | § 71 Abs 1 | stimmt ab 16. Juli 2004 |
| `subsidiaritaet` | § 71 Abs 1 Eingang | beide Alternativen; Befund 4 |
| `zulassungsEnde` | § 9 Abs 5 | Satz 1 stimmt; Befund 6 |
| `zulassungPflicht` | § 9 Abs 2 | stimmt (hinreichend, sonst `offen`) |
| `meldungVorAufnahme`, `meldungStrafbar` | §§ 16, 19 Abs 1 Z 2, 1 Abs 5 | „vor Aufnahme“, „nicht oder nicht rechtzeitig“, vier Ausnahmen stimmen; Befund 2 |
| `StrafZiffer.hoechstbetrag` | § 19 Abs 1 | stimmt (15 000, 4 000; kein Wiederholungsfall, keine Subsidiaritätsklausel) |
| `altzulassungInVerkehr` | § 22 Abs 2 | stimmt („bis 1. Jänner 2025“) |
| `egDuengemittelInVerkehr` | § 22 Abs 3 | stimmt („noch bis 15. Juli 2022 erstmalig“) |

## Sonstige Prüfungen

- **Zeitliche Geltung:** Vor der gelesenen Fassung `offen`, `none` oder `vorFassung`, kein `nein`. Die Übergangsdaten des § 22 sind heute und 2027 abgelaufen; die Funktionen geben dafür richtig `nein` (nur: nicht aufgrund der Altzulassung).
- **Ab 1. 1. 2027:** RIS-Liste beider Gesetze zum 2. Jänner 2027 gleich wie zum 30. Dezember 2026 (gleiche Dokumentnummern).
- **Altfassungen:** § 60 Abs 3 1997 „ein Jahr“, 2001 „zwei Jahre“; § 55 1997 mit gleichem Fristwortlaut. Wie im Kopf.
- **Rechtsprechung:** VwGH 99/07/0086 am Text geprüft (Aufhebung wegen Konsumtion, stimmt). VwGH 99/07/0083, BVwG W147 2147175-1 und W127 2304544-1 als Treffer mit passenden Normen und Daten gesehen.
- **Stichprobe „behoben“** (Nr 1, 2, 3, 9, 12, 16 der mitgelieferten Durchsicht): alle stehen im Code. Zu Nr 3 siehe Befund 3.
- **Werkzeuge:** `stellen.py --streng` 0 Fehler, 0 Warnungen; `stellen.py` 0 Fehler; `hinweise.py` 0/0; `zitate.py --offline` OK (3 Dokumente ohne Zwischenspeichertext); `kernlogik.py` 0 harte Verstöße; `doppelte-saetze.py` ohne Treffer in den neuen Modulen; `vorpruefung.py` ein Hinweis (Übersichtsseite, Befund 5).
- **`stand/`:** nur zwei neue Dateien, nichts verloren.

## Nicht geprüft

Bau, Mutation, Gate, Seitenbau; COVID-19-VwBG; §§ 33 AVG am Normtext; Verordnungen zu beiden Gesetzen; SaatG § 2 Abs 3 vollständig; LVwG LVwG-S-2079/001-2025; Aussagen der Köpfe zu erfolglosen Suchen.
