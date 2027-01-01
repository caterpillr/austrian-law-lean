import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BDG.Disziplinar

/-!
# Bundesbeamte: Strafgericht und Disziplinarverfahren, Absehen, Kosten, Tilgung, Vollzug (§§ 95, 113 bis 115, 117, 121, 127, 129, 130, 134a BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979):
§ 95 (`NOR40215897`), § 113 (`NOR40215909`), § 114 (`NOR40093374`), § 115 (`NOR12098912`), § 117 (`NOR40265553`), § 121 (`NOR12098918`),
§ 127 (`NOR40250370`), § 129 (`NOR40145338`), § 130 (`NOR40215919`), § 134a (`NOR40265570`).

Geltung: Text, wie er am 1. Jänner 2027 gilt. Personenkreis: Beamtinnen und Beamte des Bundes (§ 134a: des Ruhestandes); nicht
Vertragsbedienstete, Landes- und Gemeindebeamte und Richterinnen und Richter.

Ergänzend gelesen (nicht unter Fassung): § 284 Abs 115 BDG, § 117 in der früheren Fassung (historisch).

Zitate:
* **§ 95 Abs 1 Satz 1 BDG:** „Wurde der Beamte wegen einer gerichtlich oder verwaltungsbehördlich strafbaren Handlung rechtskräftig verurteilt und
  erschöpft sich die Dienstpflichtverletzung in der Verwirklichung des strafbaren Tatbestandes, ist von der disziplinären Verfolgung des Beamten
  abzusehen.“
* **§ 115 BDG:** „Im Falle eines Schuldspruches kann von der Verhängung einer Strafe abgesehen werden, wenn dies ohne Verletzung dienstlicher
  Interessen möglich ist und nach den Umständen des Falles und nach der Persönlichkeit des Beamten angenommen werden kann, daß ein Schuldspruch
  allein genügen wird, den Beamten von weiteren Verfehlungen abzuhalten.“
* **§ 117 Abs 2 Z 1 bis 3 BDG:** „eines Verweises 10% des Monatsbezugs gemäß § 92 Abs. 2, höchstens jedoch 500 €,“ und „einer Geldbuße oder
  Geldstrafe 10% der festgesetzten Strafe, mindestens jedoch 10% des Monatsbezugs gemäß § 92 Abs. 2 und höchstens 500 €,“ und
  „einer Entlassung 500 €.“
* **§ 121 Abs 2 BDG:** „Hat der Beamte innerhalb von drei Jahren nach Rechtskraft der Disziplinarverfügung oder des Disziplinarerkenntnisses keine
  Dienstpflichtverletzung begangen, so darf die erfolgte Bestrafung in einem weiteren Disziplinarverfahren nicht berücksichtigt werden.“
* **§ 127 Abs 2 Satz 1 BDG:** „Die Bundesdisziplinarbehörde darf die Abstattung einer Geldstrafe oder einer Geldbuße in höchstens 36 Monatsraten
  bewilligen.“
* **§ 129 BDG:** „Auf Grund einer vom Beschuldigten erhobenen Beschwerde darf das Disziplinarerkenntnis nicht zu seinen Ungunsten abgeändert werden.“
* **§ 130 Abs 2 BDG:** „Im Falle des Todes des Beamten oder des Austrittes aus dem Dienstverhältnis erlischt die Vollziehbarkeit der
  Disziplinarstrafe.“
* **§ 284 Abs 115 Satz 3 BDG (sinngemäß):** Für bis Ende 2022 eingeleitete Disziplinarverfahren gilt § 117 Abs 2 in der früheren Fassung.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 95, 113 bis 115, 117, 121, 127, 129, 130 und 134a wurde nicht abgefragt.

## Spannungen

### § 117 Abs 2 Z 2: Mindestbetrag über dem Höchstbetrag
**Art:** Wortlaut. **Wortlaut:** bei Geldbuße oder Geldstrafe sind mindestens 10% des Monatsbezugs und höchstens 500 € zu zahlen; bei einem
Monatsbezug über 5 000 € liegt der Mindestbetrag über dem Höchstbetrag. **Modell:** beide Lesarten, Ergebnis offen zwischen 500 € und 10% des
Monatsbezugs; ohne Widerspruch der eine Betrag.

## Befunde

