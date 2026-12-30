# Review: BiozidG § 21 (Strafbestimmungen), 30. 12. 2026

Geprüft: `AustrianLawLean/BiozidG/Strafen.lean` und `AustrianLawLean/Fragen/BiozidG.lean` gegen § 21 und § 25 Abs 11
(Gesetzestext offline; Dokumentdaten aus `.ris-cache` und dem Index des Themas). Nichts wurde geändert, nicht gebaut.

## Ergebnis

Ein Fehler der Klasse 1 (Frage zur Auflage). Die Funktion `strafrahmen` selbst stimmt mit dem Text überein:
500 / 20 180 / 40 360 € (50000 / 2018000 / 4036000 Cent), 5 090 / 10 180 € (509000 / 1018000 Cent), keine Untergrenze
in Abs 2, Vorrang von Abs 1. Stichtag 18. 7. 2020 stimmt (RIS-Cache `NOR40223603`, Inkrafttreten 18.07.2020; Vorfassung
`NOR40152292` bis 17. 7. 2020). Taten davor ergeben `nichtModelliert`, nicht „nein“. `keinTatbestand` wird nirgends als
„erlaubt“ dargestellt.

## Funde

| Nr | Datei:Zeile | Klasse | Befund | Vorschlag |
|----|----|----|----|----|
| 1 | Fragen/BiozidG.lean:28–32 | 1 | „Auflage aus dem Zulassungsbescheid nicht eingehalten“: Antwort „Nein, keine Untergrenze, bis 5 090 €“ ordnet den Fall Abs 2 zu. Abs 1 Z 4 erfasst aber ausdrücklich das Anbieten, Inverkehrbringen oder Bereitstellen „entgegen einer im Zulassungsbescheid festgesetzten Auflage“: dann mindestens 500 € bis 20 180 €. Die Annahme `abs1 = .nein` steht nicht in der Frage (ähnlich Z 7 für Auflagen bei Versuchen). | Frage auf eine Zuwiderhandlung umstellen, die ausdrücklich unter keine Ziffer des Abs 1 fällt (etwa „Angenommen, mein Verstoß fällt unter keine der Z 1 bis 20“), oder die Auflagen-Frage mit `abs1 = .ja` beantworten: „Ja, 500 €, wenn das Produkt so angeboten oder in Verkehr gebracht wurde.“ „Beim ersten Mal“ ergänzen. |
| 2 | Fragen/BiozidG.lean:34–38 | 2 | „Verdoppelt sich die Strafe?“ – „Offen“. Das Gesetz verdoppelt die Obergrenzen eindeutig (20 180 → 40 360, 5 090 → 10 180), nicht die Strafe und nicht die Untergrenze. Offen ist nur, ob ein Wiederholungsfall vorliegt. „Zum zweiten Mal gegen § 21 verstoßen“ ist zudem schief (§ 21 ist die Strafnorm). | Antwort: „Die Höchststrafe verdoppelt sich im Wiederholungsfall, die Untergrenze von 500 € bleibt; wann ein solcher Fall vorliegt, sagt das Gesetz nicht.“ |
| 3 | Strafen.lean:42, 133–136 | 2 | Befund „Ist eine Tat nach Abs 1 strafbar, tritt Abs 2 zurück“ und Doc-Kommentar verweisen auf `strafrahmen_abs1_vorrang`; der Satz gilt nur für `wiederholung = .nein` und vergleicht nicht zwei Werte von `abs2`. | Allgemein beweisen: `t.abs1 = .ja → strafrahmen t = strafrahmen { t with abs2 := w }`; oder „beim ersten Mal“ ergänzen. |
| 4 | Strafen.lean:5 | 2 | Überschrift „Biozidproduktegesetz 2020“: Das Gesetz ist von 2013 (BGBl. I Nr. 105/2013); 2020 ist nur die Novelle zu § 21. | „Biozidproduktegesetz: …“ |
| 5 | Strafen.lean:36 | 3 | „keine Entscheidung zu § 21 gefunden“: Der Index belegt nur eine Titelsuche ohne Treffer bei Rechtssätzen. | „keinen Rechtssatz gefunden (Titelsuche)“ oder die Normsuche zu § 21 nachweisen. |
| 6 | Strafen.lean:49 | 3 | „(§ 31 VStG: ein Jahr seit 1. 7. 2013 nicht geprüft)“ ist unverständlich und nennt eine ungeprüfte Frist. | „Verjährung (§ 31 VStG) und Strafbemessung nicht geprüft.“ |
| 7 | Strafen.lean:73 | 3 | „die Fassung richtet sich danach, § 1 Abs 2 VStG“ lässt das Günstigkeitsprinzip derselben Bestimmung weg (aus Fachwissen, hier nicht nachgelesen). | „grundsätzlich; günstigeres späteres Recht nicht modelliert“. |
| 8 | Fragen/BiozidG.lean:17 | 3 | Auf „Welche Geldstrafe …?“ folgt „Ja, …“. | „Ja,“ streichen; „beim ersten Mal“ statt Nachsatz. |
| 9 | Fragen/BiozidG.lean:23 | 3 | „im Modell nicht geregelt“ klingt nach einer Lücke im Recht. | „im Modell nicht erfasst“. |

## Schritt 1 Antworten

(a) Abs 1: 500 bis 20 180 €, im Wiederholungsfall bis 40 360 € (Untergrenze auch dann); Versuch strafbar.
(b) Nur Abs 2: bis 5 090 €, im Wiederholungsfall bis 10 180 €; Versuch strafbar.
(c) Vor Inkrafttreten: Vorfassung (nicht vorliegend), kein „nein“; Tag nach Kundmachung von BGBl. I Nr. 53/2020, Datum nicht im Text.
(d) Nein, Abs 2 ist subsidiär.
(e) Kein Mindestbetrag in Abs 2.
(f) Der Wiederholungsfall ist nicht definiert.
(g) Grenztage: Vortag und Tag des Inkrafttretens (17./18. 7. 2020, Datum erst in Schritt 2 aus dem RIS-Cache bestätigt).

## Erledigung

| Nr | Erledigung |
|----|----|
| 1 | Behoben: Frage zur Auflage (Inverkehrbringen) auf Abs 1 Z 4 gestellt (500 bis 20 180 €); neue Frage zur Anordnung ohne Inverkehrbringen auf Abs 2 (ohne Untergrenze). |
| 2 | Behoben: Antwort nennt Höchststrafe verdoppelt, Untergrenze nicht; Wiederholungsfall offen. |
| 3 | Behoben: `strafrahmen_abs1_vorrang` allgemein bewiesen (für jedes `abs2` und jeden Wert von `w`). |
| 4 | Behoben: Titel nennt BGBl. I Nr. 105/2013; 2020 als Fassung von § 21. |
| 5 | Behoben: Rechtsprechung als Titelsuche ohne Rechtssatz benannt. |
| 6 | Behoben: § 31 VStG als nicht geprüft benannt, ohne Fristangabe. |
| 7 | Behoben: günstigeres späteres Recht als nicht modelliert benannt. |
| 8 | Behoben: „Ja,“ in den Antworten gestrichen. |
| 9 | Behoben: „im Modell nicht erfasst“. |
