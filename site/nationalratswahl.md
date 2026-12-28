# Nationalratswahl: Wählen, kandidieren, Mandate ausrechnen

Der Nationalrat hat 183 Abgeordnete ([§ 1 NRWO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40166613/NOR40166613.html)). Hier steht, wer wählen und kandidieren darf, wie eine Partei auf
den Stimmzettel kommt, wann eine Stimme ungültig ist und wie aus Stimmen Mandate werden. Die Fragen „Darf ich wählen, darf ich
kandidieren?“ gibt es auch als [Entscheidungsbaum](diagramme/nationalratswahl.html). Zu Landtag und Gemeinderat siehe
[Wählen in Land und Gemeinde](wahlen-land-gemeinde.html).

<div class="warnung">
<b>Inoffiziell, keine Rechtsauskunft.</b> Stand 28. Dezember 2026. Verbindlich ist nur der kundgemachte Text der Nationalrats-Wahlordnung 1992 (NRWO).
</div>

## Wer darf wählen?

Wählen darf, wer alle drei Punkte erfüllt ([§ 21](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40245532/NOR40245532.html), [Modell](AustrianLawLean/NRWO/Wahlrecht.lean)):

* österreichische Staatsbürgerschaft,
* **16 Jahre** spätestens am Wahltag,
* kein Ausschluss vom Wahlrecht.

Staatsbürgerschaft und Ausschluss werden nach dem **Stichtag** beurteilt: Das ist der 82. Tag vor dem Wahltag
([§ 1 Abs 2](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40166613/NOR40166613.html)).

**Ausschluss:** Nicht jede Verurteilung nimmt das Wahlrecht. Ein Gericht *kann* jemanden ausschließen, wenn es eine nicht bedingt
nachgesehene Freiheitsstrafe von mindestens einem Jahr wegen bestimmter Delikte verhängt (etwa nach dem Verbotsgesetz oder bei
Wahlbetrug), oder von mehr als fünf Jahren wegen einer anderen vorsätzlichen Tat. Der Ausschluss endet, wenn die Strafe vollstreckt ist
und mit Freiheitsentziehung verbundene vorbeugende Maßnahmen vollzogen oder weggefallen sind; ist die Strafe nur durch Anrechnung einer
Vorhaft verbüßt worden, endet er schon mit der Rechtskraft des Urteils
([§ 22](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40129345/NOR40129345.html), [Modell](AustrianLawLean/NRWO/Ausschluss.lean)).
**Endet der Ausschluss erst nach dem Stichtag**, können Sie bis zum Ende des Einsichtszeitraums noch die Aufnahme in das
Wählerverzeichnis beantragen ([§ 22 Abs 2](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40129345/NOR40129345.html)). Tun Sie nichts, stehen Sie nicht darin.

**Wählerverzeichnis:** Sie stehen im Verzeichnis der Gemeinde, in der Sie am Stichtag Ihren Hauptwohnsitz haben
([§ 24](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250823/NOR40250823.html)). Das Verzeichnis liegt ab dem 21. Tag nach dem Stichtag zehn Tage lang zur Einsicht auf
([§ 25](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250824/NOR40250824.html)); in dieser Zeit können Sie eine Berichtigung beantragen
([§ 28](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40188340/NOR40188340.html), [Modell](AustrianLawLean/NRWO/Waehlerverzeichnis.lean)).

**Aus dem Ausland:** Wer beim Wegzug aus Österreich der Gemeinde schriftlich anzeigt, dass er ins Ausland zieht, bleibt dort für die
Dauer des Auslandsaufenthalts, längstens zehn Jahre, in der Wählerevidenz ([§ 2 Abs 3 Wählerevidenzgesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40251002/NOR40251002.html)).
Sonst wird man auf Antrag eingetragen und muss die Eintragung alle
zehn Jahre erneuern ([§ 3 Wählerevidenzgesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40251003/NOR40251003.html), [Modell](AustrianLawLean/WEviG/Eintragung.lean)). Gewählt wird dann mit Wahlkarte.

## Wer darf kandidieren?

