import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Jagdgesetz 1993: Ersatz von Jagd- und Wildschäden (§§ 91 bis 94, 98 bis 100)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (CC BY 4.0). Jagdgesetz 1993 (Gesetzesnummer 10000930): § 91
(`LSB40030156`, ab 1. Jänner 2026), § 92 (`LSB12008417`), § 93 (`LSB12008418`), § 94 (`LSB12008419`), § 98 (`LSB12008423`),
§ 99 (`LSB12008424`), § 100 (`LSB12008425`), die letzten sechs ab 1. Jänner 1994.

Frühere Fassungen von § 91: bis 31. Dezember 2025 (`LSB40007871`) ersetzte nach Abs 3 das Land die Schäden durch ganzjährig
geschontes Wild; die Fassung von 2000 (`LSB12013177`) nahm zudem den Wildschaden durch Schwarzwild aus. § 94 lautete im Jahr
2000, 2012, 2018 und 2025 gleich. `ersatz` gibt deshalb vor dem 1. Jänner 2026 `none`; auch die Fristfunktionen beantworten
Vorgänge davor nicht (Stichtag ist das jeweils auslösende Datum), obwohl § 94 selbst damals schon so lautete.

Zitate:
* **§ 91 Abs 1:** „Soweit keine besonderen Vereinbarungen getroffen werden, ist jeder Jagdinhaber verpflichtet“, den Jagdschaden
  und den Wildschaden an Grund und Boden, Kulturen und noch nicht eingebrachten Erzeugnissen zu ersetzen.
* **§ 91 Abs 1 lit b:** „von Wild einschließlich dem aus Wildgehegen und Wintergattern ausgebrochenen, dort gehegten Wild mit
  Ausnahme der Beutegreifer verursachten Schaden (Wildschaden)“.
* **§ 92 Abs 1:** „sind nur insoweit zu ersetzen, als erwiesen ist, daß der Grundbesitzer solche Vorkehrungen getroffen hat“.
* **§ 91 Abs 5 Satz 2:** „Leistet das Land vollen oder teilweisen Ersatz, besteht wegen des verursachten Schadens gegen den
  Jagdinhaber kein Anspruch gemäß Abs 1 mehr.“
* **§ 93 Abs 4:** „Wildschäden an erntereifen oder schon geernteten, aber noch nicht eingebrachten Erzeugnissen sind nur insoweit
  zu ersetzen“, als übliche Schutzvorkehrungen erwiesen sind.
* **§ 94 Abs 2:** „Nach Ablauf von sechs Monaten nach Entstehen der Schäden kann der Anspruch auf Schadenersatz unbeschadet der
  Bestimmungen des § 93 Abs. 2 und 3 nicht mehr geltend gemacht werden.“
* **§ 94 Abs 4:** „Unterläßt der Geschädigte die rechtzeitige Geltendmachung, erlischt der Schadenersatzanspruch“.
* **§ 99 Abs 2:** „bei Gericht innerhalb von vier Wochen nach Erlassung der Entscheidung der Kommission anhängig machen“.
* **§ 100 Satz 1:** „sind innerhalb von zwei Wochen zu entrichten“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 91 in dieser Fassung ab 1. Jänner 2026 (LGBl Nr 129/2025; § 164 Abs 5: Monatserster nach der Kundmachung, Entfall des Abs 3).
Eine Übergangsregel zum Schadenersatz enthält § 164 nicht; `ersatz` gibt für frühere Schäden `none`.

## Annahmen

* Bei ruhender Jagd sagt `ersatz` für Wildschäden `nein`: § 91 Abs 1 nimmt sie aus; nach anderem Recht kann etwas
  zustehen (nicht gesagt).
* Die Fristen des § 94 und des § 99 Abs 2 sind Fristen zur Abgabe einer Erklärung; fällt ihr Ende auf Samstag, Sonntag,
  Feiertag, endet sie mit dem nächsten Werktag (§ 903 ABGB, Art 5 EuFrÜb, **Lesart**; beim Karfreitag offen, der 24. Dezember
  rückt nicht). Ob eine
  Frist nach Kalendertagen auch Postlaufzeiten zulässt, entscheidet das Modell nicht: Maßgeblich ist der Tag, den der Aufrufer
  angibt.
