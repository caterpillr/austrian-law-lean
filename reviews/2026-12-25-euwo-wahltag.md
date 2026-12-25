# Review: EuWO, Wahlbehörden, Wahlhandlung und Stimmabgabe am Wahltag (§§ 4 bis 9a, 39 bis 45, 47 bis 61, 85)

Gegenstand: `EuWO/Wahlbehoerden.lean`, `EuWO/Wahlhandlung.lean`, `EuWO/Stimmabgabe.lean`, `Fragen/EuropawahlWahltag.lean`.
Reihenfolge: zuerst die Normtexte (dazu § 84, § 91) und die Signaturen, eigene Antworten, dann das Modell. Zur Kontrolle
gelesen: § 32, § 39 in der Fassung ab 1. Jänner 2028 und in der Fassung am 26. Mai 2019, §§ 9, 47, 61, 85 am 26. Mai 2019,
§ 9a am 1. März 2010.

## Eigene Antworten vor dem Blick auf das Modell (nur Wortlaut)

| Frage | Antwort |
| --- | --- |
| Flugzettel in der Verbotszone am Wahltag | verboten, bis 218 Euro |
| Kein Ausweis, der Mehrheit persönlich bekannt | zuzulassen, wenn kein Einspruch; gilt nicht ohne Weiteres für Wahlkartenwähler |
| Wahlkarte ohne Ausweis, bekannt | § 56 Abs 1 verlangt die Urkunde; ob § 53 Abs 3 hilft, ist mindestens zweifelhaft |
| Verschrieben | neuer Stimmzettel auf Verlangen |
| Zeuge zehn Tage vorher | noch rechtzeitig; neunter Tag zu spät, außer Verfügung nach § 5 Abs 4 |
| Sprengelwahlbehörde, acht Stunden | Grundbetrag 100 Euro, Anpassung nach Abs 2 |
| Neun Beisitzer, vier anwesend | nicht beschlussfähig (fünf nötig) |
| Wahlzeit bis 18 Uhr | unzulässig |
| § 9 Abs 2, genau 10 % | keine Änderung |
| § 9 Abs 3 und 4 | sechs Wochen; drei Monate, keine Verschiebung, Postlauf wird eingerechnet (§ 84) |
| § 39 Abs 7 | bis 31.12.2027 ein Wahllokal je Gebäude, ab 1.1.2028 alle |

## Ergebnis

Alle acht Antworten in `Fragen/EuropawahlWahltag.lean` decken sich mit den eigenen. Die Grenztage und Schwellen (§ 6 Abs 2,
§ 7 Abs 1 bei gerader und ungerader Zahl, § 9 Abs 1 und 2, § 39 Abs 2 und 7, § 40 Abs 3, § 44 Abs 1, § 47 Abs 1) stimmen;
`tools/zitate.py` meldet für die drei Module „OK“. Keine Funde der Klasse 1. Vier Funde der Klasse 2, zehn der Klasse 3,
einige Unschärfen.

## Funde

### 1. Klasse 2: DIN A4 quer genügt nicht, obwohl der Kopf „in beiden Richtungen“ sagt

`EuWO/Stimmabgabe.lean`, `groesseGenuegt`: `groesseGenuegt 297 210 = false` (nachgerechnet). Der Kopf, Abschnitt
„Lesarten“, sagt: „DIN A4 wird als mindestens 210 mal 297 mm gelesen, in beiden Richtungen.“ § 61 Abs 3 verlangt nur das
Format, keine Ausrichtung. **Vorschlag:** `210 ≤ min b h ∧ 297 ≤ max b h`, mit Beispiel `groesseGenuegt 297 210 = true`.

### 2. Klasse 2: Aufhebung nicht rechtswidriger Entscheidungen wird ausgeschlossen

`EuWO/Wahlbehoerden.lean`, `aufhebungMoeglich`: `rechtswidrig = false` gibt `some false`; der Doc-Kommentar nennt die
Rechtswidrigkeit „die Voraussetzung“. § 5 Abs 3: „Im Rahmen dieses Aufsichtsrechts kann die Bundeswahlbehörde
insbesondere rechtswidrige Entscheidungen … aufheben oder abändern.“ „insbesondere“ nennt ein Beispiel, keine Grenze.
**Vorschlag:** Ergebnis als `Wertung`: rechtswidrig `ja`, sonst `offen`; Berichtigungs- und Beschwerdeverfahren `nein`.
Dabei als Lesart nennen, dass der Text dort nur „nicht abgeändert“ sagt, nicht „nicht aufgehoben“.

### 3. Klasse 2: `@key 10001436/p59/abs2` steht an einer Funktion, die Abs 2 nicht modelliert

