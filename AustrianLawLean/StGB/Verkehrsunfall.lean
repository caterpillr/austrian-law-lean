import AustrianLawLean.StGB.FahrlaessigeToetung
import AustrianLawLean.StVO.Alkohol
import AustrianLawLean.KHVG.Obliegenheit

/-!
# Verkehrsunfall mit Todesfolge: Vertrauensgrundsatz, Alkohol, Entziehung, Regress (§§ 80, 81 StGB, § 3 StVO)

Fassung: RIS, geltende Fassung vom 6. Dezember 2026, CC BY 4.0. Zitiert werden:
* StVO 1960 (Gesetzesnummer 10011336): § 3 (`NOR40128455`), § 5 (`NOR40276965`), § 99 (`NOR40280099`)
* FSG (Gesetzesnummer 10012723): § 7 (`NOR40236370`), § 25 (`NOR40063414`), § 26 (`NOR40277412`)

Das Modul verbindet `StGB.FahrlaessigeToetung` (die Strafbarkeit) mit dem Verkehrsrecht (`StVO.Alkohol`,
`FSG.Entziehung`) und dem Kraftfahrzeug-Haftpflichtversicherungsrecht (`KHVG.Obliegenheit`).

**§ 3 StVO (Vertrauensgrundsatz).** „(1) Die Teilnahme am Straßenverkehr erfordert ständige Vorsicht und
gegenseitige Rücksichtnahme; dessen ungeachtet darf jeder Straßenbenützer vertrauen, dass andere Personen die
für die Benützung der Straße maßgeblichen Rechtsvorschriften befolgen, außer er müsste annehmen, dass es sich
um Kinder, Menschen mit Sehbehinderung mit weißem Stock oder gelber Armbinde, Menschen mit offensichtlicher
körperlicher Beeinträchtigung oder um Personen handelt, aus deren augenfälligem Gehaben geschlossen werden
muss, dass sie unfähig sind, die Gefahren des Straßenverkehrs einzusehen oder sich dieser Einsicht gemäß zu
verhalten. (2) Der Lenker eines Fahrzeuges hat sich gegenüber Personen, gegenüber denen der Vertrauensgrundsatz
gemäß Abs. 1 nicht gilt, insbesondere durch Verminderung der Fahrgeschwindigkeit und durch Bremsbereitschaft so
zu verhalten, daß eine Gefährdung dieser Personen ausgeschlossen ist.“

**§ 5 StVO (Auszug).** „(1) Wer sich in einem durch Alkohol oder Suchtgift beeinträchtigten Zustand befindet,
darf ein Fahrzeug weder lenken noch in Betrieb nehmen. Bei einem Alkoholgehalt des Blutes von 0,8 g/l (0,8
Promille) oder darüber oder bei einem Alkoholgehalt der Atemluft von 0,4 mg/l oder darüber gilt der Zustand
einer Person jedenfalls als von Alkohol beeinträchtigt. (1a) Werden in anderen Gesetzen an die Beeinträchtigung
durch Alkohol oder an das Vorliegen eines die Zurechnungsfähigkeit nicht ausschließenden Rauschzustandes
zivilrechtliche Rechtswirkungen oder Auswirkungen im Bereich des gerichtlichen Strafrechts geknüpft, so treten
diese nur in den Fällen des Abs. 1 oder beim dritten oder häufigeren Verstoß innerhalb eines Zeitraumes von
zwölf Monaten ab dem ersten Verstoß gegen § 14 Abs. 8 FSG, BGBl. I Nr. 120/1997, ein.“

**§ 99 Abs 6 lit c StVO.** „Eine Verwaltungsübertretung liegt nicht vor, […] c) wenn eine Tat nach diesem
Bundesgesetz oder nach den §§ 37 und 37a FSG den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
strafbaren Handlung verwirklicht,“

**§ 7 FSG (Auszug).** „(3) Als bestimmte Tatsache im Sinn des Abs. 1 hat insbesondere zu gelten, wenn jemand: 1.
ein Kraftfahrzeug gelenkt oder in Betrieb genommen und hiebei eine Übertretung gemäß § 99 Abs. 1 bis 1b StVO
1960 begangen hat, auch wenn die Tat nach § 83 Sicherheitspolizeigesetz – SPG, BGBl. Nr. 566/1991, zu
beurteilen ist; 2. beim Lenken eines Kraftfahrzeuges in einem durch Alkohol oder Suchtmittel beeinträchtigten
Zustand auch einen Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung
verwirklicht hat und diese Tat daher auf Grund des § 99 Abs. 6 lit. c StVO 1960 nicht als Verwaltungsübertretung
zu ahnden ist;“ Z 9 nennt unter den Straftaten gegen Leib und Leben nur „§§ 75, 76, 84 bis 87 StGB oder
wiederholt gemäß dem § 83 StGB“, nicht die §§ 80, 81.

**§ 25 Abs 3 FSG (Satz 1).** „Bei einer Entziehung wegen mangelnder Verkehrszuverlässigkeit (§ 7) ist eine
Entziehungsdauer von mindestens 3 Monaten festzusetzen.“

**§ 26 Abs 2 FSG (Auszug).** „Wird beim Lenken oder Inbetriebnehmen eines Kraftfahrzeuges 1. erstmalig ein
Delikt gemäß § 99 Abs. 1 StVO 1960 begangen, so ist die Lenkberechtigung auf die Dauer von mindestens sechs
Monaten zu entziehen,“

