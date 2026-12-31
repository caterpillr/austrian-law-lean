import AustrianLawLean.GSVG.BeginnEnde

/-!
# BSVG: Beginn und Ende der Pflichtversicherung (§§ 6, 7)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 6 (`NOR40182391`), § 7
(`NOR40182392`). BGBl. I Nr. 146/2026 ändert diese Paragraphen nicht.

Zitate:
* **§ 6 Abs 3 Satz 1 BSVG:** „mit dem Ersten eines Kalendermonates, wenn die Voraussetzungen für die Pflichtversicherung bis
  einschließlich zum 15. dieses Monates eintreten, sonst mit dem folgenden Monatsersten.“
* **§ 7 Abs 3 Satz 1 BSVG:** „endet mit dem Ersten eines Kalendermonates, wenn die Voraussetzungen für die Pflichtversicherung
  bis einschließlich 15. dieses Monates wegfallen, sonst mit dem folgenden Monatsersten.“
* **§ 6 Abs 4 BSVG:** „mit dem Tag der Aufnahme der versicherungspflichtigen Tätigkeit.“

Ergänzend gelesen (nicht gehasht): § 353 Abs 2 BSVG (Auslandsdienst am 31. Dezember 2015: frühere Fassung von §§ 6 Abs 3a Z 2
und 7 Abs 3a).

## Rechtsprechung

VwGH-Rechtssätze abgefragt für „BSVG §6“ (8 Treffer, alle gelesen); OGH-Rechtssätze nach Norm: keine.
* VwGH 25. 9. 1990, 89/08/0206 (ECLI:AT:VWGH:1990:1989080206.X03): Die Pensionsversicherung liege trotz der Voraussetzungen erst
  vor, wenn kein Ausnahmegrund mehr gegeben sei.
* VwGH 11. 9. 2019, Ro 2019/08/0001 (ECLI:AT:VWGH:2019:RO2019080001.J04): Auf die tatsächliche (persönliche) Betriebsführung
  komme es für den Beginn nicht an; die Tätigkeit sei das Führen des Betriebs auf eigene Rechnung und Gefahr.
* VwGH 25. 4. 1995, 93/08/0188 (ECLI:AT:VWGH:1995:1993080188.X02): Die Versicherungspflicht trete ohne Meldung und Bescheid ein.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Lesart zu § 7 Abs 3 („endet mit dem Ersten“):** Die Funktion gibt den im Text genannten Monatsersten aus; ob der erste Tag selbst
noch versichert ist, sagt der Text nicht.

**Abweichungen vom GSVG.** Die Pensionsversicherung beginnt und endet nach der 15.-Regel (GSVG § 6 Abs 3 knüpft an das Ereignis), die
Krankenversicherung der Betriebsführer endet am Tag des Wegfalls (GSVG: Monatsende).

## Befunde

* **Halbmonatsregel (`halbmonat`):** Treten die Voraussetzungen bis zum 15. ein, beginnt die Pensionsversicherung am Ersten
  desselben Monats, sonst am Ersten des nächsten.
* **Krankenversicherung am Tag (`kv_am_tag`):** Beginn und Ende der Krankenversicherung der Betriebsführer sind der Tag, an dem die
  Voraussetzungen eintreten oder wegfallen.

## Annahmen

(1) Die Funktionen rechnen Beginn und Ende aus den Tagen, die die Aufrufer angeben. (2) Ob ein Ereignis eingetreten ist, ist
Eingabe.

## Mutationstest

`tools/mutiere.py`: keine Überlebenden. `beginnKv`, `endeKv`, `beginnUv` und `endeUv` geben für die meisten Fälle den
genannten Tag zurück (keine Mutanten); sie sind an Beispielen geprüft, auch `kv_am_tag` bricht deshalb kein Mutant.

## Nicht modelliert

