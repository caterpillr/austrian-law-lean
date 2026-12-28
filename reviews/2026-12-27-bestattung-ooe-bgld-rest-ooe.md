# Review: Oö. Leichenbestattungsgesetz 1985 (Totenbeschau, Pflicht, Überführung, Anlagen)

Datum: 27. Dezember 2026. Eine frische Claude-Instanz (Sonnet), zuerst Gesetzestext und Signaturen, dann Modell. Kein Mensch hat
die Funde geprüft, kein Lean-Lauf. Keine Rechtsauskunft. `d` steht für einen Stichtag in 2026.

## Antworten vor dem Sichten des Codes
anzeige nein (Reihenfolge § 3 Abs 2 lit a); obduktion nein (§ 10 Abs 5); aufbahrung nein, außer § 16 Abs 2 oder Entscheidung des
Bürgermeisters; rueckgriff nein, Rückgriff „kann“; urne Überführung nein, außerhalb der Anlage § 21a; ueberfuehrung nein, aber
enterdigte Leiche (§ 27); aufnahme nein, außer Gesetz; eigentuemerwechsel: keine ausdrückliche Zustimmung, Zwischenzeit offen.

## Klasse 1 (falsche Antwort)
- **F1** `Totenbeschau.verbringungZulaessig` (auch `vor_der_beschau`): `d false false true true = some true`, ohne jede Zustimmung. § 5 Abs 3
  Satz 2 „Dies gilt nicht, wenn …“ hebt nur das Verbot des Abs 3 auf; Abs 1 Z 1 oder 2 bleibt nötig. Vorschlag: `zwingend && (stimmtZu || bescheinigt)` oder `offen`.
- **F2** `Anlagen.bewilligungZuErteilen`: verlangt Z 4 auch bei wesentlicher Änderung. § 31 Abs 3 Z 4: „im Fall der Errichtung eines Friedhofs
  oder einer Urnenstätte“. Änderung eines Friedhofs mit `z == 4 → .nein` gibt `nein`. Vorschlag: Maßnahme als Eingabe.
- **F3** `Totenbeschau.einwilligung`/`rang`: Verschwägerte stehen fest hinter allen (4,0). § 10 Abs 5 gibt ihnen keinen Vorrang und keinen Nachrang
  (außer Partner vor ‚Verwandten‘, Ehegatten der Nachkommen). `[⟨.geschwister,true⟩, ⟨.verschwaegert,false⟩] = ja` (etwa Schwiegermutter, gerade Linie,
  widerspricht); umgekehrt `nein` (so im Satz `rangfolge_obduktion`). Der Dateikopf sagt selbst „keinen genannten Rang“: bei Widerspruch `offen`.
- **F4** `Pflicht.aufbahrungZulaessig`: § 16 Abs 2 fehlt. „so kann die Aufbahrung in der vorgeschriebenen Weise erfolgen“ (kirchliche Vorschrift).
  `d .sonst 30 false .nein = some .nein` für den in der Kirche aufgebahrten Würdenträger. Der Kopf nennt nur Satz 3 als nicht modelliert.
- **F5** `Ueberfuehrung.bewilligungNoetig .enterdigt`: immer `true`. (a) § 22 Abs 1 definiert Überführung als Beförderung „außerhalb der Gemeinde des
  Sterbeorts“; Umbettung im selben Friedhof (`d .enterdigt false false`) ist keine. Die Lesart im Kopf entscheidet das fest (mindestens `offen`).
  (b) § 27 erklärt § 22 Abs 4 für anwendbar: enterdigte Leiche aus einem anderen Land mit eingehaltenen Vorschriften braucht keine weitere
  Bewilligung; `Was` kann nicht beides zugleich sein, `.enterdigt` gibt `true`.

## Klasse 2 (Bedingung fehlt oder Behauptung zu weit)
- **F6** `Pflicht.aufbahrungZulaessig`, `!zugestimmt → nein`: nach § 16 Abs 1 Satz 4 entscheidet bei Versagung „auf Antrag der Bürgermeister“, ob Bedenken
  entgegenstehen. Keine Eingabe dafür, nicht unter „Nicht modelliert“.
- **F7** ebd.: `d .sterbehaus 2 false .nein = ja`, ohne Eingabe zur Totenbeschau. § 5 Abs 2 erlaubt die Aufbahrung davor „nur mit Zustimmung“;
  `Totenbeschau.veraenderungZulaessig d false false = some false` sagt das Gegenteil. Vorschlag: Eingabe oder Annahme ‚nach der Totenbeschau‘ nennen.
- **F8** `Ueberfuehrung.erdbestattungsortZulaessig .bewilligteStaette = true`: § 18 Abs 4 verlangt Anzeige und Bescheid, „ob … die Beisetzung zulässig ist“.
- **F9** `Ueberfuehrung.sargVorschrift .holzMitDichterEinlage = true`: § 23 Abs 1 verlangt zusätzlich, den Holzsarg „luftdicht abzudichten“.
  Ein Holzsarg mit Einlage, nicht abgedichtet, gilt im Modell als genügend.
- **F10** `Ueberfuehrung.unternehmerPflichten`: `.scheinBeilegen` bei jeder bewilligungspflichtigen Überführung. Für enterdigte Leichen nennt § 27 nur
  „§ 25 Abs. 2 und 3“, nicht Abs 1.
- **F11** `Ueberfuehrung.urneOrdnungsgemaess d false true false = false`: nach rechtmäßiger Teilaschenentnahme (§ 20 Abs 5) ist nicht die gesamte Asche
  in der Urne. Ausnahme oder Annahme fehlt.
