import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Sanktionengesetz 2024: gerichtliche Strafbarkeit bei Verstößen gegen Sanktionen (§§ 16 bis 16h SanktG)

Quelle: Sanktionengesetz 2024 (SanktG 2024), Gesetzesnummer 20012831, Gesamtfassung im RIS, Stand 2026-12-31.
Fassung: §§ 16 bis 16h in der Fassung BGBl. I Nr. 109/2026. Dokumentnummern: § 16 NOR40283186, § 16a NOR40283188, § 16b NOR40283189, § 16e NOR40283192, § 16h NOR40283195. Nach § 23 Abs 4 treten sie mit dem Tag nach der Kundmachung in Kraft,
also am 2026-12-24 (Fassungsstichtag `fassungsstichtag`). Für Taten davor gibt `inFassung` `none` zurück, das heißt ‚offen‘,
nie ‚nein‘ (§ 19 Abs 2 und § 23 Abs 4). Vom früheren Text ist nur der § 16 modelliert (`rahmenVorNovelle`, Dokumentnummer
NOR40268351, gelesen): vorsätzliche Transaktionen oder Rechtsgeschäfte (Abs 1) und Dienstleistungen (Abs 2) in einem
„100 000 Euro übersteigenden Wert“ entgegen einer österreichischen Verordnung, einem Bescheid oder unmittelbar anwendbaren
EU-Sanktionen, sechs Monate bis fünf Jahre, sofern keine strengere Strafe vorgeht.

Annahmen:
* Die Straftaten sind vorsätzlich, außer § 16h. Nach § 7 Abs 1 StGB ist nur vorsätzliches Handeln strafbar, wenn das Gesetz nichts anderes bestimmt; die Fahrlässigkeit
  nennt nur § 16h. Die Tatsache ‚vorsätzlich‘ ist eine Eingabe.
* Wertgrenze: „zumindest 100 000 Euro“ (§ 16 Abs 1, NOR40283186) ist eine Untergrenze, die 100 000 Euro selbst erreicht (`schwelleCent` = 10 000 000 Cent).
* Der Wert einer Transaktion oder Dienstleistung ist eine Tatsachen-Eingabe in Cent.
* „sofern die Tat nicht nach anderen Bestimmungen mit strengerer Strafe bedroht ist“ ist eine Tatsachen-Eingabe.

Lesarten:
* § 16g (humanitäre Hilfe) gilt nach dem Wortlaut ‚nach diesem Bundesgesetz‘ für alle Strafbestimmungen des Gesetzes, nicht nur für
  die Verwaltungsstrafen. Das Modul folgt diesem Wortlaut; `mitHumanitaer` gibt die Wertung der Ausnahme an, die es nicht selbst entscheidet.

## Geltungsbeginn

SanktG 2024 § 23 Abs 4: §§ 16 bis 16h und 24 in der Fassung BGBl. I Nr. 109/2026 treten mit dem der Kundmachung folgenden Tag in Kraft, also am 2026-12-24. Für Taten davor (Stichtag `fassungsstichtag`) gilt der frühere Text, den dieses Modul nicht hat; `inFassung` gibt dann `none` zurück. Auch § 19 Abs 2 (Taten vor 2025-02-11 nach dem Sanktionengesetz 2010) ist hier nicht modelliert.

Lesart (Subsidiarität): „sofern die Tat nicht nach anderen Bestimmungen mit strengerer Strafe bedroht ist“ steht in § 16 Abs 1 und 2, § 16a Abs 1, § 16b Abs 1, nicht aber in § 16a Abs 2, § 16e und § 16h. Das Modul gibt dort keine Verdrängung, sondern die Strafe nach der Norm; für § 16a Abs 2 ist das eine Lesart.

Nicht modelliert: § 16c (Einreise), § 16d (Medien), § 16f (Verfall), § 16b Abs 3 (Zuständigkeit der Landesgerichte), § 29 StGB (Zusammenrechnung, § 16 Abs 2 und § 16a Abs 2: der Gesamtwert ist als eine Eingabe zu übergeben), Versuch, Teilnahme.

## Rechtsprechung

Keine Rechtsprechungssätze. Im RIS gesucht (31. 12. 2026): OGH zur Norm § 16 und VwGH zur Norm § 16 SanktG 2024 ohne Treffer; nichts zu § 16g
und § 16a Abs 2 gefunden. Normsuche beim VfGH nicht durchgeführt, Volltexttreffer zu „Sanktionengesetz“ betreffen andere Bestimmungen.
Materialien nicht gelesen.