* Bei den Höchstfristen (sechs Monate, drei Jahre, ein Jahr) bleibt ein Ende an einem freien Tag offen.
* § 94 Abs 4 (Entschuldigung bei unvorhergesehenem oder unabwendbarem Ereignis) gilt für die Geltendmachung beim Jagdinhaber
  und bei der Kommission (Satz 2 nennt auch diese eine Geltendmachung). Ob er auch die Höchstfristen (Abs 2 Satz 4, Abs 3) trifft,
  ist offen: Abs 4 spricht allgemein von der ‚rechtzeitigen Geltendmachung‘, die Höchstfrist sagt, der Anspruch könne ‚nicht mehr
  geltend gemacht werden‘.
* § 93 Abs 4: Ob Feldfrüchte am Halm zu den ‚üblicherweise im Freien aufbewahrten Erzeugnissen‘ zählen, sagt der Text nicht: Das
  ist Eingabe (`imFreienUeblich`).

## Rechtsprechung

Abfrage der Rechtssätze (`ris.py judikatur`, auch unter der RIS-Abkürzung „Sbg JagdG“; Rechtssätze des OGH gefunden, keiner zu
§§ 91 bis 94 oder zu Wild- und Jagdschäden), 25. Dezember 2026. Keine zitiert.

## Befunde

* **Beutegreifer (`beutegreifer_nie`):** Für Schäden durch Beutegreifer haftet der Jagdinhaber nicht nach § 91 Abs 1.
* **Zwei Fristenpaare (`fristen_wald_laenger`):** Am Wald gelten sechs Monate, ein Monat und drei Jahre statt einer Woche, einer
  Woche und sechs Monaten (der Satz rechnet als Beispiel die Erstanmeldung).

## Nicht modelliert

* Rückgriff (§ 91 Abs 2), der Nationalparkfonds (Abs 4, er tritt an die Stelle des Jagdinhabers) und ob das Land nach Abs 5
  Satz 1 für geschontes Wild Ersatz leistet (nur die Folge nach Satz 2 ist modelliert).
