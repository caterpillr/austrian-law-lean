# Review: Feuerwehrgesetze Steiermark und Kärnten (Vertiefung), 25. Dezember 2026

Gegenstand: `AustrianLawLean/StmkFwG/{Mitglieder,Pflichten}.lean`, `AustrianLawLean/KtnFwG/{Mitglieder,Pflichten}.lean`
und die Steiermark- und Kärnten-Fragen in `AustrianLawLean/Fragen/FeuerwehrVertiefung.lean`. Inoffiziell, keine
Rechtsauskunft.

Verfahren: Zuerst Gesetzestext (geltende und frühere Fassungen), Fragesätze und Signaturen gelesen und eigene Antworten
und Grenztage notiert, danach den Code. Die vier Fragen (Brand bei grober Fahrlässigkeit, Ausscheiden des Kommandanten,
Jugendgruppe mit zehn Jahren, grundloses Ausrücken) sind im Ergebnis gleich beantwortet. Die Beispiele zu den Funden 2,
5, 6, 7, 13 und 21 wurden mit `#eval` nachgerechnet; die übrigen sind am Code abgelesen.

Klasse 1: falsches Ergebnis. Klasse 2: irreführend. Klasse 3: klein, Prosa.

## Klasse 1

### 1. Kärnten: Ab 20 Mitgliedern wird weiter ein Hauptwohnsitz in der Gemeinde verlangt
`KtnFwG/Mitglieder.lean`, `wohnsitzErfuellt`, `Bewerber`, `aufnahme`.

§ 8 Abs 5 K-FWG 2021: „… ist bei weiteren Bewerbern Aufnahmevoraussetzung entweder der **Wohnsitz** in der Gemeinde oder
in einer angrenzenden Gemeinde.“ Abs 2 Z 1 verlangt dagegen den **Hauptwohnsitz** („soweit Abs. 5 nicht anderes
bestimmt“).

Beispiel: 25 Mitglieder mit Hauptwohnsitz; der Bewerber hat in der Gemeinde einen Nebenwohnsitz, den Hauptwohnsitz in
einer nicht angrenzenden Gemeinde. Nach dem Text genügt der Wohnsitz; das Modell kennt das Merkmal nicht und gibt `nein`.

Vorschlag: eigenes Feld `wohnsitzGemeinde`; Bedingung
`hauptwohnsitz || (20 ≤ n && (wohnsitzGemeinde || wohnsitzAngrenzend))`; Grenzbeispiel mit 19 und 20.

### 2. Steiermark: Landeskommandant wählbar ohne laufende Funktion
`StmkFwG/Mitglieder.lean`, `waehlbarLandeskommandant`.

§ 33 Abs 3 StFWG: „… aktive Feuerwehrmitglieder, welche seit insgesamt mindestens fünf Jahren die Funktion des
Bereichsfeuerwehrkommandanten und/oder des Bereichsfeuerwehrkommandantstellvertreters **innehaben** …“. Anders als in
§§ 32 Abs 3 und 32a Abs 3 gibt es kein „oder in der vorangegangenen Wahlperiode“.

Beispiel: Ein früherer Bereichskommandant mit fünf Jahren, der die Funktion nicht mehr hat:
`waehlbarLandeskommandant false true 5 false ⟨2028,7,1⟩ = some .ja`. Nach dem Text nein.

Vorschlag: Eingabe `bereichsfunktionJetzt : Bool` und Doc-Kommentar mit „derzeit“; Gegenbeispiel.

### 3. Steiermark: Entschädigung auch ohne Einsatz
`StmkFwG/Pflichten.lean`, `entschaedigungsSchuldner`.

§ 39 Abs 2: Ersatz nur für Verdienstentgang und Sachschaden, „den sie bei **Einsätzen im Sinne des § 2 Abs. 1 und 3**
erlitten haben“. Nach § 2 Abs 4 sind Tätigkeiten nach Abs 2 (Übungen, Ausbildung) Einsatztätigkeiten nur
„gleichgestellt“ und in § 39 Abs 2 nicht genannt. Die Funktion hat keine Eingabe dafür.

