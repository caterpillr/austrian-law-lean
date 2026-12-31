# Review: Oö. LVBG, §§ 3, 22, 25a, 25c, 48a Abs 1 bis 3, 51a

Keine Rechtsauskunft. Unabhängige Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`.

Gegenstand: `AustrianLawLean/OoeLVBG/{Teilzeit,Zeitwertkonto,Bildungskarenz,Aufnahme,Folgebeschaeftigung}.lean`,
`AustrianLawLean/Fragen/VertragsbediensteteOoeZeit.lean`, Prüfblatt und Abgleich des Pakets.

## Ergebnis

Zwei Funde der Klasse 1, fünf der Klasse 2, sechs der Klasse 3, ein Sammelfund der Klasse 4. Die Zahlen, Vergleiche und
Rundungen in §§ 25c, 48a und 51a stimmen in den geprüften Fällen mit dem Wortlaut überein. Die Fehler liegen bei
Voraussetzungen und Ausnahmen.

## Klasse 1: falsches Ergebnis

### 1. Am achten Geburtstag „offen“, obwohl der spätere Schuleintritt den Anspruch trägt

Ort: `Teilzeit.imAlter` (`Teilzeit.lean`, ab Zeile 83), damit `alterErfuellt` und `teilzeit`.

§ 25a Abs 3: „bis längstens zur Vollendung des achten Lebensjahres oder einem späteren Schuleintritt des Kindes zu gewähren.“

Der Zweig „Geburtstag selbst ist offen“ steht vor der Prüfung des Schuleintritts. Liegt der Schuleintritt später, bejahen
beide Zählweisen des Geburtstags den Anspruch. Nachgerechnet mit `#eval` (Kind geboren 10. 3. 2020, Schuleintritt
3. 9. 2029):

* Stichtag 10. 3. 2028: `some .offen`
* Stichtag 11. 3. 2028: `some .zuGewaehren`

Ebenso betroffen ist die Fassung mit dem siebenten Jahr und das Übergangsfenster 2022/2023.

Vorschlag: zuerst `if Datum.lt stichtag schuleintritt then .ja`, danach die Geburtstagsprüfung. Ein Satz für genau diesen
Tag.

### 2. Zweijahres-Vorrückung auch für msl-Musikschullehrer, für die § 64a andere Dauern anordnet

Ort: `Aufnahme.vorrueckungNachZwei` (`Aufnahme.lean`, ab Zeile 174); Modulkopf, Prüfblatt Zeile § 61, Abgleich Zeile
§ 22 Abs 1a.

§ 64a Abs 4: „Abweichend vom § 22 Abs. 1a erfolgt die Vorrückung“, von den Stufen 5 bis 9 „nach jeweils drei Jahren“, von
10 bis 12 „nach jeweils vier Jahren“. § 22 Abs 2 verweist ausdrücklich auf § 64a.

Gegenbeispiel: Vertragslehrkraft msl, Entlohnungsstufe 7, letzte Vorrückung 1. 7. 2025, Stichtag 1. 7. 2027.
`vorrueckungNachZwei false` gibt `some true`; nach § 64a erst nach drei Jahren. In Stufe 10 wären es vier.

Die Funktion hat keine Eingabe dafür, und § 64a kommt im Modul nicht vor. § 22 Abs 2 sagt für übrige Vertragslehrkräfte
außerdem „frühestens nach Ablauf“; ein festes `true` ist dort mehr als der Text.

Vorschlag: Eingabe für die Gruppe (kein Lehrer, Lehrkraft ohne besondere Dauer, msl mit Stufe). Für msl entweder § 64a
Abs 4 modellieren oder `none`. § 64a in Kopf, Prüfblatt und Stand nennen.

## Klasse 2: irreführend

### 3. Kündigung nach § 25a Abs 9 ohne ihre Voraussetzungen

Ort: `Teilzeit.kuendigungRechtzeitig` (ab Zeile 223).

