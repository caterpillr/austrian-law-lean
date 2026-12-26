# Semantische Prüfung: Prostitutionsgesetze Wien, Oberösterreich, Steiermark, Kärnten (Betrieb und Verbote)

Geprüft: die vier Module `…ProstG/Betrieb.lean`, die geänderten Querschnitt- und Verfahrensköpfe, `Fragen/ProstitutionBetrieb.lean`
und der Eintrag in `site/befunde.md`, gegen die Gesetzestexte (Fassung 26. 12. 2026) und die gespeicherten Rechtssätze. Keine RIS-Abfragen,
kein Build. Klasse 1 nach Skill (verdrehte Ungleichung, falsche Rundung): kein Fund.

## Klasse 2: sachliche Widersprüche

**1. Wien: Eine vollstreckbare, noch nicht rechtskräftige Untersagung gibt „darf betrieben werden“.**
`AustrianLawLean/WrProstG/Betrieb.lean`, Feld `Betriebslage.untersagt` (Z. 164–165) und `darfBetreiben` (Z. 183–190).
Das Feld heißt ‚Eine Untersagung ist rechtskräftig‘. § 13 Abs 6 Satz 1 WPG sagt aber: „Der Bescheid über die Untersagung ist sofort
vollstreckbar“ (Abs 5: keine aufschiebende Wirkung), und § 17 Abs 2 lit b bestraft den Betrieb „trotz einer vollstreckbaren Untersagung“.
Gegenbeispiel: Untersagung zugestellt, Beschwerde offen, also `untersagt := false`; `darfBetreiben` liefert `.ja`.
Nach Rechtskraft erlischt zusätzlich die Kenntnisnahme (Satz 2). Dasselbe gilt für die Schließung (§ 17 Abs 2 lit e): Sie ist im Docstring
als nicht geprüft genannt, das Ergebnis ist trotzdem `.ja`.
*Behebung:* Feld auf ‚vollstreckbare Untersagung (§ 13 Abs 6, § 17 Abs 2 lit b)‘ umstellen und ein Feld `geschlossen` (§ 14) ergänzen,
je mit Beispiel `.nein`.

## Klasse 3: überzogene oder unvollständige Aussagen

**2. Wien: `neueMeldungNoetig` bleibt nach erfolgter neuer Meldung bei „ja“.** `WrProstG/Betrieb.lean` Z. 88–101.
§ 5 Abs 7 verlangt die Meldung „vor einer Wiederaufnahme“; ist sie erstattet, ist die Pflicht erfüllt. Die Eingaben
`beendigungGemeldet` und `frueherSechsMonateGefehlt` kennen keine spätere Meldung; der Docstring sagt sogar ‚auch wenn das schon früher
war und sie seither wieder untersucht wurde‘. Gegenbeispiel: Lücke 2024, neu gemeldet 2025, Stichtag 2026: `.ja`.
*Behebung:* Eingabe `seitherNeuGemeldet` (dann zählt nur die Sechs-Monats-Regel) oder beide Eingaben ausdrücklich als
‚seit der letzten Meldung‘ bezeichnen.

**3. Wien: `verfallen` mit später bekannt gewordener berechtigter Person.** `WrProstG/Betrieb.lean` Z. 346–356 und `verfall_sechs_monate`.
§ 15 Abs 3 stellt darauf ab, ob „innerhalb eines Zeitraumes von sechs Monaten“ niemand bekannt wurde. `berechtigteBekannt` hat keinen
Zeitbezug, der Satz sagt ‚mit bekannter berechtigter Person nie‘. Wird die Person erst nach Fristablauf bekannt und setzt man `true`,
kommt `.nein`, obwohl die Sachen verfallen sind (dann gilt nur der Anspruch auf den Erlös).
*Behebung:* Eingabe in `innerhalbDerFristBekannt` umbenennen, Docstring und Satztext anpassen.

