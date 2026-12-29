import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Richtsätze der Ausgleichszulage (§ 293 Abs 1 bis 3 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 293 (`NOR40270820`). Die
Beträge 2026 stehen in den Anmerkungen 1 bis 6 (BGBl. II Nr. 263/2025), die für 2027 in BGBl. II Nr. 386/2026 (Art. 1, Z 58 bis 65
der Liste zum ASVG). Andere Jahre: `none`.

Zitate:
* **§ 293 Abs 1 lit a ASVG:** „für Pensionsberechtigte aus eigener Pensionsversicherung“, „wenn sie mit dem Ehegatten/der Ehegattin
  oder dem/der eingetragenen Partner/in, der/die seinen/ihren rechtmäßigen Aufenthalt im Inland hat, im gemeinsamen Haushalt leben“
* **§ 293 Abs 1 lit b ASVG:** „für Pensionsberechtigte auf Witwen/Witwerpension oder Pension nach § 259“
* **§ 293 Abs 1 lit c ASVG:** „bis zur Vollendung des 24. Lebensjahres“, „falls beide Elternteile verstorben sind“
* **§ 293 Abs 1 Schlussteil ASVG:** „für jedes Kind (§ 252), dessen Nettoeinkommen den Richtsatz für einfach verwaiste Kinder bis zur
  Vollendung des 24. Lebensjahres nicht erreicht, solange das Kind einen rechtmäßigen Aufenthalt im Inland hat.“
* **§ 293 Abs 3 ASVG:** „so ist der höchste der in Betracht kommenden Richtsätze anzuwenden.“ „sonst zur höheren Pension.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (Justiz, ‚ASVG §293‘: 25 Treffer, alle Rechtssätze gelesen; VwGH und VfGH nicht abgefragt).
* **OGH RS0106543** (`ECLI:AT:OGH0002:1996:RS0106543`): Für den höheren Richtsatz kommt es auf die tatsächlichen Verhältnisse an; leben
  die Ehegatten nicht zusammen, auf die Gründe nicht.
* **OGH RS0106544** (`ECLI:AT:OGH0002:1996:RS0106544`): Die Hausgemeinschaft ist aufgehoben, wenn ein Ehegatte auf unbestimmte Zeit oder
  auf Dauer in einem Heim untergebracht wird.
* **OGH RS0084854** (`ECLI:AT:OGH0002:1992:RS0084854`): Kürzerfristige Unterbrechungen des Zusammenlebens schaden nicht.
* **OGH RS0117967** (`ECLI:AT:OGH0002:2003:RS0117967`): Verlangt Wohngemeinschaft und Wirtschaftsgemeinschaft.
* **OGH RS0085269** (`ECLI:AT:OGH0002:1990:RS0085269`): Die Erhöhung für Kinder gilt nur für solche, die sich im Inland aufhalten.

## Spannungen

Keine zur Fassung der Richtsätze gefunden.

## Befunde

* **Kind erhöht den Richtsatz nur bei eigener Pension (`asvg_kind_nur_eigene_pension`):** Die Erhöhung um 208,54 Euro (2027) je Kind
  gibt es zum Richtsatz der eigenen Pension (lit a), nicht zur Witwen- oder Waisenpension, und nur für ein Kind im Inland mit zu
  geringem eigenem Nettoeinkommen.

## Annahmen und Lesarten

* Die Erhöhung für Kinder gilt nur für lit a, wie der Text (‚Der Richtsatz nach lit. a erhöht sich‘) sagt, gleich ob sublit aa oder bb.
* ‚Nettoeinkommen den Richtsatz nicht erreicht‘ heißt: kleiner als der Richtsatz für Halbwaisen bis 24 (2027: 497,11 Euro).
* § 293 Abs 3 regelt, zu welcher Pension die Ausgleichszulage gebührt; der Fall zweier gleich hoher Pensionen ohne früheren Anspruch ist
  nicht geregelt (`none`).

## Mutation

`asvg_richtsatz_2027_aus_2026` rechnet nur mit den Zahlen der Kundmachungen und dem Faktor und hat deshalb keinen Mutanten.
Überlebende, die nur die Reihenfolge der Konjunktionsglieder vertauschen, ändern das Ergebnis nicht.

## Nicht modelliert

* @nicht-modelliert 10008147/p293/abs4: Rang bei zwei Pensionen im Haushalt; steht in `ASVG/AusgleichszulageAnspruch`.
* Aufwertung für Jahre nach 2027: noch nicht kundgemacht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 293 Abs 1 bis 3 ASVG, OGH RS0106543, RS0106544, RS0084854, RS0117967, RS0085269 | `asvg_kind_nur_eigene_pension`, `asvg_richtsatz_2027_aus_2026`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Richtsatz293

open AustrianLawLean.ASVG

/-- Für welche Pension der Richtsatz gesucht wird (§ 293 Abs 1). -/
inductive Pensionsart where
  /-- lit a: eigene Pension; `paar`: gemeinsamer Haushalt mit Ehegatten oder eingetragenem Partner mit rechtmäßigem Aufenthalt
      (sublit aa), sonst sublit bb. -/
  | eigene (paar : Bool)
  /-- lit b: Witwen-, Witwerpension oder Pension nach § 259. -/
  | witwe
  /-- lit c: Waisenpension, `ab24`: das 24. Lebensjahr ist vollendet; `vollwaise`: beide Elternteile sind verstorben. -/
  | waise (ab24 vollwaise : Bool)
  deriving DecidableEq, Repr

/-- § 293 Abs 1 lit a bis c: Grundbetrag in Cent je Monat; `none` für Jahre außer 2026 und 2027.
    @key 10008147/p293/abs1/satz1
    @key 10008147/p293/abs1/lita
    @key 10008147/p293/abs1/litc/satz1
    @key 10008147/p293/abs1/litc/litaa/s1
    @key 10008147/p293/abs1/litc/litbb/s1 -/
def grundrichtsatz : Nat → Pensionsart → Option Nat
  | 2026, .eigene true => some Beitragsgrundlage.richtsatzPaar2026
  | 2026, .eigene false => some Beitragsgrundlage.richtsatzAlleinstehend2026
  | 2026, .witwe => some Beitragsgrundlage.richtsatzAlleinstehend2026
  | 2026, .waise false false => some 48123
  | 2026, .waise false true => some 72258
  | 2026, .waise true false => some 85516
  | 2026, .waise true true => some Beitragsgrundlage.richtsatzAlleinstehend2026
  | 2027, .eigene true => some Beitragsgrundlage.richtsatzPaar2027
  | 2027, .eigene false => some Beitragsgrundlage.richtsatzAlleinstehend2027
  | 2027, .witwe => some Beitragsgrundlage.richtsatzAlleinstehend2027
  | 2027, .waise false false => some 49711
  | 2027, .waise false true => some 74643
  | 2027, .waise true false => some 88338
  | 2027, .waise true true => some Beitragsgrundlage.richtsatzAlleinstehend2027
  | _, _ => none

/-- § 293 Abs 1 Schlussteil: Erhöhung je Kind in Cent. -/
def kinderErhoehung : Nat → Option Nat
  | 2026 => some Beitragsgrundlage.richtsatzKind2026
  | 2027 => some Beitragsgrundlage.richtsatzKind2027
  | _ => none

/-- § 293 Abs 1 Schlussteil: Ein Kind (§ 252) zählt, wenn es rechtmäßig im Inland ist und sein Nettoeinkommen (Cent je Monat) den
    Richtsatz für Halbwaisen bis 24 nicht erreicht.
    @key 10008147/p293/abs1/s1 -/
def kindZaehlt (jahr netto : Nat) (rechtmaessigImInland : Bool) : Option Bool :=
  (grundrichtsatz jahr (.waise false false)).map (fun w => rechtmaessigImInland && decide (netto < w))

/-- § 293 Abs 1: Richtsatz mit der Erhöhung für `kinder` zählende Kinder (nur bei lit a). -/
def richtsatz (jahr : Nat) (art : Pensionsart) (kinder : Nat) : Option Nat :=
  match grundrichtsatz jahr art, kinderErhoehung jahr with
  | some g, some k =>
    match art with
    | .eigene _ => some (g + kinder * k)
    | _ => some g
  | _, _ => none

/-- Wie die Ehegatten zusammenleben (RS0117967, RS0106544, RS0084854). -/
inductive Zusammenleben where
  /-- Wohngemeinschaft und Wirtschaftsgemeinschaft. -/
  | gemeinsam
  /-- Kürzerfristige Unterbrechung bei aufrechtem gemeinsamem Wohnsitz und gemeinsamer Wirtschaft. -/
  | kurzGetrennt
  /-- Auf unbestimmte Zeit oder auf Dauer getrennt, etwa Heimunterbringung; aus welchem Grund, ist gleich. -/
  | getrennt
  /-- Nur Wohngemeinschaft ohne Wirtschaftsgemeinschaft (RS0117967). -/
  | nurWohnung
  deriving DecidableEq, Repr

/-- RS0117967: ‚im gemeinsamen Haushalt‘ für den höheren Richtsatz. -/
def gemeinsamerHaushalt : Zusammenleben → Bool
  | .gemeinsam => true
  | .kurzGetrennt => true
  | .getrennt => false
  | .nurWohnung => false

/-- § 293 Abs 2: Der jährliche Anpassungsfaktor ergibt für 2027 (§ 823 Abs 5: 1,033) alle Waisen-Richtsätze aus 2026 (kaufmännisch
    auf Cent). Die übrigen drei Werte beweist `Beitragsgrundlage.werte2027_nach_formel`.
    @key 10008147/p293/abs2 -/
theorem asvg_richtsatz_2027_aus_2026 :
    ((48123 * Beitragsgrundlage.richtsatzFaktor2027 + 500) / 1000 = 49711) ∧
    ((72258 * Beitragsgrundlage.richtsatzFaktor2027 + 500) / 1000 = 74643) ∧
    ((85516 * Beitragsgrundlage.richtsatzFaktor2027 + 500) / 1000 = 88338) := by decide

theorem asvg_richtsatz_werte :
    richtsatz 2027 (.eigene false) 0 = some 135157 ∧ richtsatz 2027 (.eigene true) 0 = some 213224 ∧
    richtsatz 2027 (.eigene false) 2 = some 176865 ∧ richtsatz 2027 .witwe 0 = some 135157 ∧
    richtsatz 2027 (.waise false false) 0 = some 49711 ∧ richtsatz 2027 (.waise false true) 0 = some 74643 ∧
    richtsatz 2027 (.waise true false) 0 = some 88338 ∧ richtsatz 2027 (.waise true true) 0 = some 135157 ∧
    richtsatz 2026 (.eigene false) 0 = some 130839 ∧ richtsatz 2026 (.eigene true) 1 = some 226600 ∧
    richtsatz 2026 .witwe 0 = some 130839 ∧ richtsatz 2026 (.waise false false) 0 = some 48123 ∧
    richtsatz 2026 (.waise false true) 0 = some 72258 ∧ richtsatz 2026 (.waise true false) 0 = some 85516 ∧
    richtsatz 2026 (.waise true true) 0 = some 130839 ∧
    richtsatz 2025 (.eigene false) 0 = none ∧ richtsatz 2028 .witwe 0 = none := by decide

/-- Befund: Die Erhöhung je Kind gibt es nur bei eigener Pension und nur für ein Kind im Inland, dessen Nettoeinkommen unter dem
    Richtsatz für Halbwaisen bis 24 liegt (2027: 497,11 Euro). -/
theorem asvg_kind_nur_eigene_pension :
    richtsatz 2027 .witwe 3 = richtsatz 2027 .witwe 0 ∧
    richtsatz 2027 (.waise false false) 3 = richtsatz 2027 (.waise false false) 0 ∧
    richtsatz 2027 (.eigene true) 1 = some (213224 + 20854) ∧
    kindZaehlt 2027 49710 true = some true ∧ kindZaehlt 2027 49711 true = some false ∧
    kindZaehlt 2027 0 false = some false ∧ kindZaehlt 2028 0 true = none := by decide

theorem asvg_haushalt_faelle :
    gemeinsamerHaushalt .gemeinsam = true ∧ gemeinsamerHaushalt .kurzGetrennt = true ∧
    gemeinsamerHaushalt .getrennt = false ∧ gemeinsamerHaushalt .nurWohnung = false := by decide

/-- § 293 Abs 3 Satz 1: Bei mehreren Pensionen gilt der höchste in Betracht kommende Richtsatz.
    @key 10008147/p293/abs3/satz1 -/
def hoechsterRichtsatz (richtsaetze : List Nat) : Option Nat := richtsaetze.max?

/-- Eine von zwei Pensionen: Höhe und ob vor Anfall der anderen Anspruch auf Ausgleichszulage zu ihr bestand. -/
structure PensionMitZulage where
  hoehe : Nat
  zulageVorher : Bool
  deriving DecidableEq, Repr

/-- § 293 Abs 3 Satz 2: Die Zulage gebührt zu der Pension, zu der sie vorher bestand, sonst zur höheren; `false` heißt: zur
    ersten, `true`: zur zweiten; `none`: keine Regel (beide gleich).
    @key 10008147/p293/abs3/satz2 -/
def zulageZurZweiten (a b : PensionMitZulage) : Option Bool :=
  if a.zulageVorher && !b.zulageVorher then some false
  else if b.zulageVorher && !a.zulageVorher then some true
  else if b.hoehe < a.hoehe then some false
  else if a.hoehe < b.hoehe then some true
  else none

theorem asvg_mehrere_pensionen :
    hoechsterRichtsatz [48123, 130839, 72258] = some 130839 ∧ hoechsterRichtsatz [] = none ∧
    zulageZurZweiten ⟨100000, true⟩ ⟨120000, false⟩ = some false ∧
    zulageZurZweiten ⟨100000, false⟩ ⟨80000, true⟩ = some true ∧
    zulageZurZweiten ⟨100000, false⟩ ⟨80000, false⟩ = some false ∧
    zulageZurZweiten ⟨80000, false⟩ ⟨100000, false⟩ = some true ∧
    zulageZurZweiten ⟨80000, false⟩ ⟨80000, false⟩ = none := by decide

end AustrianLawLean.ASVG.Richtsatz293