Beispiel: Verdienstentgang wegen einer Übung: `entschaedigungsSchuldner true false false = some .gemeindeDesEinsatzes`,
also scheinbar ein Anspruch gegen die Gemeinde.

Vorschlag: Eingabe `einsatzNachAbs1Oder3 : Bool` (wie `einsatz` in `verdienstentgangAnspruch` für Kärnten), sonst `none`;
im Prüfblatt § 2 nicht mehr als „ohne Wirkung“ führen.

### 4. Steiermark: Ausschlüsse vom passiven Wahlrecht fehlen und sind nicht ausgewiesen
`StmkFwG/Mitglieder.lean`, `waehlbarKommandant`, `waehlbarUeberoertlich`, `waehlbarLandeskommandant`.

* § 30 Abs 3 letzter Satz: Wer die Nachholfrist versäumt hat, ist „bei der Ersatzwahl für diese Funktion … passiv nicht
  wahlberechtigt“.
* § 41 Abs 2: Nach der Entlassung aus der Funktion ist in der Ersatzwahl „eine Kandidatur durch die entlassene Person
  ausgeschlossen“.
* § 26 Abs 6 Satz 3 (Nichtannahme) steht unter „Nicht modelliert“, die beiden anderen nicht.

Beispiel: Ein entlassener Kommandant, der sonst alles erfüllt, ergibt in der Ersatzwahl `some .ja`.

Vorschlag: Eingabe `inDieserWahlAusgeschlossen : Bool` (alle drei Fälle) oder die drei Fälle im Kopf und in den
Doc-Kommentaren ausdrücklich nennen. Im Prüfblatt ist § 41 zu Unrecht „ohne Wirkung“.

### 5. Steiermark: nicht einberufene Versammlung gilt als beschlussfähig
`StmkFwG/Mitglieder.lean`, `beschlussfaehig`.

§ 26 Abs 4: beschlussfähig, „wenn sie den Bestimmungen gemäß einberufen wurde und …“; die „weitere Wahlversammlung“ nach
der halben Stunde setzt diese Versammlung voraus.

Beispiel: `beschlussfaehig false 40 0 true ⟨2027,1,1⟩ = some true`.

Vorschlag: `einberufen && (weitereNachWartezeit || decide (…))`; Grenzbeispiel.

### 6. Steiermark: Altersgrenzen 65 und 70 sind am Vortag `offen`, obwohl beide Lesarten gleich ausgehen
`StmkFwG/Mitglieder.lean`, `unter70`, `betriebsaufnahme`, `funktionErloschenDurchAlter`, `funktionErloschen`, Kopf
„Lesarten“.

Die Lesarten in `Grundlagen.Vollendung` sind für Regeln gebaut, die an Monat oder Jahr anknüpfen. Hier wird tagesgenau
verglichen: Nach „mit Ablauf des Vortags“ ist das Lebensjahr während des Vortags noch nicht vollendet, nach „am
Geburtstag“ auch nicht; am Geburtstag ist es nach beiden vollendet. Es gibt also keinen offenen Tag (ebenso § 903 ABGB
für das Alter 15, das das Modell richtig behandelt).

Nachgerechnet:
* geboren 10. 5. 1962: `funktionErloschenDurchAlter` am 9. 5. 2027 `offen` (richtig: `nein`), am 10. 5. `ja`.
* geboren 10. 5. 1957: `unter70` am 9. 5. 2027 `offen` (richtig: `ja`), am 10. 5. `nein`.

Die Doc-Kommentare und der Kopf sagen außerdem, offen sei „am Geburtstag“; der Satz `alter65_grenzen` beweist das
Gegenteil.

Vorschlag: mit `Datum.vollendetAmAnfang` rechnen (am Geburtstag erreicht), Kopf, Doc-Kommentare, `alter65_grenzen` und
Prüfblatt anpassen. Dieselbe Bauart in den anderen Ländermodulen nachsehen (dort nicht geprüft).

## Klasse 2

### 7. Steiermark: Übermittlungsfrist folgt nicht der Lesart im Kopf
`StmkFwG/Mitglieder.lean`, Kopf „Lesarten“, `uebermittlungRechtzeitig`, `uebermittlung_grenzen`.

