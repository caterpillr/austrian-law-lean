# Review: Vorarlberger Gemeindeverbände (20000049, 20000780, 20000827), fertiger Stand

Unabhängige Gegenprüfung. Zuerst nur die Gesetzestexte (samt früherer Fassungen) gelesen und die Ergebnisse mit Grenzwerten notiert,
dann Module, Fragen, Befunde und Prüfblatt. Kürzel: V = `VlbgGemeindeverbaende/Verbandsverordnung.lean`,
S = `…/Schulerhalterverband.lean`, K = `…/Krankenhausverband.lean`, B = `…/Beschluesse.lean`,
F = `Fragen/GemeindeverbaendeVorarlberg.lean`.

Geprüft: Bau von F samt Importen (`--wfail`, grün), `tools/zitate.py` über die vier Module (OK). Das Gemeindegesetz (§§ 40, 41, 44,
69, 93 bis 95) wurde für diese Prüfung aus dem RIS gelesen. `verwandt.py` führt keine der drei Nummern („not in the list of norms in
force“). Titelsuche „Gemeindeverbandsverordnung“ (Lvwg, Vwgh, Vfgh, nur Rechtssätze) wiederholt: 0 Treffer. Mutationstest nicht
ausgeführt.

Klassen: 1 falsches Rechtsergebnis, 2 fehlende Bedingung oder überzogene Aussage, 3 gering, 4 Prosa.

## Funde

### 1 (Klasse 1): Aus einem „kann“ wird ein „Nein“ (V `verlangenDerGemeinde`, F `frage_verlangen_sitzung`)

§ 6 der Verordnung wendet die §§ 40, 41 und 44 Gemeindegesetz sinngemäß an, „mit der Abweichung, dass“ das Verlangen von der Mehrheit
der von einer Gemeinde Entsandten gestellt werden **kann**. Das Gemeindegesetz gibt eigene Schwellen: § 40 Abs 2 ein Viertel aller
Gemeindevertreter (Sitzung), § 41 Abs 2 zwei Gemeindevertreter (Tagesordnung, sieben Tage vorher, schriftlich), § 44 Abs 3 ein Viertel
(namentliche Abstimmung). Gegenbeispiel: Verbandsversammlung mit acht Mitgliedern, vier davon aus Ihrer Gemeinde. Zwei sind ein Viertel
aller Mitglieder. Ob die Abweichung die Schwellen des Gemeindegesetzes ersetzt oder nur einen weiteren Weg gibt, sagt der Text nicht.
Das Modell gibt `some false`, die Frage antwortet „Nein. Es braucht die Mehrheit“. Das ist ein Umkehrschluss und eine fest verdrahtete,
nicht genannte Lesart. Richtig: ja bei Mehrheit, sonst offen (oder „nur allein als Mehrheit dieser Gemeinde: nein“, mit genannter
Bedingung). Für die namentliche Abstimmung und die Tagesordnung gilt dasselbe.

### 2 (Klasse 2): Bauschbetrag auf den ungedeckten Aufwand (S, Kopf `## Annahmen`; `bauschbetrag`, `geschaeftsstelleAllein`)

Die Annahme sagt: „Betriebs- und Investitionsaufwand sind der durch eigene Einnahmen nicht gedeckte Teil“. § 4 Abs 2 bemisst den
Bauschbetrag aber mit „3 v.H. des Betriebsaufwandes der Schule“, ohne diese Einschränkung, die § 3 und § 4 Abs 1 ausdrücklich nennen.
Beispiel: Betriebsaufwand 100 000, eigene Einnahmen 40 000: Nach dem Wortlaut 3 000, nach der Annahme 1 800, und die Gemeinde mit der
Geschäftsstelle trüge entsprechend mehr. Auch § 2 Abs 2 nennt „die … Investitionen“, nicht den ungedeckten Teil. Die Annahme auf § 2
Abs 1, § 3 und § 4 Abs 1 beschränken oder als offene Lesart führen.

### 3 (Klasse 2): Dritter Schritt des § 11 Abs 2 fehlt (V `Abschlussschritt`, `abschlussTermin`, Befund)

§ 11 Abs 2 verlangt drei Schritte: vorläufigen Abschluss vorlegen, Abschluss bis 21. Mai beschließen und „innerhalb derselben Frist“ den
**beschlossenen** Abschluss der Landesregierung zur Kenntnis bringen. Der dritte fehlt, steht nicht unter „Nicht modelliert“, und der
Tag `p11…/abs2` beansprucht den ganzen Absatz. Wer am 21. Mai 2021 beschließt und im Juni vorlegt, bekommt nur „rechtzeitig“.
Der Befund sagt außerdem „durfte … bis 21. Mai beschlossen werden“; wer die Möglichkeit nutzt, **hat** bis dahin zu beschließen.

### 4 (Klasse 2): „Beschluss gefasst“ ohne Beschlussfähigkeit (S `ausschussStimmen`, `vorstandStimmen`; K `beschlussGefasst`)

