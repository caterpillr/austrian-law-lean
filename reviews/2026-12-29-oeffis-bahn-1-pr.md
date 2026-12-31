# Review (zweiter Durchgang): ÖPNRV-G §§ 32 bis 35 und Straßentunnel-Sicherheitsgesetz §§ 1, 2, 14, 29. 12. 2026

Unabhängige Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Erst wurden nur Gesetzestexte und Fragen gelesen und eigene
Antworten notiert, danach das Modell verglichen. Geprüft: `AustrianLawLean/OePNRV/Verkehrsanschlussabgabe.lean`,
`AustrianLawLean/StrassentunnelSG/Geltung.lean`, `AustrianLawLean/StrassentunnelSG/Strafen.lean`,
`AustrianLawLean/Fragen/OeffisBahn1.lean`; VStG §§ 16, 19, 20, 22 aus der Gesamtfassung im Zwischenspeicher. Keine Rechtsauskunft.

Ergebnis: keine Funde der Klasse 1. Die Zahlen (10 000 m2, 7 Cent, 500 m, 60 Minuten, 3 Länder, 3 000/1 500/1 000 Euro, 6/3 Wochen)
und die Richtung der Grenzen stimmen. Die Antworten decken sich mit den eigenen, mit den Einschränkungen 2.3 und 3.6.

## Klasse 1
Keine.

## Klasse 2

**2.1 `Strafen.lean`, `ersatzHoechstWochen .c`, `ersatz`, `ersatz_z8`, `z8_kein_ersatz_hoechstens`:** „nicht geregelt“, VStG „nicht
geprüft“. § 14 Abs 1 ordnet die Ersatzfreiheitsstrafe für alle Fälle an; VStG § 16 Abs 2: »wenn keine Freiheitsstrafe angedroht und
nicht anderes bestimmt ist, zwei Wochen nicht übersteigen«. Für Z 8 gilt also höchstens zwei Wochen. Vorschlag: `.c => some 2` mit
Zitat von VStG § 16 Abs 2 als Zweitquelle, Sätze und Befund anpassen (dieselbe Bestimmung deckt „höchstens sechs Wochen“ und stützt
die Lesart „sechs“ = sechs Wochen).

**2.2 `Strafen.lean`, „Nicht modelliert“:** „VStG § 22 (Strafbemessung, Ermessen zwischen Höchstbetrag und Null)“. § 22 regelt das
Zusammentreffen strafbarer Handlungen, die Strafbemessung steht in § 19. Vorschlag: „VStG § 19 (Strafbemessung), § 20 (außerordentliche
Milderung), § 22 (Zusammentreffen)“.

**2.3 `Fragen/OeffisBahn1.lean`, `frage_sperre_59`:** Die Antwort verschweigt die Lesart, die das Modul selbst nennt: § 2 Z 6 nimmt
„Sperren“ aus, nicht den Unfall, der sie auslöst. Gegenlesart: Der Unfall bleibt ein unvorhersehbares Ereignis mit unverzüglichem
Eingreifen, nur die Sperre zählt nicht. Vorschlag: Antwort „Die Sperre selbst nicht; ob der Unfall eine erhebliche Störung ist, liest
das Modell ebenfalls mit Nein (Lesart)“, oder in diesem Fall `.offen`.

## Klasse 3

**3.1 `Geltung.lean`, `kurze_sperre_nie` und `## Befunde`:** Docstring und Befund sagen „oder für Wartung und Reinigung, allgemein“;
der Allsatz deckt nur `d < 60`, Wartung nur das Beispiel `stoerung_wartung`. Vorschlag: zweiter Satz
`(h : e.wartungOderReinigung = true) → erheblicheStoerung stichtag e = some .nein`.

**3.2 `Strafen.lean`, `alle_fall_verwaltung`:** Docstring „jeder Tatbestand … hat einen Betrag“, bewiesen ist nur `≠ .gerichtlich`.
Z 3, 4, 6, 7 haben keinen Satz. Vorschlag: `∀ f, geldstrafe d f false = .hoechstens (hoechstbetragEuro f.lit)` und je Z die Litera
(`Fall.lit`).

**3.3 `Verkehrsanschlussabgabe.lean`, § 33:** im Kopf zitiert und zum Paket gezählt, aber ohne Deklaration und ohne Eintrag unter „Nicht
modelliert“. § 33 hat Wirkung (auch bestehende Betriebsansiedlungen zahlen). Vorschlag: unter „Lesarten“ festhalten, dass das Ergebnis
deshalb nicht vom Errichtungszeitpunkt abhängt.

**3.4 `Verkehrsanschlussabgabe.lean`, `flaecheM2`:** „Fläche (Grund- und Geschoßfläche)“ lässt offen, ob beide addiert werden
(Grund 6 000 und Geschoß 6 000 m2: erfasst oder nicht) und welche Fläche § 34 meint. Vorschlag: als offene Lesart nennen.