`EuWO/Stimmabgabe.lean`, `besondereBehoerdeBesucht`: Die Funktion bildet § 59 Abs 1 Satz 1 ab (Besuch bei Wahlkarte nach
§ 26 Abs 2). § 59 Abs 2 verweist auf § 58 Abs 3 und 4 und lässt die Entgegennahme von Wahlkartenstimmen Anwesender zu;
beides kommt nicht vor. **Vorschlag:** `@key 10001436/p59/abs1/satz1`; Abs 2 mit Begründung `@nicht-modelliert` oder
modellieren.

### 4. Klasse 2: „Alle Funktionen mit Wahltag liefern für frühere Wahltage `none`“ trifft nicht zu

Ohne Stichtagsprüfung sind `anweisungBis` (`Wahlbehoerden.lean`), `datenBisLandeswahlbehoerden`,
`datenBisBundeswahlbehoerde` (`Wahlhandlung.lean`) und `besondereBehoerdenBis` (`Stimmabgabe.lean`). `festsetzungBis` hat
gar keinen Wahltag und rechnet für jede Wahl „28. Tag nach dem Stichtag“; am 26. Mai 2019 lautete § 39 Abs 2
„spätestens am dreißigsten Tag vor dem Wahltag“ (`NOR40202832`). **Vorschlag:** `festsetzungBis` mit Wahltag und
`Option`; die anderen ebenso oder den Satz in den drei Köpfen auf die betroffenen Funktionen einschränken.

### 5. Klasse 3: `zulassung` gibt auch dem Wahlkartenwähler ohne Urkunde ein `ja`

`EuWO/Wahlhandlung.lean`, `zulassung`: Kein Eingang für die Wahlkarte. `zulassung w false true false = .ja`, während
`Stimmabgabe.wahlkartenZulassung w true false true = .offen` für denselben Sachverhalt. Nur die Frage
`frage_ohne_ausweis` sagt „gilt für Wähler ohne Wahlkarte“, der Doc-Kommentar nicht. Die Eintragung im Wählerverzeichnis
(§ 54 Abs 1) wird ebenfalls still vorausgesetzt. **Vorschlag:** Beides im Doc-Kommentar nennen oder `wahlkarte` als
Eingabe (dann `offen`).

### 6. Klasse 3: § 84 Abs 2 (Postlauf) fehlt

„Die Tage des Postlaufes werden in die Frist eingerechnet.“ Die Köpfe nennen nur Abs 1. `antragRechtzeitig` sagt nicht,
was `tag` ist; gemeint sein muss der Tag des Einlangens, nicht der Postaufgabe (anders als § 33 Abs 3 AVG). Dasselbe gilt
für `zeugeNamhaft` und `austauschRechtzeitig`. **Vorschlag:** § 84 Abs 2 in „Lesarten“ und in den drei Doc-Kommentaren:
`tag` ist der Tag des Einlangens.

### 7. Klasse 3: § 5 Abs 4 fehlt an den Terminen, die er nennt

`zeugeNamhaft` (`.verspaetet`), `austauschRechtzeitig` (`some false`) und `anweisungBis` liegen in §§ 47 und 85, für die
die Bundeswahlbehörde eine Überschreitung zulassen kann. `terminUeberschreitung` steht in einem anderen Modul, die
Doc-Kommentare verweisen nicht darauf. **Vorschlag:** Dort „ohne Verfügung nach § 5 Abs 4“ ergänzen.

### 8. Klasse 3: Die Tage der Entschädigung fehlen

`entschaedigung`: § 9 Abs 1 gibt den Anspruch für die Tätigkeit „am Wahltag sowie am ersten und vierten Tag nach dem
Wahltag“. Die Funktion hat keinen Tag und nennt die Bedingung auch nicht als Annahme; für eine Sitzung an einem anderen
Tag läse man denselben Betrag. **Vorschlag:** Tag als Eingabe (`wahltag`, `wahltag + 1`, `wahltag + 4`, sonst `none`).

### 9. Klasse 3: Voraussetzungen des § 47 Abs 1 still erfüllt

`zeugeNamhaft` trägt `@key` für Satz 1 und 2, prüft aber nicht: örtliche oder besondere Wahlbehörde (eine
Bezirkswahlbehörde ergäbe `.zulaessig`), schriftlich, durch den zustellungsbevollmächtigten Vertreter oder dessen
Bevollmächtigten, an die Bezirkswahlbehörde. `austauschRechtzeitig` lässt „durch die für die Namhaftmachung befugten
Personen“ weg; `darfBetreten .wahlzeuge` den Eintrittschein. **Vorschlag:** Als Eingaben oder ausgewiesene Annahmen.