Wählbar ist, wer zum Nationalrat wahlberechtigt ist, am Stichtag österreichische Staatsbürgerin oder österreichischer Staatsbürger ist und spätestens am Wahltag **18** wird
([Art 26 Abs 4 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40188240/NOR40188240.html), [§ 41](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40254279/NOR40254279.html), [Modell](AustrianLawLean/NRWO/Wahlrecht.lean)).

Nicht wählbar ist, wer wegen einer vorsätzlichen, von Amts wegen zu verfolgenden Tat rechtskräftig verurteilt wurde zu
mehr als sechs Monaten unbedingter Haft, mehr als einem Jahr bedingter Haft, oder wegen Korruption (§§ 304 bis 307b StGB) zu mehr als
sechs Monaten. Der Ausschluss endet sechs Monate, nachdem die Strafe vollstreckt ist und mit Freiheitsentziehung verbundene
vorbeugende Maßnahmen vollzogen oder weggefallen sind. Ist die Strafe nur durch Anrechnung einer Vorhaft verbüßt worden oder ganz
bedingt nachgesehen, laufen die sechs Monate ab der Rechtskraft des Urteils. Wer noch in Haft ist, ist also nicht wählbar, auch wenn
das Urteil lange zurückliegt. Ausgeschlossen ist man **nicht**, wenn nach anderen Gesetzen keine Rechtsfolgen eintreten, sie erloschen
sind oder alle nachgesehen wurden (etwa bei manchen Jugendstraftaten). Wird eine bedingte Nachsicht widerrufen, beginnt der Ausschluss
mit dem Tag, an dem dieser Beschluss rechtskräftig wird
([§ 41](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40254279/NOR40254279.html), [Modell](AustrianLawLean/NRWO/Wahlvorschlag.lean)). Anders als beim Wahlrecht braucht es dafür keine eigene Anordnung des Gerichts.

## Wie kommt eine Partei auf den Stimmzettel?

Eine Partei reicht in jedem Bundesland, in dem sie antreten will, einen **Landeswahlvorschlag** ein. Dafür braucht sie die Unterschrift
von **drei Abgeordneten** zum Nationalrat **oder** Unterstützungserklärungen
([§ 42](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250836/NOR40250836.html), [Modell](AustrianLawLean/NRWO/Wahlvorschlag.lean)):

| Bundesland | Unterstützungserklärungen |
|---|---|
| Burgenland, Vorarlberg | je 100 |
| Kärnten, Salzburg, Tirol | je 200 |
| Oberösterreich, Steiermark | je 400 |
| Niederösterreich, Wien | je 500 |

Unterstützen Sie eine Partei, gehen Sie persönlich mit Lichtbildausweis zur Gemeinde und unterschreiben dort. Das kostet nichts, und
Sie können es pro Wahl nur einmal tun ([§ 42 Abs 3 und 4](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250836/NOR40250836.html)).

Je Land ist ein Beitrag von **435 Euro** in bar mit dem Vorschlag zu erlegen; sonst gilt er als nicht eingebracht
([§ 43 Abs 4](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250837/NOR40250837.html), [Modell](AustrianLawLean/NRWO/Wahlvorschlag.lean)).

Für die Mandate des dritten Verfahrens braucht die Partei außerdem einen **Bundeswahlvorschlag**, mitunterschrieben von der Vertretung
eines ihrer Landeswahlvorschläge ([§ 106](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250867/NOR40250867.html), [Modell](AustrianLawLean/NRWO/Bundeswahlvorschlag.lean)).

## Ablauf: die Tage vor der Wahl

Der Wahltag ist ein Sonntag oder Feiertag. Die Zahlen sind Tage **vor** dem Wahltag.