Der Kopf sagt für § 26 Abs 2, 2a **und 3a**: Liegt die Handlung zwischen dem rechnerischen Tag und dem vorangehenden
Werktag, ist das Ergebnis `offen`. Die Funktion für Abs 3a kennt keine freien Tage.

Beispiel: Wahltag Mittwoch, 10. März 2027; der rechnerische Tag ist Sonntag, der 7. März. Samstag, 6. März, ergibt
`some .ja`, nach der Lesart wäre es `offen`.

Vorschlag: Freie Tage wie in `rueckwaerts` behandeln oder den Kopf auf Abs 2 und 2a beschränken und begründen, warum die
Stundenfrist nicht verschoben wird.

### 8. Steiermark: „anderes Gesetz“ ergibt „keine Ersatzpflicht“
`StmkFwG/Pflichten.lean`, `ersatzAbs1`, `ersatzpflicht`.

§ 37 Abs 1: „Soweit gesetzlich nichts anderes festgelegt ist“. Legt ein anderes Gesetz die Kosten fest, sagt § 37 nicht,
dass die Person nichts zahlt; das andere Gesetz kann gerade eine Pflicht anordnen.

Beispiel: `ersatzpflicht ⟨true,.nein,.nein,.nein,true,.nein,.nein⟩ ⟨2027,1,1⟩ = some .nein`.

Vorschlag: bei `anderesGesetz` (und ohne Pflicht nach Abs 2) `none` oder `offen`; sonst den Namen auf „nach § 37“
einschränken und im Doc-Kommentar sagen.

### 9. Kärnten: „soweit“ anderweitig getragen wird als Ganz oder gar nicht gerechnet
`KtnFwG/Pflichten.lean`, `verdienstentgangAnspruch`.

§ 31 Abs 1: „… zu ersetzen, **soweit** dieser nicht vom Bund, dem Land oder den Gemeinden getragen wird.“ Trägt eine
Stelle nur die Hälfte, bleibt für den Rest ein Anspruch; wer `anderweitigGetragen = true` eingibt, bekommt `false`.

Vorschlag: Eingabe `vollAnderweitigGetragen` mit Hinweis im Doc-Kommentar, oder Beträge in Cent (Rest).

### 10. Steiermark: Kandidatur „gültig“ ohne die Voraussetzung des Abs 2b
`StmkFwG/Mitglieder.lean`, `kandidaturGueltig`, Kopf „Nicht modelliert“.

§ 26 Abs 2b: „**Voraussetzung für die Kandidatur ist**, dass kein Wahlausschließungsgrund im Sinne des § 30 Abs. 3 Z 3
vorliegt, was anlässlich der Kandidatur zu belegen ist.“ Der Kopf führt Abs 2b als „(Beleg)“, es ist aber zuerst eine
Voraussetzung. Ein ungetilgt Verurteilter erhält `some .ja`.

Vorschlag: Eingabe ergänzen oder die Funktion und den Doc-Kommentar ausdrücklich auf Form, Unterstützung und Frist
beschränken.

### 11. Verlust der Funktion aus anderen Gründen fehlt
* Kärnten, § 59 Abs 6: „Mit dem Verlust der Wählbarkeit ist das Ausscheiden aus der Funktion verbunden.“ Weder
  modelliert noch unter „Nicht modelliert“ (`KtnFwG/Mitglieder.lean`).
* Steiermark, `funktionErloschen`: `some .nein` auch dann, wenn die Funktion nach § 30 Abs 3 Z 4 (Nachholfrist),
  § 26 Abs 1 Satz 6 (dritte Funktion), § 27 Abs 3 (Enthebung) oder § 41 Abs 2 (Entlassung) weg ist.

Vorschlag: Doc-Kommentar „nur die Gründe des § 27 Abs 1; `nein` heißt nicht, dass die Funktion besteht“; § 59 Abs 6 im
Kopf nennen.

### 12. Kärnten: Fristbeginn ohne vorbeugende Maßnahmen beschrieben
`KtnFwG/Mitglieder.lean`, `Verurteilung.fristBeginn`, `schliesstAus`.

