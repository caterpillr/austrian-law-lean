# Review: Jagdgebiete und Jagdpacht in Steiermark und Tirol (25. 12. 2026)

Geprüft: `StmkJagdG/Jagdgebiet.lean`, `StmkJagdG/Pacht.lean`, `TirJagdG/Jagdgebiet.lean`, `TirJagdG/Pacht.lean`, die Fragen zu
beiden Ländern in `Fragen/Jagdpacht.lean` (Vorarlberg und Burgenland nicht). Klassen: 1 falsches Ergebnis, 2 irreführend oder
überzogen, 3 Lücke, 4 Prosa. Normtext: RIS-Fassung vom 25. 12. 2026. Die Gegenbeispiele zu den Funden 1 bis 5, 9 und 11 sind mit
`lake env lean` ausgewertet (Ausnahme: `gesellschaftZulassbar` aus dem vorhandenen Satz).

## Ergebnis Schritt 1 (nur Gesetzestext, Fragen und Signaturen)

Vier Jahre Karte: allein nein, als Mitglied einer Jagdgesellschaft möglich, wenn die Hälfte den Fünfjahresnachweis hat (§ 15 Abs 2
Satz 2 Stmk). Straße zum Einschluss: sie allein hindert nicht, das Ergebnis hängt an § 12 Abs 2 lit a oder b. Verzug in Tirol: Grund
nach lit f nur, wenn die Fälligkeit wirklich vor mehr als drei Monaten lag (1. Mai ist Feiertag), Auflösung nur als Befugnis. Fünf
Personen auf 500 ha: nein, erst über 550 ha. Grenztage: vorletztes Jagdjahr 1. 4. 2026 bis 31. 3. 2027, Teilverpachtung ab
7. 7. 2026, Höchstzahl 250/400/550 ha, Fiktion bei Einlangen 3. 3. 2027 ab 1. 4. 2027. Übereinstimmend mit dem Modell.

## Funde

1. **Klasse 1**, `TirJagdG.Jagdgebiet.eigenjagdgebiet`: § 5 Abs 3, 6 und 7 machen weitere Flächen zu Eigenjagdgebieten, die
   Funktion antwortet für sie mit `nein`. Abs 3: „Eine Grundfläche im Ausmaß von 115 bis 200 Hektar, die vor Inkrafttreten dieses
   Gesetzes zwar als Eigenjagdgebiet festgestellt, deren Eigentümer aber die Ausübung der Jagd nicht zuerkannt war, ist dann ein
   Eigenjagdgebiet, wenn eine vom Eigentümer bis zum 31. Dezember 1965 beantragte Überprüfung ergibt […]“. Gegenbeispiel:
   `eigenjagdgebiet ⟨2026,12,25⟩ ⟨ha 150, false, true, false, ja, ja, ja, ja, ⟨2026,1,1⟩⟩ = some nein`, richtig nach positiver
   Überprüfung: ja. Der vierte Fall von `eigenjagd_altrecht` behauptet dieses `nein` ohne Vorbehalt. „Nicht modelliert“ nennt die
   Absätze, das darf aber nicht als `nein` herauskommen. Vorschlag: Abs 3 als Eingabe; für Abs 6 und 7 Eingabe oder `offen`.

2. **Klasse 1**, `StmkJagdG.Pacht.beschlussAusserKraft`: § 24 Abs 3 letzter Satz ist übersehen: „Über den dem Pächtervorschlag
   entsprechenden Gemeinderatsbeschluss ist kein Einspruchsverfahren durchzuführen.“ Gegenbeispiel: Beschluss nach einem
   Vorschlag nach Abs 3, `beschlussAusserKraft ⟨10,6,1000000,600000⟩ ja = ja`, richtig: nein. Vorschlag: Art des Beschlusses
   (Abs 2, 3 oder 5) als Eingabe.

3. **Klasse 1**, `StmkJagdG.Pacht.beschlussZulaessig`: Zeitfenster und Zweidrittelmehrheit des Abs 2 gelten für jeden Beschluss.
   a) Abs 3: Der Vorschlag kommt vom 1. 1. bis 31. 3. vor dem vorletzten Jagdjahr, der Gemeinderat „hat […] diesem Vorschlag binnen
   8 Wochen zu entsprechen“. Ein Beschluss am 15. 2. 2026 ist so vorgesehen, `beschlussZulaessig 2028 ⟨2026,2,15⟩ 6 9 =
   some false`. b) Abs 7: Nach versagter Genehmigung „kann die Gemeinde innerhalb von 3 Monaten einen neuerlichen Beschluß
   herbeiführen“, auch im letzten Jagdjahr: `beschlussZulaessig 2028 ⟨2027,6,1⟩ 6 9 = some false`. Ob Abs 2 dort gilt, sagt der
   Text nicht sicher. Vorschlag: Funktion ausdrücklich auf den Beschluss nach Abs 2 beschränken (Name, Docstring, Eingabe der
   Art), für Abs 3, 5 und 7 `none`.

