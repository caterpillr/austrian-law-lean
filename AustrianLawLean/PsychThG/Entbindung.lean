import AustrianLawLean.ABGB.KindEinwilligung
import AustrianLawLean.PsychThG.Pflichten
import AustrianLawLean.PsychG.Berufspflichten

/-!
# Verschwiegenheit in der Psychotherapie: Entbindung und Ausnahmen (§ 45 Abs 1 bis 4, 7 und 8 PThG 2024)

Fassung: RIS, geltende Fassung am 27. Dezember 2026. Psychotherapiegesetz 2024 (PThG 2024), BGBl. I Nr. 49/2024, Gesetzesnummer
`20012578`, § 45 (`NOR40261816`). Allgemeines bürgerliches Gesetzbuch: § 173 (`NOR40192988`), § 250 (`NOR40193056`).

Zitate (am 27. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 45 Abs 1 PThG 2024:** „sind zur Verschwiegenheitspflicht über alle ihnen in Ausübung ihres Berufes oder im Rahmen der
  psychotherapeutischen Leistung anvertrauten oder bekannt gewordenen Geheimnisse verpflichtet. Dies gilt über den Tod der bzw. des
  Berufsangehörigen sowie der Patientin bzw. des Patienten hinaus.“
* **§ 45 Abs 2 PThG 2024:** „sind über die gesetzliche Verpflichtung zur Verschwiegenheit zu belehren. Dies ist schriftlich zu
  dokumentieren.“
* **§ 45 Abs 3 PThG 2024:** „ist als höchstpersönliches Recht nur durch die entscheidungsfähige Patientin bzw. den
  entscheidungsfähigen Patienten zulässig. Ist die Patientin bzw. der Patient nicht entscheidungsfähig, so kann ihre bzw. seine
  gesetzliche Vertretung unter den Voraussetzungen des § 250 ABGB von der Verschwiegenheit entbinden. Nach dem Tod kann eine
  Rechtsnachfolgerin bzw. ein Rechtsnachfolger von der Verschwiegenheitspflicht entbinden, soweit von der Erbschaft erfasste
  vermögensrechtliche Interessen betroffen sind, oder nur dadurch der Letze Wille der Patientin bzw. des Patienten durchgesetzt
  werden kann.“
* **§ 45 Abs 4 PThG 2024:** „Die Verschwiegenheitspflicht besteht nicht, soweit Berufsangehörige 1. der Anzeigepflicht gemäß
  Abs. 5 oder 2. der Mitteilungspflicht gemäß § 37 Bundes-Kinder- und Jugendhilfegesetz 2013 – B-KJHG 2013, BGBl. I Nr. 69/2013,
  nachkommen.“
* **§ 45 Abs 7 PThG 2024:** „im Zusammenhang mit Informationen und Tatsachen, die Thema der Begutachtung sind, wenn die zu
  begutachtende Person über diesen Umstand von der bzw. dem Berufsangehörigen vor der Begutachtung aufgeklärt worden ist und
  diese bzw. dieser der Begutachtung zugestimmt hat.“
* **§ 45 Abs 8 PThG 2024:** „darf in diesem Fall Berufsgeheimnisse im unbedingt notwendigen Ausmaß gegenüber der Behörde oder dem
  Gericht preisgeben.“
* **§ 250 Abs 1 Z 2 ABGB:** „die vertretene Person nicht entscheidungsfähig ist“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 45 gilt seit 1. Jänner 2025 (§ 67 Abs 1); die Funktionen mit `stichtag` geben für frühere Tage `none`. Davor galt § 15
Psychotherapiegesetz BGBl. Nr. 361/1990 (in der am 31. Dezember 2024 geltenden Fassung `NOR40218040`): Dessen Abs 2 ließ die
Entbindung nur durch den entscheidungsfähigen Patienten zu, ohne Vertretung und ohne Rechtsnachfolger. Die frühere Rechtslage ist nicht
modelliert. Ob eine Entbindungserklärung von vor 2025 für spätere Aussagen wirkt, regelt das Gesetz nicht.

§§ 40 bis 50 PThG 2024 sind auf Personen in Fachausbildung unter Lehrsupervision sinngemäß anzuwenden (§ 17 Abs 3 Satz 2, ab 1. Oktober 2026, § 67 Abs 2,
`NOR40261788`); was hier für Berufsangehörige steht, gilt sinngemäß für sie.

## Rechtsprechung

* **OGH RS0122553** (4 Ob 228/04i; 6 Ob 128/07b, ECLI:AT:OGH0002:2004:RS0122553): »Solange der Zeuge von seiner
  Verschwiegenheitspflicht nicht gültig entbunden wurde, trifft ihn die Pflicht zur Aussageverweigerung.« Ergangen zu
  § 321 Abs 1 Z 3 ZPO, nicht zum PThG.
* **OGH RS0122813** (4 Ob 228/04i; 4 Ob 138/16x, ECLI:AT:OGH0002:2004:RS0122813): Bei höchstpersönlichen Umständen kann die
  Entbindung »weder vom Gericht gemäß § 367 EO substituiert, noch durch Vertreter, Erben oder einen Nachlasskurator des
  Verstorbenen erteilt werden«, bei vermögensrechtlichen Interessen hingegen durch gewillkürte Vertreter. Ergangen zur ZPO; § 45 Abs 3
  Sätze 2 und 3 ordnen für die Psychotherapie ausdrücklich anderes an.

Abgefragt am 27. Dezember 2026 beim OGH (Justiz) und beim VwGH zu ‚PsychotherapieG §15‘ und ‚§14‘ (Vorgänger) und in den
Entscheidungstexten zu ‚Psychotherapeut UND Verschwiegenheit UND Entbindung‘: zu § 45 PThG 2024 keine Entscheidung.

## Befunde

* **Seit 2025 können neben der Patientin auch Vertretung und Rechtsnachfolger entbinden** (§ 45 Abs 3 Sätze 2 und 3). Das
  Psychologengesetz 2013 kennt in § 37 Abs 2 nur die entscheidungsfähige Patientin (`vertretung_pthg_und_psychologengesetz`).
* **Der Rechtsnachfolger entbindet nur für Vermögensinteressen der Erbschaft oder zur Durchsetzung des letzten Willens**
  (`rechtsnachfolger_nur_zwei_gruende`).
* **Die Entbindung durch die Vertretung setzt voraus, dass die Patientin nicht entscheidungsfähig ist**
  (`vertretung_bei_faehigkeit_nie`).

## Lesarten

* **Wahlweise Anzeige (§ 45 Abs 6 letzter Satz):** Kann die Anzeige nach Abs 5 Z 2 unterbleiben, darf trotzdem angezeigt werden,
  ohne die Verschwiegenheit zu verletzen (`anzeigeWahlweise`). Der Text sagt das nicht ausdrücklich.
* **Entbindung für den Todesfall:** siehe Spannungen.

## Spannungen

### Die Materialien schließen eine Entbindung durch die Vertretung aus, der Gesetzestext erlaubt sie
**Art:** Materialien

**Wortlaut:** § 45 Abs 3 Satz 2 PThG 2024 (`NOR40261816`): „so kann ihre bzw. seine gesetzliche Vertretung unter den
Voraussetzungen des § 250 ABGB von der Verschwiegenheit entbinden“.

**Materialien:** ErläutRV 2503 BlgNR 27. GP, Zu § 45: ‚Da es sich bei der Entbindung von der Verschwiegenheitspflicht um ein
höchstpersönliches Recht handelt, kann diese nicht von der bzw. dem gesetzlichen Vertreter:in oder von der bzw. dem
Erwachsenenvertreter:in ersetzt werden.‘ Die Regierungsvorlage enthielt Satz 2 bereits in derselben Fassung.

**Modell:** Für volljährige, nicht entscheidungsfähige Personen folgt `entbindung` dem Wortlaut. Für die Obsorgeberechtigten
Minderjähriger, auf die § 250 ABGB (Vorsorgebevollmächtigte, Erwachsenenvertreter) nicht zugeschnitten ist und zu denen die
Materialien am deutlichsten sprechen, gibt das Modell `offen`.

### Die Materialien nennen benannte auskunftsberechtigte Personen, § 43 Abs 2 nur die Vertretung
**Art:** Materialien

**Wortlaut:** § 43 Abs 2 PThG 2024 (`NOR40261814`): „der gesetzlichen Vertreterin bzw. dem gesetzlichen Vertreter der Patientin
bzw. des Patienten über deren bzw. dessen Verlangen“.

**Materialien:** ErläutRV 2503 BlgNR 27. GP, Zu § 45, verweisen auf die Pflicht, ‚auch einer bzw. einem gesetzlichen Vertreter:in
der behandelten oder betreuten Person sowie Personen, die von der behandelten oder betreuten Person als auskunftsberechtigt benannt
worden sind, grundsätzlich alle Auskünfte über die Behandlung zu erteilen‘.

Der folgende Satz schränkt ein: ‚Diese Auskunftspflicht ist allerdings insbesondere auf Art, Umfang und Entgelt, nicht aber auf
Geheimnisse der Behandlung oder Betreuung, reduziert.‘

**Modell:** `AustrianLawLean.PsychThG.Einwilligung.auskunft` gibt für eine benannte Person `none` und für Geheimnisse an die
Vertretung `nein`.

### Eine Entbindung für den Todesfall kennen nur die Materialien
**Art:** Materialien

**Wortlaut:** § 45 Abs 3 Satz 3 PThG 2024 (`NOR40261816`): „Nach dem Tod kann eine Rechtsnachfolgerin bzw. ein Rechtsnachfolger von
der Verschwiegenheitspflicht entbinden“. Von einer Erklärung der Patientin zu Lebzeiten für den Todesfall sagt der Absatz nichts.

**Materialien:** ErläutRV 2503 BlgNR 27. GP, Zu § 45: ‚es sei denn, die bzw. der Patient:in hat die bzw. den Berufsangehörige:n
noch zu Lebzeiten ausdrücklich und nachweislich von der Verschwiegenheitspflicht für den Fall des Ablebens gültig entbunden.‘
Ohne eine solche Erklärung soll nach den Materialien zu prüfen sein, ‚ob nach dem Tod der Patientin bzw. des Patienten das
Geheimhaltungsinteresse erloschen ist oder weiterbesteht‘, obwohl Abs 1 die Pflicht über den Tod hinaus anordnet.

**Modell:** Für eine verstorbene Patientin, die für den Todesfall erklärt hat, gibt `entbindung` `offen`, ohne diese Erklärung
`nein`. Die Abwägung nach dem Tod, die nur die Materialien nennen, rechnet das Modell nicht.

## Nicht modelliert

* Die Aussageverweigerung vor Gericht: Nach § 157 Abs 1 Z 3 StPO (`NOR40181042`) dürfen ‚Psychotherapeuten‘ im Strafverfahren über
  das in dieser Eigenschaft Bekanntgewordene die Aussage verweigern, nach den Materialien auch nach gültiger Entbindung
  (`StPO.RollenAussageverweigerung.aussagerecht157`, Gruppe `psychosozial`). Im Zivilverfahren trägt § 321 Abs 1 Z 3 ZPO
  (`NOR40192652`) die Weigerung, solange nicht gültig entbunden wurde; dieser Tatbestand ist nur für die Rechtsberufe in
  `RAO.Verschwiegenheit` gerechnet, nicht für die Psychotherapie.
* Was ein Geheimnis ist, sagt § 4 Abs 1 Z 6 PThG 2024 (`NOR40261775`): wahre oder unwahre Informationen, nur einem begrenzten Kreis
  bekannt, mit natürlichem Interesse an der Geheimhaltung, dazu Informationen aus der Sphäre Dritter. Diese Merkmale sind Wertungen
  und nicht modelliert; das Modell geht davon aus, dass ein Geheimnis vorliegt, und entscheidet nichts über Geheimnisse Dritter (die
  Entbindung durch die Patientin erfasst sie nach keiner Regel dieses Moduls). Auch ‚Hilfsperson‘ und ‚Patient:in‘ (Z 7 und 9) sind
  nicht geprüft.
* Ob eine Tatsache in Ausübung des Berufs bekannt wurde und ob eine Rechtfertigung nach allgemeinem
  Strafrecht greift, sind Wertungen oder ungeregelt; bei einer gegenwärtigen, unmittelbaren Gefahr für höherwertige Güter
  verlangen die Materialien eine Interessenabwägung, das Modell gibt dort `offen` (`notstandslage`).
* Bei Paar-, Familien- und Gruppentherapie verlangen die Materialien die Entbindung durch alle Beteiligten; der Gesetzestext nennt
  das nicht, das Modell führt eine einzelne Patientin.
* Die Mitteilungspflicht nach § 37 B-KJHG 2013 selbst, die Anzeigepflicht steht in `PsychThG/Pflichten.lean`.

* @nicht-modelliert 10001622/p173/abs1: in `ABGB/KindEinwilligung.lean` modelliert, hier nur die Vermutung angewendet.
* @nicht-modelliert 10001622/p173/abs2: in `ABGB/KindEinwilligung.lean` modelliert, hier nur die Vermutung angewendet.
* @nicht-modelliert 10001622/p173/abs3: in `ABGB/KindEinwilligung.lean` modelliert, hier nur die Vermutung angewendet.
* @nicht-modelliert 10001622/p250/abs1: Voraussetzungen als eine Wertung des Aufrufers (`voraussetzungen250`).
* @nicht-modelliert 10001622/p250/abs2: Ablehnung durch die vertretene Person: Teil der Wertung `voraussetzungen250`.
* @nicht-modelliert 10001622/p250/abs3: Genehmigung wichtiger Angelegenheiten der Personensorge: Teil der Wertung `voraussetzungen250`;
  ob die Entbindung eine wichtige Angelegenheit ist, sagt kein gelesener Text.
* @nicht-modelliert 10001622/p250/abs4: Kontakte und Schriftverkehr: nicht betroffen.

## Annahmen

Die Entscheidungsfähigkeit ist eine Wertung; bei Minderjährigen wird sie nach den Materialien (Analogie zu § 173 ABGB) ab
14 im Zweifel vermutet, bei Volljährigen nach § 24 Abs 2 ABGB (`NOR40193041`): „Dies wird im Zweifel bei Volljährigen vermutet.“ Die Voraussetzungen des § 250 ABGB sind eine Wertung des Aufrufers.
-/

-- Modultabelle: § 45 Abs 1 bis 4, 7, 8 PThG 2024, § 250 ABGB | `vertretung_pthg_und_psychologengesetz`, `rechtsnachfolger_nur_zwei_gruende`, `vertretung_bei_faehigkeit_nie`

namespace AustrianLawLean.PsychThG.Entbindung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Geltung (§ 67 Abs 1). -/
def inkraft : Datum := ⟨2025, 1, 1⟩

/-! ## Abs 3: Wer kann entbinden? -/

/-- Wer die Entbindung erklärt. -/
inductive Wer where
  | patientin
  /-- Eine gesetzliche Vertretung einer volljährigen Person (Vorsorgebevollmächtigte, Erwachsenenvertretung). -/
  | vertretungVolljaehrig
  /-- Die mit der Obsorge betraute Person einer minderjährigen Patientin. -/
  | vertretungMinderjaehrig
  | rechtsnachfolger
  | andere
  deriving DecidableEq, Repr

/-- Die Umstände der Erklärung. -/
structure Erklaerung where
  wer : Wer
  /-- Die Patientin ist gestorben. -/
  tot : Bool
  /-- Alter der Patientin in vollendeten Jahren (für die Vermutung). -/
  alter : Nat
  /-- Entscheidungsfähigkeit der Patientin. -/
  faehig : Wertung
  /-- Die Voraussetzungen des § 250 ABGB (Wirkungsbereich, keine ausgeschlossene Stellvertretung, Erforderlichkeit zum Wohl, keine
  beachtliche Ablehnung durch die vertretene Person nach Abs 2; beim Erwachsenenvertreter in wichtigen Angelegenheiten der
  Personensorge die Genehmigung des Gerichts, außer bei Gefahr im Verzug, Abs 3) liegen vor. -/
  voraussetzungen250 : Wertung
  /-- Von der Erbschaft erfasste vermögensrechtliche Interessen sind betroffen. -/
  vermoegensinteresse : Wertung
  /-- Nur so kann der letzte Wille durchgesetzt werden. -/
  letzterWille : Wertung
  /-- Die Patientin hat selbst, zu Lebzeiten, ausdrücklich und nachweislich für den Fall ihres Ablebens entbunden (nur bei
  `wer = .patientin` von Bedeutung). Alter und Fähigkeit sind dann die bei der Erklärung. -/
  fuerTodesfall : Bool

/-- Die Fähigkeit nach den Vermutungen: ab 18 nach § 24 Abs 2 Satz 2 ABGB, ab 14 nach § 173 Abs 1 ABGB. -/
def faehigkeit (alter : Nat) (w : Wertung) : Wertung :=
  if 18 ≤ alter ∧ w = .offen then .ja else ABGB.KindEinwilligung.entscheidungsfaehigkeit alter w

/-- § 45 Abs 3: Ist die Erklärung eine wirksame Entbindung? Die Vertretung der Minderjährigen bleibt `offen`, soweit die
Patientin nicht fähig ist (siehe Spannungen). Hat eine verstorbene Patientin zu Lebzeiten für den Todesfall erklärt, ist die
Wirkung `offen` (nur die Materialien nennen sie), es sei denn, sie war damals feststehend nicht fähig; zu ihren Lebzeiten wirkt
eine solche Erklärung nach ihrem Inhalt noch nicht.
@key 20012578/p45/abs3 -/
def entbindung (e : Erklaerung) : Wertung :=
  let f := faehigkeit e.alter e.faehig
  match e.wer with
  | .patientin =>
    if e.tot then (if e.fuerTodesfall then f.und .offen else .nein) else (if e.fuerTodesfall then .nein else f)
  | .vertretungVolljaehrig => if e.tot || decide (e.alter < 18) then .nein else f.nicht.und e.voraussetzungen250
  | .vertretungMinderjaehrig => if e.tot || !decide (e.alter < 18) then .nein else f.nicht.und .offen
  | .rechtsnachfolger => if e.tot then e.vermoegensinteresse.oder e.letzterWille else .nein
  | .andere => .nein

/-- § 45 Abs 3 am Tag der Erklärung. -/
def entbindungAm (stichtag : Datum) (e : Erklaerung) : Option Wertung :=
  if Datum.lt stichtag inkraft then none else some (entbindung e)

/-- Grundfall: erwachsene, fähige Patientin. -/
def muster : Erklaerung :=
  { wer := .patientin, tot := false, alter := 40, faehig := .ja, voraussetzungen250 := .ja, vermoegensinteresse := .nein,
    letzterWille := .nein, fuerTodesfall := false }

example : entbindung muster = .ja := by decide
example : entbindung { muster with tot := true } = .nein := by decide
/-- Für den Todesfall erklärt: nach dem Tod offen, bei feststehender Unfähigkeit nein, zu Lebzeiten noch nicht wirksam. -/
example : entbindung { muster with tot := true, fuerTodesfall := true } = .offen ∧
    entbindung { muster with tot := true, fuerTodesfall := true, faehig := .nein } = .nein ∧
    entbindung { muster with tot := true, fuerTodesfall := true, alter := 13, faehig := .offen } = .offen ∧
    entbindung { muster with fuerTodesfall := true } = .nein := by decide
example : entbindung { muster with alter := 14, faehig := .offen } = .ja := by decide
example : entbindung { muster with alter := 13, faehig := .offen } = .offen := by decide
example : entbindung { muster with alter := 18, faehig := .offen } = .ja := by decide
example : entbindung { muster with wer := .vertretungVolljaehrig, alter := 18, faehig := .offen } = .nein := by decide
example : entbindung { muster with alter := 18, faehig := .nein } = .nein := by decide
example : faehigkeit 17 .offen = .ja ∧ faehigkeit 13 .offen = .offen := by decide
example : entbindung { muster with wer := .andere } = .nein := by decide

/-- § 45 Abs 3: Die Vertretung entbindet nach dem Tod nicht; für Minderjährige endet sie mit dem 18. Geburtstag. -/
theorem entbindung_vertretung_grenzen :
    entbindung { muster with wer := .vertretungVolljaehrig, tot := true, faehig := .nein } = .nein ∧
    entbindung { muster with wer := .vertretungMinderjaehrig, alter := 17, faehig := .nein } = .offen ∧
    entbindung { muster with wer := .vertretungMinderjaehrig, alter := 18, faehig := .nein } = .nein ∧
    entbindung { muster with wer := .vertretungMinderjaehrig, tot := true, alter := 17, faehig := .nein } = .nein := by
  decide

example : entbindungAm ⟨2024, 12, 31⟩ muster = none := by decide +kernel
example : entbindungAm ⟨2025, 1, 1⟩ muster = some .ja := by decide +kernel
example : entbindung { muster with wer := .vertretungVolljaehrig, faehig := .nein } = .ja := by decide
example : entbindung { muster with wer := .vertretungVolljaehrig, faehig := .nein, voraussetzungen250 := .offen } = .offen := by
  decide
example : entbindung { muster with wer := .vertretungMinderjaehrig, alter := 9, faehig := .nein } = .offen := by decide
example : entbindung { muster with wer := .vertretungMinderjaehrig, alter := 16, faehig := .offen } = .nein := by decide

/-- **Ist die Patientin entscheidungsfähig, entbindet keine Vertretung.** -/
theorem vertretung_bei_faehigkeit_nie (e : Erklaerung) (h : e.wer = .vertretungVolljaehrig ∨ e.wer = .vertretungMinderjaehrig)
    (hf : e.faehig = .ja) : entbindung e = .nein := by
  have h1 : faehigkeit e.alter e.faehig = .ja := by rw [hf]; simp [faehigkeit]; rfl
  rcases h with h | h <;> simp only [entbindung, h, h1] <;> split <;> first | rfl | simp [Wertung.nicht, Wertung.und]

/-- Zu Lebzeiten der Patientin entbindet kein Rechtsnachfolger (Satz 3: ‚Nach dem Tod‘). -/
theorem rechtsnachfolger_nur_nach_tod (e : Erklaerung) (h : e.wer = .rechtsnachfolger) (ht : e.tot = false) :
    entbindung e = .nein := by
  simp [entbindung, h, ht]

/-- **Rechtsnachfolger** entbinden ohne einen der zwei Gründe des Satzes 3 nicht. -/
theorem rechtsnachfolger_nur_zwei_gruende (e : Erklaerung) (h : e.wer = .rechtsnachfolger) (hv : e.vermoegensinteresse = .nein)
    (hl : e.letzterWille = .nein) : entbindung e = .nein := by
  cases ht : e.tot <;> simp [entbindung, h, ht, hv, hl, Wertung.oder]

example : entbindung { muster with wer := .rechtsnachfolger, tot := true, vermoegensinteresse := .ja } = .ja := by decide
example : entbindung { muster with wer := .rechtsnachfolger, tot := true, letzterWille := .ja } = .ja := by decide
example : entbindung { muster with wer := .rechtsnachfolger, tot := false, vermoegensinteresse := .ja } = .nein := by decide

/-- **PThG 2024 gegen Psychologengesetz 2013:** Die Erwachsenenvertretung einer nicht fähigen Person mit den Voraussetzungen des
§ 250 ABGB entbindet in der Psychotherapie, bei den Psychologinnen und Psychologen nicht (§ 37 Abs 2 PlG 2013). -/
theorem vertretung_pthg_und_psychologengesetz (e : Erklaerung) (h : e.wer = .vertretungVolljaehrig) (ht : e.tot = false)
    (ha : 18 ≤ e.alter) (hf : e.faehig = .nein) (hv : e.voraussetzungen250 = .ja) :
    entbindung e = .ja ∧ PsychG.Berufspflichten.entbindungWirksam false false = false := by
  have h1 : faehigkeit e.alter e.faehig = .nein := by rw [hf]; simp [faehigkeit]; rfl
  have h2 : ¬ e.alter < 18 := by omega
  refine ⟨?_, by rfl⟩
  simp [entbindung, h, ht, h1, h2, hv, Wertung.nicht, Wertung.und]

/-! ## Abs 2: Belehrung der Hilfspersonen und Auszubildenden -/

/-- § 45 Abs 2: Belehrt und schriftlich dokumentiert? `none` für Berufsangehörige selbst, für die Abs 2 nichts verlangt.
@key 20012578/p45/abs2 -/
def belehrungErfuellt (hilfspersonOderAuszubildend belehrt schriftlich : Bool) : Option Bool :=
  if !hilfspersonOderAuszubildend then none else some (belehrt && schriftlich)

example : belehrungErfuellt true true false = some false ∧ belehrungErfuellt true true true = some true
    ∧ belehrungErfuellt false false false = none := by decide

/-! ## Abs 1, 4, 7 und 8: Darf offenbart werden? -/

/-- Die Gründe, die eine Offenbarung nach § 45 tragen könnten. -/
structure Offenbarung where
  /-- Die Patientin ist gestorben (§ 45 Abs 1 Satz 2: unerheblich). -/
  patientinTot : Bool
  /-- Wirksam entbunden (`entbindung`). -/
  entbunden : Wertung
  /-- Abs 4 Z 1: Die Offenbarung ist die Anzeige selbst (gegenüber Kriminalpolizei oder Staatsanwaltschaft, nur soweit nötig), und
  die Anzeigepflicht nach Abs 5 besteht (`PsychThG.Pflichten.anzeigepflicht`). -/
  anzeige : Wertung
  /-- Abs 4 Z 2: Die Offenbarung ist die Mitteilung nach § 37 B-KJHG 2013 selbst (an den Kinder- und Jugendhilfeträger), und die
  Mitteilungspflicht besteht. -/
  mitteilungKJH : Wertung
  /-- Abs 7: an die Auftraggeberin eines Gutachtens, Thema der Begutachtung. -/
  gutachtenThema : Bool
  /-- Abs 7: die begutachtete Person wurde vorher darüber aufgeklärt. -/
  gutachtenAufgeklaert : Bool
  /-- Abs 7: sie hat der Begutachtung zugestimmt. -/
  gutachtenZugestimmt : Bool
  /-- Abs 8: zur Verteidigung in einem Verfahren oder zur Abwehr behaupteter Schadenersatzansprüche, gegenüber Behörde oder Gericht. -/
  eigeneSache : Bool
  /-- Abs 8: im unbedingt notwendigen Ausmaß. -/
  notwendig : Wertung
  /-- Gegenwärtige, unmittelbare Gefahr für höherwertige Güter; die Materialien verlangen dann eine Abwägung. -/
  notstandslage : Wertung
  /-- Geschuldete Auskunft nach § 43 Abs 1 bis 3 an diese Person über die erbrachten Leistungen
  (`PsychThG.Einwilligung.auskunft`). -/
  auskunft : Wertung
  /-- Die Offenbarung ist die Anzeige selbst. Fall des Abs 6 letzter Satz: Die Anzeige nach Abs 5 Z 2 ‚kann unterbleiben‘, und keine Ausnahme der Z 1 bis 3 greift. -/
  anzeigeWahlweise : Wertung
  /-- Geschuldete Einsicht oder Abschrift nach § 44 Abs 2 an diese Person (nie in Geheimnisse an die gesetzliche Vertretung). -/
  einsicht : Wertung
  /-- Die Offenbarung ist eine Meldung an den Dienstgeber (Abs 6 Z 3) oder die Einbeziehung einer Kinderschutzeinrichtung (Abs 6
  letzter Satz). Das Gesetz setzt beides voraus, sagt aber nicht, dass die Verschwiegenheit dabei nicht gilt. -/
  weitergabeVorausgesetzt : Bool

/-- § 45 Abs 1, 4, 7 und 8: Trägt einer der Gründe die Offenbarung? Dazu zählen die geschuldete Auskunft
nach § 43, die Einsicht nach § 44 Abs 2 und die wahlweise Anzeige nach Abs 6 letzter Satz (Lesart: Wer anzeigen darf, obwohl die
Anzeige unterbleiben kann, bricht die Verschwiegenheit nicht). `nein` heißt: Von den hier abgebildeten Gründen trägt keiner; eine
Notstandslage oder eine vom Gesetz nur vorausgesetzte Weitergabe macht daraus `offen`.
@key 20012578/p45/abs1
@key 20012578/p45/abs4
@key 20012578/p45/abs7
@key 20012578/p45/abs8 -/
def offenbarenErlaubt (o : Offenbarung) : Wertung :=
  let gut := Wertung.ofBool (o.gutachtenThema && o.gutachtenAufgeklaert && o.gutachtenZugestimmt)
  let selbst := (Wertung.ofBool o.eigeneSache).und o.notwendig
  let gesetz := o.entbunden.oder
    (o.anzeige.oder (o.anzeigeWahlweise.oder (o.mitteilungKJH.oder (o.auskunft.oder (o.einsicht.oder (gut.oder selbst))))))
  gesetz.oder (o.notstandslage.und .offen |>.oder ((Wertung.ofBool o.weitergabeVorausgesetzt).und .offen))

/-- Offenbarung ohne jeden Grund. -/
def musterOffen : Offenbarung :=
  { patientinTot := false, entbunden := .nein, anzeige := .nein, mitteilungKJH := .nein, gutachtenThema := false,
    gutachtenAufgeklaert := false, gutachtenZugestimmt := false, eigeneSache := false, notwendig := .nein, notstandslage := .nein,
    auskunft := .nein, anzeigeWahlweise := .nein, einsicht := .nein, weitergabeVorausgesetzt := false }

/-- **Ohne Grund keine Offenbarung.** -/
theorem ohne_grund_keine_offenbarung : offenbarenErlaubt musterOffen = .nein := by decide

/-- **Die Verschwiegenheit dauert über den Tod hinaus** (Abs 1 Satz 2): Der Tod ändert das Ergebnis nie (ausgewiesen: folgt
unmittelbar aus der Definition, die `patientinTot` nicht liest, weil der Tod unerheblich ist). -/
theorem tod_aendert_nichts (o : Offenbarung) (t : Bool) : offenbarenErlaubt { o with patientinTot := t } = offenbarenErlaubt o := by
  rfl

/-- Ein Gutachten öffnet nur mit allen drei Voraussetzungen (Abs 7). -/
theorem gutachten_alle_drei (t a z : Bool) :
    offenbarenErlaubt { musterOffen with gutachtenThema := t, gutachtenAufgeklaert := a, gutachtenZugestimmt := z } = .ja
      ↔ t = true ∧ a = true ∧ z = true := by
  cases t <;> cases a <;> cases z <;> decide

/-- Die eigene Sache öffnet nur im unbedingt notwendigen Ausmaß (Abs 8). -/
theorem eigene_sache_nur_notwendig (n : Wertung) :
    offenbarenErlaubt { musterOffen with eigeneSache := true, notwendig := n } = .ja ↔ n = .ja := by
  cases n <;> decide

/-- Jede der übrigen Ausnahmen genügt für sich (Abs 3 und 4). -/
example : offenbarenErlaubt { musterOffen with entbunden := .ja } = .ja
    ∧ offenbarenErlaubt { musterOffen with anzeige := .ja } = .ja
    ∧ offenbarenErlaubt { musterOffen with mitteilungKJH := .ja } = .ja
    ∧ offenbarenErlaubt { musterOffen with auskunft := .ja } = .ja
    ∧ offenbarenErlaubt { musterOffen with anzeigeWahlweise := .ja } = .ja
    ∧ offenbarenErlaubt { musterOffen with einsicht := .ja } = .ja := by decide
/-- Die Meldung an den Dienstgeber oder die Einbeziehung der Kinderschutzeinrichtung ist `offen`, nie verboten. -/
example : offenbarenErlaubt { musterOffen with weitergabeVorausgesetzt := true } = .offen
    ∧ offenbarenErlaubt { musterOffen with weitergabeVorausgesetzt := true, entbunden := .ja } = .ja := by decide
/-- Eine Notstandslage macht aus ‚nein‘ ‚offen‘, nie ‚ja‘. -/
example : offenbarenErlaubt { musterOffen with notstandslage := .ja } = .offen := by decide
example : offenbarenErlaubt { musterOffen with entbunden := .offen } = .offen := by decide

/-- § 45 am Tag der Offenbarung. -/
def offenbarenErlaubtAm (stichtag : Datum) (o : Offenbarung) : Option Wertung :=
  if Datum.lt stichtag inkraft then none else some (offenbarenErlaubt o)

example : offenbarenErlaubtAm ⟨2024, 12, 31⟩ musterOffen = none := by decide +kernel
example : offenbarenErlaubtAm ⟨2025, 1, 1⟩ musterOffen = some .nein := by decide +kernel

end AustrianLawLean.PsychThG.Entbindung