§ 25a Abs 9 Satz 3: „Wird jedoch während der Teilzeitbeschäftigung gemäß Abs. 3 ohne Zustimmung des Dienstgebers eine
weitere Erwerbstätigkeit aufgenommen, kann der Dienstgeber binnen acht Wochen ab Kenntnis eine Kündigung aussprechen.“

Der Satz steht im Absatz für die dort genannten Gruppen. `geschuetzt` hat dafür `gruppeAbs9`, `kuendigungRechtzeitig` nicht.
Eine Vertragsbedienstete nach § 2 Abs 1 bekommt `some .ja`, ebenso jemand, der mit Zustimmung oder außerhalb der Teilzeit
erwerbstätig ist. Beispiel: Kenntnis 1. 3. 2027, Erklärung 2. 3. 2027 ergibt `some .ja` ohne jede weitere Angabe.

Vorschlag: `gruppeAbs9`, `waehrendTeilzeit`, `ohneZustimmung` als Eingaben; sonst `none`. Alternativ die Funktion auf
„innerhalb der acht Wochen“ umbenennen und die Voraussetzungen im Docstring als Annahme nennen.

### 4. Lesart zum 31. Oktober widerspricht dem Code

Ort: `Zeitwertkonto.aenderungRechtzeitig` (ab Zeile 171) und Kopf `## Lesarten` (ab Zeile 48).

Der Kopf sagt: Fällt der Tag auf Samstag, Sonn- oder Feiertag, „ist offen, ob der nächste (bei 31. Oktober) … Werktag
zählt“. Der Code verschiebt fest mit `Regel.zivilrecht` und gibt für den Eingang am 2. 11. 2027 (Wirkung 2028,
31. 10. 2027 ist Sonntag) `some .ja`. Der Satz `ooelvbg_aenderung_grenzen` legt dasselbe für 2. 11. 2026 fest.

Vorschlag: entweder die Verschiebung nach § 903 ABGB als angewandte Regel in den Kopf schreiben, oder das Ergebnis
zwischen 31. 10. und dem nächsten Werktag auf `.offen` setzen.

### 5. Frage zur Aufnahme ohne Staatsbürgerschaft

Ort: `frage_vertragsbediensteteooezeit_aufnahme`.

§ 3 Abs 2: Die Voraussetzung wird „auch von Personen gemäß § 2 Z 2 bis 4 Oö. Berufsqualifikationen-Anerkennungsgesetz“
erfüllt, außer in vorbehaltenen Verwendungen.

Die Frage lautet allgemein „ohne österreichische Staatsbürgerschaft“. Die Antwort nennt nur das Absehen nach Abs 4. Wer zu
den gleichgestellten Personen gehört, liest daraus, er brauche Bewerbermangel und eine Nachsicht. Er braucht beides nicht.
Für vorbehaltene Verwendungen fehlt umgekehrt § 11 (siehe Fund 6).

Vorschlag: Antwort um Abs 2 und § 11 ergänzen.

### 6. Vorbehaltene Verwendung: § 11 fehlt neben § 3 Abs 4

Ort: `Aufnahme.aufnahme` (ab Zeile 108), `staatErfuellt`.

§ 11 Abs 1: Vertragsbedienstete ohne österreichische Staatsbürgerschaft „dürfen nicht“ auf den dort beschriebenen
Arbeitsplätzen verwendet werden. § 11 Abs 4 erlaubt das Absehen nur, wenn geeignete Bewerber fehlen oder in besonderen
Fällen ohne Beeinträchtigung dienstlicher Interessen.

`staat := .sonst, vorbehalten := .ja, absehensGrund := .ja` ergibt `some .nurMitAbsehen`. `absehensGrund` umfasst auch
„soziale Gründe“ und „gesetzliche Verpflichtungen“, die in § 11 Abs 4 nicht stehen. Bei `.sonst` wird `vorbehalten` gar
nicht gelesen.

