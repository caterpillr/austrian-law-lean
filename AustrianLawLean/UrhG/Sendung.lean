import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Urheberrecht: Senderecht, verschlüsselte und Satellitensendung (§§ 17 bis 17b UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 17 (`NOR40241389`), § 17a (`NOR12038394`),
§ 17b (`NOR12038395`).

Historisch: § 17 (`NOR12024418`), in Kraft vom 23. Juli 1980 bis 31. Dezember 2021.

Ergänzend gelesen: § 116 Abs 13 und 14.

Zitate:
* **§ 17 Abs 1 UrhG:** „Der Urheber hat das ausschließliche Recht, das Werk durch Rundfunk oder auf eine ähnliche Art zu senden.“
* **§ 17 Abs 2 UrhG:** „Einer Rundfunksendung steht es gleich, wenn ein Werk von einer im In- oder im Ausland gelegenen Stelle aus der Öffentlichkeit im Inland,
  ähnlich wie durch Rundfunk, aber mit Hilfe von Leitungen wahrnehmbar gemacht wird.“
* **§ 17 Abs 3 UrhG:** „Die gleichzeitige, vollständige und unveränderte Übermittlung von Rundfunksendungen des Österreichischen Rundfunks mit Hilfe von
  Leitungen im Inland gilt als Teil der ursprünglichen Rundfunksendung.“
* **§ 17 Abs 4 Satz 1 und 2 UrhG:** „so gelten der Rundfunkunternehmer und der Signalverteiler als Teilnehmer an einer einzigen Sendung“, „Dies gilt nicht, wenn
  der Rundfunkunternehmer das Werk auch selbst sendet.“
* **§ 17a UrhG:** „liegt eine Rundfunksendung nur dann vor, wenn die Mittel zur Entschlüsselung der Sendung durch den Rundfunkunternehmer selbst oder mit seiner
  Zustimmung der Öffentlichkeit zugänglich gemacht worden sind.“
* **§ 17b Abs 1 Satz 2 UrhG:** „Die Rundfunksendung über Satellit findet daher vorbehaltlich des Abs. 2 nur in dem Staat statt, in dem diese Eingabe vorgenommen
  wird.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die RIS-Konsolidierung zeigt § 17 Abs 2 im Text des Abs 1, obwohl BGBl. Nr. 321/1980 ihn als eigenen Absatz neu fasste (`site/ris-abweichungen/`); der Schlüssel dafür ist `abs1/satz2`.

## Rechtsprechung

`ris.py judikatur "UrhG §17" --gericht Justiz` (29 Rechtssätze, zehn geladen), § 17a (keine), § 17b (2); als Rechtssätze gelesen.

* **RS0123993**, **RS0123994** (4 Ob 89/08d): Die vollständige, unveränderte Übermittlung der ORF-Programme per Streaming über ein Mobilfunknetz ist Teil der
  ursprünglichen Sendung; eine technisch bedingte geringe Verschlechterung schadet nicht (zur Altfassung).
* **RS0134591** (4 Ob 109/23t): Das Sendelandprinzip gilt auch für Satellitenbouquet-Anbieter. **RS0077002** (4 Ob 19/91): Bei gezielter Ausstrahlung über die
  Grenzen hinaus kommt es auf das Recht auch anderer Länder an (zu einer älteren Fassung, nicht gerechnet).
* **RS0077131** (4 Ob 309/86): Die Übertragung von Videofilmen aus einer Hotelzentrale in die Zimmer ist eine öffentliche Aufführung (§ 18), kein Senden.

## Geltung

§ 17 Abs 3 und 4 gelten seit 1. Jänner 2022 (§ 116 Abs 13). Davor galt `NOR12024418`: Übermittlungen durch eine Rundfunkvermittlungsanlage und durch eine
Gemeinschaftsantennenanlage (zusammenhängende Grundstücke ohne öffentlichen Weg und höchstens 500 Meter Abstand, oder höchstens 500 Teilnehmer) waren keine
neue Sendung; daneben die ORF-Regel. Vor dem 23. Juli 1980 antwortet das Modul offen. § 116 Abs 14: Für Direkteinspeisungen mit Bewilligung vor dem 7. Juni 2021
ist eine weitere Bewilligung erst nach dem 6. Juni 2025 erforderlich.

## Nicht modelliert

* @nicht-modelliert 10001848/p17/abs4/satz4: Verweis auf §§ 59a und 59b, dort gerechnet.
* @nicht-modelliert 10001848/p17b/abs2/satz1: Satzteil, der in zwei Teile zerfällt; das Schutzniveau und die Folge stehen in `sendestaat`.

## Annahmen

* Soweit eine Funktion es nicht als Eingabe führt: Es geht um ein geschütztes Werk (§ 1), der Schutz läuft (§§ 60 ff) und keine freie Werknutzung (§§ 41 ff) und keine
  Einwilligung greift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17–17b UrhG, OGH RS0123993, RS0134591 | `urhg_orf_kabel_teil_der_sendung`, `urhg_satellit_nur_eingabestaat`, `urhg_direkteinspeisung_beispiele`

namespace AustrianLawLean.UrhG.Sendung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge ausgeschlossenWenn)

