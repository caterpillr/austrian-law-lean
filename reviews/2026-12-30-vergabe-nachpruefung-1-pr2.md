# Zweitreview: NÖ Vergabe-Nachprüfungsgesetz, Korrekturen und Übersichtszeilen, 2026-12-30

Gelesen: Gesetzestext, Paket, `LandesVergabe.Fristkern`, Prüfblatt, gespeicherte RIS-Seiten. Kein lake. Blind nachgerechnet: die drei
Fragen stimmen (17. 6. 2026 Ja; 1. 3. 2027 Ja; 25 000 Euro Nein). Die beiden COVID-Korrekturen stimmen: `feststellungsEnde` und
`abs7Ende` nutzen `covidBetroffen`, die Entscheidungsfristen geben nur `ja` oder `offen`, wie im gemeinsamen Kern.
Prüfblatt: § 1 und § 16 „no effect“ stimmen, § 8 nicht (Fund 3.1). Eine Abfrage wiederholt (Lvwg, „VergabenachprüfungsG NÖ 2003“):
6 Treffer, wie verzeichnet.

## Klasse 1 (falsches Ergebnis)

Kein Fund.

## Klasse 2 (sichere Antwort, wo offen; fehlende Bedingung)

**2.1 § 17 Abs 7 Satz 1: `nein` am Tag, den die Gegenlesart noch zulässt** (`NoeVergNG/Fristen.lean`, `abs7Ende .sonst`,
`abs7Rechtzeitig`, `noe_abs7_bieter_kuerzer`). Satz: „binnen sechs Monaten ab dem auf die Zuschlagserteilung folgenden Tag“.
Der Kopf nennt selbst die Gegenlesart (Ende einen Tag später), wählt sie ab und entscheidet damit eine offene Lesart im Code.
Zuschlag 2. 3. 2026, Antrag 3. 9. 2026: `.nein`; richtig `offen`. Die Geschwister (`Fristkern.nachZuschlag`) geben die Spanne.
*Fix:* `.sonst` über `Fristkern.nachZuschlag` (mit `zaehlbar`, `inkraft2019`); Satz: 3. 9. `offen`, 4. 9. `nein`; Kopf anpassen
(auch „danach `nein` (beide Lesarten)“).

**2.2 Fristen-Seite und Frage 2: kürzere Fristen zum Feststellungsantrag fehlen** (`site/beitraege/fristen/NoeVergNG.md`, Zeile 2;
`frage_noe_feststellung_frist`). § 7 Abs 5: War ein Nachprüfungsverfahren anhängig, ist die Weiterführung „binnen sechs Wochen“ ab
Kenntnis zu beantragen, sonst wird eingestellt. § 17 Abs 7 Satz 2: Der verbliebene Bieter hat für die Folgen am Vertrag 30 Tage.
Beispiel: Nachprüfung anhängig, Zuschlag bekannt am 2. 3. 2026; die Zeile sagt 6 Monate, nach sechs Wochen ist es zu spät.
*Fix:* Zeile 2 ergänzen („lief schon eine Nachprüfung: Weiterführung binnen 6 Wochen“); eine Zeile für die 30 Tage wie bei Tirol
und Wien (Zeile in Seite, `Alltagsfristen/NoeVergNG.lean` und Prüfsumme in `verify/beitraege`); § 7 Abs 5 auch in der Antwort.

## Klasse 3 (Doku, Tests)

**3.1 § 8 Abs 2 fehlt** (Kopf, „Nicht modelliert“; Prüfblatt „no effect“). „Diese Unternehmer verlieren ihre Parteistellung, wenn
sie nicht binnen zehn Tagen … begründete Einwendungen erheben“, spätestens in einer früheren Verhandlung. Das ist eine
Präklusionsfrist; Tirol führt sie auf der Fristen-Seite. *Fix:* mindestens unter „Nicht modelliert“ nennen, besser
`Fristkern.einwendungsFrist` mit `muss = true` und zwei Zeilen (Verständigung, Bekanntmachung). Auch § 15 Abs 4 (eine Woche) fehlt.

**3.2 Ausschreibung** (Fristen-Zeile 1): „Die Entscheidung kann nicht mehr angefochten werden“ gilt für Ausschreibungsunterlagen nicht
immer; § 12 Abs 4 verlängert bis sieben Tage vor Ablauf der Frist. *Fix:* in der Zeile „Ausschreibung: oft länger“ oder eigene Zeile
wie bei Tirol.

**3.3 COVID-Korrektur nur teils getestet:** Kein Beispiel für `abs7Ende` in der COVID-Zeit. *Fix:*
`abs7Ende .sonst ⟨2020, 4, 10⟩ ⟨2020, 4, 10⟩ ⟨2020, 4, 10⟩ = none` und `abs7Ende .bieterVerblieben … = none` ergänzen.

## Erledigung (30. Dezember 2026)

| Fund | Ergebnis |
|---|---|
| 2.1 § 17 Abs 7 Satz 1 am Grenztag | behoben: `offen` am 3. September, `nein` ab 4. September |
| 2.2 kürzere Fristen zum Feststellungsantrag | behoben: Übersichtszeilen und Frage nennen § 7 Abs 5, neue Zeile für die 30 Tage |
| 3.1 §§ 8 Abs 2 und 15 Abs 4 | unter „Nicht modelliert“ genannt |
| 3.2 Ausschreibungsunterlagen | in der Fristenzeile genannt (§ 12 Abs 4) |
| 3.3 Beispiele zur COVID-Zeit | ergänzt |