**Annahmen und Lesarten:**
* **Beträge des § 117:** in Zehntelcent gerechnet (10% eines Betrags in Cent ist diese Zahl in Zehntelcent), damit nichts gerundet werden muss.
* **Übergang (§ 284 Abs 115):** Für Verfahren, die bis 31. Dezember 2022 eingeleitet wurden, ist der frühere § 117 Abs 2 (Ermessen über den
  Kostenersatz) anzuwenden und hier nicht gerechnet.

## Nicht modelliert

* Die Ermessensgründe der Hereinbringung (§ 127 Abs 1) und die Verwendung der Gelder (§ 127 Abs 3); bei den Stellen je mit Folge.
* Das Gebührenanspruchsgesetz 1975 (§ 117 Abs 3), sinngemäß anzuwenden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 95, 113 bis 115, 117, 121, 127, 129, 130, 134a BDG (Strafverfahren, Absehen, Kostenbeitrag, Tilgung, Raten, Vollzug) | `bdg_kostenbeitrag_hoechstens_500_ausser_widerspruch`, `bdg_raten_hoechstens_36`

namespace AustrianLawLean.BDG.DisziplinarFolgen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Gericht und Disziplinarbehörde (§§ 95, 114) -/

/-- Folge eines Strafurteils nach § 95 Abs 1. -/
inductive Nachurteilsfolge where
  /-- Von der disziplinären Verfolgung ist abzusehen. -/
  | abzusehen
  /-- Disziplinärer Überhang: nach § 93 vorgehen. -/
  | nachParagraph93
  /-- Ob sich die Verletzung im Tatbestand erschöpft, ist offen. -/
  | offen
  /-- Keine rechtskräftige Verurteilung: Abs 1 regelt das nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 95 Abs 1. @key p95/abs1/satz1 @key p95/abs1/satz2 -/
def nachVerurteilung (rechtskraeftigVerurteilt : Bool) (erschoepftSich : Wertung) : Nachurteilsfolge :=
  if !rechtskraeftigVerurteilt then .nichtGeregelt
  else match erschoepftSich with
    | .ja => .abzusehen
    | .nein => .nachParagraph93
    | .offen => .offen

/-- Wer festgestellt hat. -/
inductive Feststeller where
  /-- Strafgericht (Urteil). -/
  | strafgericht
  /-- Verwaltungsgericht (Straferkenntnis). -/
  | verwaltungsgericht
  /-- Verwaltungsbehörde. -/
  | verwaltungsbehoerde
  deriving DecidableEq, Repr

/-- Was das Gericht zur Tatsache gesagt hat. -/
inductive Gerichtsbefund where
  /-- Im Spruch zugrunde gelegt. -/
  | festgestellt
  /-- Als nicht erweisbar angenommen. -/
  | nichtErweisbar
  /-- Nichts davon. -/
  | offen
  deriving DecidableEq, Repr

/-- § 95 Abs 2 Satz 1 und 2: Bindung an die Tatsachenfeststellung eines Gerichts: darf die Disziplinarbehörde die Tatsache als erwiesen annehmen?
    `none`: die Bestimmung bindet nicht. Die Straferkenntnisse von Verwaltungsbehörden nennt sie nicht. @key p95/abs2/satz1 @key p95/abs2/satz2 -/
def alsErwiesenAnnehmbar (f : Feststeller) (b : Gerichtsbefund) (rechtskraeftig : Bool) : Option Bool :=
  if f == .verwaltungsbehoerde || !rechtskraeftig then none
  else match b with
    | .festgestellt => some true
    | .nichtErweisbar => some false
    | .offen => none

/- @nicht-modelliert p95/abs2/satz3: Anmerkung über die Aufhebung des Abs 3; kein Normtext -/

/- @nicht-modelliert p114/abs1: Vorgehen nach § 78 StPO; ob anzuzeigen ist, hängt von dessen Wirkungsbereich und Ausnahmen ab
   (`StPO.AnzeigeBekanntmachung.anzeigepflichtNachAbs1`) und wird hier nicht entschieden -/

/-- § 114 Abs 2 Satz 1: Das Disziplinarverfahren wird unterbrochen, wenn die Behörde angezeigt hat oder von einem anhängigen Strafverfahren weiß.
    @key p114/abs2/satz1 -/
def unterbrochen (angezeigt kenntnisVonStrafverfahren : Bool) : Bool := angezeigt || kenntnisVonStrafverfahren

