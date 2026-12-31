# Review: Bezüge der Landesverwaltungsrichter (Bgld §§ 24, 37a; Ktn § 24)

Stand 30. Dezember 2026. Geprüft: beide Module und die Fragen gegen den Gesetzestext, dazu K-DRG 1994 § 143 (LKT40013535) und
LBBG 2001 § 8 (LBG40017316) aus dem RIS. Kein `lake`, kein Code geändert. Salzburg ist im Diff nicht enthalten.

**Blinde Nachrechnung:** Staffelgrenzen, Rundung, Zulagen, Tabellen und Stichtage (31. 7./1. 8. 2027, 31. 8./1. 9. 2028) stimmen.
Fragen: Bgld Reihenfolge und Ktn Vizepräsident gleich; Bgld Erhöhung „Ja“ nur außerhalb § 25 (Fund 2); Ktn Vorrückung abweichend (Fund 1).

## Funde

### 1. Klasse 1: Kärnten, Vorrückung ohne Vorrückungstermin

`KtnLVwG/Bezuege.lean`: `stufeAm`, `vorrueckung_datum`, Befund „Vorrückung“, Lesart „Vollendete Jahre“; Frage `frage_ktn_vorrueckung`.
§ 24 Abs 4 K-LvwGG weicht nur „von § 143 Abs. 1 K-DRG“ ab. § 21 Abs 4 wendet das Landesbeamtenrecht an, Abs 7 nimmt § 143 nicht aus.
§ 143 Abs 2 K-DRG: „Die Vorrückung findet an dem auf die Vollendung des zwei- oder fünfjährigen Zeitraumes folgenden 1. Jänner oder
1. Juli statt (Vorrückungstermin), sofern sie nicht an diesem Tage aufgeschoben oder gehemmt ist. Die zwei- oder fünfjährige Frist gilt
auch dann als am Vorrückungstermin vollstreckt, wenn sie vor dem Ablauf des dem Vorrückungstermin folgenden 31. März bzw.
30. September endet.“

* Stichtag 15. 6. 2019: Modell Stufe 2 ab 15. 6. 2026; Gesetz erst ab 1. 7. 2026 (`vorrueckung_datum` beweist das Falsche).
* Stichtag 15. 8. 2019: Modell am 1. 7. 2026 Stufe 1; Gesetz schon Stufe 2.
* Stichtag 15. 10. 2019: Modell Stufe 2 ab 15. 10. 2026; Gesetz erst ab 1. 1. 2027.

Auch die Sätze „Wie die Jahre gezählt werden, sagt das Gesetz nicht“ (Frage) und „Inhalt hier nicht gelesen“ (Kopf) entfallen damit.
Vgl. VwGH 21. 1. 2015, Ra 2015/12/0003, ECLI:AT:VWGH:2015:RA2015120003.L00 (frühere Fassung des § 24; dort Vorrückungen zum 1. Jänner).
**Fix:** Vorrückungstermin rechnen (Ende des Zeitraums 1. 10. bis 31. 3.: 1. Jänner; 1. 4. bis 30. 9.: 1. Juli), Grenzfälle beidseitig,
Aufschub und Hemmung als Eingabe oder unter „Nicht modelliert“; Frage und Befund nachziehen; § 143 in Kopf und Stand aufnehmen.

### 2. Klasse 2: Burgenland, Altfälle des § 25 fehlen

`BgldLVwG/Bezugsanpassung.lean` (Kopf), Frage `frage_bgld_erhoehung_2027`. § 25 Abs 1: Wer als Landesbeamter mit 1. 1. 2014 Mitglied wurde,
behält die Stellung: „Anstelle des § 24 Abs. 3 bis 10 sind auf diese Mitglieder die §§ 33, 41 bis 43 und 48 bis 50 LBBG 2001 anzuwenden“
(außer bei Erklärung nach Abs 4). Eingabe: eine solche Richterin ohne Erklärung. Modell und Frage: „Ja“ nach der Staffel für „eine
Landesverwaltungsrichterin“; die Tabelle des § 24 gilt für sie nicht. **Fix:** Voraussetzung in Kopf und Frage nennen.