4. **Klasse 1**, `StmkJagdG.Pacht.teilverpachtungZuBewilligen`: „Vorpachtflächen nach § 12 Abs 2 zählen zum verpachteten Teil.“
   § 7 Abs 2 Satz 1 verlangt aber, dass „die verpachteten und die allenfalls verbleibenden Eigenjagdgebietsflächen jeweils
   mindestens 115 ha umfassen“; Vorpachtflächen sind Jagdeinschlüsse und gehören nach § 8 Abs 2 zum Gemeindejagdgebiet. Satz 2
   („gelten […] als mitverpachtet“) sagt nicht, dass sie auf die 115 ha zählen. Gegenbeispiel: 100 ha eigene Fläche und 20 ha
   Vorpacht, nach Docstring als 1 200 000 eingegeben: `some true`, nach Satz 1 nein. Vorschlag: nur Eigenjagdgebietsfläche
   eingeben, die andere Lesart allenfalls als `offen`.

5. **Klasse 2**, `Fragen.Jagdpacht.frage_stmk_paechter`: Die Antwort „Nein“ verschweigt § 15 Abs 2 Satz 2: „Bei Pachtung einer
   Jagd durch eine Jagdgesellschaft muß mindestens die Hälfte der Mitglieder der Jagdgesellschaft diesen Nachweis erbringen.“ Wer
   vier Jahre Karte hat, kann als Gesellschafter mitpachten (`gesellschaftZulassbar 4 2 true = true`). Vorschlag: „Allein nein, in
   einer Jagdgesellschaft möglich“, zweite Konjunktion im Satz.

6. **Klasse 2**, `StmkJagdG.Pacht`, Kopf „Rechtsprechung“: VwGH 2007/03/0036 (X02) betrifft »Unterstützungserklärungen für einen
   Pächtervorschlag nach § 24 Abs. 3«, die »bis zur Beschlussfassung des Gemeinderates zurückgezogen werden« können. Der Kopf
   schließt daraus: „Die Zahlen in `Einwendungen` sind daher die am Tag der Beschlussfassung noch aufrechten.“ Einwendungen nach
   Abs 4 gibt es erst nach dem Beschluss und dessen Kundmachung (Abs 2: acht Wochen „vom Tage der erfolgten Kundmachung an“).
   Gegenbeispiel: Eine am zehnten Tag nach der Kundmachung eingebrachte Einwendung besteht am Tag der Beschlussfassung nicht und
   fiele weg. Vorschlag: Aussage auf die Unterschriften zum Vorschlag (Abs 3) beschränken.

7. **Klasse 2**, `TirJagdG.Pacht.Verstoss.planJahreNichtErfuellt` und Kopfzitat: § 20 Abs 1 lit h erfasst die Nichterfüllung nur
   „hinsichtlich der weiblichen Stücke sowie der Kälber bzw. der Kitze des Rot- bzw. des Rehwildes“. Der Docstring sagt „Jagdjahre
   mit erheblich nicht erfülltem Abschussplan“, das Zitat ersetzt genau diese Einschränkung durch „[…]“. Gegenbeispiel: drei Jahre
   nur der Abschuss männlicher Hirsche verfehlt, Eingabe 3, Ergebnis `ja`; nach dem Text kein Grund.

8. **Klasse 2**, `Fragen.Jagdpacht.frage_tirol_verzug` und `TirJagdG.Pacht.verzug_grenze`: Der 1. Mai 2026 ist Staatsfeiertag.
   Nach § 903 ABGB tritt an dessen Stelle „vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag“, und VwGH
   Ra 2019/03/0005 erklärt die Bestimmungen des ABGB für beachtlich. Bei Fälligkeit am 1. Mai wird also erst am 4. Mai geschuldet;
   am 2. August dauert der Verzug noch nicht länger als drei Monate:
   `aufloesungsgrund ⟨2026,8,2⟩ {… pachtzinsVerzug := some (⟨2026,5,4⟩, ⟨2026,8,2⟩)} = some nein`. Die Frage („seit dem 1. Mai“)
   antwortet „erfüllt“. Vorschlag: Beispiel auf einen Werktag legen (etwa 1. Juni 2026) oder Fälligkeit als verschobenen Tag
   benennen.