/-- § 114 Abs 2 Satz 2 und 3: Die Parteien sind zu verständigen; ein Einleitungsbeschluss bleibt trotz Unterbrechung zulässig.
    @key p114/abs2/satz2 @key p114/abs2/satz3 -/
def einleitungsbeschlussTrotzUnterbrechung : Bool := true

/-- § 114 Abs 3: Weiterführen und in erster Instanz binnen sechs Monaten abschließen, ab Einlangen der Mitteilung (Z 1) oder Abschluss oder
    Einstellung des Strafverfahrens (Z 2). Liegen beide Anlässe an verschiedenen Tagen vor, ist offen, von welchem die Frist läuft. Eine Folge der
    Überschreitung nennt das Gesetz nicht. @key p114/abs3/satz1 @key p114/abs3/z1/satz1 @key p114/abs3/z1/lita @key p114/abs3/z1/litb
    @key p114/abs3/z1/s1 @key p114/abs3/z2 -/
def abschlussfristEnde (mitteilungEingelangt abschlussStrafverfahren : Option Datum) : Option Datum :=
  match mitteilungEingelangt, abschlussStrafverfahren with
  | some m, some a => if m == a then some (m.plusMonate 6) else none
  | some m, none => some (m.plusMonate 6)
  | none, some a => some (a.plusMonate 6)
  | none, none => none

/-! ## Mehrere Beteiligte und Absehen von der Strafe (§§ 113, 115) -/

/-- § 113: Mehrere Beamte an einer Dienstpflichtverletzung: gemeinsames Verfahren, soweit sie demselben Ressort angehören. Sonst sagt die
    Bestimmung nichts. @key p113/t1 -/
def gemeinsamesVerfahren (beteiligte : Nat) (gleichesRessort : Bool) : Option Bool :=
  if decide (2 ≤ beteiligte) && gleichesRessort then some true else none

/-- § 115: Von der Strafe darf im Fall eines Schuldspruchs abgesehen werden, wenn es ohne Verletzung dienstlicher Interessen möglich ist und der
    Schuldspruch allein genügen wird. Ein „kann“, keine Pflicht. @key p115/t1 -/
def absehenVonStrafeErlaubt (schuldspruch : Bool) (ohneVerletzungDienstlicherInteressen schuldspruchGenuegt : Wertung) : Wertung :=
  Wertung.und (.ofBool schuldspruch) (Wertung.und ohneVerletzungDienstlicherInteressen schuldspruchGenuegt)

/-! ## Kosten (§§ 117, 134a) -/

/-- Ausgang des Verfahrens für die Kostenfrage. -/
inductive Ausgang where
  /-- Verfahren eingestellt. -/
  | eingestellt
  /-- Freispruch. -/
  | freispruch
  /-- Disziplinarverfügung. -/
  | verfuegung
  /-- Disziplinarstrafe durch die Disziplinarbehörde oder im Verfahren vor dem BVwG gegen deren Erkenntnis. -/
  | strafeDurchDisziplinarbehoerde
  /-- Schuldspruch ohne Strafe. -/
  | schuldspruchOhneStrafe
  deriving DecidableEq, Repr

/-- Wer die Verfahrenskosten trägt (Reisegebühren, Zeugen, Sachverständige, Dolmetscher). -/
inductive Kostentragung where
  /-- Der Bund. -/
  | bund
  /-- Bund trägt, der Beamte leistet einen Kostenbeitrag. -/
  | beitrag
  /-- Im Gesetz nicht ausgesprochen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 117 Abs 1 und Abs 2 Satz 1. @key p117/abs1/satz1 @key p117/abs1/z1 @key p117/abs1/z2 @key p117/abs1/z3 @key p117/abs1/s1
    @key p117/abs2/satz1 -/
def kostentragung (a : Ausgang) : Kostentragung :=
  match a with
  | .eingestellt | .freispruch | .verfuegung => .bund
  | .strafeDurchDisziplinarbehoerde => .beitrag
  | .schuldspruchOhneStrafe => .nichtGeregelt

/-- Höchstbetrag des Kostenbeitrags: 500 € in Zehntelcent. -/
def hoechstbeitrag : Nat := 500000