**Fassungen.** Die zitierten Normen sind im RIS in der geltenden Fassung abgefragt; eine künftige Fassung nach
dem 6. Dezember 2026 ist nicht bekannt (RIS-Abfrage zum 1. 7. 2027 nur für §§ 80, 81 StGB, siehe
`StGB.FahrlaessigeToetung`).

## Rechtsprechung

Abgefragt mit `ris.py judikatur`: OGH (Justiz) „StVO §3“ (212 Treffer), „StGB §81“ (130), VwGH
„FSG 1997 §7 Abs3“ (391) und „FSG 1997 §7 Abs3 Z2“ (4). Rechtssätze im RIS selbst gelesen.

* **Vertrauensgrundsatz entfällt, wenn das Fehlverhalten rechtzeitig erkennbar ist (OGH RS0073173,
  `ECLI:AT:OGH0002:1972:RS0073173`; erste Entscheidung 11 Os 56/72, 17. 5. 1972, zuletzt 2 Ob 32/25g, 29. 4. 2025):**
  „Der Vertrauensgrundsatz kommt demjenigen nicht zugute, der das unrichtige oder zumindest verkehrsbedenkliche
  Verhalten des anderen bereits in einem Zeitpunkt erkennen kann, in dem für ihn noch eine zumutbare Reaktion
  möglich war (vgl Lotheissen in ZVR 1962,337 ff; ZVR 1966/174), der eine solche Reaktionshandlung aber
  unterlässt.“ Das ist eine **Präzisierung**: § 3 Abs 1 StVO (`NOR40128455`) nimmt das Vertrauen nur dem, der
  „annehmen“ „müsste“, dass es sich um Kinder oder die anderen genannten Personen handelt („außer er müsste
  annehmen, dass es sich um Kinder, […] oder um Personen handelt, aus deren augenfälligem Gehaben geschlossen
  werden muss, dass sie unfähig sind, die Gefahren des Straßenverkehrs einzusehen“). Wann man „annehmen
  müsste“, sagt das Gesetz nicht; der OGH nennt den Fall des rechtzeitig erkennbaren Fehlverhaltens. Das Modell
  wendet beide Grenzen an (`vertrauen`); `vertrauen_wortlaut_gegen_rspr` zeigt an einem gewöhnlichen Fußgänger,
  dessen Verstoß rechtzeitig erkennbar war, was die Präzisierung ausmacht, und `vertrauen_enger_als_wortlaut`,
  dass sie das Vertrauen nur einengt.
* **Kein Vorwurf bei Nichtvorhersehbarkeit (OGH RS0073181, `ECLI:AT:OGH0002:1966:RS0073181`; 11 Os 123/66,
  17. 11. 1966, zuletzt 2 Ob 208/22k, 22. 11. 2022):** „Insolange ein bestimmtes verkehrswidriges Verhalten eines
  anderen Verkehrsteilnehmers für den Täter nicht vorhersehbar ist, kann ihm daraus, dass er ein solches Verhalten
  des anderen bei seiner eigenen Fahrweise nicht in Rechnung stellte, kein Vorwurf gemacht werden.“ (Bestätigung
  und Ausformung des Wortlauts; im Modell steckt das in `vertrauen`.)
* **Vertrauensgrundsatz und erlaubtes Risiko (OGH RS0114575, 11 Os 57/00, 1. 8. 2000, und 12 Os 99/07m,
  27. 9. 2007):** Ein Pkw-Lenker, der im Ortsgebiet mit 48 km/h an einem im Haltestellenbereich stehenden Omnibus
  mit 1,5 m Seitenabstand vorbeifährt und ein hervorkommendes zwölfjähriges Kind verletzt, handelt „im Rahmen des
  erlaubten Risikos und damit objektiv nicht sorgfaltswidrig“, sofern die sonstigen Umstände keine geringere
  Geschwindigkeit erfordern; „Dabei ist zu berücksichtigen, dass sich der Vertrauensgrundsatz nach § 3 StVO auch
  auf nicht wahrnehmbare Personen erstreckt und ein im Haltestellenbereich stehender Bus für sich allein keine
  unklare Verkehrssituation darstellt.“ Der Rechtssatz betrifft § 88; zu § 80 **Analogie**.
* **Grobe Fahrlässigkeit bei Geschwindigkeitsüberschreitung (OGH RS0135382, 12 Os 19/25y, 2. 4. 2025):** siehe
  `StGB.FahrlaessigeToetung`. Entscheidungstext Randnummer 12: „Auch auf Autobahnen muss die Geschwindigkeit so
  gewählt werden, dass das Fahrzeug beim Auftauchen eines Hindernisses rechtzeitig angehalten oder das Hindernis
  zumindest umfahren werden kann“ (es folgt der Verweis auf RS0074680 und RS0074750).