`ausschussStimmen 1 1 0 = some true` und `vorstandStimmen 1 1 0 = some true`, während `ausschussBeschlussfaehig true 1 = some false`
und `vorstandBeschlussfaehig 1 = some false`. K `beschlussGefasst 1 1 = some true`, ebenso mit hundert Anwesenden (kein Deckel,
obwohl der Docstring Ausschuss und Vorstand nennt). Die Funktionen prüfen nur die Mehrheit. Entweder die Beschlussfähigkeit
einbeziehen (samt Einladung) oder Namen und Docstring auf „Mehrheit erreicht“ beschränken.

### 5 (Klasse 2): „Au kann aber allein beschließen“ (K `## Befunde`)

Der Titel gilt nur, wenn zwei weitere Mitglieder aus **zwei verschiedenen** anderen Gemeinden anwesend sind; ohne sie ist der Ausschuss
nicht beschlussfähig (fünf aus Au allein: eine Gemeinde; drei aus Au und zwei aus Schoppernau: zwei Gemeinden). Der Befundtext sagt nur
„Drei aus Au und zwei andere“. Bewiesen ist eine einzige Verteilung mit allen Mitgliedern ordnungsgemäß einberufen. Richtig etwa:
„Drei Stimmen aus Au können genügen“, mit beiden Bedingungen.

### 6 (Klasse 2): Tag auf ganz § 6 und ganz § 7 der Gemeindeverbandsverordnung (V `verlangenDerGemeinde`, `finanzkraftCent`)

`p6@LVB40045366` steht ohne Absatz an einer Funktion, die nur die Abweichung zu §§ 40, 41, 44 abbildet. Damit gelten auch die rund
dreißig übrigen Verweise als modelliert, darunter die Urkundenfertigung mit eigener Rechtsfolge (Mitunterfertigung durch ein Mitglied
der Verbandsversammlung mangels Vorstand, Abweichung zu § 69). Ebenso deckt `p7` die ganze Wirtschaftsführung mit der Finanzkraft. Der
nicht abgebildete Rest steht nirgends unter „Nicht modelliert“. Das Prüfblatt führt § 6 als „modelliert (Mehrheit der Entsandten)“.

### 7 (Klasse 3): Weitere Tags reichen über das Modellierte hinaus

* V `p3…/abs3` (nur Satz 2), `p4…/abs2` (nur die Zehnjahresgrenze, nicht die Pflicht, den Austritt vorzusehen), `p4…/abs3` (nur Satz 3
  und 4, nicht die Kenntnisnahme und die Änderung der Vereinbarung).
* S `p6/abs4` (nur Satz 3; zwei Sitzungen im Jahr und Einberufung binnen vier Wochen auf Verlangen dreier Mitglieder fehlen),
  `p7/abs6` (die Einberufung binnen zwei Wochen auf Verlangen zweier Vorstandsmitglieder fehlt).
Satzschlüssel setzen oder den Rest unter „Nicht modelliert“ nennen.

### 8 (Klasse 3): Vergaben über 14.530 Euro ohne Schulbezug: Lesart nicht genannt (S `vergabeZustaendigkeit`)

`vorstand` folgt aus dem Auffangsatz des § 7 Abs 2. Dagegen steht, dass lit e den Vorstand auf „zwischen 725 Euro und 14.530 Euro“
begrenzt; der Auffangsatz ist gut vertretbar, aber eine Lesart und gehört zu den Wortlautfragen (dort steht nur 725 Euro). Der Befund
„In dringenden Fällen darf das nachgeordnete Organ handeln“ ist zu weit: Für den Obmann anstelle des Ausschusses gibt das Modell
selbst `offen`.

### 9 (Klasse 3): Feststehendes „nicht der Ausschuss“ als `offen` (K `vergabeVerwaltungsausschuss`)

Bis 36.336,41 Euro steht fest, dass § 8 lit h den Ausschuss nicht erfasst (offen ist nur Vorstand oder Obmann). Der Typ `VergabeKH`
liefert für 1 Euro dasselbe `offen` wie für den echten Grenzfall 36.336,42 Euro. Ein eigener Ausgang „nicht der Ausschuss“ wäre
richtig (§§ 10 und 11). Zwischen 1985 und 2001 ist die Schillinggrenze zudem klar, das Modell sagt `nichtModelliert` (nur weil die
Eingabe in Euro-Cent ist).

### 10 (Klasse 3): Vorschuss-Lesart (K `vorschussCent`, `vlbgVorschuss_zwei_drittel`)

Ein Sechstel der Jahresbeiträge je Vierteljahr ist im Kopf als Lesart genannt, der Docstring der Funktion sagt es aber als Regel, und
kein Satz zeigt den Unterschied zur Gegenlesart. Lesart im Docstring nennen.

### 11 (Klasse 3): Prüfblatt „ohne Wirkung“

