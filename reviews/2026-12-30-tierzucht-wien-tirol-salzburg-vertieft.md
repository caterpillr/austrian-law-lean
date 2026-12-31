# Semantisches Review vom 30. Dezember 2026: Tierzucht Wien, Tirol, Salzburg (vertieft)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, unabhängig: Fragen und Grenztage wurden zuerst nur am Gesetzestext
und an den Signaturen beantwortet, dann mit dem Modell verglichen. Ohne Lean-Build und ohne RIS-Abruf (lokale Gesamttexte,
Stand 29. Dezember 2026).

Gegenstand: `Tierzucht/{Besamung,Verfahren}.lean`, `WrTZG/`, `TirTZG/`, `SlbgTZG/` jeweils `Besamung.lean` und `Verfahren.lean`,
`Fragen/TierzuchtLaender.lean`, die Änderungen in den drei `Strafen.lean`.

## Ergebnis

Drei Funde der Klasse 1, einer der Klasse 2, sieben der Klasse 3, drei der Klasse 4. Von 14 Antworten weicht eine ab (Fund 1);
bei `wien_zwei_strafen` und `wien_belegschein` fehlt eine Bedingung in Frage oder Antwort (Funde 7 und 12). Die Grenztage
stimmen.

## Funde

1. **Klasse 1, `Fragen.TierzuchtLaender.salzburg_verwaltungsstrafe`:** Antwort „Nein“ (die Verwaltungsstrafe schließt nicht
   aus). § 15 Abs 3 Sbg. TZG sagt nur, wann die Verlässlichkeit „jedenfalls“ fehlt; Abs 1 verlangt Verlässlichkeit
   allgemein. Ob eine Verwaltungsstrafe sie nimmt, lässt der Text offen. Richtig ist „Offen“ (oder: „Nicht schon deshalb
   zwingend“). Außerdem kommt die Strafe im Satz nicht vor: `SlbgTZG.Besamung.Person` hat kein Feld dafür, bewiesen wird nur,
   dass `beispielPerson` ohne jede Strafe `keinHindernis` erhält.

2. **Klasse 1, `TirTZG.Besamung.Samen.verbot`, `verwendungStehtNichtEntgegen`, `verbot_schliesst_aus`:** Das Feld fasst den
   Bescheid nach § 9 Abs 2 und die Verordnung nach § 9 Abs 5 zusammen und sperrt mit beiden Abgabe und Verwendung. Der Bescheid
   verbietet nur „der gewinnenden Besamungsstation die Abgabe“; erst die Verordnung verbietet „die Abgabe und die Verwendung“.
   Gegenbeispiel: nur Bescheid, noch keine Verordnung, Verwendung durch den Tierhalter: Modell `some false`, § 9 Abs 2 verbietet
   das nicht. Ebenso trifft der Bescheid ein Samendepot nicht. Vorschlag: zwei Felder.

3. **Klasse 1, `WrTZG.Besamung.identifizierungErfuellt`, `SlbgTZG.Besamung.identifizierungErfuellt`:** Die Ausnahme gilt nur für
   `.schwein` (reinrassig), nicht für `.hybridschwein`. § 8 Z 1 Wr. und § 11 Z 2 Sbg. sagen „für Zuchtschweine“ ohne
   „reinrassig“, während dieselben Paragraphen bei den Prüfungen „reinrassige Zuchtschweine“ und „Hybridzuchtschweine“
   unterscheiden. Nicht identifizierter Hybridsamen, Programm fordert nichts: Modell `some false`. Entweder beide ausnehmen oder
   die engere Lesart nennen und `offen` geben.

4. **Klasse 2, `taetigkeit` in allen drei Ländern:** Ohne einen Grund nach Abs 3 ist das Ergebnis `keinHindernis` („§ 12 bzw.
   § 15 steht nicht entgegen“), obwohl Abs 1 Verlässlichkeit verlangt und Abs 3 in Wien und Salzburg nur „jedenfalls“-Gründe
   nennt. In Wien bildet `verlaesslichkeit` das noch als `keinAusschlussgrund` ab, `taetigkeit` macht daraus ein sicheres Ja.
   Die Lesarten in `TirTZG/Besamung.lean` und `SlbgTZG/Besamung.lean` sagen, das Ergebnis heiße `keinAusschlussgrund`: Diesen
   Konstruktor gibt es dort nicht. Auch „Eine einzige Verwaltungsstrafe genügt dafür nicht“ (`wien_zwei_strafen`) sollte „nicht
   schon für sich zwingend“ heißen.

