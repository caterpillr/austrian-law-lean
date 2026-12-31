# Semantische Prüfung: Salzburger Schulorganisations-Ausführungsgesetz 1995, ganztägige Schule, Cluster, Gemeindebeiträge

Umfang: `AustrianLawLean/SbgSchOAG/{Ganztag,Errichtung,Sachaufwand}.lean` und `AustrianLawLean/Fragen/SalzburgPflichtschulen.lean`
gegen den RIS-Text der §§ 1 (Abs 9, 11), 14, 21, 24, 25, 27, 28c, 37 bis 39, 41, 42, 46 und 60 (lokale Kopie der Gesamtfassung), die alten
Fassungen von §§ 1, 24 und 46 im Zwischenspeicher und die beiden lokal gespeicherten Entscheidungen (VwGH Ro 2024/15/0019, LVwG Salzburg
405-10/1693/1/11-2026). Ohne Build und ohne RIS-Abruf. Nicht nachgeprüft: die Negativaussagen der Rechtsprechungssuchen.

Die Schwellen und Zahlenbeispiele stimmen (15/12/4, drei Tage, 17 von 25, acht, sechs/15, 200/2.500/1.300, über 12 bzw. 16 Klassen,
3. Mai 2028, 12. April 2027). Das Zitat aus dem LVwG-Erkenntnis ist wortgetreu.

## Funde

### 1. Klasse 1: `Errichtung.anzustreben` macht aus „jedenfalls dann“ ein „nur dann“

§ 28c Abs 3: „Liegen die Voraussetzungen des Abs 2 vor, ist die Bildung eines Schulclusters jedenfalls dann anzustreben, wenn“ (Z 1 bis 4).
Das ist eine hinreichende Bedingung. Das Modell gibt `some .nein`, sobald eine Ziffer fehlt (Entfernung 5.001 m, 100 Schüler) oder
`ruecklaeufig = .nein` ist; `anzustreben_grenzen` hält das fest. Ob die Bildung dann anzustreben ist, sagt der Text nicht.
Vorschlag: außerhalb der Z 1 bis 4 `.offen` (oder eigener Ausgang „aus Abs 3 keine Pflicht“), Satzname und Docstring anpassen.

### 2. Klasse 1: `Sachaufwand.gesamt`, `errichtungBeitrag`, `laufendBeitrag` rechnen mit dem falschen Nenner

§ 37 Abs 4: im Verhältnis der Schüler jeder Gemeinde „zur Gesamtschülerzahl der Volksschule im genannten Zeitpunkt“. Das Modell nimmt die
Summe der übergebenen Gemeinden. Besuchen auch Kinder von außerhalb des Sprengels die Schule, ist das zu wenig. Beispiel: Erhalter 50,
Sprengelgemeinde B 30, 20 Kinder von auswärts, 100.000 € Errichtungsaufwand. Nach dem Text zahlt B 18.000 € (60 % mal 30/100), das Modell
gibt für `[⟨50,true⟩, ⟨30,false⟩]` 22.500 €. Trägt man die auswärtige Gemeinde in die Liste ein, erhält sie einen Anteil, obwohl sie nach
§ 37 Abs 1 nicht beitragspflichtig ist. Auch der Befund „die Anteile aller Gemeinden des Sprengels ergeben zusammen den ganzen Aufwand“ gilt
dann nicht (und setzt außerdem genau eine Erhalter-Gemeinde voraus).
Vorschlag: Gesamtschülerzahl als eigene Eingabe (mindestens die Summe der Sprengelgemeinden); wer den Rest trägt, als nicht genannt
ausweisen; Befund mit beiden Annahmen.

### 3. Klasse 1: `Sachaufwand.sonderschuleUmfang` / `Umfang` sagen für Sonderschulen Falsches