Vorschlag: bei nicht österreichischer Staatsbürgerschaft und vorbehaltener Verwendung eine eigene Eingabe für die
Nachsicht nach § 11 Abs 4; ohne sie `ausgeschlossen`, bei offener Wertung `offen`.

### 7. Verbot „nein“ während des laufenden Dienstverhältnisses

Ort: `Folgebeschaeftigung.untersagt` (ab Zeile 78).

§ 51a Abs 1 regelt die Zeit „nach Beendigung des Dienstverhältnisses“. Für `taetigAm ≤ ende` sagt er nichts; dort gilt
anderes Recht (Nebenbeschäftigung, § 14). `untersagt { musterFall with taetigAm := ⟨2027,3,1⟩ }` ergibt `some .nein`, und
`ersatz` gibt `some 0`. Das liest sich als „erlaubt“ (AGENTS: Schweigen ist nicht „nein“).

Vorschlag: `none`, wenn `taetigAm` nicht nach `ende` liegt; den Fall in `verbot_grenzen` anpassen.

## Klasse 3: unvollständig

### 8. „Entgelt“ und „Monatsentgelt“ sind eine Eingabe

Ort: `Folgebeschaeftigung.Fall.entgeltCent`, `unterSchwelle`, `ersatz`; Befund im Kopf.

Abs 1 Satz 2 bemisst den Ersatz am „Monatsentgelts“ (dazu § 15 Abs 2: Zulagen sind zuzuzählen). Abs 2 Z 2 stellt auf das
„Entgelt“ ab. Das Modell setzt beide gleich, ohne das als Annahme zu nennen. Der Befund sagt „Monatsentgelt“, wo Z 2
„Entgelt“ sagt.

Vorschlag: zwei Felder, oder die Gleichsetzung unter `## Lesarten` nennen und den Befund am Wortlaut ausrichten.

### 9. § 25c Abs 6 Satz 1 fehlt, ohne genannt zu sein

Der Anspruch während der Freistellung (Teil des bisherigen Monatsbezugs entsprechend den Ausgleichswochenstunden) ist
weder modelliert noch unter `## Nicht modelliert` (dort nur „Abs 6 Satz 3 und 4“). Das Prüfblatt führt „Abs 1 bis 6“ als
modelliert. `tools/stellen.py` meldet die Stelle als nicht zugeordnet. Ebenfalls ohne Modell ist der Anspruch aus Abs 4
Satz 1 („ist … zu gewähren“); geprüft werden nur Frist, Ende der Ansparphase und Stunden.

Vorschlag: Abs 6 Satz 1 modellieren oder mit Grund nennen; Prüfblatt berichtigen.

### 10. Null Ausgleichswochenstunden gelten als zulässig

Ort: `Zeitwertkonto.ausgleichZulaessig` (ab Zeile 255).

§ 25c Abs 4: Ausgleichswochenstunden sind jene, für die angesucht wird, „Zeitwertkontoguthaben zu konsumieren“.
`ausgleichZulaessig false 0 1200` gibt `some true`: eine Konsumationsphase ohne Konsum.

Vorschlag: bei `ausgleichMin = 0` `some false` oder `none`.

### 11. Schutz nach Abs 9 auch vor Beginn der Teilzeit

Ort: `Teilzeit.geschuetzt` (ab Zeile 198).

Der Beginn der Teilzeit ist keine Eingabe. `geschuetzt true ⟨2023,3,10⟩ ⟨2026,3,31⟩ ⟨2023,3,10⟩` gibt `some true` für den
Geburtstag des Kindes, auch wenn die Teilzeit erst Jahre später beginnt. Die Untergrenze `geburt < 2000` für `none` ist
außerdem nirgends begründet.

Vorschlag: Beginn als Eingabe, davor `none`.

### 12. Teilzeit: Personengruppe und Abs 1