/-- § 17 Abs 1: Fällt die Nutzung unter das Senderecht? `gesendet`: Das Werk wird durch Rundfunk oder auf ähnliche Art gesendet.
    @key 10001848/p17/abs1/satz1 -/
def sendungVorbehalten (geschuetzt schutzLaeuft gesendet : Wertung) : Wertung := und geschuetzt (und schutzLaeuft gesendet)

/-- § 17 Abs 2: Wahrnehmbarmachen für die Öffentlichkeit im Inland, ähnlich wie durch Rundfunk, aber über Leitungen, steht einer Rundfunksendung gleich (Stelle im
    In- oder Ausland). Der Abruf zu Zeiten der eigenen Wahl ist nicht ähnlich wie Rundfunk; er fällt unter § 18a.
    @key 10001848/p17/abs1/satz2 -/
def leitungssendungGleichgestellt (ueberLeitungen aehnlichWieRundfunk oeffentlichkeitImInland : Wertung) : Wertung :=
  und ueberLeitungen (und aehnlichWieRundfunk oeffentlichkeitImInland)

theorem urhg_senderecht_beispiele :
    sendungVorbehalten ja ja ja = ja ∧ sendungVorbehalten ja nein ja = nein ∧ sendungVorbehalten nein ja ja = nein ∧ sendungVorbehalten offen ja ja = offen ∧
    sendungVorbehalten ja ja nein = nein ∧
    leitungssendungGleichgestellt ja ja ja = ja ∧ leitungssendungGleichgestellt ja ja nein = nein ∧ leitungssendungGleichgestellt nein ja ja = nein ∧
    leitungssendungGleichgestellt ja nein ja = nein := by decide

/-- Über welche Anlage übermittelt wird (für die Zeit vor 2022). -/
inductive Anlage where
  | rundfunkvermittlungsanlage
  /-- Gemeinschaftsantenne; `zusammenhaengendOhneWegBis500m`: Grundstücke zusammenhängend, kein öffentlicher Weg, Antenne höchstens 500 m; `teilnehmer`. -/
  | gemeinschaftsantenne (zusammenhaengendOhneWegBis500m : Bool) (teilnehmer : Nat)
  | andere
  deriving DecidableEq, Repr

/-- § 17 Abs 3: Gilt die Übermittlung nicht als neue Sendung? `orf`: gleichzeitige, vollständige und unveränderte Übermittlung von ORF-Sendungen im Inland über
    Leitungen. `nein` heißt: keine dieser Regeln greift (ob eine neue Sendung vorliegt, ist damit nicht gesagt). Vor 2022: Fassung `NOR12024418`.
    @key 10001848/p17/abs3 -/
def keineNeueSendung (tag : Datum) (orf : Wertung) (a : Anlage) : Wertung :=
  if tag.toTag < (Datum.mk 1980 7 23).toTag then offen
  else if tag.toTag < (Datum.mk 2022 1 1).toTag then
    match a with
    | .rundfunkvermittlungsanlage => ja
    | .gemeinschaftsantenne kurz n => if kurz || decide (n ≤ 500) then ja else orf
    | .andere => orf
  else orf