* `some .voll` heißt laut Docstring „Beiträge nach § 37 sinngemäß“. § 39 verweist nicht auf § 37: Nach § 39 Abs 2 und 3 wird allein nach
  Schülerzahlen geteilt, ohne die 40 Hundertstel der Erhalter-Gemeinde. Wer mit `.voll` zu `errichtungBeitrag` geht, rechnet falsch. Auch
  zählt nach § 39 Abs 3 der Wohnort „abgesehen von ihrem Aufenthalt zum Zweck des Schulbesuches“.
* `.keine` heißt „keine Beiträge nach diesem Abschnitt“. § 39 Abs 4 schließt nur „Die Bestimmungen der Abs. 1 bis 3“ aus. § 40b und § 41 stehen
  im selben Abschnitt und sind damit nicht ausgeschlossen.
* „§ 1 Abs. 4 lit. a“ gibt es in dieser Form nicht mehr (heute Z 1 lit a bis c und Z 2). Dass alle Landesschulen der Z 1 gemeint sind und
  nicht nur St Anton (Z 1 lit a), ist eine Lesart und steht nicht unter `## Lesarten`. Dasselbe in § 14 Abs 1.

Vorschlag: eigener Konstruktor für „nach § 39 Abs 1 bis 3“, `.keine` als „keine nach § 39 Abs 1 bis 3“, Lesart zum Verweis ausweisen.

### 4. Klasse 1: `Sachaufwand.gastschulbeitrag` bejaht bei Schwerpunktmittelschulen ohne Wohnung im Sprengel

§ 41 Satz 1 verlangt, dass das Kind „im Schulsprengel Wohnung bezieht und damit sprengelangehörig (§ 35 Abs 1) wird“. Satz 2 vermutet nur
den Zweck („lediglich zum Zweck des Schulbesuches im Schulsprengel Wohnung bezogen hat“). Das Modell hat für das Wohnungnehmen keine eigene
Eingabe: `gastschulbeitrag t true false false true = some true` auch für ein Kind, das nach § 35a aufgenommen ist und täglich pendelt.
Vorschlag: Eingabe `beziehtWohnungImSprengel`; die drei Zwecke nur damit verbinden. Der Docstring liest außerdem „wegen seines zuvor
begründeten Wohnsitzes … besucht“; der Text meint eine Schule, die auf Grund des früheren Wohnsitzes sprengelfremd ist.

### 5. Klasse 2: § 14 Abs 2 Satz 3 fehlt ganz, auch in der Frage zur Tagesbetreuung

„Eine Schule ist unter Bedachtnahme auf andere regionale Betreuungsangebote als ganztägige Schulform zu führen, wenn zu erwarten ist, dass die
… erforderliche Anzahl an Anmeldungen … erreicht oder überschritten wird.“ Der Satz steht weder unter „Modelliert“ noch unter „Nicht
modelliert“ (dort „§ 14 Abs 1, Abs 2 Satz 1, 2 und 4“). `tagesbetreuung` gibt `.einzurichten` ohne jede Rücksicht auf andere Angebote,
und `frage_salzburg_tagesbetreuung_drei_tage` antwortet ohne diese Annahme mit „Ja“ (nur Lehrerstunden und Räume sind genannt). Auch der
VwGH-Rechtssatz, den der Kopf erwähnt, nennt vorhandene andere Angebote unter Berufung auf § 14 Abs 2.
Vorschlag: Satz 3 ausweisen oder modellieren; in Frage und Antwort „kein anderes regionales Angebot“ und die Festlegung als ganztägige
Schulform nennen.

### 6. Klasse 2: `Ganztag.kursDauerZulaessig` verwirft den vorzeitig beendeten Kurs

§ 24 Abs 3 Satz 2: Kurse „können … durch die Schülerin oder den Schüler auch nach kürzerer Dauer beendet werden“. In ganzen Jahren ergibt
ein nach einem halben Jahr beendeter Kurs 0 und damit `false`; anderthalb Jahre sind nicht darstellbar. Die Ausnahme ist weder Eingabe noch
ausgewiesen. Vorschlag: Semester oder Monate, Eingabe „Sprachkompetenz erreicht“, oder die Funktion ausdrücklich auf die Regeldauer
beschränken.