### 10. Klasse 3: `@key` deckt mehr, als modelliert ist

* `wahlleiterAllein`, `@key 10001436/p8`: § 8 Abs 1 Satz 2 (Vertrauensleute heranziehen) kommt nicht vor.
* `auszahlungBis`, `@key 10001436/p9/abs3`: Satz 2 (zuständige Behörde: Gemeinde bei Z 1 bis 3, Bezirksverwaltungsbehörde
  bei Z 4) kommt nicht vor und ist rechenbar.
* `wahlortAnstalt`, `@key p58/abs1/satz1` und `p60`: Die Befugnis, Sprengel zu errichten, ist nur Eingabe.

### 11. Klasse 3: Identitätsfunktionen als Modell

`briefwahlKarteEntgegennehmen b = b` und `behoerdeEntscheidet b = b` (beide `Stimmabgabe.lean`) sind nach AGENTS.md („eine
Identität ist kein Modell“) kein Modell. Bei `einspruchZulaessig` fehlt außerdem, dass der Einspruch nur gegen die
Zulassung „aus diesem Grund“ (Zweifel über die Identität) geht. **Vorschlag:** Eine Funktion „Behörde entscheidet über
den Einspruch“ mit Zweifel, Werber und Zeitpunkt; die Briefwahlkarte mit Art des Wahllokals oder `@nicht-modelliert`.

### 12. Klasse 3: `sprengelZulaessig` sagt ab 30 Wählern `ja`

§ 40 Abs 3 stellt nur unter 30 Wählern eine zusätzliche Bedingung. Ob ein Sprengel gebildet werden darf (Abs 1 größere
Gemeinden, Abs 2 Streulage), ist nicht geprüft. **Vorschlag:** Name und Doc-Kommentar auf „kein Hindernis aus Abs 3“.

### 13. Klasse 3: `vermerken` beim fehlenden Stimmzettel ist eine nicht ausgewiesene Lesart

`ausgabe w true false false = some ⟨true, true⟩`. § 54 Abs 5 verlangt den Vermerk für die „Aushändigung eines weiteren
amtlichen Stimmzettels“; im Fall des Abs 2 Satz 2 spricht der Text von „einen amtlichen Stimmzettel“. **Vorschlag:** Als
Lesart nennen oder `vermerken` dort offen lassen.

### 14. Klasse 3: `@nicht-modelliert` ohne tragenden Grund

`p51/abs1/satz2` (Lokal nach der Stimmabgabe verlassen), `p54/abs6/z3` (Ausdruck jeder vollen Seite), `p54/abs6/z5`
(Einsichtsberechtigte, eine Personenliste), `p58/abs3/satz1` (Besuch im Liegeraum bei eingeschränkter Mobilität) und
`p49/abs3/satz1` (Reihenfolge) sind rechenbar; die Begründung beschreibt nur den Inhalt.

## Unschärfen (Klasse 4)

* `strafrahmen`: Der Satz „Beim Kuvert ist auch die Versendung des Kuverts selbst nicht Voraussetzung.“ hat im Text von
  § 50 keine Grundlage. Streichen.
* Befund zu § 39 Abs 9: **trifft zu.** Am 26. Mai 2019 (`NOR40202832`) stand die Übermittlung in Abs 7 und der Verweis
  „gemäß Abs. 7“ in Abs 8; nach der Umnummerierung (§ 91 Abs 16) steht sie in Abs 8, Abs 9 verweist noch auf Abs 7, auch
  in der Fassung ab 2028 (`NOR40250923`). Der Satz „wurde … die Absatzbezeichnung ‚(7)‘ des bisherigen § 39 Abs 6
  eingefügt“ ist verunglückt; besser: der bisherige Abs 6 wurde Abs 7, Abs 7 wurde Abs 8, Abs 8 wurde Abs 9. Nach
  AGENTS.md 8a gehört der Fund auch nach `site/fehler/`.
* Zweiter Verweisfehler, nicht vermerkt: § 9a Abs 8 nennt „die gemäß Abs. 2 erteilte Akkreditierung“; akkreditiert wird
  nach Abs 3, Abs 2 regelt die Rechtsstellung (ebenso schon am 1. März 2010).
* `barrierefreiheit`: Ab 2028 gilt ein neuer Wortlaut (`NOR40250923`, „Alle Wahllokale müssen … barrierefrei erreichbar
  sein“, § 91 Abs 18). Weder Fassung noch § 91 Abs 18 stehen im Kopf; das Zitat im Doc-Kommentar gibt die alte Fassung
  verkürzt wieder („ist sicherzustellen, dass … sein werden“).
* `pauschale` trägt `@key p85/abs1/satz2`, die 2,00 Euro stehen aber nur im Beispiel; ebenso die 15 und 5 Prozent bei
  `reserveSpanne`. Als benannte Konstanten mit Satz.