9. **Klasse 2**, `TirJagdG.Pacht.verpachtbar`: Für `.mehrheitOderJuristisch` entscheidet allein der Jagdleiter. § 11 Abs 5:
   „soweit im Abs. 6 nichts anderes bestimmt ist, nur an Personen verpachtet werden, die im Besitz einer gültigen Tiroler Jagdkarte
   sind“; Abs 6 ordnet für Mehrheiten die Übertragung auf einen Jagdleiter an („so hat (haben) der Pächter … zu übertragen“), eine
   Befreiung der Mitpächter von der Karte steht dort nicht, und die Übertragung ist als Pflicht nach der Verpachtung formuliert.
   Gegenbeispiel: zwei Mitpächter ohne Jagdkarte mit Jagdleiter: `verpachtbar (.mehrheitOderJuristisch true) = true`; ohne
   bestellten Leiter bei Vertragsschluss: `false`, obwohl der Text daran keine Unwirksamkeit knüpft (§ 18 Abs 4 lit b verlangt
   eine Regelung im Vertrag). Beides ist eine Lesart, die nicht als solche dasteht (`karte_erforderlich`). Vorschlag: `offen`.

10. **Klasse 2**, `StmkJagdG.Pacht`, Kopf „Geltungsbeginn“: „die Funktionen zu § 24 geben nach dem 31. Dezember 2027 und vor dem
    6. Februar 2015 `none`“ trifft nur auf `beschlussZulaessig` zu. `vorschlagImFenster 2030 ⟨2028,1,15⟩ = true` (nach § 84 Abs 26
    Z 3 gilt § 24 Abs 3 erster Satz ab 1. 1. 2028 neu, nicht gelesen), `einwendungRechtzeitig ⟨2028,3,1⟩ ⟨2028,3,2⟩ = ja`;
    ebenso `doppelmehrheit`, `beschlussAusserKraft`, `neuerlicherBeschlussRechtzeitig`. Vorschlag: Stichtag einbauen oder Satz
    berichtigen.

11. **Klasse 3**, `StmkJagdG.Jagdgebiet.eigenjagdbefugnis`: Fläche und Zusammenhang allein ergeben `some true` („Befugnis“). VwGH
    Ro 2014/03/0048: »Die Befugnis zur Eigenjagd steht dem Besitzer einer die Voraussetzungen nach § 3 Abs 1 Stmk JagdG 1986
    erfüllenden Grundfläche nicht schon für sich genommen zu«; nötig sind Anmeldung (§ 10 Abs 1: binnen sechs Wochen) und
    Feststellung. § 8 Abs 1 spricht vom „nicht nach § 10 in Anspruch genommen“en Recht. „Nicht modelliert“ nennt § 10 nur als
    Verfahren. Gegenbeispiel: nicht angemeldete 200 ha: `some true`. Vorschlag: Eingabe Feststellung oder Name und Docstring auf
    die Flächenvoraussetzung beschränken.

12. **Klasse 3**, `StmkJagdG.Jagdgebiet.stelltZusammenhangHer`: § 6 Abs 4 Satz 2 („Abs. 3 zweiter Satz gilt sinngemäß“) ist eine
    Ausnahme für Längenzüge bei beantragten Vorpachtrechten; `.nurLaengenzugFremd` ergibt ausnahmslos `false`, Kopf und „Nicht
    modelliert“ nennen die Ausnahme nicht.

13. **Klasse 3**, `StmkJagdG.Pacht.teilverpachtungZuBewilligen`: Es fehlen § 7 Abs 1 („nur nach Maßgabe des § 15“) und Abs 2 letzter
    Satz („nur ab Beginn eines Jagdjahres und für ganze Jagdjahre jeweils bis zur Höchstdauer einer Jagdpachtperiode“) sowie der
    Nachweis der Pächterfähigkeit. Gegenbeispiel: Teilverpachtung für drei Monate ab Oktober an jemanden ohne Jagdkarte: `some
    true`. Nicht als Annahme genannt.

14. **Klasse 3**, `TirJagdG.Pacht.darfAnbieten`: § 23 Abs 1 lässt „nur Personen, die das Vadium in der Mindesthöhe des
    Ausrufungspreises erlegt haben“, zu. `darfAnbieten .keine ⟨2027,1,1⟩ false none = true` ohne Vadium. Vorschlag: Eingabe oder
    Name „im Kreis der Beschränkung“.

15. **Klasse 3**, `TirJagdG.Pacht.laengerAlsDreiMonate`: Der Stichtag steht zweimal (Argument `stand` und im Paar). Unstimmige
    Eingaben liefern still ein Ergebnis: `aufloesungsgrund ⟨2026,4,1⟩ {… pachtzinsVerzug := some (⟨2026,5,1⟩, ⟨2026,12,1⟩)} =
    some ja`, ein Grund vor der Fälligkeit. Vorschlag: nur die Fälligkeit speichern.