/-- Art der Strafe, nach der sich der Beitrag richtet. -/
inductive Beitragsfall where
  /-- Verweis. -/
  | verweis
  /-- Geldbuße oder Geldstrafe mit dem festgesetzten Betrag in Cent. -/
  | geld (strafe : Nat)
  /-- Entlassung, im Ruhestand Verlust aller Rechte und Ansprüche (§ 134a). -/
  | entlassungOderVerlust
  deriving DecidableEq, Repr

/-- Kostenbeitrag als Bereich in Zehntelcent; `unten = oben`, wenn der Wortlaut eindeutig ist. -/
structure Beitrag where
  /-- Untere Lesart. -/
  unten : Nat
  /-- Obere Lesart. -/
  oben : Nat
  deriving DecidableEq, Repr

/-- § 117 Abs 2 Z 1 bis 3: Bezug ist der Monatsbezug nach § 92 Abs 2, bei Ruhestandsbeamten der Ruhebezug (§ 134a). `bezug` und die Strafe in Cent,
    Ergebnis in Zehntelcent (10% eines Cent-Betrags ist dieselbe Zahl in Zehntelcent). Bei mindestens über höchstens stehen beide Lesarten.
    Für Verfahren, die bis 31. Dezember 2022 eingeleitet wurden, `none` (§ 284 Abs 115).
    @key p117/abs2/satz2 @key p117/abs2/z1 @key p117/abs2/z2 @key p117/abs2/z3 @key p134a/t1 -/
def kostenbeitrag (einleitung : Datum) (f : Beitragsfall) (bezug : Nat) : Option Beitrag :=
  if einleitung.le ⟨2022, 12, 31⟩ then none
  else match f with
    | .verweis => let b := min bezug hoechstbeitrag; some ⟨b, b⟩
    | .geld s =>
        if bezug ≤ hoechstbeitrag then let b := min (max s bezug) hoechstbeitrag; some ⟨b, b⟩
        else some ⟨hoechstbeitrag, bezug⟩
    | .entlassungOderVerlust => some ⟨hoechstbeitrag, hoechstbeitrag⟩

/-- Befund: Liegt der Mindestbetrag nicht über dem Höchstbetrag, ist der Beitrag nie höher als 500 €. -/
theorem bdg_kostenbeitrag_hoechstens_500_ausser_widerspruch (d : Datum) (f : Beitragsfall) (b : Nat) (x : Beitrag) (hb : b ≤ hoechstbeitrag)
    (h : kostenbeitrag d f b = some x) : x.oben ≤ hoechstbeitrag := by
  unfold kostenbeitrag at h
  split at h
  · exact absurd h (by simp)
  · cases f with
    | verweis => simp at h; subst h; exact Nat.min_le_right _ _
    | geld s =>
      injection h with h
      subst h
      exact Nat.min_le_right _ _
    | entlassungOderVerlust => simp at h; subst h; exact Nat.le_refl _

/-- § 117 Abs 2 Schlussteil: Die Kosten eines beigezogenen Verteidigers trägt die Beamtin oder der Beamte in allen Fällen.
    @key p117/abs2/s1 -/
def verteidigerkostenTraegtBeamter (_a : Ausgang) : Bool := true

/- @nicht-modelliert p117/abs3: Gebühren der Zeugen, Sachverständigen und Dolmetscher nach dem GebAG sinngemäß; eigenes Gesetz -/

/-! ## Folgen und Tilgung (§ 121) -/

/-- § 121 Abs 1: Über die Disziplinarstrafe hinaus darf eine Dienstpflichtverletzung zu keinen dienstrechtlichen Nachteilen führen.
    @key p121/abs1 -/
def weitererDienstrechtlicherNachteilErlaubt : Bool := false

/-- § 121 Abs 2: Darf die Bestrafung in einem weiteren Verfahren nicht berücksichtigt werden? `some true`, wenn drei Jahre nach Rechtskraft
    ohne Dienstpflichtverletzung abgelaufen sind; sonst sagt der Absatz nichts. @key p121/abs2 -/
def beruecksichtigungAusgeschlossen (rechtskraft heute : Datum) (dienstpflichtverletzungInDreiJahren : Bool) : Option Bool :=
  if !dienstpflichtverletzungInDreiJahren && !(heute.le (rechtskraft.plusJahre 3)) then some true else none

/-! ## Hereinbringung (§ 127) -/