* **Rauschzustand im Straßenverkehr (OGH RS0092315, `ECLI:AT:OGH0002:1988:RS0092315`, 13 Os 67/88, 4. 8. 1988;
  zur Vorgängerbestimmung, „§ 81 Z 2 StGB“):** „§ 81 Z 2 StGB stellt nur auf einen die Zurechnungsfähigkeit nicht
  ausschließenden Rauschzustand ab, der zufolge der Bestimmung des § 5 Abs 1 StVO jedenfalls bei Vorliegen eines
  Blutalkoholgehalts von mindestens 0,8 Promille unwiderleglich vermutet wird (absolute Fahruntüchtigkeit).“ Die
  Rechtsprechung lässt Fahruntüchtigkeit auch bei geringerem Umfang zu (RS0092296: „Ein Rauschzustand liegt schon
  dann vor, wenn durch Genuß von Alkohol die Fahrtüchtigkeit derart beeinträchtigt ist, daß dies eine
  Gefahrenquelle bedeutet“); das Modell folgt § 5 Abs 1 und 1a StVO (`rauschNachStVO`, Anwendung auf Abs 2).
* **Verwaltungsübertretung und gerichtliche Tat (OGH RS0116747, `ECLI:AT:OGH0002:2002:RS0116747`; 15 Os 18/02,
  22. 8. 2002, zuletzt 15 Os 111/17p, 14. 3. 2018):** „Bei tateinheitlichem Zusammentreffen von Lenken eines
  Kraftfahrzeuges in einem durch Alkohol oder Suchtgift beeinträchtigten Zustand (§ 5 Abs 1 iVm § 99 Abs 1 lit b
  StVO) und der dadurch fahrlässig verschuldeten Tötung oder Körperverletzung (§ 81 Abs 1 Z 2 oder § 88 Abs 1
  und Abs 3 iVm § 81 Z 2 StGB) wird die Verwaltungsübertretung zufolge der in § 99 Abs 6 lit c StVO ausdrücklich
  statuierten Subsidiarität von der-somit nur scheinbar ideell konkurrierenden-strafbaren Handlung nach §§ 81
  oder 88 StGB verdrängt, sodass gesetzmäßig nur wegen des gerichtlichen Tatbestandes verurteilt und bestraft
  werden darf.“ (Bestätigung des Wortlauts von § 99 Abs 6 lit c, `verwaltungsstrafe_bei_gericht`.) Dazu EGMR
  (OGH RS0122564, `ECLI:AT:AUSL000:1995:RS0122564`): Eine Bestrafung „sowohl wegen § 81 Z 2 StGB als auch wegen
  § 5 StVO verstößt gegen das Doppelbestrafungsverbot nach Art 4 7.ZPMRK, da sich beide Entscheidungen auf
  dasselbe Verhalten des Beschwerdeführers stützen.“
* **Entziehung der Lenkberechtigung bei gerichtlich strafbarer Alkoholfahrt (VwGH Ra 2019/11/0061, 13. 6. 2022,
  Rechtssatz `ECLI:AT:VWGH:2022:RA2019110061.L03`):** „Wird beim Lenken eines Kraftfahrzeuges ein Verhalten gesetzt,
  welches ein Tatbild gemäß § 99 Abs. 1 bis 1b StVO 1960 verwirklicht, gelangt die in § 26 Abs. 2 FSG 1997 für ein
  solches Delikt normierte Mindestentziehungszeit auch dann zur Anwendung, wenn zufolge der Subsidiaritätsbestimmung
  des § 99 Abs. 6 lit. c StVO 1960 eine Verwaltungsübertretung nicht vorliegt.“ Und: „Es würde auch einen nicht erklärbaren Wertungswiderspruch
  bedeuten, wenn bei Begehung eines (nun) eine Verwaltungsübertretung gemäß § 99 Abs. 1 bis 1b StVO 1960
  verwirklichenden Alkoholdeliktes die Lenkberechtigung zumindest für den in § 26 Abs. 2 FSG 1997 vorgesehenen
  Zeitraum zu entziehen wäre, nicht aber in jenen Fällen, in welchen durch eine vergleichbare Tat auf Grund
  ihrer Folgen der Tatbestand einer gerichtlich strafbaren Handlung verwirklicht wird.“ Das ist eine
  **Präzisierung**: § 26 Abs 2 FSG (`NOR40277412`) knüpft an ein „Delikt gemäß § 99 Abs. 1 StVO 1960“, nicht an
  eine Verwaltungsübertretung; § 99 Abs 6 lit c (`NOR40280099`) sagt nur, dass eine Verwaltungsübertretung nicht
  vorliegt, nicht, dass kein Delikt vorliegt. Der Wortlaut sagt über die Entziehungsdauer bei
  Gerichtsdelikten nichts, der VwGH schließt die Lücke (`entziehungNachGerichtsdelikt`;
  `entziehung_wortlaut_gegen_vwgh` zeigt den Unterschied zur Lesart, ohne Verwaltungsübertretung gebe es kein Delikt und keine in § 26
  geregelte Dauer).

## Spannungen

Keine. Beide Entscheidungen oben füllen unbestimmte Begriffe des Gesetzes („Delikt“ in § 26 Abs 2 FSG,
„müsste annehmen“ in § 3 Abs 1 StVO) und widersprechen dem Wortlaut nicht (AGENTS.md 4.8).

## Befunde

