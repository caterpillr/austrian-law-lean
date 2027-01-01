import AustrianLawLean.KOVG.Minderung
import AustrianLawLean.Grundlagen.Datum

/-!
# Grundrente und Erhöhung für Schwerbeschädigte: § 10, § 11 Abs 1 und 2 KOVG 1957

Fassung: RIS, geltende Fassung am 14. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl. Nr. 152/1957,
Gesetzesnummer 10008166: § 10 (`NOR12094293`, seit 12. 7. 1957), § 11 (`NOR40094969`, seit 1. 1. 2008).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Vom Betrag des § 11 Abs 1 (412,93 € im Gesetz)
sind die geltenden Werte 2026 (783,80 €, Verordnung BGBl. II Nr. 247/2025) und 2027 (810,40 €, Verordnung
BGBl. II Nr. 409/2026, Art. I § 2 Z 1) geführt; die Erhöhungsbeträge nach Abs 2 und 3 sind nicht modelliert. In der am
1. Jänner 2027 abgerufenen Fassung des RIS fehlen die Werte 2027 noch.

Zitate:
* **§ 10 KOVG:** „Die Beschädigtenrente wird als Grundrente und als Zusatzrente geleistet.“
* **§ 11 Abs 1 KOVG:** „Die Grundrente für erwerbsunfähige Schwerbeschädigte (§ 9 Abs. 2) beträgt monatlich 412,93 € […].
  Für die Beschädigten mit einer Minderung der Erwerbsfähigkeit von 20 v.H. bis 80 v.H. ist die Grundrente aus
  den folgenden Hundertsätzen des jeweiligen Betrages der Grundrente für erwerbsunfähige Schwerbeschädigte zu berechnen:
  1. bei einer Minderung der Erwerbsfähigkeit von 20 v.H. aus 10 v.H.; 2. bei einer Minderung der Erwerbsfähigkeit von 30
  vH aus 20 vH; 3. bei einer Minderung der Erwerbsfähigkeit von 40 vH aus 30 vH; 4. bei einer Minderung der
  Erwerbsfähigkeit von 50 vH aus 40 vH; 5. bei einer Minderung der Erwerbsfähigkeit von 60 vH aus 50 vH; 6. bei einer
  Minderung der Erwerbsfähigkeit von 70 vH aus 60 vH und 7. bei einer Minderung der Erwerbsfähigkeit von 80 vH aus 80 vH
  (Anm. 1).“
* **§ 11 Abs 2 KOVG:** „Die Grundrente nach Abs. 1 ist vom Ersten des Monates an, der im Falle von männlichen
  Schwerbeschädigten auf die Vollendung des 60., im Falle von weiblichen Schwerbeschädigten auf die Vollendung des 55.
  Lebensjahres folgt, um 16,93 € (Anm. 1) zu erhöhen.“

* **Art. I § 3 Abs 1 der Verordnung BGBl. II Nr. 409/2026:** ‚Die gemäß § 11 Abs. 1 des Kriegsopferversorgungsgesetzes 1957
  aus den Hundertsätzen des Betrages der Grundrente für erwerbsunfähige Schwerbeschädigte errechneten und gerundeten
  Grundrentenbeträge werden wie folgt festgestellt‘

## Geltungsbeginn

§ 11 gilt in dieser Fassung seit 1. 1. 2008. Seit 1. 2. 2017 erfolgen keine Erhöhungen der Zulage zur Grundrente nach Abs 2
und 3 mehr (§ 113j Abs 1 Z 4 KOVG). `voraussetzungenAbs2` und `erhoehungBeginn` beschreiben deshalb nur die Voraussetzungen des § 11
Abs 2; ob die Erhöhung heute gebührt, sagt `Leistungsbetrag.erhoehtAbs2` in `KOVG/Leistungsbetrag.lean`.

## Rechtsprechung