/-- § 127 Abs 2 Satz 1: Die Disziplinarbehörde darf Raten bewilligen, höchstens 36 Monatsraten. @key p127/abs2/satz1 -/
def ratenZulaessig (monate : Nat) : Bool := decide (1 ≤ monate) && decide (monate ≤ 36)

/-- Befund: Mehr als 36 Monatsraten gibt es nicht. -/
theorem bdg_raten_hoechstens_36 (n : Nat) (h : ratenZulaessig n = true) : n ≤ 36 := by
  simp [ratenZulaessig] at h; omega

/-- Hereinbringung. -/
inductive Hereinbringung where
  /-- Abzug vom Monatsbezug (Dienststand). -/
  | abzugMonatsbezug
  /-- Abzug vom Ruhebezug (Ruhestand). -/
  | abzugRuhebezug
  /-- Zur Leistung verhalten, nötigenfalls nach dem VVG. -/
  | vvg
  deriving DecidableEq, Repr

/-- § 127 Abs 2 Satz 2 und Schlussteil: Das Ressort bringt herein. @key p127/abs2/satz2 @key p127/abs2/z1 @key p127/abs2/z2 @key p127/abs2/s1 -/
def hereinbringung (ruhestand abzugMoeglich : Bool) : Hereinbringung :=
  if !abzugMoeglich then .vvg else if ruhestand then .abzugRuhebezug else .abzugMonatsbezug

/- @nicht-modelliert p127/abs1: Bedachtnahme auf persönliche und wirtschaftliche Verhältnisse bei der Hereinbringung; Ermessen ohne Schwelle
   @nicht-modelliert p127/abs3/satz1: Verwendung für Wohlfahrtszwecke; Innenverhältnis ohne Rechtsfolge für die Bestraften
   @nicht-modelliert p127/abs3/satz2: Verordnung je Ressort über die Verwendung; kein Betrag im Gesetz -/

/-! ## Beschwerde und Vollzug (§§ 129, 130) -/

/-- § 129: Auf Beschwerde des Beschuldigten darf nicht zu seinen Ungunsten geändert werden. Beschwert sich (auch) die Disziplinaranwaltschaft, sagt
    der Satz dazu nichts. @key p129/t1 -/
def verschlechterungVerboten (beschwerdeBeschuldigter beschwerdeAnwalt : Bool) : Option Bool :=
  if beschwerdeBeschuldigter && !beschwerdeAnwalt then some true else none

/- @nicht-modelliert p130/abs1: Die Leitung der Disziplinarbehörde veranlasst den Vollzug nach Rechtskraft durch die Dienstbehörde; Zuständigkeit,
   das Modul rechnet nicht, ob vorher vollzogen werden darf -/

/-- Wodurch die Vollziehbarkeit erlöschen könnte. -/
inductive Ereignis where
  /-- Tod. -/
  | tod
  /-- Austritt aus dem Dienstverhältnis. -/
  | austritt
  /-- Andere Auflösung oder Ruhestand. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 130 Abs 2: Bei Tod oder Austritt erlischt die Vollziehbarkeit; für andere Enden sagt der Absatz nichts. @key p130/abs2 -/
def vollziehbarkeitErlischt (e : Ereignis) : Wertung :=
  match e with
  | .tod | .austritt => .ja
  | .anderes => .offen

example :
    nachVerurteilung true .ja = .abzusehen ∧ nachVerurteilung true .nein = .nachParagraph93 ∧ nachVerurteilung true .offen = .offen ∧
    nachVerurteilung false .ja = .nichtGeregelt ∧ alsErwiesenAnnehmbar .strafgericht .festgestellt true = some true ∧
    alsErwiesenAnnehmbar .verwaltungsgericht .nichtErweisbar true = some false ∧ alsErwiesenAnnehmbar .strafgericht .offen true = none ∧
    alsErwiesenAnnehmbar .strafgericht .festgestellt false = none ∧ alsErwiesenAnnehmbar .verwaltungsbehoerde .festgestellt true = none ∧
    unterbrochen true false = true ∧ unterbrochen false true = true ∧
    unterbrochen false false = false ∧ einleitungsbeschlussTrotzUnterbrechung = true ∧
    gemeinsamesVerfahren 2 true = some true ∧ gemeinsamesVerfahren 1 true = none ∧ gemeinsamesVerfahren 2 false = none ∧
    absehenVonStrafeErlaubt true .ja .ja = .ja ∧ absehenVonStrafeErlaubt true .nein .ja = .nein ∧
    absehenVonStrafeErlaubt true .ja .offen = .offen ∧ absehenVonStrafeErlaubt false .ja .ja = .nein := by
  decide