Drei Einträge nachgelesen: 20000780 § 11 (Sachverständige) trifft zu. 20000049 § 8 trifft nicht zu: Die Bestimmung entscheidet in zwei
Fällen (lit a, lit b), auf welcher Homepage veröffentlicht werden darf, also eine Regel mit Bedingung und Rechtsfolge. 20000827 § 10 ist
die Auffangzuständigkeit, auf der die Antwort unter der Wertgrenze beruht; „ohne Wirkung“ ist dafür zu knapp. Das Feld „Erledigung“ des
früheren Reviews `reviews/2027-01-01-gemeindeverbaende-vlbg-rest.md` (genau 725 Euro bleibt `offen`) stimmt zudem nicht mit dem
heutigen Stand überein (Obmann).

### 12 (Klasse 4): Fragen, Befundseite, Kleinigkeiten

* F: „§§ 7 und 8 der Verbandsverordnung“, „§§ 6 und 7“, „§ 7“, „§ 13 der Verbandsverordnung“ meinen die Verordnungen über den
  Schulerhalterverband bzw. den Verband in Au. „Verbandsverordnung“ liest sich wie die Gemeindeverbandsverordnung (so heißt auch das
  Modul V), deren §§ 7 und 13 etwas ganz anderes regeln. Die Verordnungen beim Namen nennen.
* F `frage_ausschuss_zwei_gemeinden`: allgemeine Antwort, der Satz zeigt eine Verteilung (vier aus Au, einer aus Warth).
* F `frage_austrittssperre`: gemeint ist der Austritt durch einseitige Erklärung; das Wort fehlt.
* `site/beitraege/befunde/APneu.md`: Der Punkt nennt Vorarlberg nicht, setzt „alle ordnungsgemäß einberufen“ nicht voraus und hängt
  eine Aussage aus einer anderen Verordnung (Austrittssperre) unter die Überschrift zu Au.
* K `vorstandBeschlussfaehig` nimmt unmögliche Besetzungen an (vier Anwesende aus nur einer oder zwei Gemeinden, obwohl § 9 Abs 1
  höchstens zwei aus Au und je einen sonst vorsieht): `vorstandBeschlussfaehig ⟨2027, 1, 1⟩ true 4 1 = some false`, `… 4 2 = some true`.

## Ohne Fund (eigene Ergebnisse stimmen mit dem Modell)

* Vergabe SV: bis 725 Euro Obmann, bis 14.530 Euro Vorstand, darüber bei Schulbau, Einrichtung, Erhaltung der Ausschuss; Dringlichkeit
  Vorstand für Ausschuss, Obmann für Vorstand. Au: über 500.000 S (36.336,417 Euro) Ausschuss; Eilbefugnis nicht für Voranschlag und
  Rechnungsabschluss.
* Quoren und Mehrheiten: 5 von 9, 3 von 4, fünf aus drei Gemeinden (Au), drei aus zwei Gemeinden (Vorstand Au).
* Schlüssel: 53,24/46,76; Einwohner mit österreichischer Staatsbürgerschaft nach dem 1. Jänner 1980; Au 53/6,5/6,5/27/4/3, bis
  11. Oktober 1985 47/8/12/22/7/4; Zu- und Abschläge des § 3 Abs 3; Verpflegstage.
* Austrittssperre höchstens zehn Jahre (Schalttag richtig), Wirksamkeit nie vor der Genehmigungsverordnung, Finanzkraft samt 2020,
  Wochentage 2021 bis 2023 der Fristen des § 11 Abs 2, Urkunden beider Verbände.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | `verlangenDerGemeinde` gibt ohne Mehrheit `none`; Wortlautfrage im Kopf; Frage „Das ist offen“ |
| 2 | Annahme berichtigt: Bauschbetrag nach dem ganzen Betriebsaufwand der Schule |
| 3 | `Abschlussschritt.beschlossenenVorlegen` ergänzt; Befund ohne „durfte beschließen“ |
| 4 | `ausschussStimmen`/`vorstandStimmen` prüfen die Anwesenheit; `beschlussGefasst` heißt `mehrheitErreicht` und nennt nur die Mehrheit |
| 5 | Befund und Befundseite: beide Bedingungen genannt |
| 6 | Teilabdeckung von § 6 und § 7 unter „Nicht modelliert“ (samt Mitunterfertigung nach § 69) |
| 7 | Teilabdeckung in allen drei Köpfen unter „Nicht modelliert“ genannt |
| 8 | Lesart unter Wortlautfragen; Befund nennt genau Vorstand und Obmann |
| 9 | neuer Ausgang `VergabeKH.nichtAusschuss` bis 36.336,41 Euro; vor 2002 bleibt `nichtModelliert`, weil die Eingabe Euro-Cent ist |
| 10 | Lesart und Gegenlesart im Docstring |
| 11 | § 8 der Gemeindeverbandsverordnung modelliert (`veroeffentlichungsort`); Prüfblatt berichtigt; alte Erledigungstabelle ersetzt |
| 12 | Fragen nennen die Verordnungen; Beispielverteilung genannt; „durch einseitige Erklärung“; Befundseite neu; `vorstandBeschlussfaehig` lehnt unmögliche Besetzungen ab |
