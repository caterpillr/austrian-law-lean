# Review: Weinbau Kärnten, Niederösterreich, Burgenland; Pflanzenschutzgeräte Salzburg; Art 62 Abs 3 VO 1308/2013

**Urteil:** Mit Nachbesserungen annehmbar. K1: 0, K2: 3, K3: 7, K4: 4. Nach Text nachgerechnet (Gemeindelisten, Zeiträume, Beträge,
Grenztage, Fragen, beide Übersichtszeilen, Unionsrechtsausnahme samt 18. 3. 2026 / 1. 1. 2025 / 31. 12. 2026): sonst keine Abweichung.
Kein Build, keine RIS-Abfrage.

## K2
1. `NOeWeinbauG/Weinbau.lean`, `flurStehtNichtEntgegen`: § 9 Abs 1 lässt Vorstufen- und Basisanlagen außerhalb der Weinbaufluren zu
   (Anzeige, Pflanzgenehmigung). Die Funktion antwortet für eine solche Anlage `some nein`. Vorschlag: Eingabe für die Anlage nach § 9
   (oder Doc-Kommentar und Annahme „keine Sonderanlage nach § 9“ mit Satz).
2. ebd., `versuchsRodungVersaeumt`: § 14 Abs 3 Z 3 bestraft auch „nicht rechtzeitig“ Roden. Mit `gerodet : Bool` ergibt eine verspätete
   Rodung (abgefragt nach Fristende, `gerodet = true`) `some nein`. Vorschlag: Rodungstag als `Option Datum`, oder Feld „binnen zwei Monaten
   vollständig gerodet“; Beispiel mit später Rodung.
3. `KrntKWG2020` (`@nicht-modelliert p3/abs6`, Spannungen) und `NOeWeinbauG` (Spannungen): Art 62 Abs 3 neu bestimmt auch die
   **Gültigkeitsdauer** unmittelbar: Neuauspflanzung bis zum letzten Tag des dritten, Wiederbepflanzung bis zum letzten Tag des achten
   Wirtschaftsjahres nach dem Erteilungsjahr (vorher drei Jahre ab Erteilung; ErwGr zur Verwaltungsvereinfachung auch für Altbestand).
   § 3 Abs 6 K-WG („drei Jahren“) ist damit überholt; die Module sagen das nicht, `ablauf` ist eine Eingabe ohne Hinweis. Vorschlag:
   Spannung und Doc-Kommentar bei `ablauf`: Ende nach Unionsrecht, nicht Jahrestag.

## K3
4. `KrntKWG2020`, `versuchsRodungVersaeumt`, `rodungsStrafbar`: `gerodet`/`vollstaendig` ohne Zeitpunkt. § 14 Abs 4 Z 1 und § 13 Z 4
   stellen auf „binnen“ der Frist ab; „am Tag t vollständig“ ergäbe nach Fristende fälschlich `nein`. Im Namen oder Doc „innerhalb der Frist“.
5. `KrntKWG2020`, `nichtInanspruchnahmeStrafbar`: § 14 Abs 2 nennt nur Neuauspflanzung und Wiederbepflanzung (anders § 14 Abs 6 NÖ).
   Für `.umgewandelt` kommt still `ja`. Vorschlag: `offen` oder Lesart nennen.
6. `NOeWeinbauG`, `krankheit_befreit_nicht` und Befund; ebenso die `ja`-Beispiele für vor dem 18. 3. 2026 abgelaufene Genehmigungen:
   Günstigkeitsvergleich (§ 1 Abs 2 VStG) und Verfolgungsverjährung (§ 31 VStG) sind nicht geprüft. Als Annahme nennen.
7. `NOeWeinbauG`, `flurStehtNichtEntgegen`: Fläche unter 500 m², weder zum Inverkehrbringen noch nur für den Haushalt, ist nach § 2 Z 3
   keine Weingartenfläche (§ 3 Abs 2 erfasst sie nicht), Ergebnis trotzdem `some nein`. `weingartenflaeche` statt nur `geringfuegig` prüfen.
8. `SbgPSGPruefV`, `einsatzWertung`: Das Verbot nach § 7 Abs 3 gilt nur für Geräte mit gleichwertiger Bescheinigung (bei Salzburger
   Plakette: Ungültigerklärung). `verbotNachNachpruefung` sperrt auch ohne Bescheinigung und auch das Neugerät. Feld-Doc einschränken.