**4. `site/befunde.md` Z. 775: Werbeverbot zu weit.** ‚Werbeverbot trifft jeden‘ und ‚das Verbot, für Bordelle zu werben‘.
§ 3 Abs 4 Z 3 Stmk ProstG verbietet nur Werbung „auf Plakat- und Werbeflächen, in Radio und Fernsehen sowie im Rahmen öffentlicher
Veranstaltungen“; für andere Träger (Internetseite) gibt das Modell selbst `offen`. ‚auch als Stellenanzeige verkleidet‘ verallgemeinert
ein Erkenntnis zu einem Plakat; der Modulkopf nennt die echte Stellenausschreibung unentschieden.
*Behebung:* die drei Träger nennen, Überschrift etwa ‚Plakatwerbung für Bordelle ist jedermann verboten‘.

**5. Kärnten: Befund behauptet eine Prüfung, die es nicht gibt.** `KtnProstG/Betrieb.lean` Z. 52–53: ‚das Modell prüft dabei alle
Voraussetzungen, auch den Umkreis von 300 m‘. `antragsart` liefert nur die Verfahrensart, `abstandBeiVorhabenZuPruefen` nur, dass der
Abstand zu prüfen ist (ein konstantes `some true`).
*Behebung:* ‚das Verfahren ist das einer neuen Bewilligung; dabei ist auch der Umkreis zu prüfen (Anwendung)‘.

## Klasse 4: kleinere Unschärfen

* `KtnProstG/Betrieb.lean` Z. 108: ‚Ein Plakat vor einer Schule ist verboten‘; § 3 Abs 2 lit d erfasst nur Werbung für Bordelle.
* `KtnProstG/Betrieb.lean` Z. 182: `zutrittZuUntersagen` antwortet `false`, ohne den zweiten Grund des § 8 Abs 3 (Störung von Ruhe und
  Ordnung) zu nennen; im Docstring auf § 8 Abs 4 begrenzen.
* `StmkProstG/Betrieb.lean` Z. 294: `verordnungGilt` setzt voraus, dass die Verordnung weder aufgehoben noch kürzer befristet ist;
  als Annahme nennen.
* `OoeProstG/Betrieb.lean` Z. 300: `peep_ohne_abstand` folgt aus der fehlenden Eingabe; die beiden Teile sind nicht verknüpft
  (im Docstring offengelegt).
* `Fragen/ProstitutionBetrieb.lean`, `frage_ooe_peep_schule`: die Schule kommt im Satz nicht vor (nur `persoenlich := .offen`).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Feld `untersagt` meint die vollstreckbare Untersagung; neues Feld `geschlossen` mit Beispiel `.nein`. |
| 2 | Beide Angaben gelten ausdrücklich nur seit der letzten Meldung. |
| 3 | Eingabe heißt `innerhalbDerFristBekannt`, Text angepasst. |
| 4 | Befund nennt die drei Werbeträger und lässt die echte Stellenanzeige offen. |
| 5 | Befund sagt, dass das Modell die Voraussetzungen dort nicht prüft. |
| Klasse 4 | Docstrings zu `werbung_bei_kindern`, `zutrittZuUntersagen`, `verordnungGilt` berichtigt; die zwei übrigen Punkte sind im Docstring offengelegt und bleiben. |

## Schlussdurchsicht

Alle Aussagen der vier Module noch einmal gegen den Gesetzestext gelesen. Kein Fund der Klasse 1 oder 2. Geändert:

* `WrProstG.Betrieb.darfBetreiben` kennt jetzt auch § 11 Abs 2 (Auftrag nicht fristgerecht erfüllt: weitere Verwendung unzulässig, `nein`).
* `OoeProstG.Betrieb.herkunftsBescheinigungNoetig`: ‚auch‘ gestrichen; § 7 Abs 2 Z 2 sagt nicht, ob die Bescheinigung des Herkunftsstaats
  zusätzlich zur österreichischen beizubringen ist.
* `StmkProstG.Betrieb`, Spannung zu § 7 Z 3: Der Text sagt jetzt, dass VwGH 2003/09/0143 die Lesart voraussetzt und nicht eigens entscheidet.