§ 8 Abs 2 Z 3: Die Frist beginnt, sobald die Strafe vollstreckt ist „**und** mit Freiheitsentziehung verbundene
vorbeugende Maßnahmen vollzogen oder weggefallen sind“. Das Feld nennt nur die Vollstreckung (und die Anrechnung der
Vorhaft); wer danach ausfüllt, erhält während einer Maßnahme zu früh „nicht ausgeschlossen“.

Vorschlag: den zweiten Teil in den Doc-Kommentar aufnehmen (`none`, solange die Maßnahme läuft). Den verschachtelten Satz
zum Widerruf im Doc-Kommentar von `schliesstAus` neu fassen.

## Klasse 3

13. „Die Funktionen mit Stichtag geben für frühere Tage `none`“ stimmt nicht: `KtnFwG.Mitglieder.aktivAb` hat keine
    Grenze (`aktivAb ⟨2015,3,1⟩ ⟨2016,3,2⟩ true false = true`), `jugendAlter` gibt `offen`, und
    `StmkFwG.Pflichten.antragsfristEnde ⟨2011,1,3⟩` liefert ein Datum vor dem Inkrafttreten.
14. Kärnten, Kopf: „Funktionen ohne Stichtag bilden Regeln ab, die seit dem 1. April 2021 unverändert sind“; für
    `wahlDurchfuehrbar`, `gewaehltErsterGang`, `misstrauenAusgesprochen`, `nachwahl` gilt erst der 1. Jänner 2022 (§ 75
    Abs 2).
15. Steiermark, Befund „Ein Jahr Unterschied“: nennt Abschnitt und Land mit; `wahljahr_getrennt` beweist nur
    Feuerwehr gegen Bereich. Satz ergänzen oder Befund kürzen.
16. `brand_ohne_verschulden`: „Ohne Verschulden“ sagt mehr als die Hypothesen (nur kein Vorsatz, keine grobe
    Fahrlässigkeit, hinreichender Grund).
17. `waehlbarKommandant` (Steiermark): Dass „kann abgesehen werden“ die Grundausbildung nicht erfasst, ist eine Lesart
    und gehört in den Kopf. Ebenso, dass das Alter 65 (§ 27 Abs 1) nicht als Wählbarkeitsvoraussetzung geprüft wird.
18. `verbleibMoeglich`: ohne Alter; ob die Grenze von 70 Jahren (§ 6 Abs 2) auch für verbleibende Ehemalige gilt, ist
    weder Eingabe noch ausgewiesen.
19. `schliesstAus`: die teilbedingte Nachsicht ist mit einem `Bool` nicht darstellbar; als offen ausweisen.
20. `widerrufMoeglich`: „mehr als sechs Monaten“ in ganzen Monaten; sechs Monate und ein Tag ergeben mit `6` die Antwort
    `false`. Im Feld „angefangene Monate“ verlangen oder Tage beziehungsweise Daten nehmen.
21. `ersatzwahlSpaetestens`: Das rechnerische Ende kann auf einen Sonntag fallen (23. September 2029 im Beispiel); ob
    verschoben wird, ist nicht als Lesart genannt.
22. `unentgeltlich` („Nur der Einsatz von Hubschraubern …“) und `kostenersatzPflicht` (`nein` bei bloßem Verschulden):
    Bei beiden dazusagen, dass Ansprüche nach § 28 Abs 5 daneben bestehen (`schadenersatzBleibt`).

## Prüfblatt und Rechtsprechung

Stichprobe „ohne Wirkung“:
* Steiermark: § 2 (wirkt: Fund 3), § 8 (ohne Wirkung auf die modellierten Funktionen; die Altersgrenze 65 für Zugs- und
  Gruppenkommandanten in Abs 8 ist nicht modelliert), § 41 (wirkt: Funde 4 und 11).
* Kärnten: § 6, § 24, § 58: für die modellierten Ergebnisse ohne Wirkung.

