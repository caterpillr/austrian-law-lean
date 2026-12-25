import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Jagdgesetz 1993: Ersatz von Jagd- und Wildschäden (§§ 91 bis 94, 98 bis 100)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (CC BY 4.0). Jagdgesetz 1993 (Gesetzesnummer 10000930): § 91
(`LSB40030156`, ab 1. Jänner 2026), § 92 (`LSB12008417`), § 93 (`LSB12008418`), § 94 (`LSB12008419`), § 98 (`LSB12008423`),
§ 99 (`LSB12008424`), § 100 (`LSB12008425`), die letzten sechs ab 1. Jänner 1994.

Frühere Fassungen von § 91: bis 31. Dezember 2025 (`LSB40007871`) ersetzte nach Abs 3 das Land die Schäden durch ganzjährig
geschontes Wild; die Fassung von 2000 (`LSB12013177`) nahm zudem den Wildschaden durch Schwarzwild aus. § 94 lautete im Jahr
2000, 2012, 2018 und 2025 gleich. `ersatz` gibt deshalb vor dem 1. Jänner 2026 `none`; die Fristfunktionen kennen keinen Stichtag.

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

* Die Fristen des § 94 und des § 99 Abs 2 sind Fristen zur Abgabe einer Erklärung; fällt ihr Ende auf Samstag, Sonntag,
  Feiertag, Karfreitag oder 24. Dezember, endet sie mit dem nächsten Werktag (§ 903 ABGB, Art 5 EuFrÜb, **Lesart**). Ob eine
  Frist nach Kalendertagen auch Postlaufzeiten zulässt, entscheidet das Modell nicht: Maßgeblich ist der Tag, den der Aufrufer
  angibt.
* Bei den Höchstfristen (sechs Monate, drei Jahre, ein Jahr) bleibt ein Ende an einem freien Tag offen.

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
* Die Hemmung der Fristen im Jahr 2020 wegen COVID-19: nicht gelesen.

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
        let ernte := if s.erntereif then s.ernteGesichert else .ja
        garten.und ernte

/-! ## Geltendmachung (§ 94) -/

/-- Liegt `tag` in der Frist mit dem rechnerischen Ende `ende` (mit Verschiebung nach § 903 ABGB)? -/
def bis (ende tag : Datum) : Wertung :=
  if ende.jahr < 2000 || tag.jahr < 2000 then .offen
  else (Fristfunktion.zivilrecht.ende argKalender ende.toTag).rechtzeitig tag.toTag

/-- Höchstfrist: Ob ein Ende an einem freien Tag vorrückt, ist offen (**Lesart**). -/
def bisHoechst (ende tag : Datum) : Wertung :=
  if ende.jahr < 2000 || tag.jahr < 2000 then .offen
  else (Ende.aus ende.toTag (Fristfunktion.zivilrecht.ende argKalender ende.toTag).spaet).rechtzeitig tag.toTag

/-- Art der beschädigten Kultur für die Fristen. -/
inductive Kultur where
  /-- § 94 Abs 2: Feldkulturen. -/
  | feld
  /-- § 94 Abs 3: Waldkulturen. -/
  | wald
  deriving DecidableEq, Repr

/-- § 94 Abs 2 und 3: Geltendmachung beim Jagdinhaber mit Ort, Art und Ausmaß innerhalb einer Woche (Wald: sechs Monate) ab
    Kenntnis. Ohne diese Angaben ist es keine Geltendmachung. -/
def anmeldungRechtzeitig (k : Kultur) (kenntnis gemeldet : Datum) (angaben : Bool) : Wertung :=
  if !angaben then .nein
  else match k with
    | .feld => bis (kenntnis.plusTage 7) gemeldet
    | .wald => bis (kenntnis.plusMonate 6) gemeldet

/-- § 94 Abs 4: Ist die Frist für die Geltendmachung beim Jagdinhaber gewahrt (nur diese; die Höchstfrist prüft
    `nichtVerfristet`)? Ein unverschuldetes unvorhergesehenes oder unabwendbares Ereignis muss der
    Geschädigte nachweisen. -/
def gewahrt (k : Kultur) (kenntnis gemeldet : Datum) (angaben : Bool) (entschuldigt : Wertung := .offen) : Wertung :=
  (anmeldungRechtzeitig k kenntnis gemeldet angaben).oder entschuldigt

