# Review: K-ChG eigene Mittel, Kürzung, Kostenersatz, Pflichten (§§ 6, 6a, 19–20, 25–29a, 50), 31. 12. 2026

Geprüft gegen den RIS-Wortlaut (Gesetzesnummer 20000218). Kein Build. Klassen: 1 falsches Ergebnis, 2 irreführend oder überzogen,
3 fehlt, 4 kosmetisch. Fristen, Schwellen und Wortlaut-Zitate der Stichproben stimmen sonst mit dem Text überein.

## Klasse 1

Keine sicher falschen Ergebnisse bei sachgerechten Eingaben. F1 und F2 liefern bei naheliegenden Eingaben falsche Werte.

## Klasse 2

**F1. `KtnChancG/Ersatz.lean`, `fristEnde` / `rechtzeitigGestellt`: Schenkungsfrist gilt für jede Anspruchsart.**
Der Zweig `_, some s` greift auch bei `.litb`, `.litc`, `.dritte`, `.nachlass`. § 19a Abs 1 zweiter Halbsatz betrifft verschenktes oder
ohne Gegenleistung übertragenes Vermögen (Geschenknehmer, § 19 Abs 7). Beispiel: `rechtzeitigGestellt .dritte 2027 (some ⟨2024,1,1⟩)`
rechnet bis 1. 1. 2027, also vor Ablauf des Leistungsjahres; ein Unterhaltsanspruch läuft nach Halbsatz 1 bis 31. 12. 2030.
Vorschlag: `schenkung` nur bei `.geschenknehmer` wirken lassen, sonst ignorieren; Lesart im Kopf anpassen.

**F2. `KtnChancG/Einkommen.lean`, `freibetragSonstige`, `freibetragKostenbeitrag`, `freibetragLeistungseinkommen`.**
§ 6 Abs 4 lit f Z 2 gilt nur beim Kostenbeitrag nach § 17 Abs 1 lit c (Wohnen, stationär bei Sucht). Docstrings, Kopf und Befund
sagen nur „Kostenbeitrag“; für lit b gilt Z 1 (ganz andere Regel). Außerdem zählen bei lit c Einkünfte aus Leistungen nach diesem
Gesetz ganz nicht; wer dort die 10 vH der lit g ansetzt, rechnet falsch. Vorschlag: „nach § 17 Abs 1 lit c“ überall ergänzen.

**F3. `KtnChancG/Ersatz.lean`, `stationaer_kein_ersatz`.** Docstring: „Stationäre Leistungen sind vom Ersatz ausgenommen“. Abs 2a
nimmt nur den Ersatz nach Abs 1 und Abs 2 iVm Abs 1 aus (auch teilstationär); Unterhaltspflichtige (Abs 3) und Geschenknehmer
(Abs 7) bleiben. Vorschlag: „vom Ersatz durch den Bezieher nach Abs 1 ausgenommen“.

**F4. `KtnChancG/Pflichten.lean`, `rueckwirkungZulaessig`: Lesart fest verdrahtet.** § 26 Abs 3: „Die rückwirkende Zuerkennung …,
insbesondere in Form der Kostenübernahme bis höchstens sechs Monate vor Antragstellung, ist nur zulässig, wenn …“. Die sechs Monate
stehen im „insbesondere“-Einschub bei der Kostenübernahme. Das Modell gibt für jede ältere Rückwirkung `nein`, ohne die Lesart zu
nennen. Vorschlag: außerhalb der sechs Monate `offen`, oder die Lesart im Kopf ausweisen und die Gegenlesart nennen.

**F5. `KtnChancG/Pflichten.lean`, `uebertretung`: fahrlässiger Versuch.** Docstring: „vollendet oder versucht“, Verschulden „mindestens
Fahrlässigkeit“. Der Versuch setzt Vorsatz voraus (§ 8 Abs 1 VStG). Es gibt keine Eingabe für den Versuch, das `ja` gilt so nur für
die vollendete Tat. Vorschlag: Eingabe `versuch` mit Vorsatz, oder den Versuch aus Docstring und `@key` Abs 2 herausnehmen.

## Klasse 3

**F6. `KtnChancG/Ersatz.lean`, `ersatzErben`: Abs 2a fehlt.** Abs 2a nimmt stationäre und teilstationäre Leistungen auch für Erben
aus; Abs 2 erfasst nur „Leistungen nach Abs 1“. Die Funktion hat keinen `Bezug`: `ersatzErben false 900000 500000 300000 = some 300000`
auch bei Heimkosten. Vorschlag: `Bezug` als Eingabe (`erfasst b`), `@key abs2a` ergänzen, oder `kosten` als „nach Abs 1 erfasst“ ausweisen.

**F7. `KtnChancG/Kuerzung.lean`, `erfasst`: Ende des Bezugs fehlt.** Abs 5 nennt „innerhalb der letzten drei Jahre vor Bezug“ und
„während des Bezugs“. Jede Schenkung ab `bezugsbeginn` gilt als erfasst, auch nach Bezugsende. Vorschlag: `bezugsende : Option Datum`.

**F8. `KtnChancG/Einkommen.lean`, `@key p6/abs4/litf/z2`.** Der erste Fall der Z 2 (Einkünfte aus Leistungen nach diesem Gesetz zählen
nicht) ist nirgends modelliert und nicht unter „Nicht modelliert“ genannt. Vorschlag: modellieren oder ausweisen.

**F9. `Einkommen.lean`, `Kuerzung.lean`, `Ersatz.lean`: kein Abschnitt `## Rechtsprechung`** (AGENTS.md, Mindestumfang) und kein
Vermerk, was gesucht wurde. Vorschlag: Abschnitt mit Ergebnis der Abfrage ergänzen.

## Klasse 4

- `Fragen`, `frage_kchg_abwesenheit`: „immer anzuzeigen“ ist die in `anzeigepflichtig` genannte Lesart des Satzbaus; so kennzeichnen.
- `Einkommen.lean`, Befund: „oder das Gesetz sie nicht braucht“ hat keine Entsprechung in `freibetragKostenbeitrag`.
- `Pflichten.lean`, `kostenbeitragEinforderbar`: Docstring nennt nicht, dass Leistungsjahre vor 2022 `none` geben.

## Erledigung

| Befund | Erledigung |
|---|---|
| F1 | Schenkungsfrist nur für den Geschenknehmer. |
| F2, F8 | Anwendungsbereich (§ 17 Abs 1 lit c) und erster Fall der Z 2 genannt. |
| F3 | Docstring auf § 19 Abs 1 eingeschränkt. |
| F4 | Ältere Zeiten `offen` (Lesart zum Einschub „insbesondere“). |
| F5 | Docstring: nur die vollendete Tat. |
| F6 | `ersatzErben` hat die Eingabe `stationaer`. |
| F7 | Im Docstring: Nach Bezugsende `notlageDadurch := .nein`. |
| F9 | Abschnitte „Rechtsprechung“ ergänzt. |