Abfrage Kärnten wiederholt (LVwG, Entscheidungstexte, „K-FWG“ und „Kärntner Feuerwehrgesetz“): 4 und 5 Treffer,
zusammen 5, wie angegeben. KLVwG-76/16/2026 vom 24. Juli 2026 gelesen: Ausschluss wegen heimlicher Tonaufnahmen im
Aufenthaltsraum als schwerwiegender Grund nach § 10 Abs 2 bestätigt; die Wiedergabe im Modulkopf trifft zu. Die übrigen
Gerichtszweige und die steirischen Abfragen wurden nicht wiederholt.

Art II Abs 4 LGBl Nr 53/2025 (§ 28 gilt für Hilfeleistungen nach dem Inkrafttreten) passt zum Stichtag 1. August 2025;
ein Hinweis darauf im Kopf von `KtnFwG/Pflichten.lean` wäre nützlich.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | `Bewerber.wohnsitzGemeinde` ergänzt; ab 20 Mitgliedern genügt ein Wohnsitz in der Gemeinde oder angrenzend; Grenzfälle in `aufnahme_beispiele_ktn`. |
| 2 | `waehlbarLandeskommandant` verlangt die derzeit innegehabte Bereichsfunktion (`bereichsfunktionJetzt`), mit Gegenbeispiel. |
| 3 | `entschaedigungsSchuldner` hat die Eingabe `einsatzNachAbs1Oder3`; ohne sie kein Anspruch (`none`). |
| 4 | `Werber.ausgeschlossenInDieserWahl` und ein Parameter beim Landeskommandanten (§ 26 Abs 6, § 30 Abs 3, § 41 Abs 2), mit Beispielen. |
| 5 | `beschlussfaehig` verlangt die ordnungsgemäße Einberufung auch für die weitere Versammlung. |
| 6 | `unter70` und `funktionErloschenDurchAlter` rechnen tagesgenau (ab dem Geburtstag vollendet); Lesart, Doc-Kommentare und `alter65_grenzen` angepasst. Die anderen neuen Ländermodule verwenden diese Bauart nicht. |
| 7 | `uebermittlungRechtzeitig` behandelt freie Tage wie `rueckwaerts`; `uebermittlung_grenzen` angepasst. |
| 8 | Bei anderer gesetzlicher Regelung ist § 37 Abs 1 `offen`; Abs 2 bleibt. |
| 9 | Eingabe heißt `vollAnderweitigGetragen`; teilweise Deckung im Doc-Kommentar. |
| 10 | `kandidaturGueltig` prüft den Ausschließungsgrund (§ 26 Abs 2b), mit Beispiel. |
| 11 | § 59 Abs 6 unter „Nicht modelliert“; Doc-Kommentar von `funktionErloschen` auf die Gründe des § 27 Abs 1 beschränkt. |
| 12 | Doc-Kommentar von `fristBeginn` um die vorbeugenden Maßnahmen ergänzt; `schliesstAus` neu gefasst. |
| 13 | `aktivAb` und `antragsfristEnde` geben vor dem Inkrafttreten `none`; `jugendAlter` steht im Kopf als `offen`. |
| 14 | Kopf nennt für den Wahlabschnitt den 1. Jänner 2022. |
| 15 | Satz `wahljahr_paare` ergänzt, Befund verweist darauf. |
| 16 | Doc-Kommentar von `brand_ohne_verschulden` nennt genau die Hypothesen. |
| 17 | Beide Lesarten im Kopf. |
| 18 | Altersgrenze beim Verbleib (und § 8 Abs 8) unter „Nicht modelliert“. |
| 19 | Teilbedingte Nachsicht im Doc-Kommentar als nicht modelliert ausgewiesen. |
| 20 | Eingabe `angefangeneMonateUnterVier`, Zählweise im Doc-Kommentar. |
| 21 | Lesart im Kopf: rechnerischer Tag, keine Verschiebung. |
| 22 | Beide Doc-Kommentare nennen die daneben bestehenden Ansprüche (`schadenersatzBleibt`). |

Der Hinweis zu Art II Abs 4 LGBl. Nr. 53/2025 wurde nicht übernommen; der Stichtag ist derselbe.