| Tage vorher | Was passiert | Bestimmung |
|---|---|---|
| 82 | Stichtag | [§ 1](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40166613/NOR40166613.html) |
| 61 bis 52 | Wählerverzeichnis liegt auf (manche Gemeinden: eine Woche, ab dem 58. Tag) | [§ 25](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250824/NOR40250824.html) |
| 58 | Landeswahlvorschläge bis 17 Uhr | [§ 42](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250836/NOR40250836.html) |
| 55 | Ersatzbewerber nennen oder Vorschlag zurückziehen, bis 17 Uhr | [§ 47](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40148869/NOR40148869.html), [§ 50](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40148872/NOR40148872.html) |
| 52 | Landeswahlvorschläge werden abgeschlossen und veröffentlicht | [§ 49](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250838/NOR40250838.html) |
| 48 | Bundeswahlvorschläge | [§ 106](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250867/NOR40250867.html) |
| 44 | Bundeswahlvorschläge werden veröffentlicht | [§ 106](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250867/NOR40250867.html) |
| 4 | Schriftlicher Antrag auf Wahlkarte muss bei der Gemeinde **eingelangt** sein (bis zum 2. Tag, 12 Uhr, nur wenn eine bevollmächtigte Person die Karte persönlich abholen kann) | [§ 39](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250834/NOR40250834.html) |
| 2 | Wahlkarte mündlich beantragen, bis 12 Uhr | [§ 39](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250834/NOR40250834.html) |
| 0 | Wahltag; die Wahllokale schließen spätestens um 17 Uhr | [§ 52](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250839/NOR40250839.html) |

## Wählen mit Wahlkarte

Eine Wahlkarte bekommt, wer am Wahltag voraussichtlich verhindert ist, etwa weil er nicht am Ort, krank oder im Ausland ist
([§ 38](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250833/NOR40250833.html)). Beantragt wird sie bei der Gemeinde, in deren Verzeichnis Sie stehen, mit Angabe des Grundes. Telefonisch geht es nicht,
und niemand kann das für Sie tun. Eine verlorene Wahlkarte wird nicht ersetzt: Ein Duplikat gibt es nicht, nur für eine noch nicht
zugeklebte und noch nicht unterschriebene, unbrauchbar gewordene Karte, die Sie zurückbringen ([§ 39](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250834/NOR40250834.html), [Modell](AustrianLawLean/NRWO/Wahlkarte.lean)).

**Briefwahl** ([§ 60](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250843/NOR40250843.html)): Stimmzettel ausfüllen, ins Wahlkuvert, Kuvert in die Wahlkarte, auf der Karte eigenhändig unterschreiben, Karte zukleben.
Sie muss **am Wahltag bis 17 Uhr** bei der Bezirkswahlbehörde sein, oder Sie (oder jemand für Sie) geben sie am Wahltag in einem
Wahllokal während der Öffnungszeiten oder bei einer Bezirkswahlbehörde ab. Aus dem Ausland leitet die österreichische Vertretung Karten
weiter, die dort bis zum 6. Tag (außerhalb von EWR und Schweiz bis zum 9. Tag) vor der Wahl einlangen. Die Stimme zählt zum Beispiel
nicht, wenn die Unterschrift fehlt, die Karte offen ist, zu spät kommt oder das Wahlkuvert beschriftet ist
([§ 60 Abs 3](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250843/NOR40250843.html)). **Schreiben Sie nichts auf das Wahlkuvert.**

Sie können mit der Wahlkarte auch in einem Wahllokal wählen. Dort brauchen Sie zusätzlich einen Ausweis
([§ 70](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250851/NOR40250851.html), [Modell](AustrianLawLean/NRWO/Wahlhandlung.lean)).

## Wann ist der Stimmzettel ungültig?

Ein Stimmzettel ist ungültig ([§ 81](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40256584/NOR40256584.html), [Modell](AustrianLawLean/NRWO/Stimmzettel.lean)), wenn

* es nicht der amtliche Stimmzettel ist,
* er so abgerissen ist, dass man die gewählte Partei nicht mehr eindeutig erkennt,
* keine Partei und kein Bewerber bezeichnet wurde,
* zwei oder mehr Parteien angezeichnet wurden,
* eine Liste angekreuzt wurde, die nur eine Nummer und keine Parteibezeichnung hat,
* nur ein Bewerber bezeichnet wurde, der nicht zur Partei in derselben Spalte gehört,
* nur ein Name oder eine Nummer in ein Feld für Vorzugsstimmen geschrieben wurde, die auf dieser Liste nicht veröffentlicht sind,
* nicht eindeutig ist, welche Partei gemeint war.