### 7. Klasse 2: `Errichtung.gerichtlicheFestsetzung` ohne die Voraussetzung des Begehrens

§ 21 Abs 4 Z 2: „Jede Partei kann, wenn sie sich durch die Bestimmung der Höhe der Entschädigungssumme benachteiligt erachtet, …“. Bei
Naturalentschädigung (§ 21 Abs 3) bestimmt der Bescheid keine Entschädigungssumme. Die Funktion gibt trotzdem `.ja`; die Bedingung fehlt
unter „Nicht modelliert“, und die Frage nennt keine Geldentschädigung. Vorschlag: als Annahme in Docstring und Frage schreiben.

### 8. Klasse 2: `Errichtung.erfordernisseOhneAbs3` lässt die Voraussetzungen des Abs 2 weg

§ 28c Abs 4: „wenn zwar die Voraussetzungen des Abs 2, nicht jedoch auch die Voraussetzungen des Abs 3 vorliegen und“ (Z 1 bis 3). Das Modell
prüft nur die Z 1 bis 3 und gibt `true` auch für einen Cluster mit zehn Schulen. Vorschlag: `voraussetzungen` einbeziehen (oder ausdrücklich
als Annahme nennen). Die Funktion hat auch keinen Stichtag.

### 9. Klasse 2: Rechtsprechung zu § 41 widerspricht dem Nachbarmodul

`Sachaufwand` sagt, zu §§ 37 bis 42 sei keine Entscheidung gefunden worden. `SbgSchOAG/Schulsachaufwand.lean` führt VwGH 18. April 2012,
2009/10/0079, an, wonach »Wohnsitz« in §§ 35 und 41 (damalige Fassung) den Hauptwohnsitz meint (hier nicht selbst nachgelesen). Das gehört
in den Kopf und zur Eingabe von `gastschulbeitrag`. Auch §§ 40a und 40b (dort modelliert) stehen in `Sachaufwand` weder als „Nicht
modelliert“ noch als Verweis; sie ändern, wer beitragspflichtig ist.

### 10. Klasse 2: unmögliche Sprengel liefern Beträge

`errichtungBeitrag` mit `[⟨60,true⟩, ⟨40,true⟩]` verteilt 140 % des Aufwands, ohne Erhalter 60 %; `g` muss nicht in der Liste sein (Anteil
über 100 % möglich). Nach § 36 gibt es einen Erhalter. Vorschlag: `none`, wenn nicht genau eine Gemeinde `erhalter` ist oder `g` fehlt
(den Fall Land als Erhalter ausweisen).

### 11. Klasse 3: `Ganztag.foerderung` unter acht Schülern

„jedenfalls ab einer Schülerzahl von acht“ ordnet die Pflicht an und verbietet eine Klasse oder einen Kurs darunter nicht. `.integrativ` für
sieben ist eine Lesart („zu gering“ gleich unter acht). Der Kopf nennt sie, der Docstring und ein Satz mit der Gegenlesart fehlen.

### 12. Klasse 3: Software-Lizenzen, „vor 2024/25 nicht geregelt“

Der Docstring von `software_faelle` ist falsch: § 1 Abs 11 Z 1 und 2 regeln 2021/22 bis 2023/24 (Land 50 %). Die Begründung „frühere Fassung
nicht gelesen“ passt nicht, der Text steht in der geltenden Fassung. Bei `eigene` fehlt „an den teilnehmenden Schulen“.

### 13. Klasse 3: Bezug von § 27 Abs 2

