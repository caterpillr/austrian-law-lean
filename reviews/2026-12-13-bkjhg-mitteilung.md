Gemini nicht verfügbar; Review durch einen Claude-Subagenten.

# Review: B-KJHG 2013, 2. Teil (§§ 37, 39, 41, 44), Fall 1.30 und Fragen Kinderschutz

Gegenstand: `AustrianLawLean/BKJHG/Mitteilung.lean`, `AustrianLawLean/BKJHG/Verfahren.lean`,
`AustrianLawLean/Faelle/Kindeswohlmitteilung.lean`, `AustrianLawLean/Fragen/Kinderschutz.lean`.
Vergleichstext: `/root/leanmaxxing/fleet/state/work/kjhg.txt` (RIS, Fassung 2026-12-13). Nur Lesen, kein RIS, kein `lake`;
die Lean-Beweise wurden nicht gebaut, nur gelesen. Maßstab: `.agents/skills/semantische-pruefung/SKILL.md` und AGENTS.md Abschnitt 3.

## Gesamteindruck

Die Modelle sind sauber: Tatsachen sind Pflichtfelder, Wertungen haben die Voreinstellung `.offen`, „feststehend schlägt offen"
ist für § 37 und § 39 bewiesen, und „nein" ist durchweg als „nach dieser Norm nicht" formuliert (nie als „verboten" oder
„erlaubt"). Keine verdrehte Ungleichung (Klasse 1). Die Schwächen liegen bei den Lesarten (§ 39, § 44 Satz 2), einigen
Überhöhungen in Fall und Befunden und fehlenden Grenzbeispielen.

## Geprüft ohne Fund

* **Zitate (Schwerpunkt 1):** Alle Zitate in den Köpfen von `Mitteilung.lean` (Abs 1, 1a, 2, 3, 4, 5) und `Verfahren.lean`
  (§ 39, § 41, § 44 Abs 1 bis 3) stimmen Wort für Wort mit `kjhg.txt` überein (Abs 1 endet im RIS mit „Hauskrankenpflege;", ebenso
  im Zitat). Die Gesetzesnummer `20008375`, die Dokumentnummern `NOR40218041`, `NOR40149674`, `NOR40149676`, `NOR40149679` und die
  Angabe, dass der 1. Teil im RIS fehlt (nur § 0 und §§ 37 bis 47), stimmen mit der Datei überein.
* **Abs 1 gegen Abs 3 (Schwerpunkt 2):** `Rolle.abs1` hat genau die sechs Ziffern, `Rolle.abs3` genau die drei; Disjunktheit und
  „erfasst genau außer `sonstige`" sind bewiesen. `pflicht` verknüpft „Verdacht" und „anders nicht verhinderbar" mit `Wertung.und`
  (beide Voraussetzungen, „und" im Gesetz), die vier Tatsachen schlagen die Wertungen. Das passt zum Wortlaut.
* **ÄrzteG § 54 Abs 2 Z 6 (Schwerpunkt 7):** Die Behauptung im Befund zu Abs 5 stimmt: `AerzteG/Verschwiegenheit.lean` (Zeilen 23 und
  24) zitiert Z 6 mit „der Mitteilungspflicht gemäß § 37 Bundes-Kinder- und Jugendhilfegesetz 2013"; § 37 wird dort ohne
  Absatzbeschränkung genannt, also „insgesamt". Die Aussage „Feststellung am Wortlaut, keine Auslegung" ist gedeckt;
  `nichtInAbs5Geregelt` ist ein ehrlicher Ergebnistyp.
* **§ 41 „des Bundes" (Schwerpunkt 5):** Die Lesart ist unschädlich, weil Stempel- und Rechtsgebühren ohnehin Bundesabgaben sind;
  `befreiung_land_gemeinde_nicht` gilt unter beiden Lesarten.
* **Abs 5 nennt Abs 1a nicht:** Wortlaut stimmt (`kjhg.txt` Abs 5: „Abs. 1 und Abs. 3"); § 47 Abs 5 zeigt, dass Abs 1a und 2 erst
  durch BGBl. I Nr. 105/2019 eingefügt wurden, Abs 5 aber nicht angepasst wurde. Siehe Fund K4-5.

## Funde

### Klasse 1 (verdrehte Ungleichung, Rundung)

Keine.

### Klasse 2 (direkter sachlicher Widerspruch Prosa gegen Code)

**K2-1. `Verfahren.lean`, Kopf, Abschnitt „Nicht modelliert", dritter Punkt: „§ 44 Abs 2 nur als Pflicht, nicht als Frist".**
Das behauptet, Abs 2 (Übermittlung der Ausfertigungen an die Personenstandsbehörde) sei als Pflicht modelliert. Im Code gibt es
dafür nichts: `Erklaerung` und `beurkundung` behandeln nur Abs 1 und Abs 3 Satz 1 und 2 (Docstring: „§ 44 Abs 1 und 3"). Abs 2
und Abs 3 Satz 3 (beglaubigte Abschrift auf Ersuchen) fehlen ganz, obwohl Abs 2 im Kopf wörtlich zitiert wird und Abs 3 Satz 3 nur
im Zitat steht. Vorschlag: Den Punkt umformulieren („Abs 2 und Abs 3 Satz 3 (Übermittlungspflichten) nicht modelliert") oder
einen kleinen Typ für die Übermittlung ergänzen; den Zitat-Kopf auf die modellierten Absätze beschränken oder die nicht
modellierten ausdrücklich nennen.

### Klasse 3 (überzogene Behauptung, nicht mitbewiesene Teile)

**K3-1. `Faelle/Kindeswohlmitteilung.lean`, „Was der Fall zeigt", erster Punkt: „Schule und Hausärztin trifft die Pflicht in
gleicher Weise" (`schule_und_aerztin_gleich`).**
Der Satz beweist `pflicht aerztin = pflicht schule`, beide sind aber `.offen` (die Wertung „anders nicht verhindert werden" ist
offen). Das Modell zeigt also nicht, dass die Pflicht besteht, sondern dass beide gleich (offen) beurteilt werden. Wer nur die
Überschrift liest, versteht „besteht". Vorschlag: „Schule und Hausärztin werden bei gleichem Sachverhalt gleich beurteilt (hier:
offen, solange die Subsidiarität offen ist); entschieden man sie mit `ja`, trifft die Pflicht beide". Dazu ein Satz
`pflicht { aerztin with andersNichtVerhinderbar := .ja } = .ja` im Fall.

**K3-2. § 39 „Einkommenshöhe nicht erfasst" als `nein`: `Verfahren.lean` (`Gegenstand.einkommenshoehe`, `auskunft_einkommenshoehe_nicht_erfasst`),
`Fragen/Kinderschutz.lean` (`frage_gehalt`), Fall (`auskunft_gehalt_nein`, Absatz „Auskunft").**
Das Modell gibt für die Höhe des Gehalts ein festes `nein`, gestützt nur auf die Lesart „Aufzählung abschließend". Der Wortlaut
nennt aber „das Versicherungs- und Beschäftigungsverhältnis"; ob dazu auch das Entgelt (etwa die Beitragsgrundlage oder das
Gehalt als Merkmal des Beschäftigungsverhältnisses) gehört, sagt § 39 nicht, und der Zweck der Norm ist gerade die Ermittlung der
„Einkommens- und Vermögensverhältnisse". Das Modell erfindet damit eine Auslegung und gibt sie als festes Ergebnis aus; die
Frage antwortet im Alltagston „Nein". AGENTS 3.2 verlangt für Unbestimmtes einen Parameter bzw. `offen`, nicht eine geratene
Entscheidung. Die Kennzeichnung „Lesart des Wortlauts, keine Rechtsprechung" steht zwar da, aber nur im Kopf, in der Frage und im
Fall; der Satzname `…_nicht_erfasst` und die Antwort „Nein" tragen sie nicht. Vorschlag: Entweder `Gegenstand.einkommenshoehe`
liefert `.offen` (mit Docstring: Wortlaut nennt sie nicht, Reichweite von „Beschäftigungsverhältnis" ungeklärt), oder die
Lesart wird als Parameter geführt (`abschliessend : Bool`) und Frage und Fall antworten mit „Nach dem Wortlaut nicht genannt; ob
das Entgelt zum Beschäftigungsverhältnis zählt, ist offen". Prüfen, ob im RIS (Materialien, ErläutRV 2191 BlgNR XXIV. GP) die
Reichweite erläutert ist. Ferner: Geber und Gegenstand sind frei kombinierbar (etwa Arbeitgeber und Geldleistung aus
Arbeitslosigkeit); der Wortlaut ordnet nicht zu. Das sollte im Kopf als „nicht modelliert" stehen.

**K3-3. `Verfahren.lean`, `beurkundung`, Fall `.widerrufAdoptionszustimmung` mit `traegerHatZustimmungBeurkundet = false`
(Ergebnis `keinePflichtNachDieserNorm`; Satz `widerruf_nur_bei_beurkundendem_traeger`).**
Abs 3 Satz 1 verpflichtet jeden Träger auch bei „damit im Zusammenhang stehende(n) Erklärungen". Ob der Widerruf der Zustimmung
eine solche Erklärung ist, sagt der Wortlaut nicht; Satz 2 spricht dafür, dass er nicht unter Satz 1 fällt (sonst wäre er
überflüssig), beweist es aber nicht. Der Typ `Beurkundung` hat nur `pflicht` und `keinePflichtNachDieserNorm`, kein `offen`. Das
`false`-Ergebnis „keine Pflicht nach dieser Norm" stützt sich also auf eine stillschweigende Lesart (Satz 2 als Sonderregel,
Widerruf nicht von Satz 1 erfasst), die im Kopf bei „Modell" nicht als Lesart ausgewiesen ist; der Befund nennt nur die halbe
Aussage („regelt der Satz nicht"). Vorschlag: Als Lesart kennzeichnen (Satz 2 als abschließende Regel für den Widerruf) oder
einen dritten Ausgang `offen` für den Widerruf bei einem anderen Träger einführen; Befund entsprechend ergänzen.

**K3-4. `Mitteilung.lean`, `erfuellt` und `erfuellt_nein_bei_mangel`; Fall `mitteilung_unvollstaendig` („die Pflicht ist damit nicht
erfüllt").**
Abs 4 sagt nur, was die Mitteilung „jedenfalls … zu enthalten" hat. Dass eine Mitteilung mit einem Mangel die Mitteilungspflicht
des Abs 1 nicht erfüllt, ist eine Rechtsfolge, die der Wortlaut nicht regelt (die Mitteilung kann den Träger trotzdem erreichen
und informieren; Folgen einer Unterlassung stehen laut Kopf nicht im Modell). Docstring und Fall formulieren aber als
Ergebnis „Pflicht nicht erfüllt". Vorschlag: Die Funktion umbenennen oder umformulieren („Die Mitteilung entspricht Abs 4 und
Abs 1 (schriftlich, unverzüglich)"), und im Fall „ist unvollständig im Sinn von Abs 4" statt „die Pflicht ist nicht erfüllt"
schreiben; ggf. den Schluss auf die Pflichterfüllung als Lesart ausweisen.

### Klasse 4 (kleinere Unschärfen)

**K4-1. Rechtsprechungsabschnitte (`Mitteilung.lean` und `Verfahren.lean`).**
(a) „Zu § 37 liegt im RIS keine Rechtsprechung vor" folgt nur aus drei Abfragen (Justiz, Vwgh, eine Volltextsuche); Vfgh und
Lvwg wurden nicht abgefragt. Besser: „keine gefunden" mit Angabe der abgefragten Gerichte. (b) In `Verfahren.lean` heißt es, für §§ 41
und 44 sei „keine Rechtsprechung abgefragt"; AGENTS verlangt für die Kernbestimmung jeder Datei eine Judikatur-Abfrage, und der
Klammerzusatz („§ 44 und § 41 sind in dieser Datei ‚Gesetzessätze'") ist unklar. Für § 39 wurde nur `Justiz` abgefragt
(nicht Vwgh, obwohl Auskunftspflichten gegenüber dem AMS verwaltungsrechtlich laufen). (c) Die Rechtssatznummern OGH RS0128633,
RS0078933 (zu § 30) und RS0033501 (zu § 43) kommen nirgends sonst im Repository vor; ich konnte sie offline nicht prüfen. Auch die
jeweiligen Inhaltsangaben („Pflegschaft und Kosten der vollen Erziehung", „Kostenersatzpflicht der Eltern") müssen am
RIS-Text bestätigt werden (Wortlauttreue), oder die Nennung entfällt, weil die Rechtssätze eine nicht modellierte Bestimmung
betreffen. Vorschlag: Abfragen für §§ 41 und 44 (und Vwgh für § 39) nachholen, Formulierung auf „keine gefunden" ändern, die drei
RS-Nummern gegen das RIS bestätigen.

**K4-2. Fehlende Grenz- und Nicht-Leerheitsbeispiele in `Mitteilung.lean`.**
Beispiele gibt es nur für `betreuungUnterricht`, `gesundheitsberufAusserhalb`, `sonstige`. Es fehlen: eine Rolle je Ziffer
Abs 1 Z 1, 3, 4, 5, 6 und Abs 3 Z 1, 2 (alle `ja`); `bestimmtesKind = false` (nur über die Disjunktheits-Beweise indirekt, kein
Satz `pflicht_nein_wenn_kein_bestimmtes_kind`, obwohl der Befund „kein Kind" ausdrücklich nennt); `andersNichtVerhinderbar = .nein`
als Beispiel (nur Satz). Abs 1a: Es gibt nur den Satz für „Mutter nicht Opfer"; ohne Satz oder Beispiel bleiben
`krankenanstalt = false` und `imRahmenGeburtOderAnmeldung = false` (sonst werden diese Felder nirgends als wirksam gezeigt), und
`pflichtAbs1a` hat keinen `ja_gdw`-Satz. Abs 2: der Zweig `erforderlich = .offen` mit weniger als zwei Fachkräften (`offen`) ist
nirgends gezeigt. Abs 4: nur der Mangel `pflichtigeAngabenFehlen`; die drei übrigen Mängelarten und eine Kombination
(Reihenfolge der Liste) fehlen. Vorschlag: je ein `example` bzw. ein Satz.

**K4-3. Fehlende Beispiele in `Verfahren.lean`.**
§ 39: kein Beispiel für `imEinzelfall = false` und `unterhaltspflichtigePerson = false` (beides Feld der Hauptformel,
`auskunft_ja_gdw` deckt sie nur allgemein), keines für `sozialversicherungstraeger`, `arbeitsmarktservice`,
`versicherungsverhaeltnis`, `geldleistungArbeitslosigkeit`. § 41: kein Beispiel für `verwaltungsabgabeBund` (die dritte Abgabe der
Aufzählung) und für `beurkundungDesTraegers`. § 44: nur `sonstige` als Beispiel.

**K4-4. Schnittstelle der Offen-Ausgänge (AGENTS 3.2, „Schnittstelle für Offen-Ausgänge").**
`pflicht_monoton` und `auskunft_monoton` sind vorhanden; `pflichtAbs1a`, `abs2Eingehalten` und `erfuellt` haben ebenfalls einen
Offen-Ausgang, aber keinen Monotonie-Satz. `Exakt` (Offen genau dann, wenn zwei Verfeinerungen verschieden ausgehen) fehlt für
`pflicht` und `auskunft`; beide Ausdrücke lesen jede Wertung höchstens einmal, also wäre `einmalig_exakt` anwendbar
(`abs2Eingehalten` hängt von `erforderlich` an zwei Stellen ab, dort wäre es gesondert zu prüfen). Kein rückwirkender Zwang, aber für
ein neues Modul vorgesehen. Vorschlag: Monotonie-Sätze für die drei Funktionen, Exaktheit für `pflicht` und `auskunft`.

**K4-5. Abs 5 und Abs 1a als mutmaßlicher Redaktionsfehler prüfen (AGENTS 4 Nr. 8a).**
Der Befund stellt zu Recht fest, dass Abs 5 „Abs. 1 und Abs. 3" nennt, Abs 1a nicht. § 47 Abs 5 zeigt, dass Abs 1a und 2 durch
BGBl. I Nr. 105/2019 neu hinzukamen. Das ist ein Kandidat für einen mutmaßlich übersehenen Verweis (Abschnitt „Fehler"), bleibt aber
ohne Issue und ohne Eintrag unter `site/fehler/`; ebenso fehlt der Hinweis, dass für Ärztinnen und Ärzte § 54 Abs 2 Z 6 ÄrzteG die
Lücke de facto schließt (steht schon im Befund). Vorschlag: Issue anlegen und `site/fehler/…md` nach dem Muster ergänzen, oder im
Befund ausdrücklich schreiben, dass bewusst kein Fehlereintrag erfolgt. Nur mit RIS-Fassungen vor und nach der Novelle belegen.

**K4-6. `Verfahren.lean`, `vaterschaft_zustimmung_jeder_traeger`: Docstring passt nicht zum Parameter.**
Der Docstring sagt „Die Pflicht hängt nicht davon ab, ob der Träger sonst befasst war"; der Parameter `b` ist aber
`traegerHatZustimmungBeurkundet`, also etwas anderes (hat der Träger die Zustimmung beurkundet). Außerdem gibt es keinen
Träger-Parameter, „jeder Träger" ist im Typ nicht ausgedrückt; der Satz sagt nur, dass `b` bei diesen zwei Erklärungen keine Rolle
spielt. Vorschlag: Docstring korrigieren („unabhängig davon, ob der Träger eine Zustimmung beurkundet hat"); „jeder Träger" als
Lesart des Typs ohne Träger-Parameter im Kopf nennen.

**K4-7. `Verfahren.lean`, Befund „Die Befreiung gilt nur für Bundesabgaben".**
Der Satz bewiesen ist die Umkehrung: Landes- und Gemeindeabgaben sind nie befreit. „Gilt nur für Bundesabgaben" ist als
Implikation richtig (befreit → Bundesabgabe), wird aber so gelesen, als wären alle Bundesabgaben befreit; das Modell lässt
`Abgabe.sonstige` (etwa Gerichtsgebühren, die auch Bundesabgaben sind) nicht befreit. Vorschlag: Formulieren „Nur die drei
genannten Bundesabgaben sind befreit; Landes- und Gemeindeabgaben und andere Bundesabgaben nach dieser Norm nicht".

**K4-8. Fall, „Was der Fall zeigt", Punkt „Mitteilung".**
(a) „Zwei Fachkräfte genügen immer (Abs 2)" stützt der Fall nur auf `zwei_fachkraefte` (`abs2Eingehalten .ja 2`); „immer" beweist
erst `abs2_zwei_genuegen` aus `Mitteilung.lean` (nicht verwiesen). (b) Der Fall setzt „Lehrerin" als „mitteilungspflichtige Person"
(Abs 4); Abs 1 verpflichtet aber die Einrichtung, wer innerhalb sie erfüllt, ist laut Kopf von `Mitteilung.lean` nicht
modelliert. Das ist im Fall unter „Nicht modelliert" nur teilweise gesagt. (c) „Direktion" als zweite Fachkraft ist angenommen.
Vorschlag: Verweis auf `abs2_zwei_genuegen`, Absatz zur mitteilungspflichtigen Person als Annahme kennzeichnen.

**K4-9. `Mitteilung.lean`: Abs 1a und Abs 2 im Verhältnis zu Abs 1.**
Krankenanstalten fallen unter Abs 1 Z 5 und unter Abs 1a; das Modell führt Abs 1a „für sich" (`pflichtAbs1a`), ohne zu sagen, wie
beide zusammenhängen (Abs 1a ist eine zusätzliche, engere Pflicht; ein Satz „Abs 1a ersetzt Abs 1 nicht" oder ein Beispiel mit
beiden Funktionen auf derselben Krankenanstalt fehlt). Der Docstring von `LageAbs1a.krankenanstalt` („Die Mitteilung betrifft die
Krankenanstalt …") ist unklar; gemeint ist „die Verpflichtete ist die Krankenanstalt". Abs 2 gilt nach dem Wortlaut nur für
„Abs. 1 und 1a", nicht für die Personen des Abs 3; `abs2Eingehalten` hat keinen Rollen-Parameter und die Gültigkeit für Abs 3 wird
nicht erwähnt. Vorschlag: je einen Satz in den Kopf („Abs 2 betrifft nach dem Wortlaut nur Abs 1 und 1a").

**K4-10. Angaben „Fassung ab …" und Fallnummer.**
`Verfahren.lean` nennt „Fassung ab 1. 5. 2013" für §§ 39, 41, 44; `kjhg.txt` enthält Fassungsdaten nur für das Gesamtdokument
(§ 0: „… 16.12.2019 …"); die Angaben sind aus dem Text nicht belegbar (plausibel nach § 47 Abs 1). Für § 37 „ab 1. 1. 2020" folgt
aus § 47 Abs 5 (Abs 1a, 2); Abs 4, 5 und der übrige Text gelten schon länger. Vorschlag: „Fassung" als „in dieser Fassung seit
… für Abs 1a und 2" fassen oder aus dem RIS-Metadatensatz belegen. Die Fallnummer 1.30 lässt die Nummern 1.15 bis 1.29 aus; prüfen, ob
das mit der Vergabe der Nummern abgesprochen ist.

## Zählung

| Klasse | Funde |
|---|---|
| 1 | 0 |
| 2 | 1 |
| 3 | 4 |
| 4 | 10 |

## Erledigung

| Fund | Erledigung |
|---|---|
| K2-1 | Kopf von `BKJHG/Verfahren.lean`: § 44 Abs 2 und Abs 3 Satz 3 stehen jetzt als „nicht modelliert“. |
| K3-1 | Fall: Überschrift „gleich beurteilt“, Satz `aerztin_pflicht` ergänzt. |
| K3-2 | `auskunft`: Einkommenshöhe ergibt `offen` (`Gegenstand.erfasst`, `auskunft_einkommenshoehe_offen`); Frage, Fall und Befunde angepasst; Hinweis auf freie Kombination von Geber und Gegenstand im Kopf. |
| K3-3 | `Beurkundung.offen` eingeführt; Widerruf bei anderem Träger ist `offen` (`widerruf_beim_beurkundenden_traeger`). |
| K3-4 | `erfuellt` als Lesart gekennzeichnet (Kopf, Docstrings), Fall umformuliert. |
| K4-1 | Rechtsprechungsabschnitte umformuliert („keine gefunden“, Abfragen genannt); die RS-Nummern zu §§ 30 und 43 entfernt, da sie andere Bestimmungen betreffen. |
| K4-2, K4-3 | Beispiele ergänzt: alle Rollen, Abs 1a-Grenzen, Abs 2 offen, alle vier Mängel, `pflicht_nein_wenn_kein_bestimmtes_kind`; § 39 Einzelfall, unterhaltspflichtige Person, andere Geber und Gegenstände. Nicht ergänzt: Beispiele für `beurkundungDesTraegers`, `verwaltungsabgabeBund`. |
| K4-4 | Nicht erledigt: Monotonie nur für `pflicht` und `auskunft`; keine Exaktheit (bewusst, siehe PR-Text). |
| K4-5 | Nicht erledigt: Kein Fehlereintrag; der Befund bleibt eine Feststellung am Wortlaut (offener Punkt im PR-Text). |
| K4-6 | Docstring von `vaterschaft_zustimmung_jeder_traeger` korrigiert. |
| K4-7 | Befund zu § 41 umformuliert. |
| K4-8 | Verweis auf `abs2_zwei_genuegen`, Annahmen im Fall gekennzeichnet. |
| K4-9 | Kopf von `Mitteilung.lean`: Abs 1a neben Abs 1, Abs 2 gilt nur für Abs 1 und 1a; Docstring `krankenanstalt` korrigiert. |
| K4-10 | Nicht geändert (Fassungsdaten stammen aus der Bestimmungsliste des RIS; Fallnummer im PR-Text als offen genannt). |

Keine Rechtsauskunft. Siehe README.