- **F12** `Ueberfuehrung.staetteZuBewilligen d false false _ = nein`: „Die Bewilligung ist zu erteilen, wenn“ sagt zum anderen Fall nichts (Umkehrschluss;
  `auflassungZuBewilligen` gibt beim gleich gebauten § 31 Abs 5 richtig `offen`).
- **F13** `frage_ooe_eigentuemerwechsel`: ‚Nein‘ auf ‚bevor er es weiterführen darf‘. § 31 Abs 6 regelt nur, wann die Weiterführung „als genehmigt“ gilt; ob
  vor Ablauf der drei Monate betrieben werden darf, sagt der Text nicht (das Modell gibt am Tag davor selbst `nein` = nicht genehmigt).

## Klasse 3 und 4
- **F14** `Pflicht.anzeigeNoetig d false false = false`, der Docstring sagt „Jede Aufbahrung, die nicht nach Abs 1 erfolgt“ (so auch § 16 Abs 2 Satz 2).
- **F15** `Totenbeschau.veraenderungZulaessig` hat kein `zwingend` (§ 5 Abs 3 Satz 2: Änderung der Lage aus zwingenden Gründen). **F16** `Totenbeschau.mussAufbewahren`: das `offen`-Fenster von genau einem Jahr steht nicht im Text. `berufen` gibt `herangezogen`, obwohl § 2 Abs 5
  „kann … heranziehen“ sagt.
- **F17** `versagungZulaessig`, `sargNoetigErfuellt`, `beerdigungZulassen` sind Identitäten, `abschnittGiltSinngemaess` und `teilVerweigerungErlaubt`
  Konstanten (AGENTS 3.2: kein Modell); `versagen_nur_zwingend` steht als Schlüsselsatz in der Modultabelle.
- **F18** `frage_ooe_ueberfuehrung`: ‚nur, wenn im Totenbeschauschein‘ Bedenken stehen; enterdigte Leichen brauchen sie immer (§ 27).
- **F19** „Nicht modelliert“ lückenhaft: § 15 Abs 6 (Bestattungspflicht und Übergabe; `Gegenstand` zitiert ihn nur), § 11 Abs 1 Satz 1 und 2 und
  Abs 2 Satz 3, § 14 Satz 2 (Meldung), § 8 Abs 5 Satz 2 (Einsicht).
- **F20** `OoeLBG/Fristen.lean`, ‚Rechnung‘: „Ausnahmen (nicht modelliert)“ ist veraltet (`Pflicht.spaeteBestattungZuBewilligen`).

## Prüfblatt
- § 1 steht als ‚modelled‘, § 1 Abs 1 (Beschaupflicht, Totgeburten) hat keine Deklaration.
- §§ 34, 35 stehen als ‚nicht modelliert‘ und ‚no effect‘, `Anlagen.unterlagen` modelliert beide. § 38 ‚nur Sperre‘ ebenso ungenau.
- Art I (WV) ‚no effect‘: Abs 3 bestimmt, wann ein Friedhof konfessionell ist (wirkt auf die Eingabe `Betreiber` in § 33 Abs 1); Abs 2 Satz 3 verlangt
  Anzeige und Bescheid für Beisetzungen in alten Begräbnisstätten. §§ 4 ‚no effect‘: kein Einwand.
- Rechtsprechung nachgeprüft (Vwgh): §31 ein Treffer (95/11/0278, Zitat wortgleich), §§ 10, 22, 26 null. Der Treffer kommt nur mit der Norm
  ‚LeichenbestattungsG OÖ 1985 §31‘, mit dem Langtitel null: die Abfrageform gehört ins Prüfblatt. Fassungsdaten (§ 31 ab 19. 4. 2024, § 2 ab 1. 12. 2023) stimmen.

## Erledigung

| Befund | Was getan wurde |
|---|---|
| F1, F15 | `verbringungZulaessig` verlangt immer Z 1 oder Z 2; `veraenderungZulaessig` mit zwingenden Gründen. |
| F2 | `bewilligungZuErteilen` mit Eingabe `errichtung`; Z 4 nur dann. |
| F3 | Verschwägerte ohne Rang: abweichende Stimmen ergeben `offen`. |
| F4, F6, F7, F14 | `aufbahrungZulaessig` mit kirchlicher Aufbahrung und Totenbeschau (`offen`); die Entscheidung des Bürgermeisters zählt als Zustimmung; Doc-Kommentar zu `anzeigeNoetig` berichtigt. |
| F5 | `bewilligungNoetig` dreiwertig: enterdigt innerhalb der Gemeinde `offen`; aus anderem Land keine weitere Bewilligung. |
| F8 | `erdbestattungsortZulaessig` verlangt in der bewilligten Stätte den Bescheid nach § 18 Abs 4. |
| F9 | Nicht abgedichteter Holzsarg genügt nicht. |
| F10 | Bei enterdigten Leichen kein Totenbeschauschein nach § 25 Abs 1. |
| F11 | `urneOrdnungsgemaess`: Teilaschenentnahme im Doc-Kommentar ausgenommen. |
| F12 | `staetteZuBewilligen` ohne Grund: `offen`. |
| F13, F18 | Fragen genauer gefasst. |
| F16 | `mussAufbewahren`: `offen` nur am zehnten Jahrestag. |
| F17 | Die zwei Konstanten entfernt und im Kopf genannt; `versagen_nur_zwingend` nicht mehr in der Modultabelle. Funktionen mit nur einer Eingabe bleiben: Sie tragen den Stichtag und die Rechtsfolge. |
| F19, F20 | Köpfe ergänzt und berichtigt. |
| Prüfblatt | §§ 1, 34, 35, 38, Art I und die Abfrageform berichtigt. |