Ein leeres oder (abgesehen vom amtlichen Aufdruck) beschriftetes Wahlkuvert zählt als ungültige Stimme, ebenso mehrere Stimmzettel für
verschiedene Parteien in einem Kuvert. **Schreiben Sie nichts auf das Wahlkuvert, sonst zählt die Stimme nicht.** Bemerkungen auf dem
Stimmzettel schaden nicht, solange keiner der Gründe oben vorliegt, und Beilagen im Wahlkuvert auch nicht
([§ 81 Abs 2 und 3](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40256584/NOR40256584.html)).

## Vorzugsstimmen

Sie können je eine Vorzugsstimme für eine Person auf der Bundesliste, der Landesliste und der Regionalliste **Ihrer** Partei vergeben
([§ 79](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40191139/NOR40191139.html)). Wer genug Vorzugsstimmen hat, rückt nach vorne
([§ 98](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40177086/NOR40177086.html), [§ 102](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40177089/NOR40177089.html), [§ 108](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40177092/NOR40177092.html), [Modell](AustrianLawLean/NRWO/Vorzugsstimmen.lean)):

| Liste | Nötige Vorzugsstimmen |
|---|---|
| Regionalwahlkreis | 14 % der Stimmen der Partei dort |
| Land | 10 % der Stimmen der Partei im Land oder so viele wie die Wahlzahl |
| Bund | 7 % der Stimmen der Partei |

## Wie aus Stimmen Mandate werden

Die 183 Mandate werden zuerst auf die neun Bundesländer verteilt, nach der Bürgerzahl der letzten Volkszählung samt den
Österreicherinnen und Österreichern im Ausland, die in der Wählerevidenz stehen
([§ 4](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40088026/NOR40088026.html), [Modell](AustrianLawLean/NRWO/Wahlkreise.lean)). Jedes Land ist in Regionalwahlkreise geteilt, zusammen 39. Dann wird in drei Schritten gezählt:

1. **Regionalwahlkreis:** Wahlzahl des Landes = gültige Stimmen im Land geteilt durch die Mandate des Landes, auf die nächste ganze
   Zahl erhöht. Jede Partei bekommt so viele Mandate, wie die Wahlzahl in ihren Stimmen dort enthalten ist („Grundmandate“)
   ([§ 96 Abs 7](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250866/NOR40250866.html), [§ 97](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12013994/NOR12013994.html)).
2. **Land:** Weiter kommt, wer ein Grundmandat hat oder bundesweit **mindestens 4 %** der gültigen Stimmen. Dieselbe Wahlzahl wird auf
   die Landesstimmen angewendet, die Grundmandate werden abgezogen ([§ 100](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40177088/NOR40177088.html), [§ 101](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12013998/NOR12013998.html)).
3. **Bund:** Die 183 Mandate, abzüglich jener, die Parteien ohne Bundeswahlvorschlag in den ersten beiden Schritten gewonnen haben,
   werden noch einmal nach dem D’Hondt-Verfahren auf die Parteien verteilt, die die Hürde schaffen und einen
   Bundeswahlvorschlag haben; schon gewonnene Mandate werden angerechnet. Bei Gleichstand entscheidet das Los. Hätte eine Partei hier
   weniger Mandate als schon gewonnen, behält sie ihre, scheidet aus der Rechnung aus, und es wird neu gerechnet
   ([§ 107](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250868/NOR40250868.html), [Modell](AustrianLawLean/NRWO/DrittesVerfahren.lean)).

Bewiesen ist im Modell unter anderem: Ergibt das dritte Verfahren ein Ergebnis, sind es zusammen 183 Mandate, und keine Partei
verliert Mandate aus den ersten beiden Schritten. Ohne Überhang-Partei und ohne Gleichstand ist das Ergebnis das gewöhnliche D’Hondt-Verfahren.

### Selbst rechnen

<div class="warnung">
Die Parteien <b>A bis F und alle Zahlen sind erfunden</b>. Sie sind keine Wahlergebnisse und keine Prognose. Mit eingeschaltetem JavaScript können Sie sie ändern.
Tragen Sie dann <b>alle</b> Parteien ein, auch kleine und eine Zeile für „Sonstige“: Die 4 % und die Wahlzahl beziehen sich auf alle gültigen Stimmen.
</div>

<div id="mandatsrechner" class="mandatsrechner">

<h4>Ganzes Bundesgebiet (drittes Verfahren)</h4>

