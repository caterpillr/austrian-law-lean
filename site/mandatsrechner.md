# Mandatsrechner: Wie aus Stimmen Mandate werden

[← Nationalratswahl](nationalratswahl.html)

Der Nationalrat hat 183 Abgeordnete ([§ 1 NRWO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40166613/NOR40166613.html)). Schieben Sie die Stimmen der
Parteien und sehen Sie, wie sich die Sitze verteilen. Auf den Namen einer Partei tippen öffnet die genauen Zahlen.

<div class="warnung">
<b>Alle Parteien und Zahlen sind erfunden</b>, keine Wahlergebnisse und keine Prognose. Inoffiziell, keine Rechtsauskunft. Für eine
echte Rechnung tragen Sie <b>alle</b> Parteien ein, auch die kleinen: Die 4 % beziehen sich auf alle gültigen Stimmen.
</div>

## Ganz Österreich

<div id="mandatsrechner" class="wahl breit">
<div class="bild">
<div class="sitze" aria-hidden="true"></div>
<p class="ergebnis" role="status"><b>183 Mandate sind verteilt.</b> Ein Mandat kostet rund 23 235 Stimmen. Partei F scheitert an der Vier-Prozent-Hürde.</p>
</div>
<div class="bedienung">
<ul class="parteien">
<li class="p0"><span class="name">Partei A</span><span class="stimmen">1 290 000 Stimmen</span><span class="prozent">29,08 %</span><output>55</output></li>
<li class="p1"><span class="name">Partei B</span><span class="stimmen">1 150 000 Stimmen</span><span class="prozent">25,93 %</span><output>49</output></li>
<li class="p2"><span class="name">Partei C</span><span class="stimmen">1 030 000 Stimmen</span><span class="prozent">23,22 %</span><output>44</output></li>
<li class="p3"><span class="name">Partei D</span><span class="stimmen">420 000 Stimmen</span><span class="prozent">9,47 %</span><output>18</output></li>
<li class="p4"><span class="name">Partei E</span><span class="stimmen">395 000 Stimmen</span><span class="prozent">8,90 %</span><output>17</output></li>
<li class="p5"><span class="name">Partei F</span><span class="stimmen">150 000 Stimmen</span><span class="prozent">3,38 %</span><output>0</output></li>
</ul>
<p class="knoepfe"><button type="button" class="neu">Partei hinzufügen</button></p>
<p class="knoepfe vorlagen"><span>Beispiele:</span><button type="button" data-vorlage="start">Ausgangslage</button><button type="button" data-vorlage="grundmandat">F mit Grundmandat</button><button type="button" data-vorlage="ueberhang">F mit Überhang</button><button type="button" data-vorlage="los">Gleichstand</button></p>
</div>
</div>

Der Strich am Schieberegler ist die Vier-Prozent-Hürde. Liegt eine Partei darunter, kann sie mit einem **Grundmandat** trotzdem
hineinkommen: Dafür muss sie in einem der 39 Regionalwahlkreise direkt ein Mandat gewinnen.
Im Bild haben Grundmandate einen hellen Kern, offene Kreise werden gelost. Wie viele Grundmandate eine Partei hat, hängt vom Ergebnis
jedes Wahlkreises ab: Die App nimmt sie nach den Stimmen an, bis Sie im Dialog der Partei eigene Zahlen eintragen.

## Ein Bundesland

So entstehen Grundmandate: Wer in einem Regionalwahlkreis genug Stimmen für ein ganzes Mandat hat, bekommt es gleich dort.

<div id="landesrechner" class="wahl land">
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

## So wird gerechnet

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