`standortBestimmt`: Der 10. Mai gilt nur „In diesem Fall“, also bei schul- oder schulartenübergreifender Führung; der Docstring sagt das nicht.
`uebergreifendErfordernisse` rechnet eine Summe ohne Wochentage; ob die Drei-Tage-Regel des Abs 4 auch dort gilt, ist nicht ausgewiesen.

### 14. Klasse 3: Eingaben bei § 42

`faellig` mit `antrag = true` setzt einen rechtzeitigen Antrag voraus („Antrages nach Abs 2“); ein verspäteter ändert die Fälligkeit nicht.
Das steht nicht im Docstring. Bei `antragRechtzeitig` ist `tag` nicht als Einlangen oder Postaufgabe bestimmt (§ 33 Abs 3 AVG), und ein Tag
vor der Zustellung gibt `.ja`.

### 15. Klasse 3: `frage_salzburg_gemeindeanteil`

„genau 24.000 €“ gilt nur für eine bestehende Schule (§ 37 Abs 4, Stand Ende des vorangegangenen Schuljahres; neue Schule: Abs 3), wenn alle
100 Kinder in Sprengelgemeinden wohnen oder die Gesamtzahl 100 ist (Fund 2) und keine Vereinbarung nach § 43 besteht. Keine dieser Annahmen
steht in Frage oder Antwort.

### 16. Klasse 4: Kleinigkeiten

* `Ganztag`, Kopf: § 27 Abs 4 hat sieben Sätze; die Genehmigung ist Satz 7, nicht „Satz 4 bis 6“.
* `Sachaufwand`, Spannung: „Art: Gerichte“ steht für abweichende Gerichte; hier weicht ein Gericht vom Wortlaut ab.
* `Errichtung`: Das Wortzitat zum Bezirksgericht steht als ‚durch das Bezirksgericht beantragt[en]‘. Landesgericht gegen Bezirksgericht
  (§ 21 Abs 4 Z 2) und „§ 1 Abs 4 lit a“ (§§ 14, 39) sind Kandidaten für `site/fehler/` (AGENTS 8a), nach Prüfung der Fassungsgeschichte.
* `Fragen`: Der Kopf nennt § 1, keine Frage dazu; „auch klassen- oder schulstufenübergreifend“ lässt „schulartübergreifend“ weg;
  „mitgeteilt“ statt Zustellung der schriftlichen Bekanntgabe.

## Erledigung

Jeder Fund gegen den Normtext geprüft, die Module danach neu gebaut.

1. Behoben: außerhalb der Z 1 bis 4 `offen`; `nein` nur ohne die Voraussetzungen des Abs 2.
2. Behoben: Gesamtschülerzahl ist eigene Eingabe; Befund nennt beide Annahmen.
3. Behoben: eigener Ausgang `nachSchuelerzahl`, `keine` auf § 39 Abs 1 bis 3 beschränkt, Lesart im Docstring.
4. Behoben: Eingabe `beziehtWohnung`.
5. Ausgewiesen (Kopf, Zuordnung); die Frage nennt die ganztägige Schulform.
6. Behoben: Semester und Eingabe `kompetenzErreicht`.
7. Als Annahme in Docstring und Frage geschrieben.
8. Behoben: `erfordernisseOhneAbs3` prüft die Voraussetzungen des Abs 2.
9. Behoben: VwGH 2009/10/0079 und `SbgSchOAG.Schulsachaufwand` genannt.
10. Teilweise: Mehr Schüler als die Schule gibt `none`; die Zahl der Erhalter lässt sich je Gemeinde nicht prüfen, der Summensatz verlangt genau einen.
11. Lesart mit Gegenlesart im Docstring.
12. bis 14. Docstrings berichtigt.
15. Annahmen in die Frage geschrieben.
16. Satznummern, Art der Spannung und Fragenkopf berichtigt. Die zwei möglichen Redaktionsversehen (Bezirksgericht, „lit. a“) sind nicht als Fehlerseiten angelegt: Die Fassungsgeschichte ist nicht geprüft.
