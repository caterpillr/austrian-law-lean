# Zweitreview: Oö. Sozialhilfegesetz 1998, Ersatz, Übergang, Verjährung, Rückerstattung, Kostenbeitrag, Heimanspruch, Kosten Dritter

Geprüft: §§ 9, 17 Abs 5, 27, 28, 45 bis 49, 51, 52, 61 und § 6 Abs 4 Oö. SHG (`OoeSHG/Anspruch.lean`, `Ersatz.lean`,
`Leistung.lean`, `Rueckerstattung.lean`, `Verjaehrung.lean`, `Fragen/SozialhilfeOberoesterreich.lean`). Zuerst Gesetzestext,
Fragen und Signaturen mit eigenen Antworten und Grenztagen, dann Vergleich mit dem Code; das erste Review wurde erst danach
gelesen. Keine Rechtsauskunft.

Grenztage (31. Dezember eines Verjährungsjahres, Kenntnis oder Fristende am Wochenende, Geburt am Monatsersten und am
29. Februar, Vortag und Tag des Geltungsbeginns) rechnet das Modell wie erwartet. Die Funde liegen bei der Rechtsprechung und
bei der Reichweite der Aussagen.

## Klasse 2 (Widerspruch zu Rechtstext oder Judikatur)

1. **§ 49 Abs 2: nicht festgesetzte Schadenersatzansprüche gehen im Modell über, nach dem OGH nicht.**
   `Ersatz.gehtUeber` (Zeile 267 ff.) behandelt `.schadenersatz` wie `.festgesetzt` (Zeile 272) und verlangt nur die Anzeige.
   Das Beispiel in Zeile 291 hält `some .ja` fest. OGH 28. 6. 2007, 2 Ob 39/07k
   (ECLI:AT:OGH0002:2007:0020OB00039.07K.0628.000): »Für einen Übergang von Schadenersatzansprüchen gemäß § 49 Abs 2 Oö SHG
   auf den Träger sozialer Hilfe ist gemäß Abs 1 dieser Bestimmung auch erforderlich, dass sie vertraglich oder gerichtlich
   festgesetzt sind.« Der Wortlaut von Abs 2 war damals im Kern derselbe (`LOO12009182`, nur ohne die geschlechtergerechte Form).
   Gegenbeispiel: Unfall, Schadenersatz noch nicht verglichen und nicht zugesprochen, Anzeige erstattet: Modell `ja`, OGH `nein`.
   Dazu OGH 30. 7. 2026, 5 Ob 10/25v (ECLI:AT:OGH0002:2026:0050OB00010.25V.0730.000): »Ein Unterhaltsanspruch, der in einem
   Vergleich nicht beziffert, sondern nur durch einen Prozentsatz des (betragsmäßig nicht angeführten) Nettoeinkommens
   angegeben ist, ist daher (noch) nicht iSd § 49 Abs 1 Oö SHG „festgesetzt“ und kann daher nicht Gegenstand einer Legalzession
   nach dieser Bestimmung sein.« Beide Entscheidungen fehlen im Modul.
   **Vorschlag:** `gehtUeber` bekommt für Schadenersatz die Voraussetzung `festgesetzt : Bool` (oder `.schadenersatz
   (festgesetzt : Bool)`); der Doc-Kommentar von `.festgesetzt` sagt „ziffernmäßig bestimmt, ein Bruchteilstitel genügt nicht“.
   Beispiel für den nicht festgesetzten Fall mit `some .nein`, beide Entscheidungen unter `## Rechtsprechung`. Unter
   `## Spannungen` gehört 2 Ob 39/07k als Gerichtsauslegung zum Wort „zustehen“ in Abs 2.

## Klasse 3 (fehlende Voraussetzung, nicht genannte Lesart, überzogene Prosa)

2. **§ 17 Abs 5: Rechtsanspruch ohne die allgemeinen Voraussetzungen.** `Leistung.rechtsanspruchHeim` gibt `some .ja`, wenn
   Z 1 bis 3 erfüllt sind. §§ 6 und 7 (persönliche Voraussetzungen, soziale Notlage) und § 17 Abs 1 (Betreuungsbedarf auf Grund
   einer Behinderung) sind weder Eingabe noch als Annahme genannt; `## Nicht modelliert` schweigt dazu.
   **Vorschlag:** Doc-Kommentar „`ja` nur unter der Annahme, dass §§ 6, 7 und 17 Abs 1 erfüllt sind“, und derselbe Punkt unter
   `## Nicht modelliert`.