## Befunde

Die Wertgrenze ist inklusiv. Eine Tat unterhalb der Wertgrenze ist nach diesem Modul nicht von dieser Norm erfasst; sie kann nach § 17 als Verwaltungsübertretung strafbar sein.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 16a, 16b, 16e, 16g und 16h SanktG 2024 (Strafrahmen, Wertgrenze 100 000 Euro, Ausnahmen, Fassungsstichtag 2026-12-24) | `beispielTransaktion`, `beispielMeldung`

namespace AustrianLawLean.SanktG.Strafbarkeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Fassungsstichtag der §§ 16 bis 16h (§ 23 Abs 4, Kundmachung BGBl. I Nr. 109/2026). -/
def fassungsstichtag : Datum := ⟨2026, 12, 24⟩

/-- Die Wertgrenze von 100 000 Euro in Cent (§ 16 Abs 1 und 2, § 16a Abs 2). -/
def schwelleCent : Nat := 10000000

/-- Erreicht ein Wert die Wertgrenze (‚zumindest‘)? -/
def erreicht (wertCent : Nat) : Bool := decide (schwelleCent ≤ wertCent)

/-- Strafrahmen der §§ 16 bis 16h und die Fälle, in denen diese Normen die Tat nicht erfassen. -/
inductive Rahmen where
  /-- Freiheitsstrafe bis zu drei Jahren ohne Untergrenze (§ 16a Abs 1). -/
  | freiheitBisDreiJahre
  /-- Freiheitsstrafe von sechs Monaten bis zu fünf Jahren (§ 16 Abs 1 und 2, § 16a Abs 2, § 16d Abs 2, § 16e). -/
  | freiheitSechsMonateBisFuenfJahre
  /-- Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 180 Tagessätzen (§ 16b Abs 1). -/
  | freiheitBisEinJahrOderGeld180
  /-- Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe bis zu 360 Tagessätzen (§ 16h, grob fahrlässig). -/
  | freiheitBisZweiJahreOderGeld360
  /-- Ausdrückliche Ausnahme von der Strafe (§ 16b Abs 2). -/
  | nichtZuBestrafen
  /-- Die Tat erfüllt diese Norm nicht. Das heißt nicht straflos: die Verwaltungsstrafe des § 17 kann greifen. -/
  | nichtVonDieserNorm
  /-- Eine strengere Strafe nach einer anderen Bestimmung geht vor. -/
  | verdraengt
  deriving DecidableEq, Repr

/-- Gibt der Rahmen eine Strafe nach diesem Gesetz an? -/
def Rahmen.strafbar : Rahmen → Bool
  | .freiheitBisDreiJahre => true
  | .freiheitSechsMonateBisFuenfJahre => true
  | .freiheitBisEinJahrOderGeld180 => true
  | .freiheitBisZweiJahreOderGeld360 => true
  | .nichtZuBestrafen => false
  | .nichtVonDieserNorm => false
  | .verdraengt => false

/-- Der Rahmen ab dem Fassungsstichtag; davor `none` (nicht modelliert). -/
def inFassung (tatzeit : Datum) (r : Rahmen) : Option Rahmen :=
  Fassungsstichtag.abStichtag fassungsstichtag tatzeit r

/-! ### § 16: Verstoß gegen nationale Verordnung oder Bescheid, Transaktion oder Dienstleistung -/

/-- Tatsachen für § 16 Abs 1 und 2 SanktG. -/
structure Verstoss16 where
  /-- Verstoß gegen eine Verordnung nach § 2 Abs 1 Z 1, 2 oder Z 7 oder einen Bescheid (§ 4 Abs 1); Z 1 und 2 für Transaktionen (Abs 1), Z 7 für Dienstleistungen (Abs 2). -/
  vorliegend : Bool
  vorsaetzlich : Bool
  /-- Wert der Transaktion (Abs 1) oder der Dienstleistung (Abs 2) in Cent. Die Strafdrohung ist gleich. Pflichtfeld. -/
  wertCent : Nat
  anderesStrenger : Bool
  deriving DecidableEq, Repr