* **Vertrauen entlastet nur ohne Erkennbarkeit (`vertrauen_wortlaut_gegen_rspr`, `vertrauen_enger_als_wortlaut`):**
  Wer auf das rechtmäßige Verhalten anderer vertraut, ist nicht sorgfaltswidrig, außer das Verhalten lag über dem
  erlaubten Risiko; Kinder und die anderen Personen des § 3 Abs 1 StVO, aber auch Personen mit rechtzeitig
  erkennbarem Fehlverhalten, nehmen dem Lenker das Vertrauen (OGH RS0073173).
* **Gegenüber Kindern ohne Vorkehrung sorgfaltswidrig (`kind_ohne_vorkehrung_sorgfaltswidrig`):** § 3 Abs 2
  StVO verlangt Geschwindigkeitsverminderung und Bremsbereitschaft; fehlen diese Vorkehrungen, ist das Verhalten
  im Modell sorgfaltswidrig, gleich wie schnell der Lenker war. Ob das die Schwelle zur groben Fahrlässigkeit
  erreicht, sagt dieses Modul nicht (`StGB.FahrlaessigeToetung`).
* **Eine gerichtlich strafbare Alkoholfahrt hat keine Verwaltungsstrafe neben sich
  (`verwaltungsstrafe_bei_gericht`):** § 99 Abs 6 lit c StVO; die Entziehung bleibt (VwGH Ra 2019/11/0061).
* **Alkoholfahrt mit Todesfolge: Entziehung mindestens drei Monate (`entziehung_mindestens_drei_monate`):**
  Auch beim mildesten Alkoholdelikt (0,8 bis 1,2 ‰, § 99 Abs 1b StVO) sind es mindestens drei Monate, wenn der
  Lenker einen Verkehrsunfall verschuldet hat (§ 26 Abs 1 Z 2 FSG); bei 1,6 ‰ und mehr mindestens sechs.
* **Nüchterne grob fahrlässige Tötung ist keine in § 7 Abs 3 FSG genannte bestimmte Tatsache
  (`nuechtern_keine_bestimmte_tatsache`):** Z 2 verlangt Alkohol oder Suchtmittel, Z 9 nennt die §§ 80, 81 nicht;
  die Verkehrszuverlässigkeit ist dann nach § 7 Abs 1 und 4 zu werten (das Modell liefert `none`, nicht „zuverlässig“).
* **Regress wegen Alkohol höchstens 11 000 Euro (`regress_hoechstens_11000`):** Die Leistungsfreiheit des Versicherers
  bei Alkoholfahrt ist je Verletzung mit 11 000 Euro, je Versicherungsfall insgesamt mit 22 000 Euro gedeckelt
  (§ 7 Abs 1 KHVG, `KHVG.Obliegenheit`), gleich wie hoch die Hinterbliebenen-Ansprüche sind. Die Ausnahme des
  § 7 Abs 2 (Absicht eines Vermögensvorteils, Anerkenntnis) liegt außerhalb des Modells von
  `KHVG/Obliegenheit`.

## Nicht modelliert

* Die Bewertung des erlaubten Risikos, der Erkennbarkeit des Fehlverhaltens und der Zumutbarkeit einer Reaktion
  (Parameter), andere Schutznormen des Straßenverkehrs (§ 20 StVO, Vorrang, Überholen), der Beweis der
  Fahruntüchtigkeit unter 0,8 Promille (RS0092296), Suchtmittel (nur Alkohol), die Entziehung nach § 24 Abs 1 Z 1
  FSG mit Prognose (nur Mindestdauer), begleitende Maßnahmen, Lenkverbote, die Wertung nach § 7 Abs 4 FSG.