3. **§ 45 ist bei Empfänger, Eltern und Übergang weiter nicht verbunden.** Seit dem ersten Review verbindet nur
   `angehoerigeSchuldet` die §§ 45 und 47. `empfaengerPflicht` gibt `some .ja` ohne Rechtsanspruch und ohne § 52 Abs 1; der
   Doc-Kommentar „Der Empfänger ersetzt, wenn …“ nennt das nicht. Ebenso `elternersatzCent` (dort steckt § 45 nur im Namen der
   Eingabe `ersatzfaehig`).
   **Vorschlag:** in beiden Doc-Kommentaren „nur der Grund nach § 46 bzw. der Betrag nach § 48; §§ 45 und 52 gesondert“.
4. **„Zahlen nie“ in den Doc-Kommentaren.** `grosseltern_enkel_nie` und `kinder_nie_fuer_heim` (Zeilen 178 ff.) sagen „zahlen
   nie“ und „Für das Heim der Eltern zahlen die Kinder nie“. Nach `gehtUeber … .festgesetzt` mit `stationaer = true` geht ein
   festgesetzter Anspruch gegen das Kind über. Befunde und Fragen wurden eingeschränkt, die Doc-Kommentare nicht. Außerdem
   beweisen die Sätze nur `≠ some .ja`, lassen also `offen` zu.
   **Vorschlag:** „als Angehörige nach § 47 Abs 1 nie (§ 49 bleibt)“; Sätze als `= some .nein` ab 2018.
5. **Sätze schwächer als ihr Doc-Kommentar.** `personenkreis_vor_2020` (`Anspruch.lean` 265) sagt „Vor 2020 keine Antwort“,
   beweist aber nur den 31. Dezember 2019. `eltern_ohne_leistungen` sagt „ist nichts zu ersetzen“, lässt aber `none` zu.
   **Vorschlag:** `∀ s, Datum.lt s giltAbAbs4 = true → personenkreis1819Am s p = none` und
   `¬ Datum.lt t giltAb = true → elternersatzCent t g j m h k 0 = some 0`.
6. **Postlauf: Die Lesart „AVG“ ist nur halb gerechnet.** `antragRechtzeitig` (§ 61 Abs 2 Z 1) und `anzeigeRechtzeitig` (§ 28
   Abs 1) lassen offen, ob das AVG gilt, sagen aber nicht, ob `antrag` und `anzeige` der Tag des Einlangens ist. Unter dem AVG
   zählt der Postlauf nicht (§ 33 Abs 3); ein rechtzeitig aufgegebener, später eingelangter Antrag bekommt im Modell `nein`.
   **Vorschlag:** beide Eingaben als „Tag des Einlangens“ bezeichnen und unter `## Lesarten` sagen, dass die Aufgabe zur Post
   (§ 33 Abs 3 AVG) nicht modelliert ist, ein `nein` also nur für persönlich oder elektronisch Eingebrachtes feststeht.

## Klasse 4 (kleinere Unschärfen)

7. **Rechtsprechungsabschnitte.** `Ersatz.lean` nennt §§ 45, 46, 47, 49, 52, aber nicht § 48 (2 VwGH-Rechtssätze, beide zur
   alten Schenkungsregel). Es fehlen VwGH 27. 3. 2012, 2010/10/0143 (ECLI:AT:VWGH:2012:2010100143.X02, was „hinreichend“ in § 46
   heißt, zum Vermögen ergangen) und zu § 707a Abs 2 ASVG VwGH 30. 1. 2019, Ra 2018/10/0100 (Kosten vor 2018 erfasst). Der
   VwGH-Rechtssatz 2006/10/0026 in `Leistung.lean` erging zu § 61 idF LGBl. 68/2002; das gehört dazu. Beim LVwG OÖ ist zu allen
   modellierten Paragraphen nichts zu finden (`judikatur "SHG OÖ 1998 §9/17/27/28/45/46/47/48/49/51/52/61" --gericht Lvwg`,
   je 0 Treffer, 25. Dezember 2026); das kann in die Köpfe.
8. **Sätze, die nur eine Definition entfalten**, stehen ohne den Vermerk „ausgewiesen“ als Schlüsselsätze in Modultabelle oder
   Befund: `existenz_sperrt`, `haerte_nachsicht`, `umzug_heim`, `heim_ohne_zusicherung`, `beratung_frei`, `ohne_ursache_keine`.
   **Vorschlag:** im Doc-Kommentar kennzeichnen.