/-- Strafrahmen des § 16 Abs 1 und 2 SanktG. Unterhalb der Wertgrenze erfasst diese Norm die Tat nicht. -/
def Verstoss16.rahmen (v : Verstoss16) : Rahmen :=
  if !v.vorliegend || !v.vorsaetzlich then .nichtVonDieserNorm
  else if v.anderesStrenger then .verdraengt
  else if erreicht v.wertCent then .freiheitSechsMonateBisFuenfJahre
  else .nichtVonDieserNorm

/-! ### § 16 in der Fassung vor dem 24. Dezember 2026 -/

/-- Strafrahmen des § 16 SanktG 2024 in der früheren Fassung (NOR40268351). `v.vorliegend` steht hier für den Verstoß gegen eine
österreichische Verordnung, einen Bescheid oder unmittelbar anwendbare EU-Sanktionen; die Wertgrenze ist „übersteigend“, also
streng. -/
def rahmenVorNovelle (v : Verstoss16) : Rahmen :=
  if !v.vorliegend || !v.vorsaetzlich then .nichtVonDieserNorm
  else if v.anderesStrenger then .verdraengt
  else if schwelleCent < v.wertCent then .freiheitSechsMonateBisFuenfJahre
  else .nichtVonDieserNorm

/-! ### § 16a: Verstoß gegen unmittelbar anwendbare EU-Sanktionen -/

/-- Tatsachen für § 16a SanktG 2024. -/
structure Verstoss16a where
  /-- Eine der Handlungen des Abs 1 Z 1 bis 8 liegt vor. -/
  vorliegend : Bool
  vorsaetzlich : Bool
  /-- Wert der Güter, Dienstleistungen, Tätigkeiten oder anderen Vermögenswerte in Cent (Abs 2). -/
  wertCent : Nat
  /-- Eine Handlung nach Abs 1 Z 4 in Bezug auf Güter der Gemeinsamen Militärgüterliste der EU oder auf Güter mit doppeltem
  Verwendungszweck nach den Anhängen I und IV der Verordnung (EU) 2021/821 (Abs 2, zweiter Teil). -/
  z4Militaergueter : Bool
  anderesStrenger : Bool
  deriving DecidableEq, Repr

/-- Strafrahmen des § 16a SanktG 2024: bis zu drei Jahre, bei Wert ab 100 000 Euro oder Militär- und Dual-Use-Gütern sechs Monate bis fünf Jahre. -/
def Verstoss16a.rahmen (v : Verstoss16a) : Rahmen :=
  if !v.vorliegend || !v.vorsaetzlich then .nichtVonDieserNorm
  else if erreicht v.wertCent || v.z4Militaergueter then .freiheitSechsMonateBisFuenfJahre
  else if v.anderesStrenger then .verdraengt
  else .freiheitBisDreiJahre

/-! ### § 16b: Unterlassen der Meldung von Vermögenswerten -/

/-- Tatsachen für § 16b SanktG 2024. -/
structure Meldung16b where
  /-- Eine Meldung nicht, nicht vollständig oder nicht rechtzeitig erstattet oder eine Information nicht übermittelt (Abs 1 Z 1 und 2). -/
  vorliegend : Bool
  vorsaetzlich : Bool
  /-- Verteidiger, Rechtsanwalt, Patentanwalt, Verfahrensanwalt, Notar oder Wirtschaftstreuhänder, auch Hilfskräfte (Abs 2). -/
  berufstraeger : Bool
  /-- Die Information ist dem Täter in dieser Eigenschaft bekannt geworden. -/
  inEigenschaftBekannt : Bool
  anderesStrenger : Bool
  deriving DecidableEq, Repr

/-- Strafrahmen des § 16b SanktG 2024 mit der Ausnahme für Berufsgeheimnisträger (Abs 2). -/
def Meldung16b.rahmen (m : Meldung16b) : Rahmen :=
  if !m.vorliegend || !m.vorsaetzlich then .nichtVonDieserNorm
  else if m.anderesStrenger then .verdraengt
  else if m.berufstraeger && m.inEigenschaftBekannt then .nichtZuBestrafen
  else .freiheitBisEinJahrOderGeld180

/-! ### § 16e: Kriegsmaterial entgegen unmittelbar anwendbarer EU-Sanktion -/

/-- Tatsachen für § 16e SanktG 2024. -/
structure Kriegsmaterial16e where
  /-- Mit Kriegsmaterial im Sinne des KMG entgegen einem unmittelbar anwendbaren EU-Rechtsakt gehandelt (kaufen, verkaufen, verbringen,
  befördern, Vermittlungsdienste, technische Hilfe). -/
  vorliegend : Bool
  vorsaetzlich : Bool
  deriving DecidableEq, Repr