@nicht-modelliert p6/abs1/satz1: Einleitung der Aufzählung, die Fälle rechnet `beginnKv`
@nicht-modelliert p6/abs2/satz4: Zustellung der Bescheinigung, ohne Einfluss auf Beginn oder Ende
@nicht-modelliert p6/abs2/satz5: Ausschluss eines Rechtsmittels gegen die Bescheinigung, ein Verfahrenssatz
@nicht-modelliert p6/abs3a/satz1: Einleitung der Abweichung von Abs 3, die Fälle rechnet `beginnTeil4a`
@nicht-modelliert p6/abs3a/z4/satz1: Einleitung der Aufzählung in Z 4, die Striche rechnet `beginnTeil4a`
@nicht-modelliert p7/abs1/satz1: Einleitung der Aufzählung, die Fälle rechnet `endeKv`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7 BSVG, VwGH 89/08/0206, Ro 2019/08/0001 | `halbmonat`, `kv_am_tag`, `vorlaeufige_endet_spaetestens`

namespace AustrianLawLean.BSVG.BeginnEnde

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.GSVG.BeginnEnde (monatsende monatserster naechsterErster frueherer)

/-! ## Beginn (§ 6) -/

/-- Anlass des Beginns der Krankenversicherung. -/
inductive KvBeginn where
  /-- Z 1: Voraussetzungen nach § 2 Abs 1 oder § 4 Z 2 treten ein. -/
  | voraussetzungen (tag : Datum)
  /-- Z 2: Anfall der Pension. -/
  | pension (anfall : Datum)
  /-- Z 2: ab dem das Übergangsgeld gebührt. -/
  | uebergangsgeld (ab : Datum)
  /-- Z 3: Tod des Betriebsführers (§ 2 Abs 5). -/
  | verlass (tod : Datum)
  /-- Z 4: Beginn der Ausbildung (§ 2 Abs 6). -/
  | reha (beginn : Datum)
  /-- Z 5: Wegfall eines Ausnahmegrundes nach § 5. -/
  | wegfallAusnahme (wegfall : Datum)
  /-- Z 6: ab dem Kinderbetreuungsgeld gebührt (oder nur wegen Ruhens nach § 6 Abs 1 Z 1 KBGG nicht gebührt). -/
  | kinderbetreuungsgeld (ab : Datum)
  /-- Z 7: ab dem Familienzeitbonus gebührt. -/
  | familienzeitbonus (ab : Datum)
  deriving DecidableEq, Repr

/-- § 6 Abs 1: Beginn der Krankenversicherung.
    @key p6/abs1/z1, p6/abs1/z2, p6/abs1/z3, p6/abs1/z4, p6/abs1/z5, p6/abs1/z6, p6/abs1/z7 -/
def beginnKv : KvBeginn → Datum
  | .voraussetzungen t => t
  | .pension a => a
  | .uebergangsgeld a => a
  | .verlass t => t
  | .reha b => b
  | .wegfallAusnahme w => w.folgetag
  | .kinderbetreuungsgeld a => a
  | .familienzeitbonus a => a

/-- § 6 Abs 2: Bescheinigung über den vorläufigen Beginn der Krankenversicherung: auf Pensionsantrag oder Klage, ohne
    Ausnahmegrund und wenn die Zuerkennung wahrscheinlich ist (dieselbe Regel wie § 6 Abs 2 GSVG).
    @key p6/abs2/satz1, p6/abs2/satz2, p6/abs2/satz3 -/
def bescheinigung (antragOderVerfahren ausnahmegrund wahrscheinlich : Bool) : Bool :=
  GSVG.BeginnEnde.bescheinigung antragOderVerfahren ausnahmegrund wahrscheinlich

/-- § 6 Abs 3: Beginn der Pensionsversicherung: bis einschließlich 15. der Monatserste, sonst der nächste. Gleiches gilt für
    den Wegfall eines Ausnahmegrundes.
    @key p6/abs3/satz1, p6/abs3/satz2 -/
def beginnPv (eintritt : Datum) : Datum := if eintritt.tag ≤ 15 then monatserster eintritt else naechsterErster eintritt

/-- § 6 Abs 3a: Beginn der Teilversicherung nach § 4a. Wochengeld kennt § 4a nicht: `none`.
    @key p6/abs3a/z1, p6/abs3a/z2, p6/abs3a/z3, p6/abs3a/z4/strich1, p6/abs3a/z4/strich2, p6/abs3a/z5 -/
