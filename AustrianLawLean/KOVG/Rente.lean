import AustrianLawLean.KOVG.Minderung
import AustrianLawLean.Grundlagen.Datum

/-!
# Grundrente und Erhöhung für Schwerbeschädigte: § 10, § 11 Abs 1 und 2 KOVG 1957

Fassung: RIS, geltende Fassung am 14. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl. Nr. 152/1957,
Gesetzesnummer 10008166: § 10 (`NOR12094293`, seit 12. 7. 1957), § 11 (`NOR40094969`, seit 1. 1. 2008).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Beträge in § 11 (412,93 €, 16,93 €)
sind hier nicht modelliert; das Modell rechnet nur mit den Hundertsätzen und dem Datum.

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
* **Erhöhung nach dem Geburtstag, erst im Folgemonat (`erhoehung_nach_monat`):** Die Erhöhung nach § 11 Abs 2 wirkt vom
  Ersten des Monats, der auf die Vollendung des 60. Lebensjahres (Männer) bzw. 55. (Frauen) folgt. Wer am 14. 12. 2026
  60 wird, bekommt sie erst ab 1. 1. 2027, nicht im Dezember 2026.

**Annahmen:** (1) Die Grundrente ist der Betrag für erwerbsunfähige Schwerbeschädigte mal dem Hundertsatz; die Beträge
sind nicht modelliert. (2) Zusatzrente (§ 12), Schwerstbeschädigtenzulage (§ 14 bis 17), Familienzulagen und die
Abs 3 des § 11 (Erhöhung mit 65, 70, 75, 80 Jahren, die den Betrag aus Abs 2 ersetzt) sind nicht modelliert.
(3) Der Tag der Geburt spielt keine Rolle: Die Erhöhung beginnt am Ersten des Folgemonats, nur der Monat der
Vollendung zählt. Eine Sonderregel für den 29. Februar braucht das Modell deshalb nicht.

## Nicht modelliert

* Die Beträge in € (§ 11 Abs 1 Satz 1 und Abs 2, „Anm. 1“ mit den Betragsanpassungen nach BGBl. II).
* Zusatzrente (§ 12), Schwerstbeschädigtenzulage, Pflegezulage, Diätverpflegung (§ 14), Familienzulagen (§§ 16, 17).
* Erhöhung nach § 11 Abs 3 (Lebensjahre 65 bis 80), die den Betrag des Abs 2 ersetzt.

Keine Rechtsauskunft. Siehe README.
-/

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

/-- Die Stufen, für die § 11 Abs 1 einen Hundertsatz nennt (20 bis 100 vH). -/
def stufen : List Nat := [20, 30, 40, 50, 60, 70, 80, 90, 100]

/-- § 11 Abs 2 KOVG: Erhöhung vom Ersten des Monats nach der Vollendung des 60. Lebensjahres (Männer) bzw. des
55. Lebensjahres (Frauen). Gibt den ersten Tag an, ab dem die Erhöhung gilt. Beispiel: Vollendung am 14. 12. führt auf
den 1. 1. des Folgejahres. -/
def erhoehungBeginn (geburt : Grundlagen.Datum) (maennlich : Bool) : Grundlagen.Datum :=
  let jahre := if maennlich then 60 else 55
  let vollendung : Grundlagen.Datum := ⟨geburt.jahr + jahre, geburt.monat, geburt.tag⟩
  if vollendung.monat == 12 then ⟨vollendung.jahr + 1, 1, 1⟩
  else ⟨vollendung.jahr, vollendung.monat + 1, 1⟩

/-- § 11 Abs 2 KOVG: Die Erhöhung gilt am Stichtag `stichtag` für Schwerbeschädigte (§ 9 Abs 2, Parameter `schwer`, Tatsache),
wenn dieser nicht vor ihrem Beginn liegt. -/
def erhoeht (geburt stichtag : Grundlagen.Datum) (maennlich schwer : Bool) : Bool :=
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

/-- Die Erhöhung nach § 11 Abs 2 (Männer): Vollendung des 60. Lebensjahres am 14. 12. 2026 (Geburt 14. 12. 1966), erst ab
1. 1. 2027 wirksam; ein Nicht-Schwerbeschädigter bekommt sie nie. -/
theorem erhoehung_nach_monat :
    erhoeht ⟨1966, 12, 14⟩ ⟨2026, 12, 31⟩ true true = false ∧
    erhoeht ⟨1966, 12, 14⟩ ⟨2027, 1, 1⟩ true true = true ∧
    erhoeht ⟨1966, 12, 14⟩ ⟨2027, 1, 1⟩ true false = false := by decide

/-- § 11 Abs 2 für Frauen ab dem 55. Lebensjahr: Geburt am 31. 12. 1971; erhöht ab 1. 1. 2027. -/
theorem erhoehung_frau_beispiel :
    erhoeht ⟨1971, 12, 31⟩ ⟨2026, 12, 31⟩ false true = false ∧
    erhoeht ⟨1971, 12, 31⟩ ⟨2027, 1, 1⟩ false true = true := by decide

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
