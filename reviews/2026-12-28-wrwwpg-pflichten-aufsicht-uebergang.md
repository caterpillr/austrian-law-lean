# Review: WWPG Pflichten, Aufsicht, Übergang (§§ 7–15, 20–22, 24–26, 28, 29, 32 Abs 9)

Stand: 28. Dezember 2026. Gesetzesnummer 20000277. Geprüft gegen den Wortlaut der Fassung vom 25. Dezember 2026
und die gespeicherten Rechtsprechungsabfragen; keine neuen RIS-Abrufe. Module `WrWWPG/Personal`, `Konzepte`,
`Betriebspflichten`, `Aufsicht`, `Fragen/WohnPflegeheimeWien`, Kopfzeilen in `Bewohner` und `Anzeige`.

Keine verdrehte Ungleichung. Die Anführungen in „…“, die Gesetzeswortlaut wiedergeben, stimmen wörtlich. Die
Grenzen (§ 29 Abs 4: Hälfte, zweimal; § 28 Abs 2: Jahrestag, Samstag) und die Zuordnung zu § 31 Abs 2 halten.

## Klasse 1: falsches Ergebnis

1. **`Betriebspflichten.befreit`, Befund `ohne_grund_verschwiegen`.** Der Befund sagt, die Verschwiegenheit bleibe auch
   gegenüber Vertrauenspersonen. § 4 Abs 2 Z 7 gibt aber das Recht auf eine Vertrauensperson, „die in wesentlichen, die
   Bewohnerin oder den Bewohner betreffenden Belangen zu verständigen ist“. Gegenbeispiel: Der Heimträger verständigt
   die namhaft gemachte Vertrauensperson über eine wesentliche Verschlechterung; das Modell gibt `befreit = .nein`.
   Vorschlag: „und Vertrauenspersonen“ streichen; Eingabe für diese Verständigung (Ergebnis `ja`, oder `offen` als
   Lesart zu § 25 Abs 2 Z 1); in `frage_auskunft_angehoerige` die Vertrauensperson ausnehmen.

## Klasse 2: irreführend

2. **`frage_untersagung`.** „Bei leichten Mängeln muss er dagegen nur die Behebung … auftragen.“ § 28 Abs 6 Z 3
   (unmittelbar drohende Gefahr) verlangt keine schwerwiegenden Mängel, und § 28 Abs 5 erlaubt Auflagen. Das Modell
   selbst gibt `zuUntersagen {leichte Mängel, unmittelbareGefahr := .ja} = .ja`. Vorschlag: „ohne unmittelbar drohende
   Gefahr muss er nicht untersagen, sondern die Behebung auftragen“.
3. **Rechtsprechungsabschnitt aller vier neuen Module.** „VwGH und VfGH zu ‚WWPG‘ keine Treffer“ widerspricht
   `Strafen` und `Bewohner` (VwGH Ra 2015/10/0118 zu §§ 4 und 31). Die gespeicherte Titelabfrage sucht nur Rechtssätze.
   Vorschlag: „Rechtssätze“ dazuschreiben und Ra 2015/10/0118 als schon bekannten Entscheidungstext nennen.

## Klasse 3: Lücke

4. **`Personal.aerztlicheBetreuungGesichert`.** § 12 Abs 1 Satz 1 bemisst die Betreuung „in Abhängigkeit vom
   Betreuungsbedarf der Bewohner“; die Funktion gibt bei rascher Erreichbarkeit immer `ja`, auch wenn der Bedarf mehr
   verlangt. Vorschlag: Eingabe `demBedarfEntsprechend : Wertung` oder Annahme im Kopf.
5. **`Konzepte` / `unterlagenAufnahme`, pflegerisches Konzept im Wohnheim.** Es ist Aufgabe der Pflegedienstleitung
   (§ 11 Abs 2), die ein Wohnheim nicht braucht; § 22 Abs 2 Z 9 zählt es dennoch ohne Unterscheidung auf. `Konzepte`
   kennt keine Heimart und sagt dazu nichts. Vorschlag: als offene Lesart nennen.
6. **§ 16 Abs 2 Z 5** (Einbettzimmer als Regel, Zweibettzimmer vorzusehen, höchstens Vierbettzimmer) enthält eine
   Grenze; `Bewohner` nennt § 16 „Bedachtnahme ohne Maß“. Vorschlag: Grenze 4 modellieren oder den Grund berichtigen.
7. **§ 22 Abs 3** steht in Titel und Modultabelle von `Aufsicht`, ist aber nicht modelliert (`unterlagenAufnahme` gilt
   nur für die Aufnahme). Vorschlag: streichen und unter „Nicht modelliert“ nennen.

## Klasse 4: Prosa

8. **`Bewohner`, „Nicht modelliert“:** § 18 steht zugleich als in `Konzepte`/`Personal` behandelt und als nicht
   gerechnet. **`Aufsicht`:** § 24 Abs 2 steht als nicht modelliert, `auflagenVorzuschreiben` rechnet ihn.
9. **`Offenbarung`:** Z 2 meint „Bundes-, Landes- oder Gemeindebehörden“, der Feldkommentar nur „eine Behörde“.
10. **Konstanten und Identitäten** (`einsichtBehoerde`, `fachgerechtZuVerwahren`, `anzupassen`,
    `notfallprogrammAnzupassen`) sind nach den Modellierungsregeln kein Modell. Vorschlag: streichen oder als
    ausgewiesen kennzeichnen.
11. **Fragen:** `frage_pflegedienstleitung` behauptet vier Funktionen „jedes Heim“, der Satz belegt nur die
    Hygienefachkraft (der allgemeine Satz `wohnheim_ohne_pflegedienstleitung` trägt es). `frage_ueberpruefung` sagt
    „bei Beschwerden sofort“ (Gesetz: „unverzüglich“, nicht modelliert).
12. **§ 21 ab 1. 1. 2016:** Der Kopf nennt die Kundmachung (24. 7. 2015), aber nicht, warum erst ab 2016 geantwortet wird.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Vertrauensperson | Eingabe `vertrauenspersonWesentlich`; Ergebnis dort `offen` (Lesart, Annahme 4); Befund berichtigt. |
| 2 Frage zur Untersagung | Antwort auf leichte Mängel ohne unmittelbare Gefahr eingeschränkt, Gegenbeispiel im Satz. |
| 3 Rechtsprechung | Als Abfrage der Rechtssätze bezeichnet, VwGH Ra 2015/10/0118 genannt. |
| 4 § 12 Abs 1 Betreuungsbedarf | Im Doc-Kommentar als Maßstab der beiden Eingaben genannt. |
| 5 Pflegekonzept im Wohnheim | Als Wortlautfrage unter „Spannungen“ geführt. |
| 6 § 16 | „Nicht modelliert“ berichtigt (bis zu Vierbettzimmer). |
| 7 § 22 Abs 3 | Aus Titeln und Modultabelle genommen, unter „Nicht modelliert“. |
| 8 Widersprüche in „Nicht modelliert“ | Berichtigt (§ 18, § 24 Abs 2). |
| 9 Behörden | „Bundes-, Landes- oder Gemeindebehörden“. |
| 10 Konstanten und Identitäten | Entfernt (auch die Funktion zu § 20 und zu § 28 Abs 4). |
| 11 Fragen | Satz um die Funktionen ergänzt; „unverzüglich“. |
| 12 § 21 Stichtag | Auf den im RIS genannten Tag der Fassung, 25. Juli 2015, gesetzt (Dokument `LWI40010632`). |