def beginnTeil4a : GSVG.BeginnEnde.Teil → Option Datum
  | .wochengeld _ => none
  | t => some (GSVG.BeginnEnde.beginnTeil t)

/-- § 6 Abs 4: Unfallversicherung: Tag der Aufnahme der versicherungspflichtigen Tätigkeit, also des Führens des Betriebs
    (Ro 2019/08/0001).
    @key p6/abs4 -/
def beginnUv (aufnahme : Datum) : Datum := aufnahme

/-! ## Ende (§ 7) -/

/-- Anlass des Endes der Krankenversicherung. -/
inductive KvEnde where
  /-- Z 1: Wegfall der Voraussetzungen (§ 2 Abs 1, § 4 Z 2). -/
  | voraussetzungenWeg (tag : Datum)
  /-- Z 2: Beendigung der Ausbildung (§ 2 Abs 6). -/
  | rehaEnde (tag : Datum)
  /-- Z 3: letzter Monat der Auszahlung von Pension oder Übergangsgeld, oder Monat, in dem der Inlandsaufenthalt wegfällt. -/
  | pensionMonat (monat : Datum)
  /-- Z 4: Eintritt eines Ausnahmegrundes nach § 5. -/
  | ausnahme (tag : Datum)
  /-- Z 5: letzter Tag, für den Kinderbetreuungsgeld gebührt. -/
  | kinderbetreuungsgeld (letzterTag : Datum)
  /-- Z 6: letzter Tag, für den Familienzeitbonus gebührt. -/
  | familienzeitbonus (letzterTag : Datum)
  deriving DecidableEq, Repr

/-- § 7 Abs 1: Letzter versicherter Tag der Krankenversicherung.
    @key p7/abs1/z1, p7/abs1/z2, p7/abs1/z3, p7/abs1/z4, p7/abs1/z5, p7/abs1/z6 -/
def endeKv : KvEnde → Datum
  | .voraussetzungenWeg t => t
  | .rehaEnde t => t
  | .pensionMonat m => monatsende m
  | .ausnahme t => t
  | .kinderbetreuungsgeld t => t
  | .familienzeitbonus t => t

/-- § 7 Abs 2: Die vorläufige Krankenversicherung endet spätestens mit der Zustellung des abweisenden Pensionsbescheides
    oder, wenn ein Leistungsstreitverfahren läuft, mit dessen rechtskräftiger Beendigung. `none`: noch kein Ereignis.
    @key p7/abs2 -/
def endeVorlaeufig (verfahrenAnhaengig : Bool) (abweisungZugestellt verfahrenBeendet : Option Datum) : Option Datum :=
  if verfahrenAnhaengig then verfahrenBeendet else abweisungZugestellt

/-- § 7 Abs 3: Ende der Pensionsversicherung nach der 15.-Regel (auch beim Eintritt eines Ausnahmegrundes).
    @key p7/abs3/satz1, p7/abs3/satz2 -/
def endePv (wegfall : Datum) : Datum := if wegfall.tag ≤ 15 then monatserster wegfall else naechsterErster wegfall

/-- § 7 Abs 3a: Ende der Teilversicherung nach § 4a mit dem Wegfall des Tatbestandes. Bei Kindererziehung (§ 4a Abs 1 Z 4)
    richtet es sich nach § 107a Abs 3, nicht gelesen: `none`.
    @key p7/abs3a -/
def endeTeil4a (kindererziehung : Bool) (wegfall : Datum) : Option Datum := if kindererziehung then none else some wegfall

/-- § 7 Abs 4: Ende der Unfallversicherung mit dem Ende der Tätigkeit.
    @key p7/abs4 -/
def endeUv (ende : Datum) : Datum := ende

/-! ## Sätze -/

/-- Befund: Bis zum 15. rückt der Beginn auf den Ersten des Monats vor, ab dem 16. auf den nächsten Ersten. -/
theorem halbmonat :
    beginnPv ⟨2026, 3, 15⟩ = ⟨2026, 3, 1⟩ ∧ beginnPv ⟨2026, 3, 16⟩ = ⟨2026, 4, 1⟩ ∧ endePv ⟨2026, 12, 15⟩ = ⟨2026, 12, 1⟩ ∧
    endePv ⟨2026, 12, 16⟩ = ⟨2027, 1, 1⟩ := by decide