* Höhe des Schadens nach § 93 Abs 1 bis 3 und die Richtlinien-Verordnung zum Wald (Abs 5).
* § 94 Abs 5 (Vorbehalt der Höhe), die Kommission (§§ 95, 97), der Vertreter des Jagdinhabers (§ 96).
* § 98 Abs 2 lit c Satz 3 (ganze Kosten auf den Gegner, Ermessen).
* Die Fortsetzung des Verfahrens nach der Ernte (§ 97 Abs 6): keine Rechtsfolge im Text.
* Ob die Verfristung nach § 94 Abs 2 bei Schäden nach § 93 Abs 2 und 3 auch das Fortsetzungsverfahren erfasst: ‚unbeschadet‘
  wird nicht ausgelegt; `hoechstfrist` gibt dafür `offen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91 bis 94, 98 bis 100 Salzburger Jagdgesetz 1993 | `beutegreifer_nie`

namespace AustrianLawLean.SbgJagdG.Wildschaden

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion Ende)

/-- Beginn der modellierten Fassung (§ 91 idF LGBl Nr 129/2025). -/
def geltungsbeginn : Datum := ⟨2026, 1, 1⟩

/-! ## Haftung (§§ 91 bis 93) -/

/-- Wer den Schaden verursacht hat. -/
inductive Verursacher where
  /-- lit a: Jagdausübung durch den Jagdinhaber, Jagdgäste, Jagdschutzorgane, Treiber oder deren Jagdhunde. -/
  | jagd
  /-- lit b: Wild, auch aus Gehegen und Wintergattern ausgebrochenes, ohne Beutegreifer. -/
  | wild
  /-- Beutegreifer. -/
  | beutegreifer
  deriving DecidableEq, Repr

/-- Was beschädigt wurde. -/
inductive Gegenstand where
  /-- Grund und Boden, land- und forstwirtschaftliche Kulturen oder noch nicht eingebrachte Erzeugnisse, ohne die Fälle unten. -/
  | allgemein
  /-- Obst-, Gemüse- oder Ziergarten, Baumschule und dergleichen, einzelstehende Bäume (§ 92 Abs 1). -/
  | gartenOderWertkultur
  /-- Etwas anderes, etwa Haus- oder Hoftiere. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Der Sachverhalt. -/
structure Schaden where
  /-- Wer ihn verursacht hat. -/
  verursacher : Verursacher
  /-- Beschädigter Gegenstand. -/
  gegenstand : Gegenstand
  /-- Besondere Vereinbarung zwischen Grundbesitzer und Jagdinhaber (§ 91 Abs 1). -/
  vereinbarung : Bool
  /-- Grundstück, auf dem die Jagd ruht (Wildschaden, § 91 Abs 1 lit b). -/
  jagdRuht : Bool
  /-- § 91 Abs 5: Das Land hat für einen Schaden durch ganzjährig geschontes Wild ganz oder teilweise Ersatz geleistet. -/
  landHatErsetzt : Bool
  /-- Erntereife oder schon geerntete, noch nicht eingebrachte Erzeugnisse (§ 93 Abs 4). -/
  erntereif : Bool
  /-- Nur bei jungen Bäumen zu setzen: Grundstück eingefriedet und Stämme bis mindestens 150 cm umkleidet (§ 92 Abs 1 Satz 2; ob
      schon eines von beidem genügt, ist nicht entschieden: das Feld sagt dann nicht „nein“). -/
  jungeBaeumeGeschuetzt : Bool
  /-- § 92 Abs 1: erwiesen, dass die bei einem ordentlichen Land- oder Forstwirt üblichen Vorkehrungen zum Schutz der Anpflanzung
      getroffen waren. -/
  vorkehrungErwiesen : Wertung := .offen
  /-- § 93 Abs 4: Handelt es sich um Erzeugnisse, die üblicherweise im Freien aufbewahrt werden? -/
  imFreienUeblich : Wertung := .offen
  /-- § 93 Abs 4: erwiesen, dass die im Freien aufbewahrten Erzeugnisse entsprechend geschützt waren. -/
  ernteGesichert : Wertung := .offen
  /-- Der Jagdinhaber beweist, dass der Geschädigte den Zweck der Vorkehrungen schuldhaft vereitelt hat (§ 92 Abs 2). -/
  vereitelt : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 92 Abs 1: Waren die Vorkehrungen getroffen? Der Jungbaumschutz genügt jedenfalls. -/
def geschuetzt (s : Schaden) : Wertung := if s.jungeBaeumeGeschuetzt then .ja else s.vorkehrungErwiesen

/-- §§ 91 bis 93: Ist der Schaden nach dem Jagdgesetz zu ersetzen? `none` vor dem 1. Jänner 2026 und bei besonderer
    Vereinbarung. Hat das Land Schäden durch geschontes Wild ersetzt, ist der Anspruch gegen den Jagdinhaber weg (§ 91
    Abs 5). Ob die Vereitelung nach § 92 Abs 2 auch bei anderen Kulturen als denen des Abs 1 befreit, lässt das Modell `offen`
    (**Lesart**). -/
def ersatz (tag : Datum) (s : Schaden) : Option Wertung :=
  if Datum.lt tag geltungsbeginn || s.vereinbarung then none
  else some <|
    if s.landHatErsetzt && s.verursacher == .wild then .nein
    else match s.verursacher, s.gegenstand with
    | _, .sonstiges => .nein
    | .beutegreifer, _ => .nein
    | .jagd, _ => .ja
    | .wild, g =>
      if s.jagdRuht then .nein
      else
        let garten := if g == .gartenOderWertkultur then (geschuetzt s).und s.vereitelt.nicht
          else if s.vereitelt == .ja then .offen else .ja
        let ernte := if s.erntereif then (s.imFreienUeblich.nicht).oder s.ernteGesichert else .ja
        garten.und ernte

/-! ## Geltendmachung (§ 94) -/

/-- Liegt `tag` in der Frist mit dem rechnerischen Ende `ende` (mit Verschiebung nach § 903 ABGB)? -/
def bis (ende tag : Datum) : Wertung :=
  (Fristfunktion.zivilrecht.ende argKalender ende.toTag).rechtzeitig tag.toTag

/-- Höchstfrist: Ob ein Ende an einem freien Tag vorrückt, ist offen (**Lesart**). -/
def bisHoechst (ende tag : Datum) : Wertung :=
  (Ende.aus ende.toTag (Fristfunktion.zivilrecht.ende argKalender ende.toTag).spaet).rechtzeitig tag.toTag

/-- Art der beschädigten Kultur für die Fristen. -/
inductive Kultur where
  /-- § 94 Abs 2: Feldkulturen. -/
  | feld
  /-- § 94 Abs 3: Waldkulturen. -/
  | wald
  deriving DecidableEq, Repr

/-- § 94 Abs 2 und 3: Geltendmachung beim Jagdinhaber mit Ort, Art und Ausmaß innerhalb einer Woche (Wald: sechs Monate) ab
    Kenntnis. Ohne diese Angaben ist es keine Geltendmachung. `none` bei Kenntnis vor dem 1. Jänner 2026 und bei Meldung vor der
    Kenntnis. -/
def anmeldungRechtzeitig (k : Kultur) (kenntnis gemeldet : Datum) (angaben : Bool) : Option Wertung :=
  if Datum.lt kenntnis geltungsbeginn || Datum.lt gemeldet kenntnis then none
  else some <| if !angaben then .nein
  else match k with
    | .feld => bis (kenntnis.plusTage 7) gemeldet
    | .wald => bis (kenntnis.plusMonate 6) gemeldet

/-- § 94 Abs 4: Ist die Frist für die Geltendmachung beim Jagdinhaber gewahrt (nur diese; die Höchstfrist prüft
    `nichtVerfristet`)? Ein unverschuldetes unvorhergesehenes oder unabwendbares Ereignis muss der
    Geschädigte nachweisen. `none` wie bei `anmeldungRechtzeitig`. -/
def gewahrt (k : Kultur) (kenntnis gemeldet : Datum) (angaben : Bool) (entschuldigt : Wertung := .offen) : Option Wertung :=
  (anmeldungRechtzeitig k kenntnis gemeldet angaben).map (·.oder entschuldigt)

/-- Liegt `beantragt` sicher (bis zum frühesten Ende), sicher nicht (nach dem spätesten) oder zwischen den Lesarten? -/
def zwischen (frueh spaet beantragt : Datum) : Wertung :=
  if bis frueh beantragt == .ja then .ja else if bis spaet beantragt == .nein then .nein else .offen

/-- § 94 Abs 2 Satz 2 und Abs 4: Ohne Übereinkommen binnen zwei Wochen ab Geltendmachung ist der Anspruch binnen einer weiteren
    Woche bei der Kommission geltend zu machen; wer dabei unverschuldet durch ein unvorhergesehenes oder unabwendbares Ereignis
    gehindert war, verliert nichts (`entschuldigt`). Beim Wald (Abs 3) ist offen, ob ‚ein Monat‘ an die Stelle beider Fristen
    oder nur einer tritt; das Modell rechnet alle drei Lesarten und gibt zwischen ihnen `offen`. `betrag`: Der Anspruch ist
    ziffernmäßig bestimmt; in den Fällen des § 93 Abs 2 und 3 darf die Höhe vorbehalten werden (`hoeheVorbehalten`,
    § 94 Abs 5). `none` bei Geltendmachung vor dem 1. Jänner 2026 und bei Antrag vor ihr (die vorläufige Feststellung nach Abs 2
    Satz 3 rechnet die Funktion nicht). -/
def kommissionRechtzeitig (k : Kultur) (geltend beantragt : Datum) (betrag hoeheVorbehalten : Bool)
    (entschuldigt : Wertung := .offen) : Option Wertung :=
  if Datum.lt geltend geltungsbeginn || Datum.lt beantragt geltend then none
  else some <| if !betrag && !hoeheVorbehalten then .nein
  else Wertung.oder (match k with
    | .feld => bis ((geltend.plusTage 14).plusTage 7) beantragt
    | .wald =>
      let beide := (geltend.plusMonate 1).plusMonate 1
      -- Kürzeste Lesart: ‚ein Monat‘ statt der zwei Wochen, dann die Woche. Die andere einfache Ersetzung endet stets später.
      let kuerzeste := (geltend.plusMonate 1).plusTage 7
      zwischen kuerzeste beide beantragt) entschuldigt

/-- § 94 Abs 2 letzter Satz und Abs 3: Höchstfrist von sechs Monaten (Wald: drei Jahre) ab Entstehen. Wird die Erntezeit
    abgewartet (§ 93 Abs 2 und 3), bleibt der Ausgang offen. Ein entschuldigendes Ereignis (Abs 4) macht eine versäumte
    Höchstfrist höchstens `offen`. `none` bei Entstehen vor dem 1. Jänner 2026 und bei Geltendmachung vor dem Entstehen. -/
def hoechstfrist (k : Kultur) (entstanden geltend : Datum) (ernteAbwarten : Bool) (entschuldigt : Wertung := .offen) :
    Option Wertung :=
  if Datum.lt entstanden geltungsbeginn || Datum.lt geltend entstanden then none
  else
    let f := match k with
      | .feld => bisHoechst (entstanden.plusMonate 6) geltend
      | .wald => bisHoechst (entstanden.plusJahre 3) geltend
    some ((if ernteAbwarten then f.oder .offen else f).oder (entschuldigt.und .offen))

/-- § 94 Abs 3 Satz 2: Nach einem Pächterwechsel Waldschäden aus der abgelaufenen Pachtperiode nur binnen eines Jahres nach Ende
    des Pachtvertrags; ein entschuldigendes Ereignis (Abs 4) macht eine versäumte Frist höchstens `offen`. `none` bei
    Pachtende vor dem 1. Jänner 2026. -/
def nachPachtende (pachtende geltend : Datum) (entschuldigt : Wertung := .offen) : Option Wertung :=
  if Datum.lt pachtende geltungsbeginn then none
  else some ((bisHoechst (pachtende.plusJahre 1) geltend).oder (entschuldigt.und .offen))

/-- § 94 Abs 2 bis 4: Erstanmeldung rechtzeitig (oder entschuldigt), Höchstfrist ab Entstehen und beim Wald die Jahresfrist
    nach einem Pächterwechsel eingehalten. `pachtende`: Ende des Pachtvertrags, wenn die Jagd danach an einen neuen Pächter
    verpachtet wurde, sonst `none`; die Jahresfrist gilt nur für Waldschäden, die bis zu diesem Tag entstanden sind. Die Fristen
    vor der Kommission prüft diese Funktion nicht (`kommissionRechtzeitig`). `none` bei Entstehen vor dem 1. Jänner 2026 und bei
    unmöglicher Reihenfolge (Kenntnis vor dem Entstehen, Meldung vor der Kenntnis). -/
def nichtVerfristet (k : Kultur) (entstanden kenntnis geltend : Datum) (angaben : Bool) (ernteAbwarten : Bool)
    (pachtende : Option Datum) (entschuldigt : Wertung := .offen) : Option Wertung :=
  if Datum.lt kenntnis entstanden then none
  else match gewahrt k kenntnis geltend angaben entschuldigt,
      hoechstfrist k entstanden geltend ernteAbwarten entschuldigt with
    | some g, some h =>
      let periode : Wertung := match k, pachtende with
        | .wald, some p =>
          if Datum.le entstanden p then (nachPachtende p geltend entschuldigt).getD .offen else .ja
        | _, _ => .ja
      some ((g.und h).und periode)
    | _, _ => none

/-! ## Kosten, Gericht und Leistung (§§ 98 bis 100) -/

/-- Ausgang vor der Kommission. -/
inductive Ergebnis where
  /-- Ersatz in voller Höhe des Begehrens. -/
  | obsiegt
  /-- Anspruch dem Grunde nach abgewiesen. -/
  | abgewiesen
  /-- Teils obsiegt, teils unterlegen. -/
  | teilweise
  /-- Antrag zurückgezogen. -/
  | zurueckgezogen
  deriving DecidableEq, Repr

/-- § 98 Abs 2 und 3: Wer die Amtskosten trägt (`true`: der Geschädigte). `none`: verhältnismäßig zu teilen (das Modell rechnet die Quote nicht). -/
def amtskostenTraeger : Ergebnis → Option Bool
  | .obsiegt => some false
  | .abgewiesen => some true
  | .zurueckgezogen => some true
  | .teilweise => none

/-- § 99 Abs 2: Anrufung des Gerichts binnen vier Wochen nach Erlassung der Entscheidung. `none` bei Erlassung vor dem 1. Jänner
    2026 und bei Anrufung davor. -/
def gerichtRechtzeitig (erlassen angerufen : Datum) : Option Wertung :=
  if Datum.lt erlassen geltungsbeginn || Datum.lt angerufen erlassen then none
  else some (bis (erlassen.plusTage 28) angerufen)

/-- § 99 Abs 3: Ist das Verfahren vor der Kommission nicht binnen sechs Monaten abgeschlossen, kann jede Partei das Gericht
    anrufen (**Lesart**: ab der Geltendmachung bei der Kommission). `none` bei Antrag vor dem 1. Jänner 2026 und bei `heute`
    davor. -/
def saeumnis (beantragt heute : Datum) (abgeschlossen : Bool) : Option Wertung :=
  if Datum.lt beantragt geltungsbeginn || Datum.lt heute beantragt then none
  else some (if abgeschlossen then .nein else (bisHoechst (beantragt.plusMonate 6) heute).nicht)

/-- § 100 Satz 1: Zahlung innerhalb von zwei Wochen. Den Fristbeginn nennt der Text nicht; der Aufrufer gibt ihn an. `none` bei
    Fristbeginn vor dem 1. Jänner 2026. -/
def zahlungRechtzeitig (beginn gezahlt : Datum) : Option Wertung :=
  if Datum.lt beginn geltungsbeginn then none else some (bis (beginn.plusTage 14) gezahlt)

/-! ## Sätze -/

/-- § 91 Abs 1: Beutegreifer lösen nie eine Ersatzpflicht aus. -/
theorem beutegreifer_nie (tag : Datum) (s : Schaden) (h : s.verursacher = .beutegreifer) (w : Wertung)
    (hw : ersatz tag s = some w) : w = .nein := by
  unfold ersatz at hw
  split at hw
  · cases hw
  · have hb : (Verursacher.beutegreifer == Verursacher.wild) = false := by decide
    rw [h] at hw
    cases hg : s.gegenstand <;> simp only [hg, hb, Bool.and_false, Bool.false_eq_true, ite_false, Option.some.injEq] at hw <;>
      exact hw.symm

/-- Ein rechtzeitig gemeldeter Schaden ist gewahrt, ohne dass es auf eine Entschuldigung ankommt. -/
theorem sbg_rechtzeitig_gewahrt (k : Kultur) (a b : Datum) (e : Wertung)
    (h : anmeldungRechtzeitig k a b true = some .ja) : gewahrt k a b true e = some .ja := by
  unfold gewahrt
  rw [h]
  cases e <;> rfl

/-! ## Beispiele -/

/-- Verbiss durch Rehwild auf einer Wiese. -/
def musterSchaden : Schaden :=
  { verursacher := .wild, gegenstand := .allgemein, vereinbarung := false, jagdRuht := false, landHatErsetzt := false,
    erntereif := false, jungeBaeumeGeschuetzt := false }

example :
    ersatz ⟨2026, 6, 1⟩ musterSchaden = some .ja ∧
    ersatz ⟨2026, 1, 1⟩ musterSchaden = some .ja ∧
    ersatz ⟨2025, 12, 31⟩ musterSchaden = none ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with vereinbarung := true } = none ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .beutegreifer } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .jagd, jagdRuht := true } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with jagdRuht := true } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with landHatErsetzt := true } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with landHatErsetzt := true, verursacher := .jagd } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .sonstiges, verursacher := .jagd } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .gartenOderWertkultur } = some .offen ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .gartenOderWertkultur, jungeBaeumeGeschuetzt := true, vereitelt := .nein } =
      some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .gartenOderWertkultur, vorkehrungErwiesen := .nein } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .gartenOderWertkultur, vorkehrungErwiesen := .ja, vereitelt := .ja } =
      some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with erntereif := true, imFreienUeblich := .ja, ernteGesichert := .nein } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with erntereif := true, imFreienUeblich := .ja, ernteGesichert := .ja } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with erntereif := true, imFreienUeblich := .nein, ernteGesichert := .nein } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with erntereif := true, ernteGesichert := .nein } = some .offen ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with erntereif := true } = some .offen ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with vereitelt := .ja } = some .offen := by
  decide

/-- Kenntnis am Montag, 1. Juni 2026: eine Woche bis Montag, 8. Juni, sechs Monate (Wald) bis Dienstag, 1. Dezember. -/
example :
    anmeldungRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ true = some .ja ∧
    anmeldungRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true = some .nein ∧
    anmeldungRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false = some .nein ∧
    anmeldungRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ true = some .ja ∧
    anmeldungRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ true = some .nein ∧
    anmeldungRechtzeitig .feld ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ true = none ∧
    anmeldungRechtzeitig .feld ⟨2025, 12, 31⟩ ⟨2026, 1, 2⟩ true = none ∧
    gewahrt .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true .nein = some .nein ∧
    gewahrt .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true .ja = some .ja ∧
    gewahrt .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true = some .offen := by
  decide +kernel

example : gewahrt .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ true .nein = some .ja :=
  sbg_rechtzeitig_gewahrt .feld _ _ _ (by decide +kernel)

/-- Geltendmachung am Montag, 1. Juni 2026: Die Kommission spätestens am 22. Juni (Feld). Beim Wald endet die kürzeste Lesart
    am 8. Juli, die längste (1. August, ein Samstag) am 3. August. Mit nachgewiesener Verhinderung (etwa ein Spitalsaufenthalt)
    ist auch der 23. Juni nicht zu spät. -/
example :
    kommissionRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 22⟩ true false .nein = some .ja ∧
    kommissionRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 23⟩ true false .nein = some .nein ∧
    kommissionRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 23⟩ true false .ja = some .ja ∧
    kommissionRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 23⟩ true false = some .offen ∧
    kommissionRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 22⟩ false false = some .nein ∧
    kommissionRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 10⟩ false true = some .ja ∧
    kommissionRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 7, 8⟩ true false .nein = some .ja ∧
    kommissionRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 7, 9⟩ true false .nein = some .offen ∧
    kommissionRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 8, 3⟩ true false .nein = some .offen ∧
    kommissionRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 8, 4⟩ true false .nein = some .nein ∧
    kommissionRechtzeitig .feld ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ true false = none ∧
    kommissionRechtzeitig .feld ⟨2025, 12, 31⟩ ⟨2026, 1, 2⟩ true false = none := by
  decide +kernel

/-- Entstehen am Montag, 1. Juni 2026: sechs Monate bis Dienstag, 1. Dezember; drei Jahre bis Freitag, 1. Juni 2029. -/
example :
    hoechstfrist .feld ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ false .nein = some .ja ∧
    hoechstfrist .feld ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ false .nein = some .nein ∧
    hoechstfrist .feld ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ false .ja = some .offen ∧
    hoechstfrist .feld ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ true .nein = some .offen ∧
    hoechstfrist .wald ⟨2026, 6, 1⟩ ⟨2029, 6, 1⟩ false .nein = some .ja ∧
    hoechstfrist .wald ⟨2026, 6, 1⟩ ⟨2029, 6, 2⟩ false .nein = some .nein ∧
    hoechstfrist .feld ⟨2025, 6, 1⟩ ⟨2026, 1, 2⟩ false = none ∧
    hoechstfrist .feld ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ false = none ∧
    nachPachtende ⟨2026, 3, 31⟩ ⟨2027, 3, 31⟩ .nein = some .ja ∧
    nachPachtende ⟨2026, 3, 31⟩ ⟨2027, 4, 1⟩ .nein = some .nein ∧
    nachPachtende ⟨2026, 3, 31⟩ ⟨2027, 4, 1⟩ .ja = some .offen ∧
    nachPachtende ⟨2025, 3, 31⟩ ⟨2026, 3, 1⟩ = none := by
  decide +kernel

/-- Waldschaden vom 2. März 2026, Meldung am 1. April 2027: binnen sechs Monaten ab Kenntnis und drei Jahren, aber nach dem
    Jahr seit dem Pachtende am 31. März 2026. Ohne Pächterwechsel wäre die Meldung rechtzeitig. -/
example :
    nichtVerfristet .wald ⟨2026, 3, 2⟩ ⟨2027, 1, 4⟩ ⟨2027, 4, 1⟩ true false (some ⟨2026, 3, 31⟩) .nein = some .nein ∧
    nichtVerfristet .wald ⟨2026, 3, 2⟩ ⟨2027, 1, 4⟩ ⟨2027, 3, 31⟩ true false (some ⟨2026, 3, 31⟩) .nein = some .ja ∧
    nichtVerfristet .wald ⟨2026, 3, 2⟩ ⟨2027, 1, 4⟩ ⟨2027, 4, 1⟩ true false none .nein = some .ja ∧
    nichtVerfristet .wald ⟨2026, 4, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 4, 1⟩ true false (some ⟨2026, 3, 31⟩) .nein = some .ja := by
  decide +kernel

/-- Am Wald gelten längere Fristen: Am 9. Juni ist die Meldung eines Feldschadens vom 1. Juni verspätet, eines Waldschadens
    noch nicht. -/
theorem fristen_wald_laenger :
    anmeldungRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true = some .nein ∧
    anmeldungRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true = some .ja := by
  decide +kernel

/-- Kenntnis am Samstag, 2. Mai 2026: Die Woche endet rechnerisch am Samstag, 9. Mai, verschoben am Montag, 11. Mai. -/
example :
    anmeldungRechtzeitig .feld ⟨2026, 5, 2⟩ ⟨2026, 5, 11⟩ true = some .ja ∧
    anmeldungRechtzeitig .feld ⟨2026, 5, 2⟩ ⟨2026, 5, 12⟩ true = some .nein ∧
    nichtVerfristet .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ true false none = some .ja ∧
    nichtVerfristet .feld ⟨2026, 1, 1⟩ ⟨2026, 8, 3⟩ ⟨2026, 8, 3⟩ true false none .nein = some .nein ∧
    nichtVerfristet .feld ⟨2025, 11, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ true false none = none ∧
    nichtVerfristet .feld ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ true false none = none := by
  decide +kernel

example :
    amtskostenTraeger .obsiegt = some false ∧ amtskostenTraeger .abgewiesen = some true ∧
    amtskostenTraeger .zurueckgezogen = some true ∧ amtskostenTraeger .teilweise = none := by
  decide

/-- Entscheidung erlassen am Montag, 1. Juni 2026: vier Wochen bis Montag, 29. Juni; Zahlung bis Montag, 15. Juni. -/
example :
    gerichtRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some .ja ∧ gerichtRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .nein ∧
    gerichtRechtzeitig ⟨2025, 12, 31⟩ ⟨2026, 1, 2⟩ = none ∧ gerichtRechtzeitig ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ = none ∧
    zahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = some .ja ∧ zahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = some .nein ∧
    zahlungRechtzeitig ⟨2025, 12, 31⟩ ⟨2026, 1, 2⟩ = none ∧
    saeumnis ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ false = some .nein ∧ saeumnis ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ false = some .ja ∧
    saeumnis ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ true = some .nein ∧ saeumnis ⟨2025, 12, 31⟩ ⟨2026, 12, 2⟩ false = none := by
  decide +kernel

/-- Am ersten Tag der Fassung und bei gleichen Daten. -/
example :
    anmeldungRechtzeitig .feld ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ true = some .ja ∧
    kommissionRechtzeitig .feld ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ true false = some .ja ∧
    hoechstfrist .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ false = some .ja ∧
    nachPachtende ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = some .ja ∧
    gerichtRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = some .ja ∧
    saeumnis ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ false = some .nein ∧
    zahlungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = some .ja := by
  decide +kernel

/-- Letzter Fristtag an einem Werktag und nach Verschiebung von einem Samstag; ohne Angabe zur Entschuldigung bleibt ein
    verspäteter Schaden offen; ein am letzten Tag der Pachtzeit entstandener Waldschaden fällt unter die Jahresfrist. -/
example :
    anmeldungRechtzeitig .wald ⟨2026, 1, 4⟩ ⟨2026, 7, 6⟩ true = some .ja ∧
    kommissionRechtzeitig .feld ⟨2026, 6, 2⟩ ⟨2026, 6, 23⟩ true false .nein = some .ja ∧
    kommissionRechtzeitig .feld ⟨2026, 5, 30⟩ ⟨2026, 6, 22⟩ true false .nein = some .ja ∧
    gerichtRechtzeitig ⟨2026, 6, 2⟩ ⟨2026, 6, 30⟩ = some .ja ∧
    gerichtRechtzeitig ⟨2026, 5, 30⟩ ⟨2026, 6, 29⟩ = some .ja ∧
    zahlungRechtzeitig ⟨2026, 6, 2⟩ ⟨2026, 6, 16⟩ = some .ja ∧
    zahlungRechtzeitig ⟨2026, 5, 30⟩ ⟨2026, 6, 15⟩ = some .ja ∧
    nichtVerfristet .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true false none = some .offen ∧
    nichtVerfristet .wald ⟨2026, 3, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 4, 1⟩ true false (some ⟨2026, 3, 31⟩) .nein = some .nein := by
  decide +kernel

end AustrianLawLean.SbgJagdG.Wildschaden
