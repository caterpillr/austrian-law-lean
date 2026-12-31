import AustrianLawLean.EStG.Sonderzahlungen

/-!
# Pflichtveranlagung, Antragsveranlagung und Steuererklärung (§§ 41, 42 EStG 1988)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 41 (`NOR40282688`), § 42
(`NOR40282701`).

Für 2027 gelten die Beträge der Inflationsanpassungsverordnung 2027, BGBl. II Nr. 260/2026, § 3 (`NOR40280617`). Seit 1. Jänner 2027 gilt § 41
in der Fassung `NOR40282688` (Vorfassung `NOR40274881`) (BGBl. I Nr. 62/2026 und 88/2026): Der Wortlaut der hier zitierten Stellen (Abs 1 Z 1 bis 12 mit den Buchstaben
a bis e und g bis l, Abs 2, 2a, 4) ist gleich; geändert sind nur Z 12 lit f (Telearbeitspauschale, aufgehoben) und ein neuer Buchstabe m
(Aktivitätsfreibetrag nach § 105a; er und die Einschränkung der Z 2 stehen in `Aktivitaetsfreibetrag`), siehe § 124b Z 497 und 500 (`NOR40280839`).

Zitate:
* **§ 41 Abs 1 EStG:** „Sind im Einkommen lohnsteuerpflichtige Einkünfte enthalten, so ist der
  Steuerpflichtige zu veranlagen, wenn 1. er andere Einkünfte bezogen hat, deren Gesamtbetrag 730 Euro
  übersteigt, 2. im Kalenderjahr zumindest zeitweise gleichzeitig zwei oder mehrere lohnsteuerpflichtige
  Einkünfte, die beim Lohnsteuerabzug gesondert versteuert wurden, bezogen worden sind, 3. er Einkünfte im
  Sinn des § 3 Abs. 1 Z 32 bezogen hat, 4. die Voraussetzungen für Zuschüsse oder sonstige Leistungen gemäß
  § 3 Abs. 1 Z 38 nicht vorlagen oder ein zu hoher Betrag unversteuert belassen wurde, 5. die
  Voraussetzungen gemäß § 3 Abs. 1 Z 42 nicht vorlagen, 6. er Einkünfte aus Kapitalvermögen im Sinne des §
  27a Abs. 1 oder entsprechende betriebliche Einkünfte erzielt, die keinem Kapitalertragsteuerabzug
  unterliegen, 7. er Einkünfte aus privaten Grundstücksveräußerungen im Sinne des § 30 erzielt, für die
  keine Immobilienertragsteuer gemäß § 30c Abs. 2 entrichtet wurde, oder wenn keine Abgeltung gemäß § 30b
  Abs. 2 gegeben ist, 8. ein Freibetragsbescheid für das Kalenderjahr gemäß § 63 oder ein Freibetrag gemäß §
  103 Abs. 1a bei der Lohnverrechnung berücksichtigt wurde, 9. ein geldwerter Vorteil aus einer
  Start-Up-Mitarbeiterbeteiligung (§ 67a) zugeflossen ist und kein oder ein zu geringer Steuerabzug vom
  Arbeitslohn erfolgt ist, 10. im Kalenderjahr Bezüge gemäß § 69 Abs. 2, 3, 5, 6, 7, 8 oder 9 zugeflossen
  sind, 11. der Arbeitnehmer nach § 83 Abs. 2 Z 2 und Abs. 3 unmittelbar in Anspruch genommen wird, 12.
  einer der folgenden Tatbestände vom Arbeitgeber berücksichtigt wurde, aber die Voraussetzungen nicht
  vorlagen oder ein nicht zustehender Betrag berücksichtigt wurde: a) ein Zuschuss des Arbeitgebers gemäß §
  3 Abs. 1 Z 13 lit. b b) eine pauschale Reiseaufwandsentschädigung gemäß § 3 Abs. 1 Z 16c c) eine
  Gewinnbeteiligung gemäß § 3 Abs. 1 Z 35 d) ein Pendlerpauschale gemäß § 16 Abs. 1 Z 6 e) eine Wochen-,
  Monats- oder Jahreskarte für ein Massenbeförderungsmittel gemäß § 26 Z 5 lit. b f) ein
  Telearbeitspauschale gemäß § 26 Z 9 g) ein Familienbonus Plus gemäß § 33 Abs. 3a h) der
  Alleinverdienerabsetzbetrag gemäß § 33 Abs. 4 Z 1 i) der Alleinerzieherabsetzbetrag gemäß § 33 Abs. 4 Z 2
  j) der erhöhte Verkehrsabsetzbetrag gemäß § 33 Abs. 5 Z 2 k) der erhöhte Pensionistenabsetzbetrag gemäß §
  33 Abs. 6 Z 1 und Z 2 l) Freibeträge nach § 62 Z 10 und Z 11 § 39 Abs. 1 dritter Satz ist anzuwenden.“.
* **§ 41 Abs 2 EStG:** „Liegen die Voraussetzungen des Abs. 1 nicht vor, hat das Finanzamt auf Antrag des
  Steuerpflichtigen eine Veranlagung vorzunehmen, wenn der Antrag innerhalb von fünf Jahren ab dem Ende des
  Veranlagungszeitraums gestellt wird (Antragsveranlagung). § 39 Abs. 1 dritter Satz ist anzuwenden.“
* **§ 41 Abs 2a EStG:** „Wurde bis Ende des Monats Juni keine Abgabenerklärung für das vorangegangene
  Veranlagungsjahr eingereicht, hat das Finanzamt von Amts wegen eine antragslose Veranlagung vorzunehmen,
  sofern der Abgabepflichtige nicht darauf verzichtet hat. Dabei gilt Folgendes: 1. Folgende Voraussetzungen
  müssen vorliegen: – Aufgrund der Aktenlage ist anzunehmen, dass der Gesamtbetrag der zu veranlagenden
  Einkünfte ausschließlich aus lohnsteuerpflichtigen Einkünften besteht. – Aus der Veranlagung resultiert
  eine Steuergutschrift von zumindest fünf Euro. – Aufgrund der Aktenlage ist nicht anzunehmen, dass die
  zustehende Steuergutschrift höher ist als jene, die sich aufgrund der übermittelten Daten gemäß § 18 Abs.
  1 Z 10 und Abs. 8, § 35 Abs. 8 und § 84 ergeben würde. 2. Wurde bis zum Ablauf des dem
  Veranlagungszeitraum zweitfolgenden Kalenderjahres keine Abgabenerklärung für den betroffenen
  Veranlagungszeitraum abgegeben, ist jedenfalls eine antragslose Veranlagung durchzuführen, wenn sich nach
  der Aktenlage eine Steuergutschrift ergibt. 3. Wird nach erfolgter antragsloser Veranlagung innerhalb der
  Frist des Abs. 2 eine Abgabenerklärung abgegeben, hat das Finanzamt darüber zu entscheiden und
  gleichzeitig damit den gemäß Z 1 oder Z 2 ergangenen Bescheid aufzuheben. 4. Wurde der Bescheid aus der
  antragslosen Veranlagung aufgrund nachträglich übermittelter Daten im Sinne von Z 1 dritter Teilstrich
  durch einen neuen Bescheid gemäß Z 1 oder Z 2 ersetzt, sind Z 3 und Z 5 auch auf diesen Bescheid
  anzuwenden. 5. Der Bescheid auf Grund einer antragslosen Veranlagung ist ersatzlos aufzuheben, wenn dies
  in einer Beschwerde (§ 243 BAO) beantragt wird; die Beschwerde bedarf keiner Begründung. 6. Die
  Steuererklärungspflicht (§ 42) bleibt auch nach Vornahme der Veranlagung aufrecht. 7. Z 1 bis Z 6 ist
  nicht anzuwenden, wenn der Verdacht besteht, dass der Steuerpflichtige Dienstnehmer eines
  Scheinunternehmers gemäß § 8 des Sozialbetrugsbekämpfungsgesetzes – SBBG, BGBl. I Nr. 113/2015, ist,
  Zweifel an der Identität des Steuerpflichtigen oder der Bevollmächtigung seines steuerlichen Vertreters
  bestehen, oder sonstige schwerwiegende Bedenken gegen die Anwendung von Z 1 bis Z 6 bestehen.“
* **§ 41 Abs 3 EStG:** „(Anm.: Abs. 3 aufgehoben durch Art. 1 Z 9 lit. d, BGBl. I Nr. 113/2024)“
* **§ 41 Abs 4 EStG:** „Bei der Ermittlung der Einkünfte aus nichtselbständiger Arbeit bleiben Bezüge, die
  nach § 67 Abs. 1 oder § 68 steuerfrei bleiben oder mit den festen Sätzen des § 67, des § 67a oder mit den
  Pauschsätzen des § 69 Abs. 1 zu versteuern waren, außer Ansatz. Die Steuer, die auf sonstige Bezüge
  innerhalb des Jahressechstels gemäß § 67 Abs. 1 und 2 und auf Bezüge gemäß § 67 Abs. 5 zweiter Teilstrich,
  die gemäß § 67 Abs. 1 zu versteuern sind, entfällt, ist aber gemäß § 67 Abs. 1 und 2 neu zu berechnen,
  wenn diese sonstigen Bezüge 2 615 Euro (Anm. 1) übersteigen. Die Bemessungsgrundlage sind die sonstigen
  Bezüge innerhalb des Jahressechstels gemäß § 67 Abs. 1 und 2 sowie die Bezüge gemäß § 67 Abs. 5 zweiter
  Teilstrich, die gemäß § 67 Abs. 1 zu versteuern sind, abzüglich der darauf entfallenden Beiträge gemäß §
  62 Z 3, 4 und 5. Bis zu einem Jahressechstel von 25 000 Euro beträgt die Steuer 6% der 620 Euro
  übersteigenden Bemessungsgrundlage, jedoch höchstens 30% der 2 490 Euro (Anm. 2) übersteigenden
  Bemessungsgrundlage. Ungeachtet des vorläufigen Steuerabzugs gemäß § 69 Abs. 2 und 3 gilt ein Siebentel
  dieser Bezüge als ein Bezug, der mit dem festen Steuersatz des § 67 Abs. 1 zu versteuern war und von dem
  6% Lohnsteuer einbehalten wurde. Ein Siebentel der Bezüge gemäß § 69 Abs. 5 und 7 gilt als Bezug, der mit
  dem festen Steuersatz des § 67 Abs. 1 zu versteuern ist.“ Anmerkungen des RIS: „(___________________ Anm.
  1: gemäß BGBl. II Nr. 260/2026 für 2027: 2 675 Euro Anm. 2: für 2027: 2 547 Euro)“
