# Review: Musikschulgesetze Förderung, Gemeindebeiträge, Aufnahme (26. 12. 2026, zweite Lesung)

Gegenstand: `NOeMSchG/Foerderung`, `Foerderung2027`, `Statut`, `OoeMSchG/Foerderung`, `KtnMSchG/Finanzierung`, `TirMSchG/Foerderung`, die
Textänderungen in den `Schulgeld`-Modulen und `Fragen/MusikschulenFoerderung`. Geprüft gegen den RIS-Text im Zwischenspeicher, ohne
Lean-Build. Zuerst wurden aus Gesetzestext, Fragen und Signaturen eigene Antworten samt Grenzwerten aufgeschrieben, dann mit den
Definitionen verglichen. Inoffiziell, keine Rechtsauskunft.

Nachgerechnet und bestätigt: die Staffelgrenzen der Basisförderung, die Altersgrenze mit den Tagen um den 30. Oktober, die Übergangssätze
2027 bis 2030, das Inkrafttreten nach § 16 Abs 3 NÖ MSchG (1. September 2026 und 1. Jänner 2027), die acht Wochen (1. März 2027), die
Antragsfristen in Oberösterreich samt der neuen Grenze „ab 2000“. Die im Prüfblatt als „ohne Wirkung“ geführten K-MSchG § 16 (Übergang),
NÖ MSchG § 16 und O.ö. MSchG §§ 14 und 15 enthalten keine fehlende Rechenregel. Die wiederholte Abfrage (Vfgh, ‚Musikschulgesetz‘) ergibt
0 Treffer.

## Klasse 1

Keine verdrehte Ungleichung oder Rundungsrichtung.

## Klasse 2: sachlicher Widerspruch

1. `Fragen/MusikschulenFoerderung.lean`, `tirKuendigungFrage` (§ 4 Abs 4 TMG, `LTI40050603`): `klauselZulaessig` rechnet seit der Umstellung in
   Monaten, die Frage ruft aber weiter `klauselZulaessig 5 5 true true` auf. Geprüft wird also eine Klausel mit fünf Monaten Laufzeit und fünf
   Monaten Frist, nicht eine Kündigung nach fünf Jahren. Das `false` käme auch aus der Frist allein. Behebung:
   `klauselZulaessig 60 60 true true` (nur die Laufzeit fehlt).
2. `OoeMSchG/Foerderung.lean`, `personalFaellig`, `instrumentenFaellig` und Kopf „Fristende an einem freien Tag“ (§ 10 Abs 3 und 4,
   `LOO12001497`): Der Kopf sagt, Anträge **und Fälligkeiten** seien privatrechtlich und würden mit `Regel.zivilrecht` gerechnet. Die
   Fälligkeiten werden gar nicht verschoben: `personalFaellig ⟨2028, 2, 1⟩` gibt den 1. April 2028 (Samstag), nach § 903 ABGB wäre es
   Montag, der 3. April; das Beispiel `instrumentenFaellig ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩` legt einen Sonntag fest. Behebung: beide über den
   Fristbaustein führen (mit `regel`), Beispiele anpassen; oder im Kopf sagen, dass nur der rechnerische Tag geliefert wird.
3. `Fragen/MusikschulenFoerderung.lean`, `ktnBeitragFrage` (§ 4 Abs 2 lit c, § 9 Abs 7 mit § 12 Abs 3 K-MSchG): „Ja, außer er wird Ihnen
   ermäßigt oder erlassen.“ Eine Ermäßigung nimmt die Zahlungspflicht nicht weg, sie senkt nur den Betrag. Die Funktion kennt auch nur
   `beitragErlassen`. Behebung: „Ja, außer er wird Ihnen erlassen; wird er ermäßigt, ist der ermäßigte Betrag zu zahlen.“

## Klasse 3: überzogen oder nicht mitbewiesen

1. `Fragen/MusikschulenFoerderung.lean`, `noeAbmeldungFrage`, `ktnBeitragFrage`: Die Fragen nennen das Land, aber nicht die Schule. § 5 NÖ
   MSchG gilt für Musikschulen dieses Gesetzes (Gemeinden und Gemeindeverbände, § 1 Abs 1), § 4 Abs 2 K-MSchG nur für Musikschulen des
   Landes. Für eine private Musikschule oder Lehrkraft wären beide Antworten falsch. Behebung: „an einer Musikschule einer Gemeinde in
   Niederösterreich“ bzw. „an einer Musikschule des Landes Kärnten“ (auch bei `ktnEinkommenFrage`).
2. `Foerderung2027.lean`, `uebergangAndererErhalter` (§ 15 Abs 5, 9, `LNO40070545`): `uebergang` gibt für eine 2005 mit 80 bis 99,9
   Wochenstunden geführte Schule `offen`; die Funktion für andere Erhalter hat diese Eingabe nicht und ruft `uebergang … false …` auf, liefert
   also `genau`. Behebung: `gefuehrt2005` durchreichen oder im Doc-Kommentar „nicht 2005 so geführt“ als Annahme nennen.