/-- Befund: Die Krankenversicherung der Betriebsführer beginnt und endet am Tag selbst. -/
theorem kv_am_tag (t : Datum) : beginnKv (.voraussetzungen t) = t ∧ endeKv (.voraussetzungenWeg t) = t := ⟨rfl, rfl⟩

/-- Befund: Mit laufendem Verfahren endet die vorläufige Versicherung erst mit dessen Ende, sonst mit dem Bescheid. -/
theorem vorlaeufige_endet_spaetestens (b v : Option Datum) :
    endeVorlaeufig true b v = v ∧ endeVorlaeufig false b v = b := by simp [endeVorlaeufig]

/-! ## Beispiele -/

example : beginnKv (.wegfallAusnahme ⟨2026, 2, 28⟩) = ⟨2026, 3, 1⟩ ∧ beginnKv (.pension ⟨2026, 3, 1⟩) = ⟨2026, 3, 1⟩ ∧
    beginnKv (.verlass ⟨2026, 3, 4⟩) = ⟨2026, 3, 4⟩ ∧ beginnKv (.reha ⟨2026, 3, 5⟩) = ⟨2026, 3, 5⟩ ∧
    beginnKv (.uebergangsgeld ⟨2026, 3, 6⟩) = ⟨2026, 3, 6⟩ ∧ beginnKv (.kinderbetreuungsgeld ⟨2026, 3, 7⟩) = ⟨2026, 3, 7⟩ ∧
    beginnKv (.familienzeitbonus ⟨2026, 3, 8⟩) = ⟨2026, 3, 8⟩ := by decide

example : bescheinigung true false true = true ∧ bescheinigung true true true = false ∧ bescheinigung false false true = false ∧
    bescheinigung true false false = false := by decide

example : beginnTeil4a (.wehrdienst ⟨2026, 3, 9⟩) = some ⟨2026, 3, 9⟩ ∧
    beginnTeil4a (.zivildienst ⟨2026, 3, 10⟩) = some ⟨2026, 3, 10⟩ ∧ beginnTeil4a (.uebergangsgeld ⟨2026, 3, 11⟩) = some ⟨2026, 3, 11⟩ ∧
    beginnTeil4a (.geburt ⟨2026, 3, 12⟩) = some ⟨2026, 4, 1⟩ ∧ beginnTeil4a (.adoption ⟨2026, 3, 13⟩) = some ⟨2026, 3, 1⟩ ∧
    beginnTeil4a (.familienzeit ⟨2026, 3, 14⟩) = some ⟨2026, 3, 14⟩ ∧ beginnTeil4a (.wochengeld ⟨2026, 3, 1⟩) = none ∧
    beginnUv ⟨2026, 3, 16⟩ = ⟨2026, 3, 16⟩ := by decide

example : endeKv (.pensionMonat ⟨2026, 2, 10⟩) = ⟨2026, 2, 28⟩ ∧ endeKv (.rehaEnde ⟨2026, 2, 11⟩) = ⟨2026, 2, 11⟩ ∧
    endeKv (.ausnahme ⟨2026, 2, 12⟩) = ⟨2026, 2, 12⟩ ∧ endeKv (.kinderbetreuungsgeld ⟨2026, 2, 13⟩) = ⟨2026, 2, 13⟩ ∧
    endeKv (.familienzeitbonus ⟨2026, 2, 14⟩) = ⟨2026, 2, 14⟩ := by decide

example : endeVorlaeufig false (some ⟨2026, 5, 1⟩) none = some ⟨2026, 5, 1⟩ ∧
    endeVorlaeufig true (some ⟨2026, 5, 1⟩) none = none ∧ endeTeil4a false ⟨2026, 5, 2⟩ = some ⟨2026, 5, 2⟩ ∧
    endeTeil4a true ⟨2026, 5, 2⟩ = none ∧ endeUv ⟨2026, 5, 3⟩ = ⟨2026, 5, 3⟩ := by decide

end AustrianLawLean.BSVG.BeginnEnde