<div data-teil="bund">
<div class="table-wrap"><table>
<thead><tr><th>Partei</th><th>Gültige Stimmen</th><th>Anteil</th><th>Grundmandate</th><th>Mandate aus 1. und 2. Verfahren</th><th>Mandate insgesamt</th></tr></thead>
<tbody>
<tr><th scope="row">Partei A</th><td>1.290.000</td><td>29,08 %</td><td>30</td><td>36</td><td>55</td></tr>
<tr><th scope="row">Partei B</th><td>1.150.000</td><td>25,93 %</td><td>26</td><td>32</td><td>49</td></tr>
<tr><th scope="row">Partei C</th><td>1.030.000</td><td>23,22 %</td><td>24</td><td>29</td><td>44</td></tr>
<tr><th scope="row">Partei D</th><td>420.000</td><td>9,47 %</td><td>6</td><td>8</td><td>18</td></tr>
<tr><th scope="row">Partei E</th><td>395.000</td><td>8,90 %</td><td>4</td><td>6</td><td>17</td></tr>
<tr><th scope="row">Partei F</th><td>150.000</td><td>3,38 %</td><td>0</td><td>0</td><td>0 (unter 4 %, kein Grundmandat)</td></tr>
</tbody></table></div>
</div>

<h4>Ein Bundesland (erstes und zweites Verfahren)</h4>

<div data-teil="land">
<p>Beispiel mit 12 Mandaten: Wahlzahl 20.334 (244.000 Stimmen geteilt durch 12, aufgerundet).</p>
<div class="table-wrap"><table>
<thead><tr><th>Partei</th><th>Stimmen Regionalwahlkreis 1</th><th>Stimmen Regionalwahlkreis 2</th><th>Grundmandate</th><th>2. Verfahren</th></tr></thead>
<tbody>
<tr><th scope="row">Partei A</th><td>52.000</td><td>41.000</td><td>4</td><td>0</td></tr>
<tr><th scope="row">Partei B</th><td>38.000</td><td>47.000</td><td>3</td><td>1</td></tr>
<tr><th scope="row">Partei C</th><td>30.000</td><td>25.000</td><td>2</td><td>0</td></tr>
<tr><th scope="row">Partei D (bundesweit unter 4 %)</th><td>6.000</td><td>5.000</td><td>0</td><td>nimmt nicht teil</td></tr>
</tbody></table></div>
<p>Zwei Mandate bleiben übrig und gehen ins dritte Verfahren.</p>
</div>

</div>

## Die Wahlbehörden

Die Wahl leiten Sprengel-, Gemeinde-, Bezirks-, Landes- und Bundeswahlbehörde. Sie haben einen Wahlleiter und
Beisitzer: in der Sprengelwahlbehörde drei, in der Gemeinde-, Bezirks- und Landeswahlbehörde je neun, in der
Bundeswahlbehörde 17, davon zwei Richter. Jeder Beisitzer hat einen Ersatzbeisitzer
([§ 6](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40271263/NOR40271263.html), [§ 8](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250813/NOR40250813.html) bis [§ 12](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40152556/NOR40152556.html); [Modell](AustrianLawLean/NRWO/Wahlbehoerden.lean)).

Beisitzer schlagen die Parteien vor, die sich an der Wahlbewerbung beteiligen wollen, und zwar bis zum zehnten Tag nach dem
Stichtag ([§ 14](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12013911/NOR12013911.html); [Modell](AustrianLawLean/NRWO/Beisitzer.lean)). Wer das Wahlrecht hat und in der Sitzgemeinde der Behörde seinen
Hauptwohnsitz hat, muss das Ehrenamt annehmen ([§ 6](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40271263/NOR40271263.html)).

Für die Arbeit am Wahltag sowie am ersten und vierten Tag danach gibt es eine Entschädigung, wenn Sie die Tätigkeit in vollem
Umfang ausüben: im Wahllokal oder in einer besonderen Wahlbehörde 33, 66 oder 100 Euro, je nach Dauer. In einer Bezirks-,
Landes- oder Bundeswahlbehörde gibt es 50 Euro, wenn Sie mehr als zwei Stunden Wahlkarten der Briefwahl auswerten. Die Beträge
ändern sich mit dem Verbraucherpreisindex, sobald er um mehr als zehn Prozent vom Stand Jänner 2024 (oder vom zuletzt
verwendeten Stand) abweicht ([§ 20](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250820/NOR40250820.html); [Modell](AustrianLawLean/NRWO/Beschluesse.lean)).

