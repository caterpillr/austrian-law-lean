import AustrianLawLean.ASchG.Laerm
import AustrianLawLean.AZG.Nachtarbeit12a
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Untersuchungen vor und während gefährlicher Arbeit (§§ 49 bis 51 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 49 (`NOR12108946`), § 50 (`NOR12108947`), § 51 (`NOR12108948`).

Dazu aus der Verordnung über die Gesundheitsüberwachung (BGBl. II Nr. 27/1997): § 2 (`NOR40274800`), § 3 (`NOR40161230`), § 3a (`NOR40035721`), § 3b (`NOR40266597`), § 4 (`NOR40161232`), § 5 (`NOR40274797`), § 6 (`NOR40266599`), § 7 (`NOR40090966`). Die Abstände stehen in ihrer Anlage 1 (`NOR40274799`).

* **Pflicht vor Beginn und dann regelmäßig:** bei Arbeit mit bestimmten Stoffen wie Blei, Benzol oder Schweißrauch, mit schwerem Atemschutz, in der Gasrettung und bei besonders belastender Hitze. Ohne Untersuchung darf niemand damit arbeiten.
* **Ausnahmen bei Stoffen:** wenn nichts entweichen kann, im Wochenschnitt höchstens eine Stunde am Tag damit gearbeitet wird oder die Belastung nachweislich sehr niedrig ist. Für eindeutig krebserzeugende Stoffe gilt die Stundenregel nicht.
* **Lärm über 85 Dezibel:** Hörtest vor Beginn und dann alle fünf Jahre. Ob jemand Gehörschutz trägt, spielt keine Rolle.
* **Auf eigenen Wunsch:** bei Nachtarbeit, krebserzeugenden Stoffen, Krankheitserregern, starken Vibrationen, Arbeit in der Sonne und einigen anderen Belastungen.
* **Seit wann:** § 49 und § 50 gelten in dieser Fassung seit 1. Juli 1995, § 51 seit 1. März 1997. Die Verordnung ist nur in der Fassung vom 28. Dezember 2026 geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §49`, `§50` und `§51`. Treffer gibt es nur beim VwGH zu § 49.

* **VwGH 30. 5. 1997, 97/02/0096:** Fehlt die Untersuchung bei mehreren Beschäftigten, sind das mehrere Straftaten. Eine „tägliche“ Einwirkung meint die Zeit an einem einzelnen Arbeitstag, sie muss nicht an jedem Tag vorkommen. Das betraf die frühere Verordnung.
* **VwGH 31. 3. 2006, 2006/02/0021:** bestätigt das für das ASchG.

## Zweifel

* **Gefährliche Tätigkeit, die nicht in der Verordnung steht:** § 49 Abs 1 verlangt die Untersuchung allgemein, wenn eine Berufskrankheit droht und eine Untersuchung vorbeugend nützt. Für nicht genannte Tätigkeiten schreibt sie das Arbeitsinspektorat mit Bescheid vor. Ob die Pflicht schon vorher gilt, ist `offen`.
* **Leichte Atemschutzmasken:** § 49 Abs 2 nennt häufiges und längeres Tragen, die Verordnung nur Geräte über 5 Kilogramm und mehr als 30 Minuten. Bei leichteren Geräten ist das Ergebnis `offen`.
* **Sauerstoff unter 15 Prozent:** Die Verordnung regelt nur 15 bis unter 17 Prozent. Darunter ist das Ergebnis `offen`.
* **Belastung sehr niedrig bei Stoffen, die durch die Haut gehen:** Eine eigene Messung genügt dafür nicht. Die Ausnahme für Vergleichsdaten nach § 2 Abs 5 der Verordnung nennt diese Einschränkung aber nicht.

## Nicht modelliert

* @nicht-modelliert 10008910/p49/abs4: Richtlinien bei Untersuchungen nach Bescheid.
* @nicht-modelliert 10008910/p49/abs5: Inhalt des Bescheids.
* @nicht-modelliert 10008910/p49/abs6: Aufhebung des Bescheids.
* @nicht-modelliert 10008910/p51/abs3: Arbeitsinspektorat kann Untersuchungen empfehlen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 49 bis 51 ASchG: Pflichtuntersuchung bei gefährlichen Stoffen, Hörtest bei Lärm, Untersuchung auf Wunsch, Abstände | `ohne_untersuchung_keine_arbeit`, `hoertest_ab_85_dezibel`, `nachtarbeit_auf_wunsch`, `naechste_untersuchung`

namespace AustrianLawLean.ASchG.Gesundheitsuntersuchungen

open Grundlagen Grundlagen.Wertung

/-- Stoffe nach § 2 Abs 1 der Verordnung, für die Anlage 1 eigene Abstände nennt. -/
inductive Stoff where
  | blei
  /-- Blei bei der Glasherstellung oder Akkumulatorenfertigung. -/
  | bleiGlasAkku
  /-- Blei bei Rostschutzarbeiten. -/
  | bleiRostschutz
  | quecksilber
  /-- Quecksilber beim Recycling von Leuchtstoffröhren oder der Entsorgung von Amalgam. -/
  | quecksilberRecycling
  | quarzfeinstaub
  /-- Asbesthaltiger Staub oder Hartmetallstaub. -/
  | asbestOderHartmetall
  | schweissrauch
  /-- Rohparaffin, Teer, Pech und Ähnliches. `gefaehrdungMoeglich`: Das ergibt die Beurteilung der Gefahren. -/
  | teer (gefaehrdungMoeglich : Bool)
  | benzol
  /-- Benzol bei Kokereiarbeiten. -/
  | benzolKokerei
  /-- Anderer Stoff der Liste mit einem Abstand von einem Jahr, etwa Chrom VI, Nickel, Toluol oder Isocyanate. -/
  | anderer
  deriving DecidableEq, Repr

/-- Nachweis, dass die Belastung höchstens die Hälfte des MAK-Werts oder ein Zwanzigstel des TRK-Werts beträgt. -/
inductive Nachweis where
  | keiner
  /-- Repräsentative Messung im Betrieb. -/
  | gemessen
  /-- Bewertung mit Vergleichsdaten nach § 2 Abs 5 der Verordnung. -/
  | vergleichsdaten
  deriving DecidableEq, Repr

/-- Umgang mit dem Stoff. -/
structure Umgang where
  /-- Der Stoff kann beim normalen Arbeiten nicht in den Raum entweichen. -/
  geschlossen : Bool
  /-- Minuten je Arbeitstag im Schnitt einer Arbeitswoche. -/
  minuten : Nat
  /-- Eindeutig krebserzeugend nach der Grenzwerteverordnung. -/
  krebserzeugend : Bool
  /-- Mit „H“ gekennzeichnet, geht also durch die Haut. -/
  durchDieHaut : Bool
  nachweis : Nachweis
  /-- In drei Untersuchungen hintereinander waren die Werte im Körper nicht über den Referenzwerten. Das zählt nur bei krebserzeugenden Stoffen. -/
  dreimalUnauffaellig : Bool
  /-- Nur für Quarzfeinstaub: Der MAK-Wert ist nachweislich eingehalten und die Belastung möglichst niedrig. -/
  quarzwertEingehalten : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 1 bis 5 der Verordnung: Ist die Untersuchung wegen dieses Stoffs nötig? -/
def stoffUntersuchung (s : Stoff) (u : Umgang) : Bool :=
  let ausgenommen := u.geschlossen
    || (u.minuten ≤ 60 && (!u.krebserzeugend || s = .quarzfeinstaub))
    || (u.nachweis = .gemessen && !u.durchDieHaut)
    || u.nachweis = .vergleichsdaten
    || (u.krebserzeugend && u.dreimalUnauffaellig)
    || (s = .quarzfeinstaub && u.quarzwertEingehalten)
  s ≠ .teer false && !ausgenommen

/-- Tätigkeit, die eine Untersuchung nötig machen kann. -/
inductive Taetigkeit where
  | mitStoff (s : Stoff) (u : Umgang)
  /-- Atemschutzgerät. `minuten`: durchgehend getragen. `haeufigUndLaenger`: Es muss häufiger und länger andauernd getragen werden. -/
  | atemschutz (gramm minuten : Nat) (haeufigUndLaenger : Wertung)
  /-- Gasrettungsdienst, Grubenwehr oder deren ortskundige Führung. -/
  | gasrettung
  /-- `besondersBelastend`: Hitze im Sinn des Art. VII Abs 2 Z 2 des Nachtschwerarbeitsgesetzes. -/
  | hitze (besondersBelastend : Wertung)
  /-- Unter Tage im Bergbau. -/
  | unterTage (alter : Nat)
  /-- Raum mit weniger Sauerstoff zum Schutz vor Bränden, in Zehntelprozent. -/
  | wenigSauerstoff (zehntelprozent : Nat)
  /-- Andere Tätigkeit. `bescheid`: Das Arbeitsinspektorat hat Untersuchungen vorgeschrieben. `berufskrankheitDroht`: Es droht eine Berufskrankheit und eine Untersuchung nützt vorbeugend. -/
  | andere (bescheid : Bool) (berufskrankheitDroht : Wertung)
  deriving DecidableEq, Repr

/-- § 49 Abs 1 bis 3 mit §§ 2 bis 3b der Verordnung: Ist eine Untersuchung vor Beginn und danach regelmäßig Pflicht?
    * @key 10008910/p49/abs2
    * @key 10008910/p49/abs3 -/
def pflicht : Taetigkeit → Wertung
  | .mitStoff s u => Wertung.ofBool (stoffUntersuchung s u)
  | .atemschutz g m h => if g > 5000 && m > 30 then .ja else Wertung.und h .offen
  | .gasrettung => .ja
  | .hitze h => h
  | .unterTage alter => Wertung.ofBool (alter < 21)
  | .wenigSauerstoff z => if z ≥ 170 then .nein else if z ≥ 150 then .ja else .offen
  | .andere bescheid b => if bescheid then .ja else Wertung.und b .offen

/-- § 49 Abs 1: Ist es wegen einer fehlenden Untersuchung verboten, jemanden mit dieser Tätigkeit zu beschäftigen? `aktuell`: Die Untersuchung vor Beginn und alle inzwischen fälligen sind gemacht.
    * @key 10008910/p49/abs1 -/
def verbotenOhneUntersuchung (t : Taetigkeit) (aktuell : Bool) : Wertung := Wertung.und (pflicht t) (Wertung.ofBool !aktuell)

/-- Abstand zwischen zwei Untersuchungen. -/
inductive Abstand where
  | tage (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- Anlage 1 Teil I der Verordnung für Stoffe. -/
def stoffAbstand : Stoff → Abstand
  | .bleiRostschutz => .tage 28
  | .bleiGlasAkku | .quecksilberRecycling | .benzolKokerei => .monate 3
  | .blei | .quecksilber | .benzol | .anderer => .monate 12
  | .quarzfeinstaub | .asbestOderHartmetall | .schweissrauch | .teer _ => .monate 24

/-- Anlage 1 Teil I der Verordnung: üblicher Abstand. Bei einem Bescheid nach § 49 Abs 3 steht er im Bescheid, hier `none`. -/
def abstand : Taetigkeit → Option Abstand
  | .mitStoff s _ => some (stoffAbstand s)
  | .atemschutz .. | .gasrettung | .hitze _ | .wenigSauerstoff _ => some (.monate 24)
  | .unterTage _ => some (.monate 12)
  | .andere .. => none

/-- Tag, an dem die nächste Untersuchung nach dem üblichen Abstand fällig ist. -/
def faellig (letzte : Datum) : Abstand → Datum
  | .tage n => letzte.plusTage n
  | .monate n => letzte.plusMonate n

/-- Anlage 1 der Verordnung am Ende: letzter zulässiger Tag. Der Abstand darf um 10 % überschritten werden, höchstens um 30 Tage. -/
def spaetestens (letzte : Datum) (a : Abstand) : Datum :=
  let f := faellig letzte a
  f.plusTage (min 30 ((f.toTag - letzte.toTag) / 10))

/-- § 6 Abs 3 der Verordnung: Um mehrere Untersuchungen auf einen Termin zu legen, darf der Abstand bis zum Eineinhalbfachen dauern. -/
def zusammengelegtBis (letzte : Datum) (monate : Nat) : Datum := letzte.plusMonate (monate * 3 / 2)

/-- § 50 mit § 4 Abs 1 der Verordnung: Ist ein Hörtest vor Beginn und danach alle fünf Jahre Pflicht? Gerechnet wird ohne Gehörschutz.
    * @key 10008910/p50/abs1
    * @key 10008910/p50/abs2 -/
def hoertestPflicht (b : Laerm.Belastung) : Bool := Laerm.ueberGrenzwert b

/-- § 4 Abs 3 der Verordnung: Muss der Betrieb auf Wunsch einen Hörtest ermöglichen? `risiko`: Messungen, Beurteilung oder Beschwerden deuten auf ein Risiko hin. Über 85 Dezibel ist der Hörtest zusätzlich Pflicht, siehe `hoertestPflicht`. -/
def hoertestAufWunsch (b : Laerm.Belastung) (risiko : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (Laerm.ueberAusloesewert b)) risiko

/-- § 50 Abs 2 mit Anlage 1 Teil II der Verordnung: üblicher Abstand zwischen zwei Hörtests. -/
def hoertestAbstand : Abstand := .monate 60

/-- Belastungen, bei denen es eine Untersuchung auf eigenen Wunsch gibt (§ 5 der Verordnung). -/
inductive Belastung where
  /-- `geschlossen`: Der Stoff kann nicht in den Raum entweichen. -/
  | krebserzeugend (geschlossen : Bool)
  /-- Krankheitserreger der Risikogruppe 1 bis 4. -/
  | keime (gruppe : Nat) (geschlossen : Bool)
  /-- Vibrationen in Hundertstel m/s²: an Hand und Arm, am ganzen Körper. -/
  | vibration (handArm ganzkoerper : Nat)
  /-- Künstliche optische Strahlung, etwa Laser, über dem Grenzwert. -/
  | strahlung (ueberGrenzwert : Bool)
  /-- Elektromagnetische Felder. `beschwerden`: Jemand meldet unerwartete Folgen für die Gesundheit. -/
  | felder (ueberGrenzwert beschwerden : Bool)
  | fortpflanzungsgefaehrdend
  /-- Arbeit im Freien, für die Maßnahmen nach der Hitzeschutzverordnung festzulegen sind. -/
  | sonne (massnahmenNoetig : Bool)
  /-- Mindestens drei Stunden zwischen 22 und 6 Uhr, regelmäßig oder in so vielen Nächten im Jahr. -/
  | nachtarbeit (regelmaessig : Wertung) (naechte : Nat)
  /-- Andere Belastung. `geboten`: Untersuchungen erscheinen nach der Arbeitsmedizin oder dem Stand der Technik geboten. -/
  | andere (geboten : Wertung)
  deriving DecidableEq, Repr

/-- § 51 Abs 1 und 2 mit § 5 der Verordnung: Muss der Betrieb eine Untersuchung auf Wunsch ermöglichen?
    * @key 10008910/p51/abs1
    * @key 10008910/p51/abs2 -/
def aufWunsch : Belastung → Wertung
  | .krebserzeugend geschlossen => Wertung.ofBool !geschlossen
  | .keime gruppe geschlossen => Wertung.ofBool (2 ≤ gruppe && !geschlossen)
  | .vibration h g => Wertung.ofBool (h > 250 || g > 50)
  | .strahlung u => Wertung.ofBool u
  | .felder u b => Wertung.ofBool (u || b)
  | .fortpflanzungsgefaehrdend => .ja
  | .sonne m => Wertung.ofBool m
  | .nachtarbeit r n => AZG.Nachtarbeit12a.nachtarbeitnehmerFuerUntersuchung r n
  | .andere g => g

/-- Anlage 1 Teil III der Verordnung: Abstand in Monaten. Alter und Jahre in Nachtarbeit zählen nur bei Sonne und Nachtarbeit. -/
def wunschMonate (b : Belastung) (alter jahreNachtarbeit : Nat) : Option Nat :=
  match b with
  | .krebserzeugend _ | .felder .. => some 60
  | .keime .. | .strahlung _ => some 24
  | .vibration .. => some 48
  | .fortpflanzungsgefaehrdend => some 12
  | .sonne _ => some (if alter ≥ 45 then 12 else 36)
  | .nachtarbeit .. => some (if alter ≥ 50 || jahreNachtarbeit ≥ 10 then 12 else 24)
  | .andere _ => none

/-- § 7 der Verordnung: Verbietet ein ärztliches Zeugnis die Tätigkeit? `berufskrankheitMoeglich`: Dabei kann eine Berufskrankheit entstehen. `stoffDerListe`: Einwirkung nach § 2 Abs 1 der Verordnung, dort entscheidet die Eignungsuntersuchung. -/
def zeugnisVerbietet (berufskrankheitMoeglich stoffDerListe zeugnisDagegen : Bool) : Bool :=
  berufskrankheitMoeglich && !stoffDerListe && zeugnisDagegen

/-- Gewöhnlicher Umgang den halben Tag, ohne Ausnahme. -/
def halberTag : Umgang := ⟨false, 240, false, false, .keiner, false, false⟩

/-- **Ohne Untersuchung keine Arbeit:** Wer den halben Tag Schweißrauch ausgesetzt ist, muss vorher untersucht werden. -/
theorem ohne_untersuchung_keine_arbeit :
    verbotenOhneUntersuchung (.mitStoff .schweissrauch halberTag) false = .ja ∧ verbotenOhneUntersuchung (.mitStoff .schweissrauch halberTag) true = .nein ∧ verbotenOhneUntersuchung (.andere false .nein) false = .nein := by decide

/-- **Ausnahmen:** geschlossene Anlage, höchstens eine Stunde am Tag oder nachweislich sehr geringe Belastung. -/
theorem ausnahmen_bei_stoffen :
    stoffUntersuchung .blei { halberTag with geschlossen := true } = false ∧ stoffUntersuchung .blei { halberTag with minuten := 60 } = false ∧ stoffUntersuchung .blei { halberTag with minuten := 61 } = true ∧
    stoffUntersuchung .blei { halberTag with nachweis := .gemessen } = false ∧ stoffUntersuchung .anderer { halberTag with nachweis := .gemessen, durchDieHaut := true } = true ∧
    stoffUntersuchung .anderer { halberTag with nachweis := .vergleichsdaten, durchDieHaut := true } = false ∧ stoffUntersuchung (.teer false) halberTag = false ∧ stoffUntersuchung (.teer true) halberTag = true := by decide

/-- **Krebserzeugende Stoffe:** Hier hilft die Stundenregel nicht. Nur für Quarzfeinstaub gilt sie doch. -/
theorem krebserzeugend_strenger :
    stoffUntersuchung .benzol { halberTag with minuten := 10, krebserzeugend := true } = true ∧ stoffUntersuchung .quarzfeinstaub halberTag = true ∧ stoffUntersuchung .quarzfeinstaub { halberTag with minuten := 10, krebserzeugend := true } = false ∧
    stoffUntersuchung .benzol { halberTag with krebserzeugend := true, dreimalUnauffaellig := true } = false ∧ stoffUntersuchung .blei { halberTag with dreimalUnauffaellig := true } = true ∧
    stoffUntersuchung .quarzfeinstaub { halberTag with krebserzeugend := true, quarzwertEingehalten := true } = false ∧ stoffUntersuchung .benzol { halberTag with krebserzeugend := true, quarzwertEingehalten := true } = true := by decide

/-- **Andere Tätigkeiten:** Schweres Atemschutzgerät, Gasrettung, große Hitze, unter 21 im Bergwerk und Räume mit wenig Sauerstoff. -/
theorem weitere_pflichtuntersuchungen :
    pflicht (.atemschutz 5001 31 .nein) = .ja ∧ pflicht (.atemschutz 5000 31 .ja) = .offen ∧ pflicht (.atemschutz 5001 30 .ja) = .offen ∧ pflicht (.atemschutz 300 60 .nein) = .nein ∧ pflicht .gasrettung = .ja ∧
    pflicht (.hitze .ja) = .ja ∧ pflicht (.unterTage 20) = .ja ∧ pflicht (.unterTage 21) = .nein ∧
    pflicht (.wenigSauerstoff 169) = .ja ∧ pflicht (.wenigSauerstoff 170) = .nein ∧ pflicht (.wenigSauerstoff 150) = .ja ∧ pflicht (.wenigSauerstoff 149) = .offen := by decide

/-- **Nicht in der Liste:** Mit Bescheid des Arbeitsinspektorats ist die Untersuchung Pflicht. Ohne Bescheid ist es offen, wenn eine Berufskrankheit droht. -/
theorem nicht_in_der_liste : pflicht (.andere true .nein) = .ja ∧ pflicht (.andere false .ja) = .offen ∧ pflicht (.andere false .nein) = .nein := by decide

/-- **Nächste Untersuchung:** Nach dem 1. März 2026 ist sie bei Blei am 1. März 2027 fällig und spätestens am 31. März 2027 zu machen, bei Schweißrauch ein Jahr später. Bei Rostschutzarbeiten mit Blei sind es vier Wochen. -/
theorem naechste_untersuchung :
    faellig ⟨2026, 3, 1⟩ (stoffAbstand .blei) = ⟨2027, 3, 1⟩ ∧ spaetestens ⟨2026, 3, 1⟩ (stoffAbstand .blei) = ⟨2027, 3, 31⟩ ∧ faellig ⟨2026, 3, 1⟩ (stoffAbstand .schweissrauch) = ⟨2028, 3, 1⟩ ∧
    faellig ⟨2026, 3, 1⟩ (stoffAbstand .bleiRostschutz) = ⟨2026, 3, 29⟩ ∧ spaetestens ⟨2026, 3, 1⟩ (stoffAbstand .bleiRostschutz) = ⟨2026, 3, 31⟩ ∧ spaetestens ⟨2026, 3, 1⟩ (stoffAbstand .bleiGlasAkku) = ⟨2026, 6, 10⟩ ∧
    zusammengelegtBis ⟨2026, 3, 1⟩ 12 = ⟨2027, 9, 1⟩ := by decide +kernel

/-- **Übliche Abstände:** meist ein Jahr, bei Staub und Schweißrauch zwei. Nach einem Bescheid gilt, was dort steht. -/
theorem uebliche_abstaende :
    [Stoff.quecksilber, .benzol, .anderer].map stoffAbstand = [.monate 12, .monate 12, .monate 12] ∧ [Stoff.quecksilberRecycling, .benzolKokerei].map stoffAbstand = [.monate 3, .monate 3] ∧
    [Stoff.quarzfeinstaub, .asbestOderHartmetall, .teer true].map stoffAbstand = [.monate 24, .monate 24, .monate 24] ∧
    abstand (.mitStoff .blei halberTag) = some (.monate 12) ∧ abstand .gasrettung = some (.monate 24) ∧ abstand (.atemschutz 6000 40 .ja) = some (.monate 24) ∧ abstand (.hitze .ja) = some (.monate 24) ∧ abstand (.wenigSauerstoff 160) = some (.monate 24) ∧
    abstand (.unterTage 19) = some (.monate 12) ∧ abstand (.andere true .ja) = none := by decide

/-- **Hörtest:** Pflicht über 85 Dezibel, auch mit Gehörschutz. Auf Wunsch gibt es ihn schon über 80 Dezibel, wenn etwas auf ein Risiko hindeutet. -/
theorem hoertest_ab_85_dezibel :
    hoertestPflicht ⟨851, none, 0⟩ = true ∧ hoertestPflicht ⟨850, none, 0⟩ = false ∧ hoertestAufWunsch ⟨840, none, 0⟩ .ja = .ja ∧ hoertestAufWunsch ⟨840, none, 0⟩ .nein = .nein ∧
    hoertestAufWunsch ⟨800, none, 0⟩ .ja = .nein ∧ hoertestAufWunsch ⟨851, none, 0⟩ .ja = .ja := by decide

/-- **Nächster Hörtest:** Nach dem 1. März 2027 ist er am 1. März 2032 fällig. Der Abstand darf um höchstens 30 Tage überschritten werden. -/
theorem hoertest_alle_fuenf_jahre : faellig ⟨2027, 3, 1⟩ hoertestAbstand = ⟨2032, 3, 1⟩ ∧ spaetestens ⟨2027, 3, 1⟩ hoertestAbstand = ⟨2032, 3, 31⟩ := by decide +kernel

/-- **Nachtarbeit:** Wer regelmäßig oder in mindestens 30 Nächten im Jahr nachts arbeitet, kann sich untersuchen lassen, alle zwei Jahre. Ab 50 oder nach zehn Jahren Nachtarbeit ist es jedes Jahr. -/
theorem nachtarbeit_auf_wunsch :
    aufWunsch (.nachtarbeit .nein 30) = .ja ∧ aufWunsch (.nachtarbeit .nein 29) = .nein ∧ aufWunsch (.nachtarbeit .ja 0) = .ja ∧
    wunschMonate (.nachtarbeit .ja 0) 49 9 = some 24 ∧ wunschMonate (.nachtarbeit .ja 0) 50 0 = some 12 ∧ wunschMonate (.nachtarbeit .ja 0) 30 10 = some 12 := by decide

/-- Die Abstände bei Nachtarbeit stimmen mit § 12b des Arbeitszeitgesetzes überein. -/
theorem nachtarbeit_wie_im_arbeitszeitgesetz :
    ∀ a ∈ [30, 49, 50, 60], ∀ j ∈ [0, 9, 10, 20], wunschMonate (.nachtarbeit .ja 0) a j = some (12 * AZG.Nachtarbeit12a.untersuchungsAbstandJahre a j) := by decide

/-- **Weitere Untersuchungen auf Wunsch:** bei krebserzeugenden Stoffen, Krankheitserregern ab Gruppe 2, starken Vibrationen, Strahlung, Feldern und viel Sonne. -/
theorem weitere_auf_wunsch :
    aufWunsch (.krebserzeugend false) = .ja ∧ aufWunsch (.krebserzeugend true) = .nein ∧ aufWunsch (.keime 2 false) = .ja ∧ aufWunsch (.keime 1 false) = .nein ∧ aufWunsch (.keime 3 true) = .nein ∧
    aufWunsch (.vibration 251 0) = .ja ∧ aufWunsch (.vibration 250 50) = .nein ∧ aufWunsch (.vibration 0 51) = .ja ∧ aufWunsch (.strahlung true) = .ja ∧ aufWunsch (.strahlung false) = .nein ∧
    aufWunsch (.felder false true) = .ja ∧ aufWunsch (.felder true false) = .ja ∧ aufWunsch (.felder false false) = .nein ∧ aufWunsch .fortpflanzungsgefaehrdend = .ja ∧ aufWunsch (.sonne true) = .ja ∧ aufWunsch (.andere .offen) = .offen := by decide

/-- **Abstände auf Wunsch:** bei viel Sonne alle drei Jahre, ab 45 jedes Jahr. -/
theorem abstaende_auf_wunsch :
    wunschMonate (.sonne true) 44 0 = some 36 ∧ wunschMonate (.sonne true) 45 0 = some 12 ∧ wunschMonate (.krebserzeugend false) 30 0 = some 60 ∧ wunschMonate (.felder true false) 30 0 = some 60 ∧ wunschMonate (.keime 2 false) 30 0 = some 24 ∧
    wunschMonate (.strahlung true) 30 0 = some 24 ∧ wunschMonate (.vibration 300 0) 30 0 = some 48 ∧ wunschMonate .fortpflanzungsgefaehrdend 30 0 = some 12 ∧ wunschMonate (.andere .ja) 30 0 = none := by decide

/-- **Attest vom eigenen Arzt:** Kann bei der Arbeit eine Berufskrankheit entstehen und spricht das Attest dagegen, darf der Betrieb die Person nicht damit beschäftigen. Bei den Stoffen der Liste entscheidet die Eignungsuntersuchung. -/
theorem attest_kann_arbeit_verbieten : zeugnisVerbietet true false true = true ∧ zeugnisVerbietet true true true = false ∧ zeugnisVerbietet false false true = false ∧ zeugnisVerbietet true false false = false := by decide

end AustrianLawLean.ASchG.Gesundheitsuntersuchungen