* Der Anspruch der Hinterbliebenen gegen Halter und Versicherer (`EKHG.Haftung`, `KHVG.Direktanspruch`; im Fall 6.17
  verbunden), Schmerzengeld und Unterhaltsersatz (ABGB), Mitverschulden des Opfers (§ 7 EKHG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGB.Verkehrsunfall

open FahrlaessigeToetung StVO.Alkohol FSG.Entziehung

/-! ## Vertrauensgrundsatz (§ 3 StVO) -/

/-- Gegenüber wem der Lenker handelt, soweit § 3 Abs 1 StVO die Ausnahmen vom Vertrauensgrundsatz nennt:
    Der Lenker „müsste annehmen“, dass es sich um Kinder, Menschen mit Sehbehinderung (weißer Stock, gelbe
    Armbinde), Menschen mit offensichtlicher körperlicher Beeinträchtigung oder um Personen handelt, deren
    augenfälliges Gehaben auf Unfähigkeit schließen lässt, die Gefahren des Straßenverkehrs einzusehen. -/
inductive Gegenueber where
  | gewoehnlich
  | kind
  | sehbehindert
  | koerperlichBeeintraechtigt
  | einsichtsunfaehig
  deriving DecidableEq, Repr

/-- § 3 Abs 1 StVO, ohne die Präzisierung des OGH: Vertrauen darf jeder, außer gegenüber den im Gesetz genannten
    Personen. -/
def vertrauenWortlaut : Gegenueber → Bool
  | .gewoehnlich => true
  | _ => false

/-- § 3 Abs 1 StVO mit OGH RS0073173: Vertrauen darf, wer nicht gegenüber einer der genannten Personen handelt
    und das Fehlverhalten des anderen nicht rechtzeitig erkennen konnte (`erkennbar`: zu einem Zeitpunkt, in
    dem noch eine zumutbare Reaktion möglich war). -/
def vertrauen (g : Gegenueber) (erkennbar : Bool) : Bool :=
  vertrauenWortlaut g && !erkennbar

/-- Das Fahrverhalten des Täters aus Sicht des Vertrauensgrundsatzes. Erlaubtes Risiko, Erkennbarkeit und
    Vorkehrungen sind Wertungen und Parameter. -/
structure Fahrverhalten where
  gegenueber : Gegenueber := .gewoehnlich
  /-- OGH RS0073173: Das Fehlverhalten des anderen war rechtzeitig erkennbar. -/
  erkennbar : Bool := false
  /-- § 3 Abs 2 StVO beziehungsweise zumutbare Reaktion: Der Lenker hat Geschwindigkeit vermindert, war
      bremsbereit oder hat sonst rechtzeitig reagiert. -/
  vorkehrungen : Bool := false
  /-- Das eigene Verhalten überschreitet das erlaubte Risiko (OGH RS0114575; Wertung, Parameter). -/
  ueberErlaubtesRisiko : Bool := false
  deriving DecidableEq, Repr

/-- Objektive Sorgfaltswidrigkeit im Straßenverkehr: Das Verhalten überschreitet das erlaubte Risiko, oder der
    Lenker durfte nicht vertrauen und traf keine Vorkehrungen. Wer vertrauen durfte, ist nicht sorgfaltswidrig,
    soweit er im erlaubten Risiko blieb. -/
def sorgfaltswidrig (v : Fahrverhalten) : Bool :=
  v.ueberErlaubtesRisiko || (!vertrauen v.gegenueber v.erkennbar && !v.vorkehrungen)

/-- Der Sachverhalt für `StGB.FahrlaessigeToetung`: Die Sorgfaltswidrigkeit kommt aus dem Fahrverhalten
    (`ofBool (sorgfaltswidrig v)`); die übrigen drei Wertungen (`vorhersehbar`, `zurechenbar`,
    `befaehigtUndZumutbar`, § 6 Abs 1 StGB) gibt der Aufrufer ausdrücklich an (ohne Voreinstellung;
    `offen` heißt: nicht entschieden); `rausch` bleibt `keiner` (daher ist `taetigkeitVorhersehbar := offen`
    unerheblich), alle anderen Parameter bleiben bei ihren Voreinstellungen. **Annahme (AP 209c Gruppe 7):** Das Verhalten ist
    nicht „ungewöhnlich und auffallend sorgfaltswidrig“ im Sinn des § 6 Abs 3 StGB (`auffallendSorgfaltswidrig := nein`, also
    keine grobe Fahrlässigkeit); das stand früher still in der Voreinstellung `geradezuWahrscheinlich := false` und steht jetzt
    sichtbar da. -/
def zuSachverhalt (v : Fahrverhalten)
    (vorhersehbar zurechenbar befaehigt : Grundlagen.Wertung.Wertung) : Sachverhalt :=
  { sorgfaltswidrig := Grundlagen.Wertung.Wertung.ofBool (sorgfaltswidrig v),
    vorhersehbar := vorhersehbar,
    zurechenbar := zurechenbar,
    befaehigtUndZumutbar := befaehigt,
    auffallendSorgfaltswidrig := .nein }

/-- Befund: Die Lesart des OGH ist enger als der Wortlaut: Wer nach der Rechtsprechung vertrauen darf, darf
    es auch nach dem Wortlaut allein. -/
theorem vertrauen_enger_als_wortlaut (g : Gegenueber) (e : Bool) :
    vertrauen g e = true → vertrauenWortlaut g = true := by
  simp [vertrauen]
  intro h _; exact h

/-- Präzisierung (§ 3 Abs 1 StVO, OGH RS0073173): Ein gewöhnlicher Fußgänger, dessen Fehlverhalten rechtzeitig
    erkennbar war: Nach dem Wortlaut allein darf der Lenker vertrauen, nach der Rechtsprechung nicht. Bei
    Kindern darf er nach beiden nicht vertrauen; bei nicht erkennbarem Fehlverhalten darf er es nach beiden. -/
theorem vertrauen_wortlaut_gegen_rspr :
    vertrauenWortlaut .gewoehnlich = true ∧ vertrauen .gewoehnlich true = false ∧
    vertrauenWortlaut .kind = false ∧ vertrauen .kind false = false ∧
    vertrauen .gewoehnlich false = true := by
  decide

/-- Befund (§ 3 Abs 2 StVO): Gegenüber einem Kind ohne Vorkehrung (Geschwindigkeit vermindert, bremsbereit)
    ist das Verhalten sorgfaltswidrig; mit Vorkehrung und im erlaubten Risiko nicht. -/
theorem kind_ohne_vorkehrung_sorgfaltswidrig :
    sorgfaltswidrig { gegenueber := .kind } = true ∧
    sorgfaltswidrig { gegenueber := .kind, vorkehrungen := true } = false := by
  decide

/-- Befund (OGH RS0114575, RS0073181): Wer vertrauen darf und im erlaubten Risiko bleibt, ist nicht
    sorgfaltswidrig; damit führt der Sachverhalt in `StGB.FahrlaessigeToetung` zu „Fahrlässigkeit fehlt“,
    gleich wie die übrigen Wertungen (`vorhersehbar`, `zurechenbar`, `befaehigtUndZumutbar`) ausfallen. -/
theorem vertrauen_entlastet (v : Fahrverhalten) (vo z b : Grundlagen.Wertung.Wertung)
    (h : vertrauen v.gegenueber v.erkennbar = true) (hr : v.ueberErlaubtesRisiko = false) :
    sorgfaltswidrig v = false ∧ beurteile .ab2016 (zuSachverhalt v vo z b) = .fahrlaessigkeitFehlt := by
  have hs : sorgfaltswidrig v = false := by simp [sorgfaltswidrig, h, hr]
  refine ⟨hs, ?_⟩
  have hfw : (zuSachverhalt v vo z b).fahrlaessigW = .nein := by
    simp [zuSachverhalt, Sachverhalt.fahrlaessigW, hs, Grundlagen.Wertung.Wertung.ofBool,
      Grundlagen.Wertung.Wertung.und]
  have h0 : (zuSachverhalt v vo z b).tote ≠ 0 := by simp [zuSachverhalt]
  simp [beurteile, h0, hfw]

/-- Beispiele: Ein Lenker bleibt im erlaubten Risiko und sieht den Fußgänger nicht (kein Tod strafbar, § 80
    nicht erfüllt); derselbe Lenker bei rechtzeitig erkennbarem Fehlverhalten ohne Reaktion ist sorgfaltswidrig und
    leicht fahrlässig (§ 80 Abs 1), wenn Vorhersehbarkeit, Zurechenbarkeit sowie Befähigung und Zumutbarkeit
    mit `ja` angenommen sind. Bleibt eine dieser Wertungen `offen`, ist das Ergebnis im zweiten und dritten Fall
    `fahrlaessigkeitOffen`; im ersten und vierten Fall steht `fahrlaessigkeitFehlt` schon bei dreimal `offen`
    fest (AP 177). -/
theorem beispiele_vertrauen :
    beurteile .ab2016 (zuSachverhalt {} .ja .ja .ja) = .fahrlaessigkeitFehlt ∧
    beurteile .ab2016 (zuSachverhalt { erkennbar := true } .ja .ja .ja) = .norm .n80Abs1 ∧
    beurteile .ab2016 (zuSachverhalt { gegenueber := .kind } .ja .ja .ja) = .norm .n80Abs1 ∧
    beurteile .ab2016 (zuSachverhalt { gegenueber := .kind, vorkehrungen := true } .ja .ja .ja) = .fahrlaessigkeitFehlt ∧
    beurteile .ab2016 (zuSachverhalt {} .offen .offen .offen) = .fahrlaessigkeitFehlt ∧
    beurteile .ab2016 (zuSachverhalt { erkennbar := true } .offen .offen .offen) = .fahrlaessigkeitOffen ∧
    beurteile .ab2016 (zuSachverhalt { gegenueber := .kind } .ja .ja .offen) = .fahrlaessigkeitOffen ∧
    beurteile .ab2016 (zuSachverhalt { gegenueber := .kind, vorkehrungen := true } .offen .offen .offen)
      = .fahrlaessigkeitFehlt := by
  decide

/-! ## Alkohol: Rauschzustand, Verwaltungsstrafe, Entziehung -/

/-- § 5 Abs 1 und 1a StVO, Anwendung auf § 81 Abs 2 StGB: Der Rauschzustand, an den das gerichtliche Strafrecht
    anknüpft, liegt nur im Fall des Abs 1 vor (Stufe 1b oder höher, das heißt 0,8 Promille oder mehr
    beziehungsweise sonstige Beeinträchtigung) oder beim dritten oder häufigeren Verstoß gegen § 14 Abs 8 FSG
    binnen zwölf Monaten (`dritterVerstoss14Abs8`). Gemessen wird nach `StVO.Alkohol.stufe`;
    `berauscht` heißt hier: Rauschzustand, der die Zurechnungsfähigkeit nicht ausschließt. -/
def rauschNachStVO (l : Lenker) (m : Messung) (dritterVerstoss14Abs8 : Bool := false) : Rausch :=
  if 3 ≤ (stufe l m).rang || dritterVerstoss14Abs8 then .berauscht else .keiner

/-- Ergebnis zur Verwaltungsstrafe neben einer gerichtlich strafbaren Alkoholfahrt. -/
inductive VerwStrafe where
  /-- § 99 Abs 6 lit c StVO: Eine Verwaltungsübertretung liegt nicht vor. -/
  | entfaelltNach99Abs6litc
  /-- Es gilt die Sanktion nach `StVO.Alkohol.sanktion`. -/
  | sanktion (s : Sanktion)
  deriving DecidableEq, Repr

/-- § 99 Abs 6 lit c StVO: Verwirklicht die Tat auch eine gerichtlich strafbare Handlung, liegt keine
    Verwaltungsübertretung vor; sonst gilt die Sanktion der Stufe. -/
def verwaltungsstrafe (l : Lenker) (m : Messung) (gerichtlichStrafbar : Bool) : VerwStrafe :=
  if gerichtlichStrafbar then .entfaelltNach99Abs6litc else .sanktion (sanktion l m)

/-- Befund (§ 99 Abs 6 lit c StVO, OGH RS0116747): Neben einer gerichtlich strafbaren Alkoholfahrt gibt es nie
    eine Verwaltungsstrafe. -/
theorem verwaltungsstrafe_bei_gericht (l : Lenker) (m : Messung) :
    verwaltungsstrafe l m true = .entfaelltNach99Abs6litc := by
  simp [verwaltungsstrafe]

/-- § 7 Abs 3 Z 2 FSG: Bestimmte Tatsache ist, beim Lenken in einem durch Alkohol oder Suchtmittel
    beeinträchtigten Zustand auch einen Tatbestand einer gerichtlich strafbaren Handlung zu verwirklichen. -/
def bestimmteTatsacheZ2 (beeintraechtigt gerichtlichStrafbar : Bool) : Bool :=
  beeintraechtigt && gerichtlichStrafbar

/-- Nur Wortlaut (§ 26 Abs 2 FSG „Delikt gemäß § 99 Abs. 1 StVO“, kein Delikt ohne Verwaltungsübertretung):
    Ist die Tat gerichtlich strafbar, gibt es nach § 26 keine Dauer (`nichtIn26Geregelt`, dann gilt die
    allgemeine Regel des § 25 FSG, nicht modelliert). -/
def entziehungWortlaut (s : Stufe) (v : Vorgeschichte) (b : Begleitumstaende) (gerichtlichStrafbar : Bool) :
    EntziehungsDauer :=
  match s.delikt? with
  | some d => if gerichtlichStrafbar then .nichtIn26Geregelt else entziehungsdauer d v b
  | none => .nichtIn26Geregelt

/-- Entziehungsdauer nach § 26 FSG auch bei gerichtlich strafbarer Tat (VwGH Ra 2019/11/0061). Für Stufen
    unter § 99 Abs 1b StVO gibt es keine Dauer nach § 26 (`nichtIn26Geregelt`). -/
def entziehungNachGerichtsdelikt (s : Stufe) (v : Vorgeschichte) (b : Begleitumstaende) : EntziehungsDauer :=
  match s.delikt? with
  | some d => entziehungsdauer d v b
  | none => .nichtIn26Geregelt

/-- Präzisierung (VwGH Ra 2019/11/0061): Bei 1,7 ‰ und gerichtlicher Verurteilung gibt der bloße Wortlaut keine in
    § 26 geregelte Dauer, der VwGH mindestens sechs Monate; ohne gerichtliche Strafbarkeit stimmen beide
    überein. -/
theorem entziehung_wortlaut_gegen_vwgh :
    entziehungWortlaut .stvo99Abs1 {} {} true = .nichtIn26Geregelt ∧
    entziehungNachGerichtsdelikt .stvo99Abs1 {} {} = .mindestens 6 ∧
    entziehungWortlaut .stvo99Abs1 {} {} false = entziehungNachGerichtsdelikt .stvo99Abs1 {} {} := by
  decide

/-- Befund (§ 26 Abs 1 Z 2, Abs 2 FSG, § 25 Abs 3 FSG): Hat der Lenker einen Verkehrsunfall verschuldet
    und gilt § 26 überhaupt (keine Klasse C oder D, keine frühere Übertretung nach § 7 Abs 3 Z 1 und 2 bei
    Stufe 1b), so beträgt die Mindestentziehung beim mildesten Alkoholdelikt drei Monate, bei § 99 Abs 1a vier,
    bei § 99 Abs 1 sechs Monate. -/
theorem entziehung_mindestens_drei_monate :
    entziehungNachGerichtsdelikt .stvo99Abs1b {} { unfallVerschuldet := true } = .mindestens 3 ∧
    entziehungNachGerichtsdelikt .stvo99Abs1a {} { unfallVerschuldet := true } = .mindestens 4 ∧
    entziehungNachGerichtsdelikt .stvo99Abs1 {} { unfallVerschuldet := true } = .mindestens 6 ∧
    entziehungNachGerichtsdelikt .fsg14Abs8 {} { unfallVerschuldet := true } = .nichtIn26Geregelt := by
  decide

/-- Mindestdauer der Entziehung wegen mangelnder Verkehrszuverlässigkeit (§ 25 Abs 3 Satz 1 FSG: mindestens
    drei Monate), wenn eine bestimmte Tatsache nach § 7 Abs 3 vorliegt; die verlängernde Prognose der Behörde
    (`prognoseMonate`) ist Parameter. `none` heißt: Das Modell weiß nicht, ob verkehrsunzuverlässig, weil keine
    in § 7 Abs 3 genannte Tatsache vorliegt (Wertung nach § 7 Abs 1 und 4). -/
def entziehungMonate (bestimmteTatsache : Bool) (prognoseMonate : Nat) : Option Nat :=
  if bestimmteTatsache then ausgesprocheneDauer (.mindestens 3) prognoseMonate else none

/-- Befund (§ 25 Abs 3 FSG): Bei einer bestimmten Tatsache werden immer mindestens drei Monate entzogen. -/
theorem entziehung_mindestens_drei (b : Bool) (p n : Nat) (h : entziehungMonate b p = some n) : 3 ≤ n := by
  unfold entziehungMonate at h
  by_cases hb : b = true
  · simp [hb, ausgesprocheneDauer] at h
    omega
  · simp [hb] at h

/-- Befund (§ 7 Abs 3 Z 2 FSG): Ohne Alkohol oder Suchtmittel ist die grob fahrlässige Tötung keine in Z 2
    genannte bestimmte Tatsache; mit Alkohol und gerichtlicher Strafbarkeit schon. -/
theorem nuechtern_keine_bestimmte_tatsache :
    bestimmteTatsacheZ2 false true = false ∧ bestimmteTatsacheZ2 true true = true ∧
    bestimmteTatsacheZ2 true false = false ∧
    entziehungMonate (bestimmteTatsacheZ2 false true) 12 = none ∧
    entziehungMonate (bestimmteTatsacheZ2 true true) 12 = some 12 ∧
    entziehungMonate (bestimmteTatsacheZ2 true true) 1 = some 3 := by
  decide

/-! ## Der Rauschzustand im Modell und der Anschluss an § 81 Abs 2 -/

/-- Befund (§ 5 Abs 1 und 1a StVO): Bis unter 0,8 ‰ ohne sonstige Beeinträchtigung liegt kein
    Rauschzustand im Sinn des Modells vor (außer beim dritten Verstoß gegen § 14 Abs 8 FSG binnen zwölf Monaten);
    ab 0,8 ‰ liegt er vor. -/
theorem rausch_nach_stvo_beispiele :
    rauschNachStVO {} (.blut 79) = .keiner ∧
    rauschNachStVO {} (.blut 80) = .berauscht ∧
    rauschNachStVO {} (.blut 79) true = .berauscht ∧
    rauschNachStVO { sonstBeeintraechtigt := true } (.blut 40) = .berauscht ∧
    rauschNachStVO {} (.atemluft 40) = .berauscht ∧
    rauschNachStVO {} (.atemluft 39) = .keiner := by
  decide

/-- Befund: Mit 1,3 ‰ und vorhersehbar bevorstehender Autofahrt (`taetigkeitVorhersehbar := ja`) führt eine
    leicht fahrlässige Tötung (angenommen als Wertungen `ja`: `sorgfaltswidrig`, `vorhersehbar`,
    `zurechenbar`, `befaehigtUndZumutbar`; ausdrücklich nicht grob: `auffallendSorgfaltswidrig := nein`) zu § 81 Abs 2 (bis 3 Jahre); bleibt `taetigkeitVorhersehbar`
    offen, ergibt sich `rauschQualifikationOffen .n80Abs1`. Mit 0,7 ‰ bei sonst gleichen Umständen gilt
    § 80 Abs 1 (bis 1 Jahr). -/
theorem alkohol_hebt_strafrahmen :
    let sv (m : Messung) : Sachverhalt :=
      { sorgfaltswidrig := .ja, vorhersehbar := .ja, zurechenbar := .ja, befaehigtUndZumutbar := .ja,
        auffallendSorgfaltswidrig := .nein, rausch := rauschNachStVO {} m, taetigkeitVorhersehbar := .ja }
    beurteile .ab2016 (sv (.blut 130)) = .norm .n81Abs2 ∧
    beurteile .ab2016 { sv (.blut 130) with taetigkeitVorhersehbar := .offen }
      = .rauschQualifikationOffen .n80Abs1 ∧
    beurteile .ab2016 (sv (.blut 70)) = .norm .n80Abs1 := by
  decide

/-! ## Regress des Haftpflichtversicherers (§ 5 Abs 1 Z 5, Abs 4, § 7 Abs 1 KHVG) -/

/-- Leistungsfreiheit des Versicherers bei Alkoholfahrt (§ 5 Abs 1 Z 5, § 7 Abs 1 KHVG): `pruefe` aus
    `KHVG.Obliegenheit` mit der Art „Alkohol oder Suchtgift“. `festgestellt`: eine rechtskräftige
    verwaltungsbehördliche oder gerichtliche Entscheidung stellt die Beeinträchtigung fest (§ 5 Abs 4). -/
def regressWegenAlkohol (festgestellt : Bool) (v : VersVG.Obliegenheit.Verletzung) (entschaedigung : Nat) :
    KHVG.Obliegenheit.Ergebnis :=
  KHVG.Obliegenheit.pruefe .alkoholSuchtgift festgestellt v entschaedigung

/-- Befund (§ 7 Abs 1 KHVG): Der Regress des Versicherers wegen Alkohol ist im Modell nie höher als 11 000 Euro
    je Verletzung, gleich wie hoch die Entschädigung ist, und ohne Feststellung gibt es keine Leistungsfreiheit. -/
theorem regress_hoechstens_11000 (v : VersVG.Obliegenheit.Verletzung) (e : Nat) :
    regressWegenAlkohol false v e = .keineLeistungsfreiheit ∧
    (∀ n, regressWegenAlkohol true v e = .leistungsfreiBis n → n ≤ 1100000) ∧
    (∀ n, regressWegenAlkohol true v e = .teilweiseBis n → n ≤ 1100000) := by
  refine ⟨?_, ?_, ?_⟩
  · simp [regressWegenAlkohol, KHVG.Obliegenheit.pruefe, KHVG.Obliegenheit.beruftSich]
  · intro n hn
    exact (KHVG.Obliegenheit.pruefe_gedeckelt .alkoholSuchtgift true v e none n (Or.inl hn)).1
  · intro n hn
    exact (KHVG.Obliegenheit.pruefe_gedeckelt .alkoholSuchtgift true v e none n (Or.inr hn)).1

end AustrianLawLean.StGB.Verkehrsunfall