9. `SbgPSGPruefV`, `uebergangsPruefung`: Bedingung „vor der Rechtskraft der Autorisierung“ (§ 13 Abs 3) fehlt; eine reguläre Prüfung vor
   dem 31. 3. 2017 hängt so an der Bestätigung. In den Doc-Kommentar als Annahme.
10. `site/beitraege/fristen/SbgPSGPruefV.md`, Zeile 1: Bei Prüfung in den letzten vier Monaten laufen die drei Jahre ab dem alten
    Intervallende, nicht ab „Tag der letzten Überprüfung“ (§ 4 Abs 2; Fehler zur sicheren Seite). Beginn ergänzen („… oder altes Ende bei
    Prüfung in den letzten vier Monaten“); Prüfsumme neu. Zeile 2 stimmt mit § 6 Abs 6 Z 1.

## K4
11. `Fragen/PflanzenschutzSalzburgKaernten.lean`, `frage_noe_krankheit`: Antwort beginnt „Das ist offen“ statt „Offen.“.
12. `SbgPSGPruefV`: „Nicht modelliert“ führt § 4 Abs 3 und § 7 Abs 3 als nicht modelliert, `einsatzWertung` führt das Verbot als Eingabe.
13. `KrntKWG2020`, `rodungsStrafeMindestensCent`: „darunter fällt er nach keiner Lesart“ übergeht § 20 VStG; „nach dem K-WG“ ergänzen.
14. `BgldWeinbauSchutzG`: Lesart zu § 3 Abs 1 Z 3 sollte § 2 Abs 5 nennen (Hüter arbeiten mit Schreckschusspistolen **oder** Knallkörpern);
    `@key p14` an `netzGeeignet` deckt „in geeigneter Weise angebracht“ nicht.

## Prüfblatt (Stichprobe „no effect“; Abfragen nicht wiederholt, nur geprüft)
- K-WG § 10: bestätigt (Befugnisse; Verweigerung nur in § 14 Abs 1 Z 4, als nicht modelliert geführt). NÖ § 5: bestätigt.
- Bgld §§ 1, 2: nicht ganz „ohne Wirkung“: § 2 Abs 5 berührt die Lesart zu § 3 Abs 1 Z 3 (Punkt 14).
- Abfragetabelle: LVwG-AV-545/001-2021 (§ 11 Abs 5) und VwGH Ra 2019/10/0124 (§ 4 Abs 1 alt) passen zur gespeicherten Sammlung.
- Nicht geprüft: Art 3 Abs 1 VO 2021/2116 (Berufsunfähigkeit; Text nicht im Auftrag) und die nicht beigelegten früheren Fassungen.

## Erledigung

| Befund | Was geschah |
|---|---|
| 1 | `Bepflanzung.vorstufenOderBasisanlage` (§ 9 Abs 1), mit Beispiel. |
| 2 | Der Parameter heißt `gerodetBinnenFrist`; die Docstring sagt, dass eine spätere Rodung nicht heilt. |
| 3 | Spannungen beider Module und Docstrings nennen die Gültigkeitsdauer des neu gefassten Art 62 Abs 3; `ablauf` ist das Ende nach Unionsrecht. |
| 4 | Docstrings: `gerodet` und `vollstaendig` meinen innerhalb der Frist. |
| 5 | Für ein umgewandeltes Pflanzungsrecht höchstens `offen`. |
| 6 | Annahme (§§ 1 Abs 2 und 31 VStG nicht geprüft) in Docstring und Befund genannt. |
| 7 | Flächen ohne Weingarteneigenschaft stehen den Fluren nicht entgegen; Beispiele bei 499 und 500 m². |
| 8 | Feldbeschreibung: nur Geräte mit gleichwertiger Bescheinigung. |
| 9 | Annahme „vor der Rechtskraft der Autorisierung“ in der Docstring. |
| 10 | Fristenzeile nennt das alte Intervallende (§ 4 Abs 2). |
| 11 | Antwort beginnt mit „Offen.“. |
| 12 | „Nicht modelliert“ sagt, dass das Verbot nur als Eingabe geführt ist. |
| 13 | „nach dem K-WG nach keiner Lesart (§ 20 VStG nicht geprüft)“. |
| 14 | Lesart nennt § 2 Abs 5; „in geeigneter Weise angebracht“ als nicht modelliert genannt. |