Ort: `Teilzeit.teilzeit` (ab Zeile 120).

§ 25a Abs 9 wendet auf die dort genannten Gruppen nur „Die Abs. 2 bis 8“ an und Abs 10 lässt durch Kollektivvertrag
Abweichendes zu. `teilzeit` hat keine Eingabe zur Gruppe und gibt nach Ablauf der Altersgrenze oder für ein anderes Kind
`nachInteressen` (Abs 1). Dass nur Vertragsbedienstete nach § 2 Abs 1 gemeint sind, steht in keinem Modulkopf.

Ebenso setzt `karenzMeldung` kein Kindesalter voraus: Für ein sechsjähriges Kind kann die Meldung „rechtzeitig“ sein,
obwohl Abs 7 die Karenz nur bis zum Ablauf des zweiten Lebensjahres kennt.

Vorschlag: die Annahme in den Kopf schreiben; bei `karenzMeldung` auf die nötige Prüfung mit `karenzTag` hinweisen.

### 13. Anwendungsbereich in den Köpfen

Die Köpfe nennen weder § 2 Abs 2 (ausgenommene Gruppen) noch § 2 Abs 8 (§ 48a gilt sinngemäß für § 2 Abs 2 Z 2, 4, 5, 6).
Das Prüfblatt sagt „die Module setzen Anwendbarkeit voraus“; der Leser der Module erfährt das nicht. Auch § 57 und § 58
(Sonderverträge, Sonderregelungen) fehlen im Prüfblatt.

## Klasse 4: Prosa und kleinere Unschärfen

* `Teilzeit.lean` und `Zeitwertkonto.lean`, `## Geltungsbeginn`: „Die Funktionen mit einem Tag geben vor … `none`“.
  `Teilzeit.karenzTag` und `Zeitwertkonto.ansparEnde` tun das nicht.
* `Bildungskarenz.lean`, Lesart zu den zehn Stunden: Die Gegenlesart erlaubt nicht nur kleine Restausmaße, sie verbietet
  auch Herabsetzungen unter zehn Stunden (etwa 26 h 40 min auf 20 h, Herabsetzung 6 h 40 min). Ein Satz, der den
  Unterschied zeigt, fehlt. Der Befund auf der Webseite („erst ab 13 Stunden 20 Minuten“) nennt die Lesart nicht.
* `Aufnahme.lean`: Die Zählweise „Jahrestag zählt“ bei `vorrueckungNachZwei` steht nur im Abgleich, nicht unter
  `## Lesarten` („nach Ablauf“ der Frist).
* `frage_abzug`: „bis zu 25 Prozent“ und „Ja“, ohne Genehmigung (Abs 1, Ermessen) und ohne den Ausschluss der
  Kinderbeihilfe.

## Fragen

Eigene Antworten und Modell stimmen bei Teilzeit (sechs Jahre, fehlender Arbeitsplatz), Zeitwertkonto (Alter 60),
Bildungskarenz (kein Anspruch), Bildungsteilzeit (40 auf 15 Stunden) und Folgebeschäftigung überein. Abweichungen:
Aufnahme (Fund 5), Abzug (Klasse 4).

## Prüfblatt und Abgleich

* Neu gelesen, „ohne Wirkung“: § 73a (nennt keine modellierte Stelle: bestätigt), §§ 77 bis 83 (bestätigt; § 82 Abs 3
  betrifft den alten Vorrückungsstichtag, nicht die Zweijahresfrist), § 84 (Abs 4 betrifft nur § 25c Abs 2a: bestätigt).
* Zeile § 61 ist unvollständig: § 64a weicht von § 22 Abs 1a ab (Fund 2).
* Zeile § 25c ist zu weit (Fund 9).
* Rechtsprechung wiederholt: `judikatur "Oö. LVBG §25a" --gericht Justiz` ergibt 0 Treffer (nur Rechtssätze), wie im
  Prüfblatt.