* „Geltungsbeginn“ in `Wahlbehoerden.lean`: Von § 7 nennt § 91 Abs 17 nur Abs 1 und 3; § 85 Abs 1 und 2 fehlen in der
  Aufzählung.
* `zusaetzlicheVertrauenspersonen`: „Vertrauenspersonen nach § 15 Abs 4 NRWO (Abs 1) zählen nicht mit“ liest sich, als
  zählten sie nicht als Vertretung; nach Abs 2 tun sie das. Gemeint ist wohl die Höchstzahl zwei.
* `antragRechtzeitig`: Für den Antrag an eine Behörde ist § 32 Abs 2 AVG die nähere Regel als § 902 Abs 2 ABGB (gleiches
  Ergebnis).
* `wahlleiterAllein`: `ohne_grund_nie` sagt `nein`, obwohl die Fälle des § 32 (Ladung durch den Bundeswahlleiter)
  ausgenommen sind; im Docstring des Satzes nennen.

## Prüfblatt und Rechtsprechung

§§ 41, 42 und 83 nochmals gelesen: „no effect“ trägt für die gerechneten Regeln (§ 83 betrifft nur den Weg der
schriftlichen Anbringen). Die Zeile zu § 84 erfasst nur Abs 1 (Fund 6). Wiederholt: Suchworte „Europawahlordnung UND
Wahlzelle“ (VfGH): ein Rechtssatz, W I 2/2014, wie angegeben; die Suche in den Entscheidungstexten liefert zusätzlich
W I 6/2016 (Bundespräsidentenwahl, nicht gelesen). Die im Kopf von `Wahlbehoerden.lean` behauptete Abfrage zu § 5 fehlt in
der Tabelle des Prüfblatts; nachgeholt, VfGH und VwGH ohne Rechtssatz.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| K2 1 `groesseGenuegt` | Größe in beiden Ausrichtungen (`min`/`max`), Beispiel 297 × 210. |
| K2 2 `aufhebungMoeglich` | Ergebnis `Wertung`: rechtswidrig `ja`, sonst `offen`, Berichtigung und Beschwerde `nein`. |
| K2 3 `besondereBehoerdeBesucht` | `@key` auf § 59 Abs 1 Satz 1; Abs 2 als nicht modelliert mit Grund. |
| K2 4 Funktionen ohne Datumsgrenze | `anweisungBis`, `festsetzungBis`, `datenBisLandeswahlbehoerden`, `datenBisBundeswahlbehoerde`, `besondereBehoerdenBis` liefern vor 2024 `none`. |
| K3 5 `zulassung` | Eingabe `wahlkarte`; für Wahlkartenwähler `none` und Verweis auf `wahlkartenZulassung`; Eintragung als Annahme genannt. |
| K3 6 § 84 Abs 2 | Im Kopf zitiert; `tag` in den Docstrings als Tag des Einlangens benannt. |
| K3 7 § 5 Abs 4 | Bei `zeugeNamhaft`, `austauschRechtzeitig`, `anweisungBis` genannt. |
| K3 8 `entschaedigung` | Eingabe `tagNachWahl` (0, 1, 4), sonst `none`. |
| K3 9 stille Voraussetzungen | Als Annahmen in den Docstrings ausgewiesen. |
| K3 10 `@key` zu weit | § 8, § 9 Abs 3, § 58, § 60 auf die modellierten Sätze eingeschränkt, Rest mit Grund. |
| K3 11 Identitäten | `briefwahlKarteEntgegennehmen` und `behoerdeEntscheidet` entfernt; `einspruchZulaessig` verlangt den Grund Identität. |
| K3 12 `sprengelZulaessig` | Umbenannt in `zustimmungGewahrt`, Docstring auf Abs 3 beschränkt. |
| K3 13 `ausgabe` | `vermerken` ist beim Ersatz eines fehlenden Stimmzettels `offen`. |
| K3 14 Gründe | Zu den genannten Stellen ergänzt. |
| K4 | Satz zum Kuvert gestrichen; Befund zu § 39 Abs 9 neu gefasst; Befund zu § 9a Abs 8 ergänzt; Fassung 2028 genannt; Konstanten `pauschalsatzCent`, `reserveProzent`, `weitereReserveProzent`; Geltungsbeginn, Vertrauenspersonen, § 32 Abs 2 AVG und § 32 bei `ohne_grund_nie` berichtigt. |
| K4 `site/fehler/` | Nicht angelegt: Die Seite verlangt ein Issue, das aus diesem Beitrag nicht eröffnet wird. Offener Punkt für den Beitrag. |