* **§ 39 Abs 1 Satz 3 EStG** (`NOR40263365`, Verweisziel des § 41 Abs 1 Schlussteil und Abs 2 Satz 2): „Sind
  im Einkommen Einkünfte aus Kapitalvermögen enthalten, so bleiben Überschüsse aus dieser Einkunftsart außer
  Ansatz, wenn sie 22 Euro nicht übersteigen.“
* **§ 42 Abs 1 EStG:** „Der unbeschränkt Steuerpflichtige hat eine Steuererklärung für das
  abgelaufene Kalenderjahr (Veranlagungszeitraum) abzugeben, wenn 1. er vom Finanzamt dazu aufgefordert
  wird oder 2. das Einkommen ganz oder teilweise aus Einkünften im Sinne des § 2 Abs. 3 Z 1 bis 3
  bestanden hat und der Gewinn auf Grund eines Betriebsvermögensvergleiches zu ermitteln war oder
  ermittelt worden ist oder 3. das Einkommen, in dem keine lohnsteuerpflichtigen Einkünfte enthalten
  sind, mehr als 13 539 Euro (Anm. 1) betragen hat; liegen die Voraussetzungen des § 41 Abs. 1 Z 1, 2, 4,
  5, 9 oder 12 vor, so besteht Erklärungspflicht dann, wenn das zu veranlagende Einkommen mehr als
  14 769 Euro (Anm. 2) betragen hat, oder 4. Einkünfte aus Kapitalvermögen im Sinne des § 27a Abs. 1 oder
  entsprechende betriebliche Einkünfte vorliegen, die keinem Kapitalertragsteuerabzug unterliegen, es
  sei denn, eine Regelbesteuerung gemäß § 27a Abs. 5 ergäbe keine Steuerpflicht, oder 5. Einkünfte aus
  privaten Grundstücksveräußerungen im Sinne des § 30 erzielt werden, für die keine
  Immobilienertragsteuer gemäß § 30c Abs. 2 entrichtet wurde, oder wenn keine Abgeltung gemäß § 30b
  Abs. 2 gegeben ist.“ Anmerkungen: für 2027 13 846 Euro und 15 104 Euro.
* **§ 42 Abs 1 Schlussteil EStG:** „Die Übermittlung der Steuererklärung hat elektronisch zu erfolgen. Ist
  dem Steuerpflichtigen die elektronische Übermittlung der Steuererklärung mangels technischer
  Voraussetzungen unzumutbar, hat die Übermittlung der Steuererklärung unter Verwendung des amtlichen
  Vordrucks zu erfolgen. Der Bundesminister für Finanzen wird ermächtigt, den Inhalt und das Verfahren der
  elektronischen Übermittlung der Steuererklärung mit Verordnung festzulegen. In der Verordnung kann
  vorgesehen werden, dass sich der Steuerpflichtige einer bestimmten geeigneten öffentlich-rechtlichen oder
  privatrechtlichen Übermittlungsstelle zu bedienen hat.“