example :
    abschlussfristEnde (some ⟨2027, 3, 31⟩) none = some ⟨2027, 9, 30⟩ ∧ abschlussfristEnde none (some ⟨2027, 1, 1⟩) = some ⟨2027, 7, 1⟩ ∧
    abschlussfristEnde (some ⟨2027, 1, 1⟩) (some ⟨2027, 1, 1⟩) = some ⟨2027, 7, 1⟩ ∧
    abschlussfristEnde (some ⟨2027, 2, 1⟩) (some ⟨2027, 1, 1⟩) = none ∧ abschlussfristEnde none none = none := by
  decide +kernel

/-- Beispiel: Monatsbezug 4 000 € (400 000 Cent, 10% sind 400 €), Geldbuße 2 000 € (200 000 Cent): Beitrag 400 €; Geldstrafe 20 000 € (2 000 000 Cent):
    500 €; Monatsbezug 6 000 €: Lesarten 500 € und 600 €. -/
example :
    kostentragung .eingestellt = .bund ∧ kostentragung .freispruch = .bund ∧ kostentragung .verfuegung = .bund ∧
    kostentragung .strafeDurchDisziplinarbehoerde = .beitrag ∧ kostentragung .schuldspruchOhneStrafe = .nichtGeregelt ∧
    kostenbeitrag ⟨2027, 1, 1⟩ .verweis 400000 = some ⟨400000, 400000⟩ ∧ kostenbeitrag ⟨2027, 1, 1⟩ .verweis 600000 = some ⟨500000, 500000⟩ ∧
    kostenbeitrag ⟨2027, 1, 1⟩ (.geld 200000) 400000 = some ⟨400000, 400000⟩ ∧
    kostenbeitrag ⟨2027, 1, 1⟩ (.geld 450000) 400000 = some ⟨450000, 450000⟩ ∧
    kostenbeitrag ⟨2027, 1, 1⟩ (.geld 2000000) 400000 = some ⟨500000, 500000⟩ ∧
    kostenbeitrag ⟨2027, 1, 1⟩ (.geld 200000) 500000 = some ⟨500000, 500000⟩ ∧
    kostenbeitrag ⟨2027, 1, 1⟩ (.geld 200000) 600000 = some ⟨500000, 600000⟩ ∧
    kostenbeitrag ⟨2027, 1, 1⟩ .entlassungOderVerlust 300000 = some ⟨500000, 500000⟩ ∧
    kostenbeitrag ⟨2022, 12, 31⟩ .verweis 400000 = none ∧ kostenbeitrag ⟨2023, 1, 1⟩ .verweis 400000 = some ⟨400000, 400000⟩ ∧
    verteidigerkostenTraegtBeamter .freispruch = true := by
  decide

example :
    weitererDienstrechtlicherNachteilErlaubt = false ∧ beruecksichtigungAusgeschlossen ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ false = none ∧
    beruecksichtigungAusgeschlossen ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ false = some true ∧
    beruecksichtigungAusgeschlossen ⟨2027, 3, 1⟩ ⟨2031, 1, 1⟩ true = none ∧ ratenZulaessig 36 = true ∧ ratenZulaessig 37 = false ∧
    ratenZulaessig 0 = false ∧ ratenZulaessig 1 = true ∧ hereinbringung false true = .abzugMonatsbezug ∧
    hereinbringung true true = .abzugRuhebezug ∧ hereinbringung false false = .vvg ∧ hereinbringung true false = .vvg ∧
    verschlechterungVerboten true false = some true ∧ verschlechterungVerboten true true = none ∧ verschlechterungVerboten false true = none ∧
    vollziehbarkeitErlischt .tod = .ja ∧
    vollziehbarkeitErlischt .austritt = .ja ∧ vollziehbarkeitErlischt .anderes = .offen := by
  decide +kernel

/- Mutationsprüfung (`tools/mutiere.py`, 1. Jänner 2027): 99 Mutanten, 91 gültig, 90 getötet; der Überlebende vertauscht die Argumente von `Wertung.und` und ist gleichwertig. -/

end AustrianLawLean.BDG.DisziplinarFolgen