## Vorgehen und Grenzen

* Schritt 1: Gesetzestext, frühere Fassungen der §§ 3, 22, 25a, 25c, 48a, Fragen und Signaturen; eigene Antworten und
  Grenztage vor dem Lesen der Module. Einschränkung: Die Docstrings der Fragen enthalten die Antworten und waren dabei
  sichtbar; beim Auslesen der Signaturen erschienen einzelne kurze Rümpfe.
* Gelesen: §§ 1, 2, 3, 11, 15, 18, 22, 25a, 25b, 25c, 26, 48a, 48b, 51a, 53, 57, 58, 61, 62a, 64a, 69 bis 70a (teils
  gekürzt), 73 bis 88, Art. 7 und 12 des Oö. LVBG; die fünf Module, die Fragendatei, Prüfblatt, Abgleich, Übergabe.
* Nicht gelesen: der übrige Gesetzestext, Oö. GG 2001, MSchG, VKG, die frühere Fassung des § 51a, Entscheidungstexte;
  die Rechtsprechungsabfragen bis auf die eine nicht wiederholt.
* Lean: `#eval` in einer Testdatei unter `/tmp` (danach entfernt) gegen die gebaute Fragendatei. `tools/stellen.py` und
  `tools/hinweise.py` je Modul: keine Fehler. Kein eigener `lake build`, kein volles Gate, kein Mutationstest.
* Geändert wurde nur diese Datei.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | Behoben: `imAlter` prüft zuerst den Schuleintritt; Beispiel für den 10. 3. 2028 in `ooelvbg_alter_grenzen`. |
| 2 | Behoben: `vorrueckung` mit Gruppe; § 64a Abs 4 (`mslJahre`), übrige Lehrkräfte nach zwei Jahren `offen`; § 64a in Kopf, Prüfblatt und Stand. |
| 3 | Behoben: `kuendigungRechtzeitig` verlangt `gruppeAbs9`, `waehrendTeilzeit`, `ohneZustimmung`, sonst `none`. |
| 4 | Behoben: Kopf nennt § 903 ABGB beim 31. Oktober; offen ist nur die rückwärts gerechnete Frist. |
| 5 | Behoben: Antwort nennt § 3 Abs 2 und § 11. |
| 6 | Behoben: `verwendbar11` (§ 11 Abs 1 und 4) mit Eingabe `nachsicht11`; `vorbehalten` auch bei sonstiger Staatsangehörigkeit gelesen. |
| 7 | Behoben: `untersagt` gibt `none`, wenn die Tätigkeit nicht nach dem Ende liegt. |
| 8 | Behoben: getrennte Felder `entgeltCent` (Schwelle) und `monatsentgeltCent` (Ersatz); Befund sagt „Entgelt“. |
| 9 | Behoben: `freistellungsBezug` (Abs 6 Satz 1); Abs 4 Satz 1 als nicht modelliert genannt; Prüfblatt berichtigt. |
| 10 | Behoben: 0 Ausgleichswochenstunden sind `some false`. |
| 11 | Behoben: Beginn der Teilzeit ist Eingabe, davor `none`. `geburt < 2000` bleibt `none`: solche Kinder liegen vor dem erfassten Zeitraum (Schutz längstens vier Wochen nach dem vierten Geburtstag). |
| 12 | Behoben: Annahme zur Personengruppe im Kopf; `karenzMeldung` hat die Geburt als Eingabe. |
| 13 | Behoben: Köpfe nennen § 2 als Annahme (Bildungskarenz auch Abs 8); §§ 57 und 58 im Prüfblatt und im Kopf von `Aufnahme`. |
| Klasse 4 | Behoben: Geltungsbeginn, Gegenlesart zu den zehn Stunden, Befund mit Lesart, Jahrestag unter Lesarten, `frage_abzug`. Ein eigener Satz zur Gegenlesart wurde nicht ergänzt. |