16. **Klasse 4**, `TirJagdG.Pacht`, Kopf: „Verschulden unerheblich“ steht im angeführten Rechtssatz Ra 2019/03/0005 nicht (einziger
    Treffer zu § 20; Entscheidungstext nicht gelesen). Der Docstring zu `pachtzinsVerzug` nennt „Verzugsdauer … in Tagen“, das Feld
    ist ein Datumspaar.

17. **Klasse 4**, `Fragen.Jagdpacht.frage_stmk_einschluss_strasse`: „Ja, …“ liest sich als „wird zum Einschluss“; bewiesen ist nur,
    dass die Straße nichts ändert (`jagdeinschluss` liest `strasseFuehrtHin` nicht). Besser: „Die Straße allein hindert nicht.“
    Der Satz `strasse_hindert_einschluss_nicht` ist `rfl` und nicht als entfaltet ausgewiesen.

## Prüfblatt

Drei als wirkungslos geführte Stellen gelesen:

* Stmk § 5 („Verfahren“): trifft nicht zu. Abs 1 beschränkt die Eigenjagd der Gemeinde auf Gemeindevermögen, Abs 3 verlangt
  Verpachtung oder Jagdverwalter, Abs 4 erlaubt die Zuweisung zum Gemeindejagdgebiet.
* Stmk § 10 („Verfahren“): trifft nicht zu, siehe Fund 11.
* Tir § 7 (ohne Begründung): Abs 7 nimmt Gehege von den übrigen Bestimmungen aus. Für die modellierten Flächengrenzen ist das nur
  über die Eingabefläche von Belang; die Begründung sollte dastehen.

Außerdem fehlen in der Tabelle Tir § 10 (ruhende Flächen, von § 6 Abs 1 Satz 2 verwendet) und Stmk § 82f Abs 2 und 3 (vor 2015
festgestellte Eigenjagden, Vorpachtrechte und Verpachtungen bleiben längstens für die Restdauer). Bei den Grenztagen fehlt jede
Zeile zur Steiermark.

Rechtsprechung wiederholt: „JagdG Stmk 1986 §12“ (VwGH) ergibt wie angegeben 15 Treffer, zehn gezeigt. Die Zitate zu
Ra 2019/03/0067 und 2007/03/0032 (X04 über die Abfrage zu § 6) stehen in den Rechtssätzen. Zu Ra 2019/03/0067 zitiert der
Rechtssatz Materialien mit dem Zusatz „(der oder die jedoch den Zusammenhang nicht unterbrechen)“, den der Kopf weglässt.

## Ohne Befund

Flächengrenzen 115/200/300/500 ha und 300 ha in § 8 Abs 3 Stmk, § 69 Abs 3 Tir, § 9 Abs 3, drei Viertel nach § 8 Abs 2,
Höchstzahlformel des § 11 Abs 8, Doppelmehrheit „mehr als die Hälfte“, § 82e, Mindestpachtdauer und Todesfolge nach § 18 Abs 3,
Fristen nach § 18 Abs 4.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Neue Eingaben `ueberpruefungPositiv` (Abs 3) und `sonderfeststellungMoeglich` (Abs 6, 7: `offen`). |
| 2, 3 | Neue Aufzählung `Beschlussart`: `beschlussAusserKraft` ist beim Pächtervorschlag `nein`; `beschlussZulaessig` rechnet nur Abs 2, sonst `none`. |
| 4, 13 | `teilverpachtungZuBewilligen`: nur Eigenjagdgebietsfläche; ganze Jagdjahre und Pächterfähigkeit als Eingaben. |
| 5 | Antwort und Satz nennen die Jagdgesellschaft. |
| 6 | Kopf auf die Unterschriften zum Vorschlag beschränkt. |
| 7 | Zitat und Feld nennen weibliche Stücke, Kälber und Kitze. |
| 8 | Beispiele auf den 1. Juni 2026 gelegt; Kopf nennt § 903 ABGB beim Fälligkeitstag. |
| 9 | `verpachtbar` ist dreiwertig; Mehrheiten ohne Karte aller `offen`. |
| 10 | Kopf berichtigt. |
| 11 | Eingabe `festgestellt` in `eigenjagdbefugnis`. |
| 12 | § 6 Abs 4 Satz 2 in Docstring und „Nicht modelliert“. |
| 14 | Umbenannt in `imBieterkreis`, Vadium unter „Nicht modelliert“. |
| 15 | Nur noch der Fälligkeitstag wird eingegeben. |
| 16 | „Verschulden unerheblich“ gestrichen, Docstring berichtigt. |
| 17 | Antwort „Offen“, Satz als entfaltet ausgewiesen. |
| Prüfblatt | Zeilen zu § 5, § 10, § 82f, § 7 und § 10 Tirol sowie Grenztage der Steiermark ergänzt. |