/-- Liegt `beantragt` sicher (bis zum frühesten Ende), sicher nicht (nach dem spätesten) oder zwischen den Lesarten? -/
def zwischen (frueh spaet beantragt : Datum) : Wertung :=
  if bis frueh beantragt == .ja then .ja else if bis spaet beantragt == .nein then .nein else .offen

/-- § 94 Abs 2 Satz 2: Ohne Übereinkommen binnen zwei Wochen ab Geltendmachung ist der Anspruch binnen einer weiteren Woche bei
    der Kommission geltend zu machen. Beim Wald (Abs 3) ist offen, ob ‚ein Monat‘ an die Stelle beider Fristen oder nur einer
    tritt; das Modell rechnet alle drei Lesarten und gibt zwischen ihnen `offen`. `betrag`: Der Anspruch ist ziffernmäßig
    bestimmt; in den Fällen des § 93 Abs 2 und 3 darf die Höhe vorbehalten werden (`hoeheVorbehalten`, § 94 Abs 5). -/
def kommissionRechtzeitig (k : Kultur) (geltend beantragt : Datum) (betrag hoeheVorbehalten : Bool) : Wertung :=
  if !betrag && !hoeheVorbehalten then .nein
  else match k with
    | .feld => bis ((geltend.plusTage 14).plusTage 7) beantragt
    | .wald =>
      let beide := (geltend.plusMonate 1).plusMonate 1
      let nurZweite := (geltend.plusTage 14).plusMonate 1
      let nurErste := (geltend.plusMonate 1).plusTage 7
      zwischen (if Datum.lt nurZweite nurErste then nurZweite else nurErste) beide beantragt

/-- § 94 Abs 2 letzter Satz und Abs 3: Höchstfrist von sechs Monaten (Wald: drei Jahre) ab Entstehen. Wird die Erntezeit
    abgewartet (§ 93 Abs 2 und 3), bleibt der Ausgang offen. -/
def hoechstfrist (k : Kultur) (entstanden geltend : Datum) (ernteAbwarten : Bool) : Wertung :=
  let f := match k with
    | .feld => bisHoechst (entstanden.plusMonate 6) geltend
    | .wald => bisHoechst (entstanden.plusJahre 3) geltend
  if ernteAbwarten then f.oder .offen else f

/-- § 94 Abs 2 bis 4: Erstanmeldung rechtzeitig (oder entschuldigt) und Höchstfrist ab Entstehen eingehalten. Die Fristen vor der
    Kommission prüft diese Funktion nicht (`kommissionRechtzeitig`, dort ohne die Entschuldigung nach Abs 4). -/
def nichtVerfristet (k : Kultur) (entstanden kenntnis geltend : Datum) (angaben : Bool) (ernteAbwarten : Bool)
    (entschuldigt : Wertung := .offen) : Wertung :=
  (gewahrt k kenntnis geltend angaben entschuldigt).und (hoechstfrist k entstanden geltend ernteAbwarten)

/-- § 94 Abs 3 Satz 2: Nach einem Pächterwechsel Waldschäden aus der abgelaufenen Pachtperiode nur binnen eines Jahres nach Ende
    des Pachtvertrags. -/
def nachPachtende (pachtende geltend : Datum) : Wertung := bisHoechst (pachtende.plusJahre 1) geltend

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

/-- § 99 Abs 2: Anrufung des Gerichts binnen vier Wochen nach Erlassung der Entscheidung. -/
def gerichtRechtzeitig (erlassen angerufen : Datum) : Wertung := bis (erlassen.plusTage 28) angerufen

/-- § 99 Abs 3: Ist das Verfahren vor der Kommission nicht binnen sechs Monaten abgeschlossen, kann jede Partei das Gericht
    anrufen (**Lesart**: ab der Geltendmachung bei der Kommission). -/
def saeumnis (beantragt heute : Datum) (abgeschlossen : Bool) : Wertung :=
  if abgeschlossen then .nein else (bisHoechst (beantragt.plusMonate 6) heute).nicht

/-- § 100 Satz 1: Zahlung innerhalb von zwei Wochen. Den Fristbeginn nennt der Text nicht; der Aufrufer gibt ihn an. -/
def zahlungRechtzeitig (beginn gezahlt : Datum) : Wertung := bis (beginn.plusTage 14) gezahlt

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
theorem sbg_rechtzeitig_gewahrt (k : Kultur) (a b : Datum) (e : Wertung) (h : anmeldungRechtzeitig k a b true = .ja) :
    gewahrt k a b true e = .ja := by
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
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with erntereif := true, ernteGesichert := .nein } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with erntereif := true, ernteGesichert := .ja } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with erntereif := true } = some .offen ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with vereitelt := .ja } = some .offen := by
  decide