Zu den Hundertsätzen des § 11 Abs 1 gibt es in der Abfrage `KOVG §11` (VwGH, drei Treffer) keine Entscheidung; die
Treffer betreffen Verfahrensfortsetzung, Einkommen und Richtsätze (2003/09/0062, 94/08/0015, 1803/70). Die
Einschätzung der Minderung, die § 11 voraussetzt, steht in `KOVG/Minderung.lean` (VwGH 2001/09/0097).

## Befunde

* **Die Grundrente springt nicht gleichmäßig (`prozent_tabelle_sprung`):** Von 20 bis 70 vH steigt der Hundertsatz in
  Zehnerschritten um 10 Prozentpunkte (aus 10, 20, … 60; `prozent_schritte_bis_70`). Von 70 auf 80 vH springt er auf 80 vH, also um 20 Punkte, und
  von 80 auf 90 vH ebenfalls auf 100 vH (um 20 Punkte). Zwischen 90 und 100 vH gibt es keinen Unterschied, weil beide
  „erwerbsunfähig“ sind (§ 9 Abs 2).
* **Monotonie der Tabelle (`prozent_mono_tabelle`):** Ein höherer Grad ergibt nie eine niedrigere Grundrente. Das gilt
  für alle Paare der Stufen, nicht nur für benachbarte. Der Satz ist eine Aussage über die endliche Tabelle.
* **Grundrente ohne 15 vH (`grundrente_15_keine`):** Der Rohwert 15 vH ist nach § 9 Abs 1 die Stufe 20, aber für die
  Grundrente gilt die Mitumfassung nicht; deshalb gibt es für ihn keine Grundrente, auch wenn 25 vH die Stufe 30 ist und
  20 Prozent der Grundrente gibt.
* **Erhöhung nach dem Geburtstag, erst im Folgemonat (`erhoehung_nach_monat`; nur § 11 Abs 2, ohne § 113j):** Die Voraussetzungen des § 11 Abs 2 sind vom
  Ersten des Monats, der auf die Vollendung des 60. Lebensjahres (Männer) bzw. 55. (Frauen) folgt. Wer am 14. 12. 2026
  60 wird, erfüllt die Voraussetzungen des Abs 2 erst ab 1. 1. 2027, nicht im Dezember 2026. Wer am 1. 12. 2026 60 wird, hat das Lebensjahr nach
  der Lesart in Annahme 3 schon am 30. 11. vollendet und bekommt die Voraussetzungen ab 1. 12. 2026 (`erhoehung_erster_des_monats`).

**Annahmen:** (1) Die Grundrente ist der Betrag für erwerbsunfähige Schwerbeschädigte mal dem Hundertsatz, auf volle
10 Cent gerundet (§ 63 Abs 3); die Rechnung trifft alle Beträge der Verordnungen für 2026 und 2027
(`kovg_grundrenten_verordnung_2027`). (2) Die übrigen Leistungen und § 11 Abs 3 stehen in anderen Modulen.
(3) Lesart: Das Lebensjahr ist mit Ablauf des Tages vor dem Geburtstag vollendet (Konvention des Repositoriums,
`Grundlagen/Lebensalter.lean`, VwGH 95/08/0240). Nur der Monat der Vollendung zählt; er ist der Monat des Geburtstags, außer
bei einer Geburt am Ersten eines Monats, dann der Vormonat (`erhoehung_erster_des_monats`). Eine Sonderregel für den
29. Februar braucht das Modell deshalb nicht.

## Nicht modelliert

@nicht-modelliert 10008166/p10/t1: Einleitungssatz über die zwei Rentenarten; die Zusatzrente steht in `KOVG/Zusatzrente.lean`.

* Die Erhöhungsbeträge nach § 11 Abs 2 und 3 in Euro (2027: 33,20 € und die Tabelle der Verordnung).
* Zusatzrente, Zulagen und Familienzulagen: `KOVG/Zusatzrente.lean`, `KOVG/Pflegezulage.lean`,
  `KOVG/Schwerstbeschaedigt.lean`.