9. **`folge (… heimhilfe …)` und „Heimhilfe folgt dem Umzug“** (`Rueckerstattung.lean` 84, 91): „Heimhilfe“ heißt im
   Sprachgebrauch die mobile Hilfe zu Hause, gemeint ist das Gegenteil, die Hilfe nach § 17 Abs 5 im Heim.
   **Vorschlag:** `heimHilfe17Abs5` oder `stationaerNach17Abs5`, Satz und Befund entsprechend.
10. `vor_2018_none` verwendet für alle Wertungen dieselbe Variable `w`, deckt also nicht jede Eingabe; drei Variablen genügen.
    `antrag_vier_monate` beweist einen vierten Fall (Beginn 7. März), den der Doc-Kommentar nicht nennt.

## Geprüft ohne Befund

* Wortlaut der §§ 9, 17, 27, 28, 45 bis 49, 51, 52, 61 gegen die Module; `§ 10` ist entfallen (`LOO40011499`), § 23 verweist auf
  das AVG.
* Die Antworten der Fragen gegen die eigenen Antworten.
* § 46: VwGH Ra 2018/10/0044 (Rechtslage im Entscheidungszeitpunkt) trägt die Lesart zum Entscheidungstag. Zu §§ 27, 28 und 51
  keine Rechtssätze beim VwGH gefunden.
* Nicht gelesen: die weiteren OGH-Entscheidungen zu § 47 Oö. SHG (10 Ob 54/12g, 8 Ob 126/03t, 6 Ob 237/03a, 6 Ob 8/03z,
  6 Ob 328/02g) und die Übergangsbestimmungen LGBl. Nr. 39/2018. Lean wurde nicht gebaut.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `Ersatz.Anspruchsart.schadenersatz` verlangt `festgesetzt`; neuer Satz `schadenersatz_nur_festgesetzt`; OGH 2 Ob 39/07k und 5 Ob 10/25v im Kopf (beide am Text geprüft), Eintrag unter `## Spannungen`, Zitat des § 49 Abs 1 vervollständigt. |
| 2 | Annahme (§§ 6, 7, 17 Abs 1) im Doc-Kommentar und unter „Nicht modelliert“. |
| 3 | Doc-Kommentare von `empfaengerPflicht` und `elternersatzCent` nennen §§ 45 und 52 als gesondert. |
| 4 | Doc-Kommentare auf § 47 Abs 1 eingeschränkt; Sätze beweisen ab 2018 `some .nein`. |
| 5 | `personenkreis_vor_2020` für jeden Stichtag, `eltern_ohne_leistungen` mit `some 0` ab 2018. |
| 6 | Eingaben als Tag des Einlangens bezeichnet, Postlauf als nicht modelliert genannt. |
| 7 | LVwG-Abfrage und Fassung zu 2006/10/0026 ergänzt; 2010/10/0143 (alte Rechtslage, Vermögen) nicht aufgenommen. |
| 8 | Entfaltungssätze als ausgewiesen gekennzeichnet, Schlüsselsätze der Modultabelle ersetzt. |
| 9 | Parameter heißt `stationaerNach17Abs5`. |
| 10 | Drei Wertungsvariablen in `vor_2018_none`, vierter Fall im Doc-Kommentar. |

## Nachtrag (Schlussdurchsicht, 26. Dezember 2026)

* **LGBl. Nr. 39/2018 gelesen** (RIS, authentische Fassung, ausgegeben am 30. Mai 2018): Die Novelle hat keine Übergangsbestimmung;
  Art. III ordnet nur das Inkrafttreten mit 1. Jänner 2018 an. Der Kopf von `Ersatz.lean` sagt das jetzt.
* **Falsches Beispiel in einer Antwort (Klasse 2):** `kind_heimkosten_oberoesterreich` nannte Ansprüche aus einem Übergabsvertrag als
  Beispiel für den Übergang nach § 49. Für laufende Ausgedingeleistungen gegen Kinder bei Hilfe im Heim schließt § 49 Abs 1 Satz 2
  das aus. Das Modell (`gehtUeber`, `.ausgedinge`) war richtig, der Antworttext ist berichtigt.
* **Reichweite der Fragen (Klasse 2):** „Sozialhilfe“ meint im Alltag meist die Hilfe zum Lebensunterhalt; für sie gilt das Oö.
  Sozialhilfe-Ausführungsgesetz mit eigenen Regeln (§§ 28 bis 34, etwa Rückerstattung ohne Verjährung, Ersatz aus Vermögen und
  Nachlass). Die Fragen nennen jetzt die Hilfe nach dem Oö. Sozialhilfegesetz, der Dateikopf die Abgrenzung.