5. **Klasse 3, `SlbgTZG.Verfahren.programmstand`:** Nach einer vorübergehenden Einstellung ist jeder spätere Tag `ausgesetzt`.
   § 3 Abs 6 Satz 2 erlaubt die Fortsetzung nach vorheriger Verständigung; diese ist weder Eingabe noch als nicht modelliert
   genannt.

6. **Klasse 3, `SlbgTZG/Verfahren.lean`:** § 5 Abs 6 (mit § 6 Abs 5) fehlt: Verlust des Rechts bei Aussetzung, Widerruf oder
   endgültiger Einstellung im anderen Bundesland. Wien und Tirol haben das (`rechtInWien`, `rechtInTirol`), Salzburg weder die
   Funktion noch einen Eintrag unter „Nicht modelliert“, obwohl der Kopf § 5 nennt. `anzeige` bleibt `giltAlsGenehmigt`.

7. **Klasse 3, `aufzubewahren` (drei Länder), `Fragen.wien_belegschein`:** § 7 Abs 1 Wr. (§ 6 Abs 1 Tir., § 10 Abs 1 Sbg.) gilt
   nach Abs 2 nicht bei gemeinsamer Herde, auch nicht die Aufbewahrung. `aufzubewahren` hat keine Eingabe dafür
   (`belegscheinNoetig` nur in Wien, getrennt und unverbunden), und die Antwort „Ja“ nennt die Bedingung nicht.

8. **Klasse 3, `Tierzucht.Verfahren.loeschpflicht`:** Kein Adressat. § 24 Abs 6 Sbg. bindet nur die nach Abs 1 Ermächtigten
   (Landesregierung, Landwirtschaftskammer, Tierzuchtrat), § 20 Abs 5 Tir. nur die Verantwortlichen nach Abs 1 und 2; für einen
   Zuchtverband in Salzburg oder Tirol sagt die Funktion trotzdem „muss gelöscht sein“. Wien erfasst die Verbände.

9. **Klasse 3, Ja über das Geprüfte hinaus:** `rechtInWien` und `rechtInTirol` geben `true` („Recht besteht“), geprüft ist nur
   der Verlust nach § 3 Abs 9 bzw. 7. `SlbgTZG.Verfahren.anerkennungBesteht` gibt `.ja`, geprüft ist nur § 2 Abs 5 Z 2 (nicht
   Z 1, nicht Abs 6). `WrTZG.Verfahren.gebietErfuellt` ist die Identität und kein Modell. `Anzeige` hat keine Eingabe dafür, dass
   der Verband im anderen Bundesland sitzt bzw. anerkannt ist und das Programm dort rechtmäßig durchführt oder genehmigt hat.
   Dass Salzburg bei vorliegendem Grund nach § 5 Abs 2 ohne Prüfmitteilung `offen` gibt, obwohl Abs 3 nur die Mitteilung nennt,
   steht nicht unter „Lesarten“.

10. **Klasse 3, „Nicht modelliert“ unvollständig:** Es fehlen § 7 Abs 3 und 4, § 9 Abs 4, § 11 Abs 1 und 3 Wr.; § 6 Abs 3 und
    4, § 8 Abs 4, § 11 Abs 3 Tir.; § 10 Abs 3 und 4, § 12 Abs 4 Sbg. Darunter liegt ein Unterschied der Länder: Tirol verlangt
    die Bescheinigung bei jeder Embryoübertragung, Wien auf Verlangen, Salzburg bei Zuchttieren auf Verlangen.

11. **Klasse 3, Einbindung:** `AustrianLawLean.lean` und `site/module.md` enthalten die neuen Module nicht
    (`python3 tools/module_erzeugen.py --pruefen` schlägt fehl), und `stand/` nennt sie nicht. Vor dem PR nachziehen.

12. **Klasse 4, `Fragen.wien_zwei_strafen`:** „innerhalb von fünf Jahren zweimal“ trifft auch zwei Strafen von 2010 und 2012.
    § 12 Abs 3 verlangt „in den vorangegangenen fünf Jahren“; die Frage sollte „in den letzten fünf Jahren“ sagen.

13. **Klasse 4, Geltungsbeginn:** „Für Tage (Ereignisse) davor antwortet das Modell `none`“ gilt nicht für `aufzubewahren`,
    `zuchtbuchAufzubewahren`, `programmstand`, `erloschenAb`, `entzugGeboten`, `rechtInWien`, `rechtInTirol`. Für alte Vorgänge
    gelten nach § 20 Abs 2 Wr., § 21 Abs 3 Tir., § 27 Abs 2 Sbg. die früheren Aufbewahrungspflichten weiter; das steht nirgends.