* Die Beträge der Erhöhung nach § 11 Abs 3; die Altersstufe steht in `KOVG/Leistungsbetrag.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 11 KOVG | `prozent_tabelle_sprung`, `prozent_mono_tabelle`, `grundrente_15_keine`, `erhoehung_nach_monat`, `kovg_grundrenten_verordnung_2027`

namespace AustrianLawLean.KOVG.Rente

open AustrianLawLean.Grundlagen

/-- § 11 Abs 1 KOVG: Hundertsatz der Grundrente nach Stufe (Durchschnittssatz nach § 9 Abs 1), mit 100 für erwerbsunfähige
Schwerbeschädigte (90 und 100 vH). Stufe 10 und Stufen über 100 haben keine Grundrente. -/
def prozentVon (s : Nat) : Option Nat :=
  if s == 20 then some 10
  else if s == 30 then some 20
  else if s == 40 then some 30
  else if s == 50 then some 40
  else if s == 60 then some 50
  else if s == 70 then some 60
  else if s == 80 then some 80
  else if s == 90 || s == 100 then some 100
  else none

/-- § 11 Abs 1 KOVG mit dem Rohwert: Die Grundrente gilt nur ab einem Rohwert von 20 vH (§ 9 Abs 1 Satz 3 schließt die
Mitumfassung für die Grundrente aus); danach die Stufe nach `Minderung.mitumfasst` und ihr Hundertsatz. -/
def grundrentenProzent (m : Nat) : Option Nat :=
  if m < 20 then none
  else (AustrianLawLean.KOVG.Minderung.mitumfasst m).bind prozentVon

/-- § 11 Abs 1 KOVG: Grundrente für erwerbsunfähige Schwerbeschädigte in Cent (2026: BGBl. II Nr. 247/2025, 2027:
BGBl. II Nr. 409/2026). `none` für andere Jahre. -/
def erwerbsunfaehigCent (stichtag : Datum) : Option Nat :=
  if stichtag.jahr = 2026 then some 78380 else if stichtag.jahr = 2027 then some 81040 else none

/-- § 11 Abs 1 KOVG mit § 63 Abs 3: Grundrente in Cent für den Rohwert `m` der Minderung: Hundertsatz des Betrags für
Erwerbsunfähige, auf volle 10 Cent gerundet. `none` unter 20 vH, über 100 vH und außerhalb von 2026 und 2027.
@key 10008166/p11/abs1 -/
def grundrenteCent (stichtag : Datum) (m : Nat) : Option Nat :=
  (grundrentenProzent m).bind fun p => (erwerbsunfaehigCent stichtag).map fun g => (g * p + 500) / 1000 * 10

/-- § 11 Abs 1: Die gerechneten Beträge sind die in Art. I § 3 Abs 1 der Verordnungen BGBl. II Nr. 247/2025 (2026) und
409/2026 (2027) genannten; für 90 und 100 vH der Betrag selbst. Am Jahreswechsel wechselt der Betrag, 2028 ist er nicht
bekannt. -/
theorem kovg_grundrenten_verordnung_2027 :
    [20, 30, 40, 50, 60, 70, 80, 90, 100].map (grundrenteCent ⟨2027, 1, 1⟩) =
      [some 8100, some 16210, some 24310, some 32420, some 40520, some 48620, some 64830, some 81040, some 81040] ∧
    [20, 30, 40, 50, 60, 70, 80, 90].map (grundrenteCent ⟨2026, 12, 31⟩) =
      [some 7840, some 15680, some 23510, some 31350, some 39190, some 47030, some 62700, some 78380] ∧
    grundrenteCent ⟨2027, 1, 1⟩ 19 = none ∧ grundrenteCent ⟨2028, 1, 1⟩ 100 = none ∧
    grundrenteCent ⟨2025, 12, 31⟩ 100 = none ∧
    grundrenteCent ⟨2027, 1, 1⟩ 25 = some 16210 ∧ erwerbsunfaehigCent ⟨2027, 1, 1⟩ = some 81040 ∧
    erwerbsunfaehigCent ⟨2026, 1, 1⟩ = some 78380 := by decide

/-- Die Stufen, für die § 11 Abs 1 einen Hundertsatz nennt (20 bis 100 vH). -/
def stufen : List Nat := [20, 30, 40, 50, 60, 70, 80, 90, 100]

/-- § 11 Abs 2 KOVG: Voraussetzungen der Erhöhung vom Ersten des Monats nach der Vollendung des 60. Lebensjahres (Männer) bzw. des
55. Lebensjahres (Frauen). Gibt den ersten Tag an, ab dem die Voraussetzungen erfüllt sind. Das Lebensjahr ist nach der Konvention des
Repositoriums (`Grundlagen/Lebensalter.lean`, VwGH 95/08/0240) mit Ablauf des Tages vor dem Geburtstag vollendet (Lesart).
Wer am Ersten eines Monats geboren ist, vollendet es daher am Letzten des Vormonats, und die Voraussetzungen sind ab dem
Geburtstag selbst erfüllt; sonst am Ersten des Monats nach dem Geburtstag. Beispiel: Geburtstag am 14. 12. führt auf den 1. 1. des
Folgejahres, Geburtstag am 1. 12. auf den 1. 12. -/
def erhoehungBeginn (geburt : Grundlagen.Datum) (maennlich : Bool) : Grundlagen.Datum :=
  let jahre := if maennlich then 60 else 55
  if geburt.tag == 1 then ⟨geburt.jahr + jahre, geburt.monat, 1⟩
  else if geburt.monat == 12 then ⟨geburt.jahr + jahre + 1, 1, 1⟩
  else ⟨geburt.jahr + jahre, geburt.monat + 1, 1⟩

/-- § 11 Abs 2 KOVG: Die Voraussetzungen der Erhöhung sind am Stichtag `stichtag` erfüllt: Schwerbeschädigte (§ 9 Abs 2,
Parameter `schwer`, Tatsache) und `stichtag` nicht vor dem Beginn. **Ohne § 113j Abs 1 Z 4:** Ob die Erhöhung seit
1. 2. 2017 noch gebührt, sagt `Leistungsbetrag.erhoehtAbs2`. -/
def voraussetzungenAbs2 (geburt stichtag : Grundlagen.Datum) (maennlich schwer : Bool) : Bool :=
  schwer && Grundlagen.Datum.le (erhoehungBeginn geburt maennlich) stichtag

/-! ## Beispiele und Grenzen -/

/-- § 11 Abs 1: Die Grundrente gibt es für 20 vH mit 10 vH, für 30 vH mit 20 vH, für 80 vH mit 80 vH. -/
theorem prozent_beispiele :
    prozentVon 20 = some 10 ∧ prozentVon 30 = some 20 ∧ prozentVon 80 = some 80 ∧ prozentVon 10 = none := by decide

/-- § 11 Abs 1, Befund: Der Sprung von 70 auf 80 vH ist 20 Punkte (60 auf 80), vorher 10 Punkte. -/
theorem prozent_tabelle_sprung : prozentVon 70 = some 60 ∧ prozentVon 80 = some 80 ∧ prozentVon 90 = some 100 ∧
    prozentVon 100 = some 100 := by decide

/-- § 9 Abs 1 Satz 3 KOVG mit § 11 Abs 1: Der Rohwert 15 vH hat keine Grundrente, der Rohwert 25 vH (Stufe 30) hat 20. -/
theorem grundrente_15_keine : grundrentenProzent 15 = none ∧ grundrentenProzent 25 = some 20 := by decide

/-- Die Voraussetzungen des § 11 Abs 2 (Männer): Vollendung des 60. Lebensjahres am 14. 12. 2026 (Geburt 14. 12. 1966), erfüllt erst ab
1. 1. 2027; ein Nicht-Schwerbeschädigter erfüllt sie nie. -/
theorem erhoehung_nach_monat :
    voraussetzungenAbs2 ⟨1966, 12, 14⟩ ⟨2026, 12, 31⟩ true true = false ∧
    voraussetzungenAbs2 ⟨1966, 12, 14⟩ ⟨2027, 1, 1⟩ true true = true ∧
    voraussetzungenAbs2 ⟨1966, 12, 14⟩ ⟨2027, 1, 1⟩ true false = false := by decide

/-- § 11 Abs 2, Lesart der Vollendung mit Ablauf des Vortags: Wer am 1. 12. 1966 geboren ist, hat das 60. Lebensjahr am
30. 11. 2026 vollendet; die Voraussetzungen sind ab 1. 12. 2026 erfüllt, am 30. 11. 2026 noch nicht. Wer am 2. 12. 1966 geboren ist,
erfüllt sie erst ab 1. 1. 2027. -/
theorem erhoehung_erster_des_monats :
    voraussetzungenAbs2 ⟨1966, 12, 1⟩ ⟨2026, 11, 30⟩ true true = false ∧
    voraussetzungenAbs2 ⟨1966, 12, 1⟩ ⟨2026, 12, 1⟩ true true = true ∧
    voraussetzungenAbs2 ⟨1966, 12, 2⟩ ⟨2026, 12, 31⟩ true true = false ∧
    voraussetzungenAbs2 ⟨1966, 12, 2⟩ ⟨2027, 1, 1⟩ true true = true := by decide

/-- § 11 Abs 2, Geburtstag mitten im Jahr: Geburt am 15. 5. 1966 (Mann), Voraussetzungen ab 1. 6. 2026 erfüllt. -/
theorem erhoehung_mitten_im_jahr : erhoehungBeginn ⟨1966, 5, 15⟩ true = ⟨2026, 6, 1⟩ := by decide

/-- § 11 Abs 2 für Frauen ab dem 55. Lebensjahr: Geburt am 31. 12. 1971; Voraussetzungen ab 1. 1. 2027 erfüllt. -/
theorem erhoehung_frau_beispiel :
    voraussetzungenAbs2 ⟨1971, 12, 31⟩ ⟨2026, 12, 31⟩ false true = false ∧
    voraussetzungenAbs2 ⟨1971, 12, 31⟩ ⟨2027, 1, 1⟩ false true = true := by decide

/-- § 11 Abs 1, Schritte bis 70 vH: 20 vH aus 10, 30 aus 20, 40 aus 30, 50 aus 40, 60 aus 50, 70 aus 60. -/
theorem prozent_schritte_bis_70 :
    prozentVon 20 = some 10 ∧ prozentVon 30 = some 20 ∧ prozentVon 40 = some 30 ∧ prozentVon 50 = some 40 ∧
    prozentVon 60 = some 50 ∧ prozentVon 70 = some 60 := by decide

/-- § 7 Abs 1 und § 9 Abs 1 Satz 3 mit der Grundrente: Die Grenze liegt bei Rohwert 20; 19 vH hat keine Grundrente,
20 vH die Stufe 20 mit 10 Prozent. -/
theorem grundrente_grenze : grundrentenProzent 19 = none ∧ grundrentenProzent 20 = some 10 := by decide

/-! ## Nicht-trivialer Satz: Monotonie der Tabelle -/

/-- § 11 Abs 1 KOVG: Ein höherer Grad (aus der Stufenliste) hat nie einen niedrigeren Hundertsatz der Grundrente. -/
theorem prozent_mono_tabelle :
    ∀ a ∈ stufen, ∀ b ∈ stufen, a ≤ b → (prozentVon a).getD 0 ≤ (prozentVon b).getD 0 := by
  decide

end AustrianLawLean.KOVG.Rente