3. `Foerderung.lean`, `foerderGruppe_nicht_besser` (§ 13 Abs 3 Z 2, 3, `LNO40007252`): Z 3 regelt nur die bessere Einreihung, Z 2 nur die
   der Qualifikation entsprechende (und die Überleitung). Dass bei schlechterer Einreihung die Einreihung zählt, ist eine Lesart, steht aber
   als Satz ohne Hinweis. Behebung: unter „Lesarten“ nennen.

## Klasse 4: kleinere Unschärfen

1. `noeAlterFrage`: „wenn die meisten Teilnehmenden jünger sind“ liest sich als „jünger als 25“. § 12 Abs 2 verlangt, dass der überwiegende
   Teil zum Stichtag das 24. Lebensjahr nicht vollendet hat. Behebung: „noch nicht 24 sind“.
2. `noeUebergangFrage`: Die Antwort nennt nicht die tragende Voraussetzung (am 30. Oktober 2026 im Musikschulplan mit 100 bis 249,9
   Wochenstunden angeführt). „Wenn sie Umfang und Qualität hält“ ist für 2027 nach dem eigenen Kopf ohnehin erfüllt.
3. Kopf der Fragen: „für die Fassungen vom 26. Dezember 2026“, mehrere Fragen rechnen aber mit dem ab 1. Jänner 2027 geltenden Recht.
   Behebung: „für die am 26. Dezember 2026 kundgemachten Fassungen“.
4. `OoeMSchG/Foerderung.lean`, „Geltungsbeginn“: „die Funktionen mit Stichtag geben davor `none`“; keine Funktion des Moduls hat einen
   Stichtag. Satz streichen oder auf die Fristprüfungen beschränken.
5. Unmögliche Eingaben liefern Ergebnisse: `gruppeGefoerdert 3 10 = true`; `anteilCent` und `beitragNichtBeigetretenCent` mit mehr Schülern
   der Gemeinde als insgesamt; `hauptfachGefoerdert` mit Geburt nach dem Tag (`ja`); `personalantragRechtzeitig` für ein Kalenderjahr, das am
   Antragstag noch nicht abgelaufen ist. Abfangen oder als Annahme nennen.
6. `Statut.lean`, `genehmigung`: `untersagtAm` sollte „Tag der Zustellung bzw. Erlassung der Untersagung“ heißen; der Tag eines bloß
   datierten Bescheids wahrt die Frist nicht ohne Weiteres.
7. `statutPflicht` und `vertragNichtAusgeschlossen` sind Identitäten. `gemeindeanteil_45`, `foerderung_hoechstens_50`,
   `instrumentenzuschuss_55`, `personalzuschuss_55` entfalten nur Definitionen, stehen aber in Befunden oder der Modultabelle (bis auf den
   letzten ohne Kennzeichnung). Kennzeichnen und dort durch inhaltliche Sätze ersetzen.
8. `errechnetePersonalkostenCent`: nicht gesagt, ob `lohnnebenCent` und `zulagenCent` Jahresbeträge sind (nur das Entgelt wird mit 14
   vervielfacht). Einheit im Doc-Kommentar nennen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 2.1 | `tirKuendigungFrage` prüft `klauselZulaessig 60 60`. |
| 2.2 | Kopf und Doc-Kommentare von `personalFaellig` und `instrumentenFaellig` sagen, dass nur der rechnerische Tag geliefert wird und § 903 ABGB nicht gerechnet ist. |
| 2.3 | `ktnBeitragFrage`: Erlass befreit, Ermäßigung senkt nur den Betrag. |
| 3.1 | Die drei Fragen nennen die Art der Musikschule. |
| 3.2 | `uebergangAndererErhalter` nimmt `gefuehrt2005` und gibt dann `offen`; Beispiel ergänzt. |
| 3.3 | Lesart im Doc-Kommentar von `foerderGruppe_nicht_besser` ausgewiesen. |
| 4.1 bis 4.3 | Fragetexte und Kopf berichtigt. |
| 4.4 | Satz zum Stichtag gestrichen. |
| 4.5 | `gruppeGefoerdert`, `anteilCent` und `hauptfachGefoerdert` geben bei unmöglichen Eingaben `none`; der frühe Personalantrag ist als Annahme genannt. |
| 4.6 | `untersagtAm` als Tag der Zustellung bzw. Erlassung beschrieben. |
| 4.7 | Identitäten und Entfaltungssätze als ausgewiesen gekennzeichnet; in der Modultabelle durch `ohne_vertrag_keine_errichtung` ersetzt. |
| 4.8 | Einheiten im Doc-Kommentar genannt. |