14. **Klasse 4, Prosa:** (a) Befund in `TirTZG/Besamung.lean`: „müssen … nie geprüfte Spendertiere haben“ liest sich als
    „ungeprüft sein müssen“; besser „brauchen nie geprüfte Spendertiere“ bzw. „§ 10 lit. b verlangt nie …“.
    (b) `SlbgTZG.Verfahren.pruefmitteilung_genuegt` ist `rfl` und zeigt nur, dass `einwandTraegt` nicht zählt, nicht dass die
    Mitteilung die Genehmigung verhindert. (c) Beim Überprüfungsantrag zählt der Postlauf nicht in die Frist (§ 33 Abs 3 AVG);
    `eingebracht` und `tirol_ueberpruefung` sagen nicht, ob der Tag der Aufgabe oder des Einlangens gemeint ist.

## Grenztage aus Stufe 1 (nur aus dem Gesetzestext)

| Gegenstand | Eigenes Ergebnis | Modell |
| --- | --- | --- |
| fünf Jahre ab 10. 3. 2026 | noch am 10. 3. 2031, nicht am 11. 3. | gleich |
| fünf Jahre ab 29. 2. 2028 | letzter Tag 28. 2. 2033 | gleich |
| „vorangegangene fünf Jahre“, Rechtskraft 15. 6. 2021 | 14. 6. 2026 ja, 15. 6. Randtag, 16. 6. nein | gleich (Randtag `offen`) |
| drei Monate, ausgestellt 10. 3. 2026 | 10. 6. zulässig, 11. 6. zu alt | gleich |
| drei Monate, ausgestellt 30. 11. 2026 | 28. 2. 2027 zulässig, 1. 3. zu alt | gleich |
| vier Wochen ab Unterrichtung 2. 3. 2026 | Montag, 30. 3. | gleich |
| vier Wochen der Behörde, Einlangen 2. 3. 2026 | bis 30. 3., Genehmigung ab 31. 3. | gleich |
| Wien 60 Tage ab 2. 3. 2026 | rechnerisch 1. 5. (Feiertag), mit § 33 Abs 2 AVG 4. 5. | gleich (4. 5. `offen`) |
| Wien 90 Tage ab 2. 3. 2026 | rechnerisch 31. 5. (Sonntag), mit Verschiebung 1. 6. | gleich |
| Salzburg Sitzverlegung 15. 3. 2026 | Ablauf 30. 9. 2026 | gleich |
| Salzburg sechs Monate ab 2. 3. 2026 | letzter Tag 2. 9. 2026 | gleich |
| Löschung nach Verarbeitung 10. 3. 2026 | spätestens 10. 3. 2033 | gleich |

## Prüfblatt

Stichproben bei „keine Wirkung“: § 4 Wr. (Änderungen von Zuchtprogrammen), § 14 Tir. (Förderung), § 8 Sbg. (Veröffentlichung):
bestätigt, sie ändern kein modelliertes Ergebnis. Die Angaben zu früheren Fassungen stimmen mit `INDEX.md` überein (nur Tir.
§ 9 und § 12 unter den genannten haben Vorfassungen).

Die wörtlichen Zitate der neuen Dateien stehen in den lokalen Gesamttexten.

Keine Rechtsauskunft.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Verlässlichkeit ist jetzt Eingabe (`Person.verlaesslich`) neben den gesetzlichen Gründen; die Salzburger Frage antwortet „Das ist offen“. |
| 2 | Tirol: getrennte Felder `verbotBescheid` (nur gewinnende Station, nur Abgabe) und `verbotVerordnung`. |
| 3 | Wien, Salzburg: nicht identifiziertes Hybridzuchtschwein ohne Programmforderung ist `offen`. |
| 4 | Satz `ohne_verlaesslichkeit_nie_frei` je Land; Lesarten berichtigt. |
| 5 | Stand `fortsetzungMitgeteilt`, vor der Wirkung `unberuehrt`. |
| 6 | `SlbgTZG.Verfahren.rechtVerlorenNachHerkunft`. |
| 7 | `belegAufzubewahren` mit der gemeinsamen Herde als Eingabe je Land; Frage angepasst. |
| 8 | `loeschpflicht` mit Eingabe `verpflichtet` und den Adressaten je Gesetz. |
| 9 | Umbenannt auf `rechtVerlorenNachAbs9`, `rechtVerlorenNachAbs7`, `nichtDurchVerlegungErloschen`; `gebietErfuellt` entfernt; Eingabe `berechtigtImHerkunftsland`; Salzburger Lesart zu § 5 benannt. |
| 10 | Unter „Nicht modelliert“ ergänzt. |
| 11 | Im Integrationscommit (Module, Modultabelle, Stand). |
| 12, 13, 14 | Frage und Befund umformuliert, Satz `pruefmitteilung_genuegt` entfernt, Postlauf und alte Aufbewahrungspflichten genannt. |