**3.5 `Geltung.lean`, „Nicht modelliert“ zu Anlage 1:** „Katalog“. Die Anlage knüpft Pflichten an Längen und Verkehrsmengen, ist also
Regelungsgehalt (AGENTS.md, Abschnitt 1). Vorschlag: „noch nicht formalisiert“.

**3.6 `frage_geldstrafe_bau`:** Die Antwort „Nein“ gilt für die Verwaltungsstrafe nach § 14; ist die Tat gerichtlich strafbar, greift
§ 14 nicht. Vorschlag: „Nach § 14 nein …“.

**3.7 `Pflichtiger.selbstVerkehrsdienst`:** „entsprechend“ ist eine Wertung, hier in eine Tatsache gelegt. Als Lesart ausgewiesen;
sauberer wäre eine `Wertung` mit Voreinstellung `.offen`.

## Klasse 4

* Gate: `verify/zitate_gate.py` meldet für `Verkehrsanschlussabgabe.lean` das Zitat zu § 38 Abs 2 als Fehlzitat (Bestand 0). Der
  Wortlaut stimmt; die Dokumentnummer von § 38 (`NOR40170113`) fehlt im Kopf. Vorschlag: nennen (samt `stand/`-Eintrag).
* `mehrfachbestellungMoeglich`: ein einziges Land mit `aneinanderGrenzend := false` ergibt „nein“; bei drei Ländern ist offen, ob
  eine Kette genügt. Vorschlag: im Docstring nennen.
* `Geltung.lean`: `gilt` gibt für 2006 bis 2010 `none`, obwohl § 1 und § 2 Z 1 laut Kopf unverändert sind (vorsichtig, nicht falsch).
* „Nicht modelliert“: § 7a Abs 3 und 5 (acht Wochen), § 15 StSG fehlen; § 35 Abs 1 (wer von beiden, Betreiber oder Eigentümer) ist
  nirgends als offen genannt.

## Rechtsprechung und „ohne Wirkung“
Wortsuche ohne Treffer, im Kopf richtig angegeben. Nachgelesen: ÖPNRV-G § 36 (Empfänger und Einhebung, keine Wirkung auf die Pflicht:
bestätigt), § 33 (Wirkung, siehe 3.3), StSG § 6 (Fristen der Übungen; Pflicht über § 14 sanktioniert, als nicht berechnet genannt).

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 | Ersatzfreiheitsstrafe für Z 8 höchstens zwei Wochen nach VStG § 16 Abs 2. |
| 2.2 | VStG §§ 19, 20, 22 richtig bezeichnet. |
| 2.3, 3.6 | Antworten nennen die Lesart bzw. die gerichtliche Strafbarkeit. |
| 3.1, 3.2 | Satz `wartungssperre_nie` ergänzt, `alle_fall_verwaltung` verschärft, Beispiele je Ziffer. |
| 3.3, 3.4 | § 33 und die Frage Grund- oder Geschoßfläche unter den Lesarten. |
| 3.5 | „noch nicht formalisiert“ statt „Katalog“. |
| 3.7 | Nicht geändert: die Lesart ist im Modulkopf ausgewiesen. |
| Klasse 4 | § 38 Abs 2 mit Dokumentnummer; Bedingung zu den Bundesländern bei keinem Land `none`. `gilt` vor 2010 bleibt vorsichtig `none`. |

## Nachprüfung der Lean-Aussagen (dritter Durchgang)

Ein weiterer Durchgang las nur Modulköpfe, Docstrings und Sätze, ohne Klasse-1-Fund.

| Fund | Was geschah |
|---|---|
| Wartung ohne Sperre ergab „nein“ entgegen dem Modulkopf | Ausschluss nur noch mit Sperre. |
| Modulkopf zur Kostendeckung widersprach dem Code | Berichtigt. |
| Sätze zur Verwaltungsstrafe zu schwach oder nur für eine Ziffer | Verschärft; `gericht_allgemein` für alle Ziffern. |
| Gerichtliche Strafbarkeit als `Bool` | Jetzt `Wertung` mit offenem Ausgang. |
| Zwei Rechenbeispiele als Sätze und Befund geführt | Zu Beispielen gemacht, Befund gestrichen. |
| `.andere` mit leerer Fahrstreifenliste, Länderzahl 0 und 1 | Berichtigt. Der Name `mehrfachbestellungMoeglich` bleibt, der Docstring nennt die notwendige Bedingung. |
| Frage zu Tunnelröhren ohne Bundesstraße A oder S, Wortlaut der Antwort zur Sperre | Berichtigt. |