/-- Strafrahmen des § 16e SanktG 2024: sechs Monate bis fünf Jahre, ohne Wertgrenze. -/
def Kriegsmaterial16e.rahmen (k : Kriegsmaterial16e) : Rahmen :=
  if !k.vorliegend || !k.vorsaetzlich then .nichtVonDieserNorm
  else .freiheitSechsMonateBisFuenfJahre

/-! ### § 16g: humanitäre Hilfe -/

/-- Die Wertung der humanitären Ausnahme (§ 16g) auf den Strafrahmen angewendet. `nein` heißt hier: nach dieser Norm keine Strafe, aus
welchem Grund auch immer (Rahmen `nichtVonDieserNorm`, `verdraengt` oder die Ausnahme). Hat die Norm keine Strafe (`strafbar = false`),
ist das Ergebnis `nein`. Trifft die Ausnahme zu (`ja`), ist die Tat nicht zu bestrafen (`nein`). Trifft sie nicht zu (`nein`), bleibt
die Strafe (`ja`). Ungeklärt (`offen`) bleibt die Antwort. -/
def mitHumanitaer (r : Rahmen) (humanitaer : Wertung) : Wertung :=
  if !r.strafbar then .nein
  else match humanitaer with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-! ### § 16h: grob fahrlässig -/

/-- Tatsachen für § 16h SanktG 2024. -/
structure GrobFahrlaessig where
  grob : Bool
  /-- Eine Handlung nach § 16a Abs 1 Z 4 in Bezug auf Militär- oder Dual-Use-Güter (Z 1). -/
  z16aZ4Militaergueter : Bool
  /-- Eine Handlung nach § 16e (Z 2). -/
  z16e : Bool
  deriving DecidableEq, Repr

/-- Strafrahmen des § 16h SanktG 2024 (ohne Subsidiaritätsklausel: der Wortlaut hat keine). -/
def GrobFahrlaessig.rahmen (g : GrobFahrlaessig) : Rahmen :=
  if !g.grob || !(g.z16aZ4Militaergueter || g.z16e) then .nichtVonDieserNorm
  else .freiheitBisZweiJahreOderGeld360

/-! ### Beispiele (Nicht-Leerheit) -/

/-- Vorsätzliche Transaktion über 150 000 Euro gegen eine Verordnung. -/
def beispielTransaktion : Verstoss16 :=
  ⟨true, true, 15000000, false⟩

/-- Berufsgeheimnisträger, der eine Meldung nicht erstattet, was er in dieser Eigenschaft erfahren hat. -/
def beispielMeldung : Meldung16b :=
  ⟨true, true, true, true, false⟩

example : beispielTransaktion.rahmen = .freiheitSechsMonateBisFuenfJahre := by decide
example : ({ beispielTransaktion with anderesStrenger := true } : Verstoss16).rahmen = .verdraengt := by decide
example : ({ beispielTransaktion with wertCent := 9999999 } : Verstoss16).rahmen = .nichtVonDieserNorm := by decide
example : ({ beispielTransaktion with wertCent := 10000000 } : Verstoss16).rahmen = .freiheitSechsMonateBisFuenfJahre := by decide
example : rahmenVorNovelle beispielTransaktion = .freiheitSechsMonateBisFuenfJahre := by decide
example : rahmenVorNovelle { beispielTransaktion with wertCent := 10000000 } = .nichtVonDieserNorm := by decide
example : rahmenVorNovelle { beispielTransaktion with wertCent := 10000001 } = .freiheitSechsMonateBisFuenfJahre := by decide
example : rahmenVorNovelle { beispielTransaktion with anderesStrenger := true } = .verdraengt := by decide
example : rahmenVorNovelle { beispielTransaktion with vorsaetzlich := false } = .nichtVonDieserNorm := by decide
example : rahmenVorNovelle { beispielTransaktion with vorliegend := false } = .nichtVonDieserNorm := by decide
example : beispielMeldung.rahmen = .nichtZuBestrafen := by decide
example : ({ beispielMeldung with inEigenschaftBekannt := false } : Meldung16b).rahmen = .freiheitBisEinJahrOderGeld180 := by decide
example : (Verstoss16a.mk true true 0 true false).rahmen = .freiheitSechsMonateBisFuenfJahre := by decide
example : (Verstoss16a.mk true true 200000000 false true).rahmen = .freiheitSechsMonateBisFuenfJahre := by decide
example : (Verstoss16a.mk true true 0 false false).rahmen = .freiheitBisDreiJahre := by decide
example : (Kriegsmaterial16e.mk true true).rahmen = .freiheitSechsMonateBisFuenfJahre := by decide
example : (GrobFahrlaessig.mk true false true).rahmen = .freiheitBisZweiJahreOderGeld360 := by decide
example : mitHumanitaer .freiheitBisDreiJahre .ja = .nein := by decide
example : mitHumanitaer .freiheitBisDreiJahre .offen = .offen := by decide
example : mitHumanitaer .nichtVonDieserNorm .nein = .nein := by decide
example : inFassung ⟨2026, 12, 23⟩ .freiheitBisDreiJahre = none := by decide