### 3. Klasse 3: Kärnten, behaupteter Widerspruch beim Inkrafttreten gibt es nicht

Kopf `Bezuege.lean` und PR-Text: Artikel II nenne den 1. 9. 2025. Dieser Satz („Art. II bis LV dieses Gesetzes treten mit 1. September 2025
in Kraft“) gehört in Anl. 1 zu Art. LVI, LGBl. Nr. 47/2025. Art. II Abs 1 des LGBl. Nr. 51/2025 sagt: „mit dem der Kundmachung dieses Gesetzes
folgenden Tag“. **Fix:** Widerspruch streichen; „neu ernannt“ heißt ab diesem Tag (§ 24 hat eine Fassung ab 25. 7. 2025), nicht ab 1. 1. 2026.

### 4. Klasse 3: Kopf und Abschnitte

* Bgld: kein Abschnitt „Nicht modelliert“ und kein „Befunde“. Es fehlen §§ 25, 25a, 26, Vorrückung (§ 24 Abs 5) und die Überleitungsbeträge
  des § 37a Abs 1 bis 3 (auf ganze Cent; Abs 3 Satz 2 ist nicht zitiert). Ktn: kein „Nicht modelliert“ (§ 3 Abs 4, § 24 Abs 8, Art II Abs 3 bis 7).
* Ktn „Rechtsprechung“: Entscheidungen ohne ECLI und ohne Inhalt; sie ergingen zur früheren Fassung (§ 24 Abs 6). Ra 2015/12/0003 nach Fund 1 auswerten.
* PR-Text und Prüfblatt sagen „keine Rechtsprechung abgefragt“, die Module nennen eine Suche. Angleichen.

### 5. Klasse 3: Prosa weiter als die Sätze

* `tabelle_monoton`: „jede Stufe liegt über der vorigen“; die Stufen 1 und 2 sind gleich (5 872,50) und der Satz lässt Stufe 2 aus.
* `frage_bgld_reihenfolge`: „die Reihenfolge bleibt erhalten“; bewiesen sind für diese Frage zwei Paare, für den Zeitraum ab 2027 (`gehalt2027`)
  gibt es keinen Satz zur ganzen Tabelle. **Fix:** Docstring „keine Stufe liegt unter der vorigen“, Satz für 2027 ergänzen.
* `dienstalterszulage`: Der Zweig `.anspruch` ist unerreichbar (Bedingung ist eine Konstante). Zweig streichen oder Gehalt als Eingabe führen.
* Aufwandsentschädigung als „Vergütung“ (§ 37a): Lesart ist genannt, aber ohne Gegenlesart im Beispiel (46,50 bliebe unverändert).

Ohne Fund: Beträge beider Tabellen, Zulagen, Staffelgrenzen, `rundeCent`/`runde10`, Stichtage, `none` bei 15 %. Prüfblatt: §§ 28, 31, 33 (Bgld)
und § 26 (Ktn) nachgelesen, Einstufung in Ordnung; der Satz „K-DRG nicht gelesen“ ist die Ursache von Fund 1. Eine Rechtssatzabfrage
(Vwgh, Vorrückung Kärnten) wiederholt: 0 Treffer.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | `vorrueckungstermin` nach § 143 Abs 2 K-DRG, `stufeAm` rechnet damit (1. April und 1. Oktober: `none`); Satz, Frage, Kopf nachgezogen |
| 2 | § 25 Abs 1 unter „Nicht modelliert“ und in der Frage genannt |
| 3 | Behaupteter Widerspruch gestrichen, Art. II Abs 1 richtig wiedergegeben |
| 4, 5 | Nicht geändert (Darstellung ohne Wirkung auf ein Ergebnis); im Prüfbericht des Pakets vermerkt |