Kommt die Behörde trotz ordnungsgemäßer Einberufung nicht beschlussfähig zusammen und kann die Amtshandlung nicht warten,
führt der Wahlleiter sie selbst durch ([§ 18](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12013915/NOR12013915.html)). Der
Verfassungsgerichtshof hat 2016 zur Bundespräsidentenwahl, für die diese Bestimmung sinngemäß gilt, entschieden: Eine
Ermächtigung im Vorhinein scheidet für Amtshandlungen aus, die unmittelbar der Sicherung der Wahlgrundsätze dienen.

## Auszählung und die Tage nach der Wahl

| Wann | Was passiert | Bestimmung |
|---|---|---|
| Wahltag, nach Schluss | Stimmen werden gezählt; im Wahllokal bleiben Behörde, Hilfskräfte, Vertrauenspersonen, Wahlzeugen und akkreditierte Personen | [§ 84](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250859/NOR40250859.html) |
| Wahltag, nach Schluss | Örtliche Wahlbehörde zählt Wahlkarten der Briefwahl mit, die bis zum zweiten Tag vor der Wahl bei Gemeinde oder Bezirkswahlbehörde waren und bei der Gemeinde vorsortiert wurden | [§ 40](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250835/NOR40250835.html), [§ 84](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250859/NOR40250859.html) |
| Wahltag, frühestens 17 Uhr | Ergebnisse der Gemeinden mit Wahlsprengeln und der Städte mit eigenem Statut (außer Wien) werden veröffentlicht, sobald die Niederschriften fertig sind | [§ 86](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250861/NOR40250861.html) |
| 1 Tag danach, ab 9 Uhr | Bezirkswahlbehörde prüft und zählt die übrigen Wahlkarten der Briefwahl | [§ 90](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250865/NOR40250865.html) |
| 4 Tage danach, ab 9 Uhr | Landeswahlbehörde prüft die aus anderen Ländern weitergeleiteten Wahlkarten | [§ 96](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250866/NOR40250866.html) |
| 15 Tage danach | Zahl der verspäteten Wahlkarten wird festgestellt | [§ 90](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40250865/NOR40250865.html) |

Die Ergebnisse werden in Niederschriften festgehalten und weitergemeldet ([Modell](AustrianLawLean/NRWO/Auszaehlung.lean), [Modell](AustrianLawLean/NRWO/Ermittlung.lean)).

## Wenn die Wahl wiederholt wird

Muss das Abstimmungsverfahren ganz oder teilweise wiederholt werden, schreibt die Bundesregierung die Wiederholungswahl
unverzüglich aus, für einen Sonntag oder Feiertag ([§ 116](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40188352/NOR40188352.html)). In der Regel ist wahlberechtigt, wer im abgeschlossenen
Wählerverzeichnis der ersten Wahl stand, und die Wahlbehörden bleiben so zusammengesetzt wie damals. Sind Verzeichnisse neu
zu erstellen, gilt das für die Wähler nicht. Sind Behörden neu zu bestellen, gilt es nicht für die Zusammensetzung. Außerdem
bindet die Rechtsansicht des Verfassungsgerichtshofs ([§ 115](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12014012/NOR12014012.html), [§ 116](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40188352/NOR40188352.html), [§ 117](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12014014/NOR12014014.html)). Werden nicht alle Wahlkreise wiederholt, kann mit
Wahlkarte im ganzen Bundesgebiet und im Ausland gewählt werden ([§ 116](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40188352/NOR40188352.html); [Modell](AustrianLawLean/NRWO/Wiederholung.lean)).

## Was nicht dabei ist

Amtliche Wahlergebnisse zeigt diese Seite nicht. Formulare, Muster und reine Abläufe ohne Rechtsfolge sind nicht modelliert.
Alle Paragraphen stehen auf der Seite zur [NRWO](gesetze/nrwo.html).