/-! ### Sätze

Die Sätze entfalten die Definitionen (ausgewiesen): sie halten Grenzen und Ausnahmen fest und behaupten nicht mehr. -/

/-- Ohne Erreichen der Wertgrenze gibt § 16 SanktG keinen Strafrahmen von sechs Monaten bis fünf Jahren. -/
theorem verstoss16_unter_schwelle (v : Verstoss16) (h : v.wertCent < schwelleCent) (hv : v.vorliegend = true)
    (hs : v.vorsaetzlich = true) (ha : v.anderesStrenger = false) :
    v.rahmen = .nichtVonDieserNorm := by
  have hn : erreicht v.wertCent = false := by
    unfold erreicht
    exact decide_eq_false (Nat.not_le_of_lt h)
  unfold Verstoss16.rahmen
  simp [hv, hs, ha, hn]

/-- Die Wertgrenze ist inklusiv: bei genau 100 000 Euro greift die Strafe. -/
theorem schwelle_inklusiv : erreicht schwelleCent = true := by
  unfold erreicht
  exact decide_eq_true (Nat.le_refl _)

/-- Ohne Vorsatz erfasst § 16 die Tat nicht (kein Fahrlässigkeitsdelikt, § 7 Abs 1 StGB). -/
theorem verstoss16_fahrlaessig_nicht (v : Verstoss16) (h : v.vorsaetzlich = false) :
    v.rahmen = .nichtVonDieserNorm := by
  unfold Verstoss16.rahmen
  simp [h]

/-- Die Ausnahme für Berufsgeheimnisträger gilt nur für das, was sie in dieser Eigenschaft erfahren haben. -/
theorem meldung_ausnahme_braucht_eigenschaft (m : Meldung16b) (h : m.inEigenschaftBekannt = false)
    (hv : m.vorliegend = true) (hs : m.vorsaetzlich = true) (ha : m.anderesStrenger = false) :
    m.rahmen ≠ .nichtZuBestrafen := by
  unfold Meldung16b.rahmen
  simp [hv, hs, ha, h]

/-- Feststehend schlägt offen: ist die Norm nicht strafbar, bleibt die Wertung der Ausnahme ohne Wirkung. -/
theorem humanitaer_ohne_strafe (r : Rahmen) (h : r.strafbar = false) (w : Wertung) :
    mitHumanitaer r w = .nein := by
  simp [mitHumanitaer, h]

/-- Trifft die humanitäre Ausnahme zu, ist die Tat nicht zu bestrafen. -/
theorem humanitaer_trifft_zu (r : Rahmen) (h : r.strafbar = true) :
    mitHumanitaer r .ja = .nein := by
  simp [mitHumanitaer, h]

/-- Grobe Fahrlässigkeit ohne die Taten des § 16a Abs 1 Z 4 oder des § 16e erfüllt § 16h nicht. -/
theorem grob_ohne_handlung_nicht (g : GrobFahrlaessig) (h1 : g.z16aZ4Militaergueter = false) (h2 : g.z16e = false) :
    g.rahmen = .nichtVonDieserNorm := by
  unfold GrobFahrlaessig.rahmen
  simp [h1, h2]

/-- Vor dem Fassungsstichtag gibt es keine Antwort aus diesem Modul (nicht ‚nein‘). -/
theorem sanktg_vor_fassung_offen (tatzeit : Datum) (r : Rahmen) (h : tatzeit.lt fassungsstichtag = true) :
    inFassung tatzeit r = none := by
  unfold inFassung Fassungsstichtag.abStichtag
  simp [h]

end AustrianLawLean.SanktG.Strafbarkeit