* **§ 42 Abs 2 EStG:** „Der beschränkt Steuerpflichtige hat eine Steuererklärung über die inländischen
  Einkünfte für das abgelaufene Kalenderjahr (Veranlagungszeitraum) abzugeben, wenn er vom Finanzamt dazu
  aufgefordert wird oder wenn die gesamten inländischen Einkünfte, die gemäß § 102 zur Einkommensteuer zu
  veranlagen sind, mehr als 2 463 Euro (Anm. 3) betragen.“ Anmerkung des RIS: „(___________________ Anm. 1:
  gemäß BGBl. II Nr. 260/2026 für 2027: 13 846 Euro Anm. 2: für 2027: 15 104 Euro Anm. 3: für 2027: 2 519
  Euro)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** **LStR 2002 Rz 912** (BMF-Findok, Fassung 26 ab 18. 12. 2025, GZ 2025-0.951.634; Abschnitt 13.2.1, Kapitelfassung ab 4. 12. 2024; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/lstr-2002/rz-912`; Quelle: Bundesministerium für Finanzen, Findok): „Der Antrag auf Veranlagung kann innerhalb von fünf Jahren ab dem Ende des Veranlagungszeitraumes gestellt werden. Die Frist für die Antragstellung ist eine unerstreckbare gesetzliche Frist.“ Und: „Er führt zu keiner Bindung für spätere Jahre.“ Verhältnis zum modellierten Gesetz (§ 41 Abs 2 EStG 1988, `NOR40274881`; Wortlaut des Satzes 1 mit `--datum 2024-12-04` abgefragt, gleich dem heutigen): **deckt** die Frist von fünf Jahren ab dem Ende des Veranlagungszeitraums (`antrag_frist_beispiel`) und **ergänzt** die Einordnung als unerstreckbare Frist, die Form (Antrag mit der Erklärung zur ArbeitnehmerInnenveranlagung nach § 133 Abs. 2 BAO) und die fehlende Bindung für spätere Jahre. Das Modell rechnet nur in Kalenderjahren und lässt Verlängerungen des Fristendes (siehe „Nicht modelliert“) offen; dass die Frist nicht erstreckbar ist, widerspricht dem nicht.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EStG 1988 §41" --gericht Vwgh` (54 Treffer) und
`ris.py judikatur "EStG 1988 §41 Abs1 Z2" --gericht Vwgh`.
* VwGH 20.3.2024, Ro 2022/15/0024, ECLI:AT:VWGH:2024:RO2022150024.J03: »§ 41 Abs. 1 Z 2 EStG 1988
  dient dazu, den korrekten aus dem Gesamteinkommen abgeleiteten Progressionssteuersatz zur Anwendung zu
  bringen, weil die Anwendung des Tarifs auf die Gesamtbezüge in der Regel eine höhere
  Einkommensteuerbelastung zur Folge hat als bei getrenntem Lohnsteuerabzug. Voraussetzung ist, dass im
  Kalenderjahr gleichzeitig zwei oder mehrere gesondert versteuerte lohnsteuerpflichtige Einkünfte
  bezogen worden sind.«
* Derselbe Fall, ECLI:AT:VWGH:2024:RO2022150024.J02: »§ 41 Abs. 1 Z 2 EStG 1988 stellt auf das Faktum
  ab, dass eine gesonderte Versteuerung erfolgte, nicht darauf, ob eine gemeinsame Versteuerung zu
  Recht unterblieben ist.« Das Modell hat dafür den Schalter `gleichzeitigGesondert` (die Tatsache der
  gesonderten Versteuerung, nicht die Rechtmäßigkeit).

## Befunde

* **Eine Pflichtveranlagung ist noch keine Erklärungspflicht (`pflicht_ohne_erklaerungspflicht`):** Wer
  2026 zwei Arbeitgeber gleichzeitig hatte (§ 41 Abs 1 Z 2), aber nur ein Einkommen von 14 000 Euro, wird
  veranlagt; zur Abgabe einer Steuererklärung ist er aber erst ab mehr als 14 769 Euro verpflichtet
  (§ 42 Abs 1 Z 3), außer das Finanzamt fordert ihn auf (Z 1).
* **Die Frist für den Antrag ist das Ende des fünften Jahres (`antrag_frist_beispiel`):** Der Antrag für
  das Veranlagungsjahr 2021 ist bis zum 31. Dezember 2026 zulässig, der für 2020 nicht mehr (Stand
  4. Dezember 2026). Der Antrag ist bis zum letzten Tag nicht verfristet (`frist_monoton`).
* **Antragslose Veranlagung (`antragslos_z1_mindestgutschrift`, `antragslos_z2_ohne_mindestgutschrift`):**
  Nach dem Juni des Folgejahres nur bei einer Gutschrift von mindestens fünf Euro (und weiteren
  Voraussetzungen); nach Ablauf des zweitfolgenden Jahres bei jeder Gutschrift.
* **Einschleifung bei der Neuberechnung (`einschleifung_beispiel`, `neuberechnung_hoechstens_fest`):**
  In der Veranlagung wird die Steuer auf die Sechstel-Bezüge mit 6 % der 620 Euro übersteigenden
  Bemessungsgrundlage neu gerechnet, jedoch höchstens 30 % des Teils über 2 490 Euro. Das Maximum greift
  bis etwa 2 957 Euro; die neu gerechnete Steuer ist nie höher als die feste Steuer nach § 67 Abs 1.
* **Keine Neuberechnung bis zur Freigrenze (`neuberechnung_nur_ueber_freigrenze`):** Bei sonstigen Bezügen bis zur
  Freigrenze (2 615 Euro, 2027 2 675 Euro) gibt es keine Neuberechnung; die Steuer „entfällt“ dann (Satz 2),
  in `Lohnsteuer.rechne` zählt sie null (`keineNeuberechnung`).

* **Jeder Buchstabe der Ziffer 12 genügt (`z12_jeder_buchstabe_genuegt`, `buchstabe_loest_pflicht_aus`):** Ein Familienbonus Plus, ein
  Pendlerpauschale oder ein anderer der zwölf Buchstaben, den der Arbeitgeber berücksichtigt hat, obwohl die Voraussetzungen nicht
  vorlagen, löst die Pflichtveranlagung aus, auch wenn sonst nichts vorliegt.
* **Die Bagatellgrenze für Kapitalüberschüsse (`kapital_bagatelle_grenze`, `kapital_bagatelle_beispiel`):** Der Verweis auf § 39 Abs 1
  dritter Satz lässt Überschüsse aus Kapitalvermögen bis 22 Euro außer Ansatz; genau 22 Euro zählen nicht, 22,01 Euro voll. Auf welche
  Beträge des § 41 der Verweis wirkt, sagt der Text nicht; das Modell wendet ihn auf den Gesamtbetrag der anderen Einkünfte nach
  Z 1 an.
* **Folgen nach der antragslosen Veranlagung (`folgen_grenzfaelle`):** Eine Erklärung im fünften Jahr nach dem Veranlagungsjahr führt
  zur Entscheidung und Aufhebung des Bescheids (Z 3), im sechsten nicht mehr; die Beschwerde auf ersatzlose Aufhebung wirkt ohne
  diese Frist (Z 5); bei Bedenken nach Z 7 gilt keine der beiden Folgen.
* **Grenze der Erklärungspflicht beschränkt Steuerpflichtiger (`beschraenkt_grenzfaelle`):** genau 2 463 Euro lösen die Pflicht
  nicht aus, 2 463,01 Euro schon; 2027 liegt die Grenze bei 2 519 Euro.
* **Siebentel und Bemessungsgrundlage (`siebentel_beispiele`, `bemessung_sechstel_beispiel`, `ns_einkuenfte_grenzfaelle`):** Ein
  Siebentel von 700 Euro sind 100 Euro, davon gelten 6 Euro Lohnsteuer als einbehalten.

**Annahmen:** Zeitpunkte sind Kalenderjahre und -monate; „innerhalb von fünf Jahren ab dem Ende des
Veranlagungszeitraums“ heißt: Antragsjahr höchstens Veranlagungsjahr plus fünf (das Ende des
Veranlagungszeitraums ist der 31. Dezember). Die Tatbestände des § 41 Abs 1 sind Wahrheitswerte des
Aufrufers; wie die Voraussetzungen im Einzelnen aussehen (§ 3 Abs 1 Z 32, 38, 42, § 69 usw.), ist
nicht modelliert. Abs 2a Z 1 gilt nach dem Wortlaut („für das vorangegangene Veranlagungsjahr“) nur im Jahr nach dem Veranlagungsjahr; im zweiten Folgejahr
gibt es bis zu dessen Ablauf keine antragslose Veranlagung (die Lücke füllt das Modell nicht). Abs 4 Satz 4 knüpft an das Jahressechstel an: `neuberechnung`
nimmt die Bemessungsgrundlage als Maßstab (Annahme), `neuberechnungMitSechstel` das Jahressechstel. Das Siebentel (Abs 4 Satz 5 und 6) rundet das Modell ab, der Text nennt keine Rundung. Die Bagatellgrenze
des § 39 Abs 1 dritter Satz wirkt im Modell auf den Gesamtbetrag der anderen Einkünfte (Z 1). Beträge in Cent.

## Mutationstest

`tools/mutiere.py` (Lauf vom 15. 12. 2026 nach den Ergänzungen): 183 Mutanten, 176 gültig, alle 176 getötet, keiner überlebt;
keine Definition ohne Killer. Zwei Sätze brechen durch keinen Mutanten: `leer_keine_pflicht` (die leere Eingabe ist durch die
festen Mutationsarten nicht auf „Pflicht“ zu kippen; die Grenze der Z 1 bricht `z1_grenze`) und `frist_monoton` (allgemeiner Satz
über alle Jahre; die Mutanten von `antragRechtzeitig` bricht `antrag_frist_beispiel`). Beide stehen, weil sie die Aussage allgemein
beweisen, nicht nur an Beispielen. Die Überlebenden des ersten Laufs (Grenzfälle von `z1Antragslos`, `z2Antragslos`,
`erklaerungspflicht`, `neuberechnung` und die Jahreszahlen der Grenzen) töten `antragslos_grenzfaelle`,
`erklaerungspflicht_jede_ziffer` und `neuberechnung_obergrenze`. Nach den Review-Korrekturen (197 Mutanten, 187 gültig): die neuen Überlebenden töten `erklaerungspflicht_aus_tatbestaenden`
und `sechstel_grenzfaelle`; `pflichtveranlagungMitBuchstaben` hat keinen gültigen Mutanten des Werkzeugs, der Satz `buchstabe_loest_pflicht_aus` prüft
beide Richtungen (ein Mutant `z12 := true` bräche ihn).

## Nicht modelliert

* @nicht-modelliert p41/abs1/satz1: Eingangsbedingung „Sind im Einkommen lohnsteuerpflichtige Einkünfte enthalten“: `pflichtveranlagung` und `art` setzen sie voraus und prüfen sie nicht; ohne solche Einkünfte gilt § 41 nach dem Text gar nicht (§ 39 Abs 1 Satz 2), das Modell liefert dann trotzdem eine Antwort, wenn der Aufrufer Tatbestände setzt.
* @nicht-modelliert p41/abs2/satz2: Verweis auf § 39 Abs 1 dritter Satz bei der Antragsveranlagung: Reichweite offen (welche Beträge des Antrags die 22-Euro-Grenze betrifft, sagt der Text nicht); `art` ruft `kapitalUeberschussImAnsatzCent` nicht auf. Ebenso nicht verknüpft: Z 6 (Kapitalerträge ohne KESt, Wahrheitswert des Aufrufers) und § 42 Abs 1 Z 4.
* @nicht-modelliert p42/abs1/z4: Der Ausnahmefall „es sei denn, eine Regelbesteuerung gemäß § 27a Abs 5 ergäbe keine Steuerpflicht“ ist nicht modelliert; das Feld `kapitalOhneKESt` ist nur wahr, wenn der Aufrufer den Ausnahmefall schon ausgeschlossen hat (§ 27a gehört nicht zu diesem Paket).
* @nicht-modelliert p41/abs1/s1: Der Verweis auf § 39 Abs 1 dritter Satz ist nur in seiner Wirkung auf die anderen Einkünfte der Z 1 modelliert (`kapitalUeberschussImAnsatzCent`); wohin der Verweis sonst reicht, sagt der Text nicht.
* @nicht-modelliert p41/abs2a/z4: Z 4 erstreckt Z 3 und Z 5 auf einen Bescheid, der nach nachträglich übermittelten Daten durch einen neuen Bescheid ersetzt wurde; `folgenNachAntragsloser` fragt nicht danach, ob der Bescheid ein ersetzender ist, denn die Folgen sind in beiden Fällen dieselben.
* @nicht-modelliert p41/abs2a/z6: Die Steuererklärungspflicht (§ 42) bleibt auch nach der antragslosen Veranlagung aufrecht: Die Prüfung `erklaerungspflicht` hat keine Eingabe „schon veranlagt“, die Pflicht hängt also im Modell nicht davon ab; ein eigener Satz dafür fehlt.
* @nicht-modelliert p41/abs2a/z1/strich3: Teil des Tatbestands ist der Verweis auf übermittelte Daten gemäß § 18 Abs 1 Z 10 und Abs 8, § 35 Abs 8 und § 84; das Modell kennt nur das Ergebnis (`nichtHoehereGutschrift`), nicht die Daten.
* § 41 Abs 3 ist aufgehoben (Anmerkung des RIS, BGBl. I Nr. 113/2024), kein Normtext; das RIS führt die Anmerkung unter demselben Stellenschlüssel wie Abs 2a Satz 1 (`p41/abs2a/satz1`).
* @nicht-modelliert p41/abs4/satz7: Die Anmerkungen des RIS zu den Beträgen 2027 sind in `freigrenze_2026_2027` und `Sonderzahlungen.werte2027` abgebildet; das Modell hat nur die Beträge, keine eigene Rechenregel.
* @nicht-modelliert p42/abs1/s1/satz1: Die Übermittlung der Steuererklärung hat elektronisch zu erfolgen: Formvorschrift ohne Zahl, Frist oder Ausnahmeschwelle, sie ändert nichts daran, ob eine Erklärungspflicht besteht.
* @nicht-modelliert p42/abs1/s1/satz2: Ausnahme von der elektronischen Übermittlung bei Unzumutbarkeit mangels technischer Voraussetzungen (amtlicher Vordruck): Formvorschrift mit Wertung, ohne Einfluss auf die Erklärungspflicht.
* @nicht-modelliert p42/abs1/s1/satz3: Verordnungsermächtigung für Inhalt und Verfahren der elektronischen Übermittlung: ohne Rechenregel im Gesetz.
* @nicht-modelliert p42/abs1/s1/satz4: Verordnungsermächtigung (Übermittlungsstelle): ohne Rechenregel im Gesetz.
* Das Verfahren (Bescheid, Beschwerde im Einzelnen), die Rechtskraft und die Berechnung der Steuer in der Veranlagung (siehe `Lohnsteuer`) gehören nicht zu diesem Modul.
* Bemessungsgrundlagen über 25 000 Euro in Abs 4 (die Neuberechnung kennt der Wortlaut dort nicht in Satz 4; das Modell sagt `ausserhalbModell`).
* Der Veranlagungszeitraum der Fristberechnung nach der BAO (Fristende am Wochenende u. a.).

**Ab 1. Jänner 2027** (`NOR40282701`, `NOR40282688`, § 124b Z 505): § 42 und § 41 Abs 4 nennen die Beträge der Verordnung 2027 (13 846, 15 104, 2 519, 2 675, 2 547 Euro) selbst; die Rechnung bleibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 41, 42 EStG, VwGH Ro 2022/15/0024 | `pflicht_ohne_erklaerungspflicht`, `frist_monoton`, `antragslos_z2_ohne_mindestgutschrift`, `neuberechnung_hoechstens_fest`, `einschleifung_beispiel`, `z12_jeder_buchstabe_genuegt`, `kapital_bagatelle_grenze`, `folgen_grenzfaelle`, `beschraenkt_grenzfaelle`, `siebentel_beispiele`

namespace AustrianLawLean.EStG.Veranlagung

open Sonderzahlungen (Werte)

/-! ## Pflichtveranlagung (§ 41 Abs 1) -/

/-- Die Tatbestände des § 41 Abs 1 Z 1 bis 12 für einen Steuerpflichtigen mit lohnsteuerpflichtigen
    Einkünften („Sind im Einkommen lohnsteuerpflichtige Einkünfte enthalten“: diese Voraussetzung des Einleitungssatzes
    ist die Eingangsbedingung der ganzen Prüfung, die der Aufrufer herstellt; sie ist nicht Teil des Modells, siehe
    „Nicht modelliert“). Die Wahrheitswerte stellt der Aufrufer fest. -/
structure Tatbestaende where
  /-- Z 1: Gesamtbetrag anderer Einkünfte in Cent (Pflicht erst über 730 Euro). @key p41/abs1/z1 -/
  andereEinkuenfteCent : Nat := 0
  /-- Z 2: im Kalenderjahr zumindest zeitweise gleichzeitig zwei oder mehr gesondert versteuerte
      lohnsteuerpflichtige Einkünfte (VwGH Ro 2022/15/0024: es zählt die gesonderte Versteuerung).
      @key p41/abs1/z2 -/
  gleichzeitigGesondert : Bool := false
  /-- Z 3: Einkünfte im Sinn des § 3 Abs 1 Z 32 (Zulagen und Zuschläge ohne Lohnausweis u. a.). @key p41/abs1/z3 -/
  z3 : Bool := false
  /-- Z 4: Voraussetzungen für Zuschüsse nach § 3 Abs 1 Z 38 lagen nicht vor. @key p41/abs1/z4 -/
  z4 : Bool := false
  /-- Z 5: Voraussetzungen nach § 3 Abs 1 Z 42 lagen nicht vor. @key p41/abs1/z5 -/
  z5 : Bool := false
  /-- Z 6: Kapitalerträge ohne Kapitalertragsteuerabzug (Wahrheitswert des Aufrufers; die 22-Euro-Grenze des § 39 Abs 1
      dritter Satz ist hier nicht verknüpft, siehe „Nicht modelliert“). @key p41/abs1/z6 -/
  z6 : Bool := false
  /-- Z 7: private Grundstücksveräußerung ohne Immobilienertragsteuer. @key p41/abs1/z7 -/
  z7 : Bool := false
  /-- Z 8: Freibetragsbescheid (§ 63) oder Freibetrag (§ 103 Abs 1a) wurde berücksichtigt. @key p41/abs1/z8 -/
  z8 : Bool := false
  /-- Z 9: Start-up-Mitarbeiterbeteiligung ohne ausreichenden Steuerabzug. @key p41/abs1/z9 -/
  z9 : Bool := false
  /-- Z 10: Bezüge nach § 69 Abs 2, 3, 5 bis 9 (etwa Krankengeld, Arbeitslosengeld, Pensionsvorschüsse). @key p41/abs1/z10 -/
  z10 : Bool := false
  /-- Z 11: Arbeitnehmer wird nach § 83 Abs 2 Z 2 und Abs 3 unmittelbar in Anspruch genommen. @key p41/abs1/z11 -/
  z11 : Bool := false
  /-- Z 12: Pendlerpauschale, Familienbonus Plus, AVAB, AEAB, erhöhter VAB usw. wurden berücksichtigt,
      obwohl die Voraussetzungen nicht vorlagen (die Buchstaben einzeln: `Z12Tatbestaende`, Zusammenfassung:
      `z12Erfuellt`). @key p41/abs1/z12/satz1 -/
  z12 : Bool := false
  deriving DecidableEq, Repr

/-- § 41 Abs 1 Z 1: andere Einkünfte „deren Gesamtbetrag 730 Euro übersteigt“ (nicht jährlich
    angepasst). @key p41/abs1/z1 -/
def z1 (t : Tatbestaende) : Bool := 73000 < t.andereEinkuenfteCent

/-- § 41 Abs 1: Der Steuerpflichtige ist zu veranlagen, wenn einer der zwölf Tatbestände vorliegt. Voraussetzung der
    Anwendung ist, dass im Einkommen lohnsteuerpflichtige Einkünfte enthalten sind (Einleitungssatz); das prüft diese Funktion
    nicht, sie liefert auch ohne solche Einkünfte `true`, wenn etwa nur Z 6 gesetzt ist. -/
def pflichtveranlagung (t : Tatbestaende) : Bool :=
  z1 t || t.gleichzeitigGesondert || t.z3 || t.z4 || t.z5 || t.z6 || t.z7 || t.z8 || t.z9 || t.z10 ||
    t.z11 || t.z12

/-- Ohne jeden Tatbestand keine Pflichtveranlagung. -/
theorem leer_keine_pflicht : pflichtveranlagung {} = false := by decide

/-- Genau 730 Euro andere Einkünfte führen noch nicht zur Pflichtveranlagung, 730,01 Euro schon. -/
theorem z1_grenze :
    pflichtveranlagung { andereEinkuenfteCent := 73000 } = false ∧
    pflichtveranlagung { andereEinkuenfteCent := 73001 } = true := by
  decide

/-- Jeder einzelne Tatbestand genügt (Nicht-Leerheit der Verzweigungen). -/
theorem jeder_tatbestand_genuegt :
    pflichtveranlagung { gleichzeitigGesondert := true } = true ∧
    pflichtveranlagung { z3 := true } = true ∧ pflichtveranlagung { z4 := true } = true ∧
    pflichtveranlagung { z5 := true } = true ∧ pflichtveranlagung { z6 := true } = true ∧
    pflichtveranlagung { z7 := true } = true ∧ pflichtveranlagung { z8 := true } = true ∧
    pflichtveranlagung { z9 := true } = true ∧ pflichtveranlagung { z10 := true } = true ∧
    pflichtveranlagung { z11 := true } = true ∧ pflichtveranlagung { z12 := true } = true := by
  decide

/-- Ein weiterer Tatbestand (hier Z 12) führt in jedem Fall zur Pflichtveranlagung, was immer sonst
    vorliegt. -/
theorem z12_genuegt_immer (t : Tatbestaende) :
    pflichtveranlagung { t with z12 := true } = true := by
  simp [pflichtveranlagung]

/-- Die Buchstaben der Ziffer 12: Ein Tatbestand wurde vom Arbeitgeber berücksichtigt, obwohl die Voraussetzungen
    nicht vorlagen oder ein nicht zustehender Betrag berücksichtigt wurde. Jedes Feld ist die Tatsache, dass der Buchstabe
    so berücksichtigt wurde; es gibt keine Voreinstellung (die Tatsache ist anzugeben). Der Buchstabe f (Telearbeitspauschale)
    gilt bis 31. Dezember 2026; ab 1. Jänner 2027 entfällt er, und ein neuer Buchstabe m (Aktivitätsfreibetrag nach § 105a)
    kommt hinzu (`Aktivitaetsfreibetrag.zuUnrechtBeruecksichtigt`). -/
structure Z12Tatbestaende where
  /-- lit a: ein Zuschuss des Arbeitgebers gemäß § 3 Abs 1 Z 13 lit b. @key p41/abs1/z12/lita -/
  a : Bool
  /-- lit b: eine pauschale Reiseaufwandsentschädigung gemäß § 3 Abs 1 Z 16c. @key p41/abs1/z12/litb -/
  b : Bool
  /-- lit c: eine Gewinnbeteiligung gemäß § 3 Abs 1 Z 35. @key p41/abs1/z12/litc -/
  c : Bool
  /-- lit d: ein Pendlerpauschale gemäß § 16 Abs 1 Z 6. @key p41/abs1/z12/litd -/
  d : Bool
  /-- lit e: eine Wochen-, Monats- oder Jahreskarte für ein Massenbeförderungsmittel gemäß § 26 Z 5 lit b.
      @key p41/abs1/z12/lite -/
  e : Bool
  /-- lit f: ein Telearbeitspauschale gemäß § 26 Z 9 (Vorfassung bis 31. Dezember 2026, im geltenden Text ohne Stelle). -/
  f : Bool
  /-- lit g: ein Familienbonus Plus gemäß § 33 Abs 3a. @key p41/abs1/z12/litg -/
  g : Bool
  /-- lit h: der Alleinverdienerabsetzbetrag gemäß § 33 Abs 4 Z 1. @key p41/abs1/z12/lith -/
  h : Bool
  /-- lit i: der Alleinerzieherabsetzbetrag gemäß § 33 Abs 4 Z 2. @key p41/abs1/z12/liti -/
  i : Bool
  /-- lit j: der erhöhte Verkehrsabsetzbetrag gemäß § 33 Abs 5 Z 2. @key p41/abs1/z12/litj -/
  j : Bool
  /-- lit k: der erhöhte Pensionistenabsetzbetrag gemäß § 33 Abs 6 Z 1 und Z 2. @key p41/abs1/z12/litk -/
  k : Bool
  /-- lit l: Freibeträge nach § 62 Z 10 und Z 11. @key p41/abs1/z12/litl -/
  l : Bool

/-- Die Ziffer 12 ist erfüllt, wenn einer ihrer zwölf Buchstaben so berücksichtigt wurde („einer der folgenden
    Tatbestände“). @key p41/abs1/z12/satz1 -/
def z12Erfuellt (t : Z12Tatbestaende) : Bool :=
  t.a || t.b || t.c || t.d || t.e || t.f || t.g || t.h || t.i || t.j || t.k || t.l

/-- Kein Buchstabe der Ziffer 12: keine Pflichtveranlagung aus Z 12. -/
def z12Keiner : Z12Tatbestaende :=
  ⟨false, false, false, false, false, false, false, false, false, false, false, false⟩

/-- Ohne berücksichtigten Buchstaben ist Z 12 nicht erfüllt; jeder einzelne Buchstabe genügt. -/
theorem z12_jeder_buchstabe_genuegt :
    z12Erfuellt z12Keiner = false ∧
    z12Erfuellt { z12Keiner with a := true } = true ∧ z12Erfuellt { z12Keiner with b := true } = true ∧
    z12Erfuellt { z12Keiner with c := true } = true ∧ z12Erfuellt { z12Keiner with d := true } = true ∧
    z12Erfuellt { z12Keiner with e := true } = true ∧ z12Erfuellt { z12Keiner with f := true } = true ∧
    z12Erfuellt { z12Keiner with g := true } = true ∧ z12Erfuellt { z12Keiner with h := true } = true ∧
    z12Erfuellt { z12Keiner with i := true } = true ∧ z12Erfuellt { z12Keiner with j := true } = true ∧
    z12Erfuellt { z12Keiner with k := true } = true ∧ z12Erfuellt { z12Keiner with l := true } = true := by
  decide

/-- Die Prüfung der Pflichtveranlagung mit den Buchstaben der Ziffer 12 einzeln: Z 12 ist erfüllt, wenn einer der Buchstaben
    vorliegt. -/
def pflichtveranlagungMitBuchstaben (t : Tatbestaende) (z : Z12Tatbestaende) : Bool :=
  pflichtveranlagung { t with z12 := z12Erfuellt z }

/-- Allein ein berücksichtigter Familienbonus Plus (lit g) ohne Voraussetzungen löst die Pflichtveranlagung aus; ohne
    Buchstaben und ohne anderen Tatbestand nicht. -/
theorem buchstabe_loest_pflicht_aus :
    pflichtveranlagungMitBuchstaben {} { z12Keiner with g := true } = true ∧
    pflichtveranlagungMitBuchstaben {} z12Keiner = false := by
  decide

/-- Der Verweis auf § 39 Abs 1 dritter Satz in § 41 Abs 1 Schlussteil und Abs 2 Satz 2: Überschüsse aus Einkünften aus
    Kapitalvermögen bleiben außer Ansatz, wenn sie 22 Euro nicht übersteigen; sonst zählt der ganze Überschuss. Der Satz
    steht in § 39 Abs 1 (kein Gegenstand dieses Pakets); hier zählt, wie er in die Veranlagung hineinwirkt: Einkünfte, die
    außer Ansatz bleiben, zählen nicht zu den anderen Einkünften der Z 1. Der Verweis sagt nicht ausdrücklich, auf welche
    Beträge des § 41 der Satz wirkt; das Modell wendet ihn auf den Gesamtbetrag der anderen Einkünfte an (Annahme).
    @key p41/abs1/s1 -/
def kapitalUeberschussImAnsatzCent (ueberschussCent : Nat) : Nat :=
  if ueberschussCent ≤ 2200 then 0 else ueberschussCent

/-- Grenze: genau 22 Euro bleiben außer Ansatz, 22,01 Euro zählen voll; ein hoher Betrag ebenso. -/
theorem kapital_bagatelle_grenze :
    kapitalUeberschussImAnsatzCent 2200 = 0 ∧ kapitalUeberschussImAnsatzCent 2201 = 2201 ∧
    kapitalUeberschussImAnsatzCent 0 = 0 ∧ kapitalUeberschussImAnsatzCent 50000 = 50000 := by
  decide

/-- Der Gesamtbetrag der anderen Einkünfte (Z 1) in Cent: die übrigen anderen Einkünfte plus der Kapitalüberschuss, soweit er
    nach § 39 Abs 1 dritter Satz im Ansatz bleibt. -/
def andereEinkuenfteGesamtCent (uebrigeCent kapitalUeberschussCent : Nat) : Nat :=
  uebrigeCent + kapitalUeberschussImAnsatzCent kapitalUeberschussCent

/-- Beispiel: 720 Euro übrige andere Einkünfte und 20 Euro Kapitalüberschuss bleiben bei 720 Euro (keine Pflichtveranlagung),
    mit 23 Euro Kapitalüberschuss sind es 743 Euro (über 730 Euro: Pflichtveranlagung nach Z 1). -/
theorem kapital_bagatelle_beispiel :
    pflichtveranlagung { andereEinkuenfteCent := andereEinkuenfteGesamtCent 72000 2000 } = false ∧
    pflichtveranlagung { andereEinkuenfteCent := andereEinkuenfteGesamtCent 72000 2300 } = true := by
  decide

/-! ## Antragsveranlagung und ihre Frist (§ 41 Abs 2) -/

/-- Die Art der Veranlagung. -/
inductive Art where
  /-- Pflichtveranlagung nach Abs 1. -/
  | pflicht
  /-- Antragsveranlagung nach Abs 2: Antrag rechtzeitig gestellt. -/
  | antrag
  /-- Antrag nach Ablauf der Fünf-Jahres-Frist gestellt: keine Antragsveranlagung. -/
  | verfristet
  /-- Keine Pflicht und (noch) kein Antrag: ohne Antrag keine Veranlagung (außer antragslos, Abs 2a). -/
  | keineOhneAntrag
  deriving DecidableEq, Repr

/-- § 41 Abs 2: Der Antrag wird „innerhalb von fünf Jahren ab dem Ende des Veranlagungszeitraums“
    gestellt, wenn das Antragsjahr höchstens fünf Jahre nach dem Veranlagungsjahr liegt (das Ende des
    Veranlagungszeitraums ist der 31. Dezember). @key p41/abs2/satz1 -/
def antragRechtzeitig (veranlagungsjahr antragsjahr : Nat) : Bool := antragsjahr ≤ veranlagungsjahr + 5

/-- Wer rechtzeitig war, bleibt für ein früheres Antragsjahr rechtzeitig. -/
theorem frist_monoton {v a b : Nat} (h : a ≤ b) (hb : antragRechtzeitig v b = true) :
    antragRechtzeitig v a = true := by
  unfold antragRechtzeitig at *
  simp only [decide_eq_true_eq] at *
  omega

/-- § 41 Abs 1 und 2: Die Art der Veranlagung (Abs 1 Pflicht, Abs 2 Satz 1 auf Antrag; ohne Voraussetzung nach Abs 1
    und ohne Antrag gibt es keine Veranlagung, außer antragslos nach Abs 2a). @key p41/abs2/satz1 -/
def art (t : Tatbestaende) (antragGestellt : Bool) (veranlagungsjahr antragsjahr : Nat) : Art :=
  if pflichtveranlagung t then .pflicht
  else if antragGestellt then
    (if antragRechtzeitig veranlagungsjahr antragsjahr then .antrag else .verfristet)
  else .keineOhneAntrag

/-- Beispiel für alle vier Ausgänge, Stand Dezember 2026: Veranlagungsjahr 2021 und Antrag im Jahr
    2026: rechtzeitig; Veranlagungsjahr 2020 und Antrag 2026: verfristet; Pflichtveranlagung bleibt
    Pflicht; ohne Antrag nichts. -/
theorem antrag_frist_beispiel :
    art {} true 2021 2026 = .antrag ∧ art {} true 2020 2026 = .verfristet ∧
    art { gleichzeitigGesondert := true } true 2020 2026 = .pflicht ∧
    art {} false 2021 2026 = .keineOhneAntrag := by
  decide

/-! ## Antragslose Veranlagung (§ 41 Abs 2a) -/

/-- Die Angaben zur antragslosen Veranlagung. -/
structure Antragslos where
  /-- Veranlagungsjahr. -/
  veranlagungsjahr : Nat
  /-- Der Stichtag der Prüfung als Kalenderjahr und -monat (1 bis 12). -/
  jahr : Nat
  monat : Nat
  /-- Eine Abgabenerklärung für das Veranlagungsjahr wurde eingereicht (Abs 2a Satz 1: „keine Abgabenerklärung … eingereicht“;
      Z 2: „keine Abgabenerklärung … abgegeben“). @key p41/abs2a/satz1 -/
  erklaerungEingereicht : Bool
  /-- Nach der Aktenlage nur lohnsteuerpflichtige Einkünfte (Z 1 erster Strich). @key p41/abs2a/z1/strich1 -/
  nurLohnsteuerpflichtig : Bool
  /-- Die Steuergutschrift in Cent (Z 1 zweiter Strich, Z 2). @key p41/abs2a/z1/strich2 -/
  gutschriftCent : Nat
  /-- Nach der Aktenlage ist nicht anzunehmen, dass die Gutschrift höher ist (Z 1 dritter Strich). @key p41/abs2a/z1/strich3 -/
  nichtHoehereGutschrift : Bool
  /-- Der Abgabepflichtige hat verzichtet (Abs 2a Satz 1: „sofern der Abgabepflichtige nicht darauf verzichtet hat“). -/
  verzicht : Bool := false
  /-- Z 7: Verdacht auf Scheinunternehmer, Zweifel an Identität oder schwerwiegende Bedenken. -/
  bedenken : Bool := false

/-- § 41 Abs 2a Z 1: Nach Ende Juni des Folgejahres (also ab Juli) ohne Erklärung, mit
    Voraussetzungen und einer Gutschrift von mindestens fünf Euro. Satz 1 sagt „für das vorangegangene Veranlagungsjahr“; das
    Modell liest das wörtlich: Z 1 gilt nur im Jahr nach dem Veranlagungsjahr (ab Juli). Im zweiten Folgejahr kennt der Text
    nur noch Z 2 (nach dessen Ablauf); das Modell füllt diese Lücke nicht (Annahme „Wortlaut“). Die Einleitung der Z 1 („Folgende Voraussetzungen müssen
    vorliegen“) verlangt alle drei Striche zugleich. @key p41/abs2a/z1/satz1 -/
def z1Antragslos (a : Antragslos) : Bool :=
  !a.erklaerungEingereicht &&
    (a.jahr == a.veranlagungsjahr + 1 && 6 < a.monat) &&
    a.nurLohnsteuerpflichtig && 500 ≤ a.gutschriftCent && a.nichtHoehereGutschrift

/-- § 41 Abs 2a Z 2: Nach Ablauf des zweitfolgenden Kalenderjahres ohne Erklärung: jedenfalls, wenn
    sich nach der Aktenlage eine Steuergutschrift ergibt (auch unter fünf Euro). @key p41/abs2a/z2 -/
def z2Antragslos (a : Antragslos) : Bool :=
  !a.erklaerungEingereicht && a.jahr > a.veranlagungsjahr + 2 && 0 < a.gutschriftCent

/-- Die Finanzverwaltung veranlagt von Amts wegen, wenn niemand verzichtet hat, keine Bedenken
    bestehen (Z 7) und Z 1 oder Z 2 vorliegt. Z 7: „Z 1 bis Z 6 ist nicht anzuwenden“, wenn der Verdacht auf einen
    Scheinunternehmer, Zweifel an der Identität oder der Bevollmächtigung oder sonstige schwerwiegende Bedenken bestehen.
    @key p41/abs2a/satz1 @key p41/abs2a/satz2 @key p41/abs2a/z7 -/
def antragsloseVeranlagung (a : Antragslos) : Bool :=
  !a.verzicht && !a.bedenken && (z1Antragslos a || z2Antragslos a)

/-- Beispiele: Veranlagungsjahr 2024, im Juli 2025 ohne Erklärung, Gutschrift 300 Euro: ja; im Juni
    2025: nein (noch nicht nach Juni); Gutschrift 4,99 Euro im Juli 2025: nein (unter fünf Euro). -/
theorem antragslos_z1_mindestgutschrift :
    let a : Antragslos := { veranlagungsjahr := 2024, jahr := 2025, monat := 7, erklaerungEingereicht := false,
                            nurLohnsteuerpflichtig := true, gutschriftCent := 30000,
                            nichtHoehereGutschrift := true }
    antragsloseVeranlagung a = true ∧ antragsloseVeranlagung { a with monat := 6 } = false ∧
    antragsloseVeranlagung { a with gutschriftCent := 499 } = false ∧
    antragsloseVeranlagung { a with verzicht := true } = false ∧
    antragsloseVeranlagung { a with bedenken := true } = false ∧
    antragsloseVeranlagung { a with erklaerungEingereicht := true } = false := by
  decide

/-- Im dritten Jahr nach dem Veranlagungsjahr (Ablauf des zweitfolgenden Jahres) zählt auch eine
    Gutschrift von 4,99 Euro, auch bei gemischten Einkünften. -/
theorem antragslos_z2_ohne_mindestgutschrift :
    let a : Antragslos := { veranlagungsjahr := 2022, jahr := 2025, monat := 1, erklaerungEingereicht := false,
                            nurLohnsteuerpflichtig := false, gutschriftCent := 499,
                            nichtHoehereGutschrift := false }
    antragsloseVeranlagung a = true ∧ antragsloseVeranlagung { a with jahr := 2024 } = false := by
  decide

/-- Was nach einer antragslosen Veranlagung mit dem Bescheid zu geschehen hat. Die beiden Folgen schließen einander im
    Text nicht aus (Z 3 und Z 5 regeln verschiedene Anlässe); beide können zugleich verlangt sein. -/
structure Folgen where
  /-- Z 3: Das Finanzamt hat über die Abgabenerklärung zu entscheiden und gleichzeitig den Bescheid aufzuheben. -/
  entscheidenUndAufheben : Bool
  /-- Z 5: Der Bescheid ist ersatzlos aufzuheben, die Beschwerde bedarf keiner Begründung. -/
  ersatzlosAufheben : Bool
  deriving DecidableEq, Repr

/-- § 41 Abs 2a Z 3 und Z 5 mit der Ausnahme der Z 7. Z 3: Eine Abgabenerklärung wird nach erfolgter antragsloser Veranlagung
    „innerhalb der Frist des Abs. 2“ abgegeben (Fünf-Jahres-Frist, `antragRechtzeitig`). Z 5: In einer Beschwerde nach
    § 243 BAO wird die ersatzlose Aufhebung beantragt. Bestehen Bedenken nach Z 7, ist „Z 1 bis Z 6 … nicht anzuwenden“: keine
    der beiden Folgen. Z 4 erstreckt beide Folgen auf einen ersetzenden Bescheid; das Modell fragt nicht, ob der Bescheid
    ein ersetzender ist, die Folgen sind in beiden Fällen dieselben.
    @key p41/abs2a/z3 @key p41/abs2a/z5 -/
def folgenNachAntragsloser (veranlagungsjahr erklaerungsjahr : Nat) (erklaerungAbgegeben beschwerdeAufhebungBeantragt
    bedenken : Bool) : Folgen :=
  if bedenken then ⟨false, false⟩
  else ⟨erklaerungAbgegeben && antragRechtzeitig veranlagungsjahr erklaerungsjahr, beschwerdeAufhebungBeantragt⟩

/-- Grenzfälle der Folgen: Die Erklärung im fünften Jahr nach dem Veranlagungsjahr ist noch in der Frist (Z 3), im sechsten
    nicht mehr; die Beschwerde führt unabhängig von der Frist zur ersatzlosen Aufhebung (Z 5); Bedenken nach Z 7 schließen beide
    Folgen aus. -/
theorem folgen_grenzfaelle :
    folgenNachAntragsloser 2021 2026 true false false = ⟨true, false⟩ ∧
    folgenNachAntragsloser 2021 2027 true false false = ⟨false, false⟩ ∧
    folgenNachAntragsloser 2021 2030 false true false = ⟨false, true⟩ ∧
    folgenNachAntragsloser 2021 2026 true true false = ⟨true, true⟩ ∧
    folgenNachAntragsloser 2021 2026 true true true = ⟨false, false⟩ ∧
    folgenNachAntragsloser 2021 2026 false false false = ⟨false, false⟩ := by
  decide

/-- Grenzfälle der Z 1 und Z 2: Im Jahr nach dem Veranlagungsjahr gilt Z 1 erst ab Juli (Monat 7), im zweiten Jahr danach gar nicht
    (Wortlaut: nur Z 2, nach Ablauf dieses Jahres); die Gutschrift muss bei Z 1 genau fünf Euro (500 Cent) erreichen, bei Z 2 genügt ein Cent, null nicht; Z 2 gilt erst
    im dritten Jahr nach dem Veranlagungsjahr (nach Ablauf des zweitfolgenden Kalenderjahres). -/
theorem antragslos_grenzfaelle :
    let a : Antragslos := { veranlagungsjahr := 2022, jahr := 2024, monat := 1, erklaerungEingereicht := false,
                            nurLohnsteuerpflichtig := true, gutschriftCent := 30000,
                            nichtHoehereGutschrift := true }
    z1Antragslos a = false ∧ z1Antragslos { a with jahr := 2023, monat := 1 } = false ∧
    z1Antragslos { a with jahr := 2023, monat := 7 } = true ∧ z1Antragslos { a with jahr := 2023, monat := 6 } = false ∧
    z1Antragslos { a with jahr := 2023, monat := 7, gutschriftCent := 500 } = true ∧
    z1Antragslos { a with jahr := 2023, monat := 7, gutschriftCent := 499 } = false ∧
    z1Antragslos { a with jahr := 2023, monat := 7, nurLohnsteuerpflichtig := false } = false ∧
    z1Antragslos { a with jahr := 2023, monat := 7, nichtHoehereGutschrift := false } = false ∧
    z2Antragslos { a with jahr := 2025 } = true ∧ z2Antragslos { a with jahr := 2024 } = false ∧
    z2Antragslos { a with jahr := 2025, gutschriftCent := 1 } = true ∧
    z2Antragslos { a with jahr := 2025, gutschriftCent := 0 } = false := by
  decide

/-! ## Steuererklärungspflicht (§ 42 Abs 1) -/

/-- Die Grenzen des § 42 Abs 1 Z 3 für ein Kalenderjahr (in ganzen Euro). -/
structure Grenzen where
  jahr : Nat
  /-- Einkommen ohne lohnsteuerpflichtige Einkünfte: „13 539 Euro“. -/
  ohneLohn : Nat
  /-- Zu veranlagendes Einkommen bei Voraussetzungen des § 41 Abs 1 Z 1, 2, 4, 5, 9 oder 12:
      „14 769 Euro“. -/
  mitLohn : Nat

/-- Werte 2026 laut Gesetzestext. -/
def grenzen2026 : Grenzen := { jahr := 2026, ohneLohn := 13539, mitLohn := 14769 }

/-- Werte 2027 laut Inflationsanpassungsverordnung 2027, § 3 (13 846 und 15 104 Euro; die Anmerkungen 1 und 2 des RIS zu § 42).
    -/
def grenzen2027 : Grenzen := { jahr := 2027, ohneLohn := 13846, mitLohn := 15104 }

/-- Die erste Grenze ist die steuerfreie Grenze des Tarifs (13 539 beziehungsweise 13 846 Euro). -/
theorem grenze_ohne_lohn_ist_tarifgrenze :
    grenzen2026.ohneLohn = Tarif.tarif2026.g1 ∧ grenzen2027.ohneLohn = Tarif.tarif2027.g1 := by
  decide

/-- Die zweite Grenze 2027 folgt aus der Rechenvorschrift der Verordnung (`Tarif.anheben2027`). -/
theorem grenze_mit_lohn_2027_nach_verordnung :
    grenzen2027.mitLohn = Tarif.anheben2027 grenzen2026.mitLohn := by
  decide

/-- Die Voraussetzungen des § 41 Abs 1, die § 42 Abs 1 Z 3 nennt: Z 1, 2, 4, 5, 9 oder 12 (aus den Tatbeständen abgeleitet). -/
def z41Voraussetzung (t : Tatbestaende) : Bool :=
  z1 t || t.gleichzeitigGesondert || t.z4 || t.z5 || t.z9 || t.z12

/-- Genau die Ziffern 1, 2, 4, 5, 9 und 12 wählen aus; Z 3, 6, 7, 8, 10 und 11 allein nicht. -/
theorem z41Voraussetzung_waehlt_aus :
    z41Voraussetzung { andereEinkuenfteCent := 73001 } = true ∧ z41Voraussetzung { andereEinkuenfteCent := 73000 } = false ∧
    z41Voraussetzung { gleichzeitigGesondert := true } = true ∧ z41Voraussetzung { z4 := true } = true ∧
    z41Voraussetzung { z5 := true } = true ∧ z41Voraussetzung { z9 := true } = true ∧ z41Voraussetzung { z12 := true } = true ∧
    z41Voraussetzung { z3 := true } = false ∧ z41Voraussetzung { z6 := true } = false ∧ z41Voraussetzung { z7 := true } = false ∧
    z41Voraussetzung { z8 := true } = false ∧ z41Voraussetzung { z10 := true } = false ∧
    z41Voraussetzung { z11 := true } = false := by
  decide

/-- Die Angaben zur Erklärungspflicht. -/
structure Erklaerung where
  /-- Z 1: Aufforderung durch das Finanzamt. @key p42/abs1/z1 -/
  aufgefordert : Bool := false
  /-- Z 2: Einkünfte aus Land- und Forstwirtschaft, Gewerbebetrieb oder selbständiger Arbeit mit
      Betriebsvermögensvergleich. @key p42/abs1/z2 -/
  bilanzierend : Bool := false
  /-- Das Einkommen enthält lohnsteuerpflichtige Einkünfte. -/
  hatLohnsteuerpflichtige : Bool := false
  /-- Eine der Voraussetzungen des § 41 Abs 1 Z 1, 2, 4, 5, 9 oder 12 liegt vor; abgeleitet aus den Tatbeständen:
      `erklaerungspflichtAus` setzt dieses Feld aus `z41Voraussetzung`. -/
  z41Voraussetzung : Bool := false
  /-- Das (zu veranlagende) Einkommen in Cent. -/
  einkommenCent : Nat := 0
  /-- Z 4: Kapitalerträge ohne Kapitalertragsteuerabzug (ohne den Ausnahmefall der Regelbesteuerung). @key p42/abs1/z4 -/
  kapitalOhneKESt : Bool := false
  /-- Z 5: Grundstücksveräußerung ohne Immobilienertragsteuer. @key p42/abs1/z5 -/
  grundstueckOhneImmoESt : Bool := false

/-- § 42 Abs 1 Z 3: Die Erklärungspflicht wegen der Höhe des Einkommens: ohne lohnsteuerpflichtige
    Einkünfte über der ersten Grenze; mit lohnsteuerpflichtigen Einkünften und einer der genannten
    Voraussetzungen des § 41 über der zweiten. @key p42/abs1/z3 -/
def z3Einkommen (g : Grenzen) (e : Erklaerung) : Bool :=
  (!e.hatLohnsteuerpflichtige && 100 * g.ohneLohn < e.einkommenCent) ||
  (e.hatLohnsteuerpflichtige && e.z41Voraussetzung && 100 * g.mitLohn < e.einkommenCent)

/-- § 42 Abs 1: Der unbeschränkt Steuerpflichtige hat eine Steuererklärung abzugeben (Z 1 bis 5). @key p42/abs1/satz1 -/
def erklaerungspflicht (g : Grenzen) (e : Erklaerung) : Bool :=
  e.aufgefordert || e.bilanzierend || z3Einkommen g e || e.kapitalOhneKESt || e.grundstueckOhneImmoESt

/-- Pflichtveranlagung ohne Erklärungspflicht: zwei Arbeitgeber gleichzeitig (Z 2), Einkommen
    14 000 Euro: veranlagt, aber (ohne Aufforderung) nicht erklärungspflichtig; ab 14 769,01 Euro
    erklärungspflichtig; ohne Lohn erst ab 13 539,01 Euro. -/
theorem pflicht_ohne_erklaerungspflicht :
    pflichtveranlagung { gleichzeitigGesondert := true } = true ∧
    erklaerungspflicht grenzen2026 { hatLohnsteuerpflichtige := true, z41Voraussetzung := true,
                                     einkommenCent := 1400000 } = false ∧
    erklaerungspflicht grenzen2026 { hatLohnsteuerpflichtige := true, z41Voraussetzung := true,
                                     einkommenCent := 1476900 } = false ∧
    erklaerungspflicht grenzen2026 { hatLohnsteuerpflichtige := true, z41Voraussetzung := true,
                                     einkommenCent := 1476901 } = true ∧
    erklaerungspflicht grenzen2026 { einkommenCent := 1353900 } = false ∧
    erklaerungspflicht grenzen2026 { einkommenCent := 1353901 } = true ∧
    erklaerungspflicht grenzen2026 { hatLohnsteuerpflichtige := true, z41Voraussetzung := true,
                                     einkommenCent := 1400000, aufgefordert := true } = true := by
  decide

/-- § 42 Abs 1 mit der Voraussetzung nach § 41 aus den Tatbeständen abgeleitet statt frei gesetzt: Das Feld
    `z41Voraussetzung` der Erklärung wird mit `z41Voraussetzung t` überschrieben. -/
def erklaerungspflichtAus (g : Grenzen) (t : Tatbestaende) (e : Erklaerung) : Bool :=
  erklaerungspflicht g { e with z41Voraussetzung := z41Voraussetzung t }

/-- Mit lohnsteuerpflichtigen Einkünften und einem Einkommen von 14 000 Euro: bei Z 2 (gleichzeitig) keine Pflicht (unter
    14 769 Euro), bei Einkommen 15 000 Euro Pflicht; allein Z 3 löst die höhere Grenze nicht aus, dann gar keine Grenze
    (lohnsteuerpflichtig und keine der Ziffern). -/
theorem erklaerungspflicht_aus_tatbestaenden :
    erklaerungspflichtAus grenzen2026 { gleichzeitigGesondert := true }
      { hatLohnsteuerpflichtige := true, einkommenCent := 1500000 } = true ∧
    erklaerungspflichtAus grenzen2026 { gleichzeitigGesondert := true }
      { hatLohnsteuerpflichtige := true, einkommenCent := 1400000 } = false ∧
    erklaerungspflichtAus grenzen2026 { z3 := true }
      { hatLohnsteuerpflichtige := true, einkommenCent := 1500000 } = false ∧
    erklaerungspflichtAus grenzen2026 {} { aufgefordert := true } = true ∧
    erklaerungspflichtAus grenzen2026 {} { kapitalOhneKESt := true } = true := by
  decide

/-- Jede der Z 1, 2, 4 und 5 des § 42 Abs 1 genügt allein; ohne jede von ihnen und ohne Einkommensgrenze besteht keine Pflicht;
    die Jahreszahl der Grenzen ist das Jahr ihrer Werte. -/
theorem erklaerungspflicht_jede_ziffer :
    erklaerungspflicht grenzen2026 { aufgefordert := true } = true ∧
    erklaerungspflicht grenzen2026 { bilanzierend := true } = true ∧
    erklaerungspflicht grenzen2026 { kapitalOhneKESt := true } = true ∧
    erklaerungspflicht grenzen2026 { grundstueckOhneImmoESt := true } = true ∧
    erklaerungspflicht grenzen2026 {} = false ∧ grenzen2026.jahr = 2026 ∧ grenzen2027.jahr = 2027 := by
  decide

/-- Wer nur lohnsteuerpflichtige Einkünfte hat und keine der Voraussetzungen des § 41 Abs 1, ist nie
    wegen des Einkommens erklärungspflichtig (die Grenze der Z 3 gilt dann nicht). -/
theorem nur_lohn_keine_einkommensgrenze (g : Grenzen) (e : Erklaerung)
    (h1 : e.hatLohnsteuerpflichtige = true) (h2 : e.z41Voraussetzung = false) :
    z3Einkommen g e = false := by
  unfold z3Einkommen
  simp [h1, h2]

/-- Die Grenze des § 42 Abs 2 Satz 1 für beschränkt Steuerpflichtige (ganze Euro): 2 463 Euro für 2026. -/
def grenzeBeschraenkt2026 : Nat := 2463

/-- Dieselbe Grenze 2027 laut Inflationsanpassungsverordnung 2027: 2 519 Euro (Anmerkung 3 des RIS). -/
def grenzeBeschraenkt2027 : Nat := 2519

/-- Die Grenze 2027 folgt aus der Rechenvorschrift der Verordnung (`Tarif.anheben2027`). -/
theorem grenze_beschraenkt_2027_nach_verordnung :
    grenzeBeschraenkt2027 = Tarif.anheben2027 grenzeBeschraenkt2026 := by
  decide

/-- § 42 Abs 2 Satz 1: Der beschränkt Steuerpflichtige hat eine Steuererklärung über die inländischen Einkünfte abzugeben,
    wenn er vom Finanzamt dazu aufgefordert wird oder wenn die gesamten inländischen Einkünfte, die gemäß § 102 zu veranlagen
    sind, mehr als 2 463 Euro (2027: 2 519 Euro) betragen. `inlaendischeEinkuenfteCent` sind die nach § 102 zu veranlagenden
    Einkünfte. @key p42/abs2/satz1 -/
def erklaerungspflichtBeschraenkt (grenzeEuro : Nat) (aufgefordert : Bool) (inlaendischeEinkuenfteCent : Nat) : Bool :=
  aufgefordert || 100 * grenzeEuro < inlaendischeEinkuenfteCent

/-- Grenzfälle: genau 2 463 Euro lösen die Pflicht nicht aus, ein Cent mehr schon; die Aufforderung genügt bei jedem Betrag;
    2027 liegt die Grenze bei 2 519 Euro. -/
theorem beschraenkt_grenzfaelle :
    erklaerungspflichtBeschraenkt grenzeBeschraenkt2026 false 246300 = false ∧
    erklaerungspflichtBeschraenkt grenzeBeschraenkt2026 false 246301 = true ∧
    erklaerungspflichtBeschraenkt grenzeBeschraenkt2026 true 0 = true ∧
    erklaerungspflichtBeschraenkt grenzeBeschraenkt2027 false 246301 = false ∧
    erklaerungspflichtBeschraenkt grenzeBeschraenkt2027 false 251901 = true := by
  decide

/-! ## Neuberechnung der Steuer auf Sechstel-Bezüge (§ 41 Abs 4) -/

/-- § 41 Abs 4 Satz 1: Bei der Ermittlung der Einkünfte aus nichtselbständiger Arbeit bleiben Bezüge, die nach § 67 Abs 1 oder § 68
    steuerfrei bleiben oder mit den festen Sätzen des § 67, des § 67a oder mit den Pauschsätzen des § 69 Abs 1 zu versteuern
    waren, außer Ansatz: Die Einkünfte sind die Bezüge ohne diese Bezüge (Cent; ein Abzug über die Bezüge hinaus gibt null).
    @key p41/abs4/satz1 -/
def einkuenfteNichtselbstaendigCent (bezuegeGesamtCent ausserAnsatzCent : Nat) : Nat := bezuegeGesamtCent - ausserAnsatzCent

/-- Die Einkünfte zählen die außer Ansatz bleibenden Bezüge nicht: bleibt alles außer Ansatz, sind es null; bleibt nichts außer
    Ansatz, alle. -/
theorem ns_einkuenfte_grenzfaelle :
    einkuenfteNichtselbstaendigCent 500000 0 = 500000 ∧ einkuenfteNichtselbstaendigCent 500000 200000 = 300000 ∧
    einkuenfteNichtselbstaendigCent 500000 500000 = 0 ∧ einkuenfteNichtselbstaendigCent 500000 600000 = 0 := by
  decide

/-- § 41 Abs 4 Satz 3: Die Bemessungsgrundlage sind die sonstigen Bezüge innerhalb des Jahressechstels (§ 67 Abs 1 und 2) sowie die
    Bezüge nach § 67 Abs 5 zweiter Teilstrich, die nach § 67 Abs 1 zu versteuern sind, abzüglich der darauf entfallenden Beiträge
    nach § 62 Z 3, 4 und 5 (Cent). @key p41/abs4/satz3 -/
def bemessungSechstelCent (sonstigeBezuegeCent beitraegeCent : Nat) : Nat := sonstigeBezuegeCent - beitraegeCent

/-- Beispiel: 2 700 Euro sonstige Bezüge abzüglich 100 Euro Beiträge: 2 600 Euro; Beiträge über den Bezügen geben null. -/
theorem bemessung_sechstel_beispiel :
    bemessungSechstelCent 270000 10000 = 260000 ∧ bemessungSechstelCent 10000 270000 = 0 := by
  decide

/-- § 41 Abs 4 Satz 5 und 6: Ein Siebentel der Bezüge gilt als Bezug, der mit dem festen Steuersatz des § 67 Abs 1 zu versteuern
    war (Satz 5, Bezüge mit vorläufigem Steuerabzug nach § 69 Abs 2 und 3) bzw. zu versteuern ist (Satz 6, Bezüge nach § 69 Abs 5
    und 7). Der Text nennt keine Rundung; das Modell rundet ab (Annahme). @key p41/abs4/satz5 @key p41/abs4/satz6 -/
def siebentelCent (bezugCent : Nat) : Nat := bezugCent / 7

/-- Satz 5: Von dem Siebentel gelten 6 % Lohnsteuer als einbehalten (abgerundet auf Cent). @key p41/abs4/satz5 -/
def siebentelEinbehaltCent (bezugCent : Nat) : Nat := siebentelCent bezugCent * 6 / 100

/-- Das Siebentel ist abgerundet: sieben Siebentel übersteigen den Bezug nie und bleiben um höchstens sechs Cent darunter. -/
theorem siebentel_rundung (b : Nat) : 7 * siebentelCent b ≤ b ∧ b < 7 * (siebentelCent b + 1) := by
  unfold siebentelCent
  omega

/-- Beispiele: Von 700 Euro ist ein Siebentel 100 Euro, die einbehaltene Lohnsteuer 6 Euro; bei 700,06 Euro bleibt das Siebentel
    bei 100 Euro (abgerundet), bei 700,07 Euro sind es 100,01 Euro. -/
theorem siebentel_beispiele :
    siebentelCent 70000 = 10000 ∧ siebentelEinbehaltCent 70000 = 600 ∧
    siebentelCent 70006 = 10000 ∧ siebentelCent 70007 = 10001 := by
  decide

/-- Ergebnis der Neuberechnung nach § 41 Abs 4 Satz 1 bis 4. -/
inductive Sechstelsteuer where
  /-- Die sonstigen Bezüge übersteigen die Freigrenze nicht: keine Neuberechnung. -/
  | keineNeuberechnung
  /-- Neu berechnete Steuer in Cent. -/
  | neuberechnet (steuerCent : Nat)
  /-- Außerhalb dessen, was Satz 4 regelt: Satz 4 nennt als Bereich ein „Jahressechstel“ bis 25 000 Euro. Darüber sagt der
      Wortlaut nichts, das Modell weiß es nicht (`Lohnsteuer.rechne` nimmt dort die feste Steuer nach § 67 Abs 1, auf die
      Satz 1 verweist). `neuberechnung` prüft nur die Bemessungsgrundlage (Annahme), `neuberechnungMitSechstel` auch das
      Jahressechstel. -/
  | ausserhalbModell
  deriving DecidableEq, Repr

/-- § 41 Abs 4 Satz 4: Die Steuer in Cent: 6 % der 620 Euro übersteigenden Bemessungsgrundlage,
    höchstens 30 % des Teils über der Grenze (2 490 Euro 2026, 2 547 Euro 2027), abgerundet. @key p41/abs4/satz4 -/
def neuSteuerCent (w : Werte) (bemessungCent : Nat) : Nat :=
  min (600 * Tarif.teil bemessungCent 62000 2500000)
      (3000 * (bemessungCent - 100 * w.grenze30Euro)) / 10000

/-- § 41 Abs 4 Satz 2: Neuberechnung, wenn die sonstigen Bezüge die Freigrenze (2 615 Euro) übersteigen,
    sonst keine („entfällt“); für Bemessungsgrundlagen über 25 000 Euro `ausserhalbModell`. Satz 4 knüpft an das
    Jahressechstel von 25 000 Euro an, nicht an die Bemessungsgrundlage; diese Funktion nimmt die Bemessungsgrundlage als
    Maßstab (Annahme, bestehender Aufruf) und liefert bei einem Jahressechstel über 25 000 Euro mit kleiner Bemessungsgrundlage
    trotzdem `neuberechnet`: dort sagt der Text nichts, `neuberechnungMitSechstel` unterscheidet das. @key p41/abs4/satz2 -/
def neuberechnung (w : Werte) (sonstigeCent bemessungCent : Nat) : Sechstelsteuer :=
  if sonstigeCent ≤ 100 * w.freigrenzeEuro then .keineNeuberechnung
  else if 2500000 < bemessungCent then .ausserhalbModell
  else .neuberechnet (neuSteuerCent w bemessungCent)

/-- Wie `neuberechnung`, aber mit dem Jahressechstel als eigener Eingabe: Satz 4 gilt „bis zu einem Jahressechstel von
    25 000 Euro“; liegt das Jahressechstel darüber, schweigt der Text, das Ergebnis ist `ausserhalbModell`. -/
def neuberechnungMitSechstel (w : Werte) (sonstigeCent jahressechstelCent bemessungCent : Nat) : Sechstelsteuer :=
  if sonstigeCent ≤ 100 * w.freigrenzeEuro then .keineNeuberechnung
  else if 2500000 < jahressechstelCent then .ausserhalbModell
  else neuberechnung w sonstigeCent bemessungCent

/-- Das Jahressechstel entscheidet: bei 25 000 Euro wird gerechnet, bei 25 000,01 Euro nicht, auch wenn die Bemessungsgrundlage
    klein ist; bis zur Freigrenze gibt es keine Neuberechnung. -/
theorem sechstel_grenzfaelle :
    neuberechnungMitSechstel Sonderzahlungen.werte2026 270000 2500000 260000 = .neuberechnet 3300 ∧
    neuberechnungMitSechstel Sonderzahlungen.werte2026 270000 2500001 260000 = .ausserhalbModell ∧
    neuberechnungMitSechstel Sonderzahlungen.werte2026 261500 2500001 260000 = .keineNeuberechnung ∧
    neuberechnungMitSechstel Sonderzahlungen.werte2026 262000 2500001 260000 = .ausserhalbModell := by
  decide

/-- Die 30-%-Grenze 2027 (2 547 Euro): Bei Bemessungsgrundlage 2 700 Euro sind es 30 % von 153 Euro, 45,90 Euro; 2026 (2 490 Euro)
    wären es 63 Euro. -/
theorem grenze30_2027_beispiel :
    neuSteuerCent Sonderzahlungen.werte2027 270000 = 4590 ∧ neuSteuerCent Sonderzahlungen.werte2026 270000 = 6300 := by
  decide

set_option maxRecDepth 100000 in
/-- Die neu berechnete Steuer ist nie höher als die feste Steuer nach § 67 Abs 1 auf dieselbe
    Bemessungsgrundlage (für Bemessungsgrundlagen bis 25 000 Euro). -/
theorem neuberechnung_hoechstens_fest (w : Werte) {x : Nat} (hx : x ≤ 2500000) :
    neuSteuerCent w x ≤ Sonderzahlungen.festSteuerCent x := by
  have h2 : Tarif.teil x 2500000 5000000 = 0 := Tarif.teil_null _ hx
  have h3 : Tarif.teil x 5000000 8333300 = 0 := Tarif.teil_null _ (by omega)
  unfold neuSteuerCent Sonderzahlungen.festSteuerCent Sonderzahlungen.festSteuerGenau
  simp only [Sonderzahlungen.stufe1, Sonderzahlungen.stufe2, Sonderzahlungen.stufe3,
    Sonderzahlungen.stufe4]
  apply Nat.div_le_div_right
  rw [h2, h3]
  have := Nat.min_le_left (600 * Tarif.teil x 62000 2500000) (3000 * (x - 100 * w.grenze30Euro))
  omega

/-- Grenzfälle der Bemessungsgrundlage: genau 25 000 Euro werden noch neu berechnet (6 % von 24 380 Euro, 1 462,80 Euro), ein Cent mehr
    liegt außerhalb des Modells. -/
theorem neuberechnung_obergrenze :
    neuberechnung Sonderzahlungen.werte2026 2600000 2500000 = .neuberechnet 146280 ∧
    neuberechnung Sonderzahlungen.werte2026 2600000 2500001 = .ausserhalbModell := by
  decide

/-- Es gibt nur dann eine Neuberechnung, wenn die sonstigen Bezüge die Freigrenze übersteigen. -/
theorem neuberechnung_nur_ueber_freigrenze (w : Werte) (s b : Nat) (h : s ≤ 100 * w.freigrenzeEuro) :
    neuberechnung w s b = .keineNeuberechnung := by
  unfold neuberechnung
  simp [h]

/-- Rechenbeispiele für alle drei Ausgänge: sonstige Bezüge 2 700 Euro, nach Abzug der SV-Beiträge
    Bemessungsgrundlage 2 600 Euro: 6 % von 1 980 Euro wären 118,80 Euro, aber die Grenze 30 % von
    110 Euro greift: 33 Euro. Bei Bezügen von 3 300 Euro und Bemessungsgrundlage 3 000 Euro: 6 % von
    2 380 Euro, 142,80 Euro, wie die feste Steuer. Sonstige Bezüge von genau 2 615 Euro: keine
    Neuberechnung. Bemessungsgrundlage 30 000 Euro: außerhalb des Modells. -/
theorem einschleifung_beispiel :
    neuberechnung Sonderzahlungen.werte2026 270000 260000 = .neuberechnet 3300 ∧
    neuberechnung Sonderzahlungen.werte2026 330000 300000 = .neuberechnet 14280 ∧
    Sonderzahlungen.festSteuerCent 300000 = 14280 ∧
    neuberechnung Sonderzahlungen.werte2026 261500 261500 = .keineNeuberechnung ∧
    neuberechnung Sonderzahlungen.werte2026 3200000 3000000 = .ausserhalbModell := by
  decide

/-- Dieselbe Bemessungsgrundlage 2027: die Freigrenze ist 2 675 Euro (Bezüge von 2 650 Euro sind 2027
    keine Neuberechnung wert, 2026 schon); Anmerkungen 1 und 2 des RIS zu § 41 Abs 4. @key p41/abs4/satz7 -/
theorem freigrenze_2026_2027 :
    neuberechnung Sonderzahlungen.werte2026 265000 250000 ≠ .keineNeuberechnung ∧
    neuberechnung Sonderzahlungen.werte2027 265000 250000 = .keineNeuberechnung := by
  decide

end AustrianLawLean.EStG.Veranlagung