theorem urhg_orf_kabel_teil_der_sendung (a : Anlage) : keineNeueSendung ⟨2027, 1, 1⟩ ja a = ja := by
  have h' : ¬ (Datum.mk 2027 1 1).toTag < (Datum.mk 1980 7 23).toTag := by decide +kernel
  have h'' : ¬ (Datum.mk 2027 1 1).toTag < (Datum.mk 2022 1 1).toTag := by decide +kernel
  simp [keineNeueSendung, h', h'']

theorem urhg_gemeinschaftsantenne_beispiele :
    keineNeueSendung ⟨2021, 12, 31⟩ nein (.gemeinschaftsantenne false 500) = ja ∧ keineNeueSendung ⟨2021, 12, 31⟩ nein (.gemeinschaftsantenne false 501) = nein ∧
    keineNeueSendung ⟨2021, 12, 31⟩ nein (.gemeinschaftsantenne true 900) = ja ∧ keineNeueSendung ⟨2022, 1, 1⟩ nein (.gemeinschaftsantenne true 900) = nein ∧
    keineNeueSendung ⟨2021, 12, 31⟩ nein .rundfunkvermittlungsanlage = ja ∧ keineNeueSendung ⟨2021, 12, 31⟩ offen .andere = offen ∧
    keineNeueSendung ⟨2021, 12, 31⟩ nein (.gemeinschaftsantenne false 900) = nein ∧ keineNeueSendung ⟨1980, 7, 22⟩ ja .andere = offen ∧
    keineNeueSendung ⟨1980, 7, 23⟩ nein .rundfunkvermittlungsanlage = ja ∧ keineNeueSendung ⟨2027, 1, 1⟩ offen .andere = offen := by decide +kernel

/-- Ergebnis der Direkteinspeisung (§ 17 Abs 4). -/
inductive Einspeisung where
  /-- Beide brauchen die Erlaubnis: eine einzige Sendung. -/
  | beideErlaubnis
  /-- Satz 2: Der Sender sendet auch selbst; Satz 1 gilt nicht. -/
  | nichtAbs4
  /-- Übergang (§ 116 Abs 14): die weitere Bewilligung ist erst nach dem 6. Juni 2025 nötig. -/
  | weitereBewilligungNochNichtNoetig
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 4: `einspeisung`: Der Sender übermittelt an einen Signalverteiler, ohne dass es dabei öffentlich wird; `verteilerMachtWahrnehmbar`: der Verteiler macht es
    unmittelbar einer Öffentlichkeit wahrnehmbar; `sendetAuchSelbst` (Satz 2); `bewilligtVor7Juni2021`.
    @key 10001848/p17/abs4/satz1
    @key 10001848/p17/abs4/satz2
    * @key 10001848/p116/abs14 -/
def direkteinspeisung (tag : Datum) (einspeisung verteilerMachtWahrnehmbar sendetAuchSelbst : Wertung) (bewilligtVor7Juni2021 : Bool) : Einspeisung :=
  if tag.toTag < (Datum.mk 2022 1 1).toTag then .offen
  else
    match und einspeisung verteilerMachtWahrnehmbar, sendetAuchSelbst with
    | .nein, _ => .nichtAbs4
    | _, .ja => .nichtAbs4
    | .ja, .nein => if bewilligtVor7Juni2021 && decide (tag.toTag ≤ (Datum.mk 2025 6 6).toTag) then .weitereBewilligungNochNichtNoetig else .beideErlaubnis
    | _, _ => .offen

theorem urhg_direkteinspeisung_beispiele :
    direkteinspeisung ⟨2027, 1, 1⟩ ja ja nein false = .beideErlaubnis ∧ direkteinspeisung ⟨2027, 1, 1⟩ ja ja ja false = .nichtAbs4 ∧
    direkteinspeisung ⟨2027, 1, 1⟩ nein ja nein false = .nichtAbs4 ∧ direkteinspeisung ⟨2027, 1, 1⟩ ja nein nein false = .nichtAbs4 ∧
    direkteinspeisung ⟨2027, 1, 1⟩ offen ja nein false = .offen ∧ direkteinspeisung ⟨2027, 1, 1⟩ ja ja offen false = .offen ∧
    direkteinspeisung ⟨2021, 12, 31⟩ ja ja nein false = .offen ∧ direkteinspeisung ⟨2022, 1, 1⟩ ja ja nein false = .beideErlaubnis ∧
    direkteinspeisung ⟨2025, 6, 6⟩ ja ja nein true = .weitereBewilligungNochNichtNoetig ∧ direkteinspeisung ⟨2025, 6, 7⟩ ja ja nein true = .beideErlaubnis ∧
    direkteinspeisung ⟨2025, 6, 6⟩ ja ja nein false = .beideErlaubnis := by decide +kernel

/-- Wer das Recht eines Signalverteilers geltend macht. -/
inductive Geltendmacher where
  | verwertungsgesellschaft
  | urheber
  deriving DecidableEq, Repr

/-- § 17 Abs 4 Satz 3: Das Recht, ein Werk als Signalverteiler unmittelbar wahrnehmbar zu machen, kann nur von Verwertungsgesellschaften geltend gemacht werden.
    @key 10001848/p17/abs4/satz3 -/
def verteilerRechtGeltendmachbar : Geltendmacher → Bool
  | .verwertungsgesellschaft => true
  | .urheber => false

/-- § 17a: Bei verschlüsselter Sendung liegt eine Rundfunksendung nur vor, wenn die Entschlüsselung durch den Rundfunkunternehmer oder mit seiner Zustimmung
    öffentlich zugänglich ist. `ausgeschlossen`: keine Rundfunksendung; sonst sagt § 17a nichts.
    @key 10001848/p17a/t1 -/
def sendungAusgeschlossen (verschluesselt entschluesselungZugaenglich : Wertung) : Anspruchsfolge :=
  ausgeschlossenWenn (und verschluesselt (nicht entschluesselungZugaenglich))

theorem urhg_verschluesselung_beispiele :
    sendungAusgeschlossen ja nein = .ausgeschlossen ∧ sendungAusgeschlossen ja ja = .nichtAusDieser ∧ sendungAusgeschlossen nein nein = .nichtAusDieser ∧
    sendungAusgeschlossen ja offen = .offen := by decide

/-- Wo die Satellitensendung stattfindet. -/
inductive Staat where
  | eingabestaat
  | erdfunkstationStaat
  | hauptniederlassungStaat
  | offen
  deriving DecidableEq, Repr

/-- § 17b Abs 1 und 2: Wo findet die Satellitensendung statt? `eingabeImEwr`, `schutzniveauImEingabestaat` (der Richtlinie 93/83/EWG), `erdfunkstationImEwr`,
    `hauptniederlassungImEwr` (der Auftraggeber). Ohne Anknüpfung sagt Abs 2 nichts.
    @key 10001848/p17b/abs1/satz1
    @key 10001848/p17b/abs1/satz2
    @key 10001848/p17b/abs2/satz2
    @key 10001848/p17b/abs2/z1
    @key 10001848/p17b/abs2/z2 -/
def sendestaat (eingabeImEwr schutzniveauImEingabestaat erdfunkstationImEwr hauptniederlassungImEwr : Wertung) : Staat :=
  match oder eingabeImEwr schutzniveauImEingabestaat with
  | .ja => .eingabestaat
  | .offen => .offen
  | .nein =>
    match erdfunkstationImEwr with
    | .ja => .erdfunkstationStaat
    | .offen => .offen
    | .nein => if hauptniederlassungImEwr = ja then .hauptniederlassungStaat else .offen

theorem urhg_satellit_nur_eingabestaat (s e h : Wertung) : sendestaat ja s e h = .eingabestaat := by
  cases s <;> rfl

theorem urhg_sendestaat_beispiele :
    sendestaat nein ja nein nein = .eingabestaat ∧ sendestaat nein nein ja nein = .erdfunkstationStaat ∧ sendestaat nein nein nein ja = .hauptniederlassungStaat ∧
    sendestaat nein nein nein nein = .offen ∧ sendestaat nein nein offen ja = .offen ∧ sendestaat nein offen ja ja = .offen ∧ sendestaat offen ja ja ja = .eingabestaat := by decide

/-- § 17b Abs 3: In den Fällen des Abs 2 gilt das Betreiben der Erdfunkstation oder die Auftragserteilung als Sendung im Sinn des § 17 Abs 1.
    @key 10001848/p17b/abs3 -/
def handlungAlsSendung (s : Staat) : Wertung :=
  match s with
  | .erdfunkstationStaat | .hauptniederlassungStaat => ja
  | .eingabestaat => nein
  | .offen => offen

theorem urhg_satellit_abs3_beispiele :
    handlungAlsSendung .erdfunkstationStaat = ja ∧ handlungAlsSendung .hauptniederlassungStaat = ja ∧ handlungAlsSendung .eingabestaat = nein ∧
    handlungAlsSendung .offen = offen := by decide

theorem urhg_verteiler_nur_ueber_vg : verteilerRechtGeltendmachbar .verwertungsgesellschaft = true ∧ verteilerRechtGeltendmachbar .urheber = false := by decide

end AustrianLawLean.UrhG.Sendung