/-- Kenntnis am Montag, 1. Juni 2026: eine Woche bis Montag, 8. Juni, sechs Monate (Wald) bis Dienstag, 1. Dezember. -/
example :
    anmeldungRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ true = .ja ∧
    anmeldungRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true = .nein ∧
    anmeldungRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false = .nein ∧
    anmeldungRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ true = .ja ∧
    anmeldungRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ true = .nein ∧
    gewahrt .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true .nein = .nein ∧
    gewahrt .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true .ja = .ja ∧
    gewahrt .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true = .offen := by
  decide +kernel

example : gewahrt .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ true .nein = .ja :=
  sbg_rechtzeitig_gewahrt .feld _ _ _ (by decide +kernel)

/-- Geltendmachung am Montag, 1. Juni 2026: Die Kommission spätestens am 22. Juni (Feld). Beim Wald endet die kürzeste Lesart
    am 8. Juli, die längste (1. August, ein Samstag) am 3. August. -/
example :
    kommissionRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 22⟩ true false = .ja ∧
    kommissionRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 23⟩ true false = .nein ∧
    kommissionRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 22⟩ false false = .nein ∧
    kommissionRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 10⟩ false true = .ja ∧
    kommissionRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 7, 8⟩ true false = .ja ∧
    kommissionRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 7, 9⟩ true false = .offen ∧
    kommissionRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 8, 3⟩ true false = .offen ∧
    kommissionRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 8, 4⟩ true false = .nein := by
  decide +kernel

/-- Entstehen am Montag, 1. Juni 2026: sechs Monate bis Dienstag, 1. Dezember; drei Jahre bis Freitag, 1. Juni 2029. -/
example :
    hoechstfrist .feld ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ false = .ja ∧
    hoechstfrist .feld ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ false = .nein ∧
    hoechstfrist .feld ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ true = .offen ∧
    hoechstfrist .wald ⟨2026, 6, 1⟩ ⟨2029, 6, 1⟩ false = .ja ∧
    hoechstfrist .wald ⟨2026, 6, 1⟩ ⟨2029, 6, 2⟩ false = .nein ∧
    nachPachtende ⟨2026, 3, 31⟩ ⟨2027, 3, 31⟩ = .ja ∧ nachPachtende ⟨2026, 3, 31⟩ ⟨2027, 4, 1⟩ = .nein := by
  decide +kernel

/-- Am Wald gelten längere Fristen: Am 9. Juni ist die Meldung eines Feldschadens vom 1. Juni verspätet, eines Waldschadens
    noch nicht. -/
theorem fristen_wald_laenger :
    anmeldungRechtzeitig .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true = .nein ∧
    anmeldungRechtzeitig .wald ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ true = .ja := by
  decide +kernel

/-- Kenntnis am Samstag, 2. Mai 2026: Die Woche endet rechnerisch am Samstag, 9. Mai, verschoben am Montag, 11. Mai. -/
example :
    anmeldungRechtzeitig .feld ⟨2026, 5, 2⟩ ⟨2026, 5, 11⟩ true = .ja ∧
    anmeldungRechtzeitig .feld ⟨2026, 5, 2⟩ ⟨2026, 5, 12⟩ true = .nein ∧
    nichtVerfristet .feld ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ true false = .ja ∧
    nichtVerfristet .feld ⟨2025, 11, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ true false = .nein := by
  decide +kernel

example :
    amtskostenTraeger .obsiegt = some false ∧ amtskostenTraeger .abgewiesen = some true ∧
    amtskostenTraeger .zurueckgezogen = some true ∧ amtskostenTraeger .teilweise = none := by
  decide

/-- Entscheidung erlassen am Montag, 1. Juni 2026: vier Wochen bis Montag, 29. Juni; Zahlung bis Montag, 15. Juni. -/
example :
    gerichtRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = .ja ∧ gerichtRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = .nein ∧
    zahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = .ja ∧ zahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = .nein ∧
    saeumnis ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ false = .nein ∧ saeumnis ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ false = .ja ∧
    saeumnis ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ true = .nein := by
  decide +kernel

end AustrianLawLean.SbgJagdG.Wildschaden
