import AustrianLawLean.Vertragsschablonen.Schema
import AustrianLawLean.StBesG.Geltungsbereich

/-!
# Vertragsschablonen: Entgelt in Kärnten und der Steiermark (K-VSV § 3 Abs 3 Z 4, Stmk § 2 Abs 3 Z 4)

Quellen: wie `Vertragsschablonen.Schema`.

Fassung: K-VSV § 3 (`LKT40015511`, seit 10. 4. 2021), Gesetzesnummer `20000325`; Stmk § 2 (`LST40008754`), Gesetzesnummer `20000537`.

Kärnten begrenzt das Entgelt bei Anstalten und Fonds und bei Unternehmungen, die nicht überwiegend im Wettbewerb stehen oder überwiegend
aus Budgetmitteln finanziert werden, dreifach: durch den Gesamtjahresbezug des Landeshauptmanns (Obergrenze einschließlich der
Erfolgsleistungen), durch die Klassen nach Mitarbeiterzahl (Vollzeitäquivalente) oder Umsatz und durch höchstens zwei Monatsgehälter
Erfolgsleistungen. Für die anderen Unternehmungen gibt es keine Obergrenze, aber höchstens 70 % des Gesamtjahresbezugs als variable
Bezüge. Die Tabelle ist in allen Fassungen seit 1. 12. 2018 gleich.

Lesarten (der Wortlaut entscheidet sie nicht):
* **Zwei Maßstäbe:** Mitarbeiterzahl „oder“ Umsatz können verschiedene Klassen ergeben; welcher zählt, sagt der Text nicht. Passt der Bezug
  zur niedrigeren Grenze, steht `ja`; übersteigt er auch die höhere, `nein`; dazwischen `offen`.
* **Erfolgsleistungen in den Klassen 1 und 2:** Die Tabelle nennt dort den Gesamtjahresbezug, in Klasse 3 die Obergrenze (einschließlich
  Erfolgsleistungen). Ob die Erfolgsleistungen in Klasse 1 und 2 mitzählen, ist offen: liegt der Bezug darunter, Bezug und Erfolg zusammen
  darüber, steht `offen`.
* **Zwei Monatsgehälter:** Ob ein Monatsgehalt ein Vierzehntel oder ein Zwölftel des Jahresbezugs ist, sagt der Text nicht.

## Geltungsbeginn

Seit 1. 12. 2018 (K-VSV) und seit 31. 1. 2009 (Steiermark), davor `offen`.

## Befunde

* Die Obergrenze des Gesetzes allein reicht nicht: Ein Bezug kann unter dem Gesamtjahresbezug des Landeshauptmanns liegen und trotzdem die
  Klassengrenze überschreiten (`vertragsschablonen_klasse_unter_obergrenze`).
* Im Wettbewerb und ohne überwiegende Budgetfinanzierung gibt es keine Obergrenze.

## Nicht modelliert

* Die Branchenüblichkeit und die Bedachtnahme auf Größe, Ertragslage und Marktstellung (Z 4.1): Wertungen; `ja` heißt nur, dass die
  Zahlengrenzen nicht entgegenstehen.
* Sachzuwendungen zählen zum Gesamtjahresbezug (Z 4.3) und sind in der Eingabe `bezugCent` einzurechnen.
* Abweichende gesetzliche Bestimmungen („sind zu beachten“): nicht geprüft.
* Steiermark, variable Bezüge: mit einem Prozentsatz zu begrenzen, dessen Höhe die Verordnung nicht nennt.

## Stellen

@nicht-modelliert 20000325/p3@LKT40015511/abs1: Rahmen der zulässigen Vertragselemente und Bedachtnahme; Wertung.
@nicht-modelliert 20000325/p3@LKT40015511/abs2: Schriftform und Verbot von Nebenabreden.
@nicht-modelliert 20000325/p3@LKT40015511/abs3/z2-3: Aufgaben und Arbeitszeit; Vertragsinhalt ohne Zahl.
@nicht-modelliert 20000325/p3@LKT40015511/abs3/z5: Dienstfahrzeug und Kommunikationsmittel; Wertung.
@nicht-modelliert 20000325/p3@LKT40015511/abs3/z7-11: Reisen, Dienstort, Konzernfunktionen, Nebenbeschäftigung, Diensterfindungen; Vertragsinhalt ohne Zahl.
@nicht-modelliert 20000325/p3@LKT40015511/abs3/z15-18: Meldepflichten, Verschwiegenheit, Konkurrenzklausel, Sonstiges; Vertragsinhalt.
@nicht-modelliert 20000325/p4@LKT40012316: Pensionsrecht nach dem ASVG; eine individuelle Regelung ist zu begründen und an § 14 K-BG zu orientieren (Wertung).
@nicht-modelliert 20000137/p2@LOO40019270/abs1: Rahmen der zulässigen Vertragselemente und Bedachtnahme; Wertung.
@nicht-modelliert 20000137/p2@LOO40019270/abs2: Schriftform und Verbot von Nebenabreden.
@nicht-modelliert 20000137/p2@LOO40019270/abs3/z2-5: Aufgaben, Arbeitszeit, Entgelt (variable Bezüge mit einem nicht genannten Prozentsatz), Dienstwagen.
@nicht-modelliert 20000137/p2@LOO40019270/abs3/z7-11: Reisen, Dienstort, Konzernfunktionen, Nebenbeschäftigung, Diensterfindungen; Vertragsinhalt ohne Zahl.
@nicht-modelliert 20000137/p2@LOO40019270/abs3/z15-19: Meldepflichten, Verschwiegenheit, Konkurrenzklausel, Sonstiges; Vertragsinhalt.
@nicht-modelliert 20000137/p3@LOO40001972/abs1/z2: Vorsorgeformen; Vertragsinhalt.
@nicht-modelliert 20000137/p3@LOO40001972/abs1/z5: Anrechnung anderer Pensionen und Erwerbseinkünfte; Beträge fremder Zusagen.
@nicht-modelliert 20000137/p3@LOO40001972/abs2: Hinwirken auf die Änderung bestehender Pensionsvereinbarungen; Bemühenspflicht.
@nicht-modelliert 20000537/p2@LST40008754/abs1: Rahmen der zulässigen Vertragselemente und Bedachtnahme; Wertung.
@nicht-modelliert 20000537/p2@LST40008754/abs2: Schriftform und Verbot von Nebenabreden.
@nicht-modelliert 20000537/p2@LST40008754/abs3/z2-3: Aufgaben und Arbeitszeit; Vertragsinhalt.
@nicht-modelliert 20000537/p2@LST40008754/abs3/z5: Dienstkraftwagen; Wertung.
@nicht-modelliert 20000537/p2@LST40008754/abs3/z7-11: Reisen, Dienstort, Konzernfunktionen, Nebenbeschäftigung, Diensterfindungen; Vertragsinhalt ohne Zahl.
@nicht-modelliert 20000537/p2@LST40008754/abs3/z15-19: Meldepflichten, Verschwiegenheit, Konkurrenzklausel, Sonstiges; Vertragsinhalt.
@nicht-modelliert 20000537/p3@LST40008755/abs1/z2: Vorsorgeformen; Vertragsinhalt.
@nicht-modelliert 20000537/p3@LST40008755/abs1/z5: Anrechnung anderer Pensionen und Erwerbseinkünfte.
@nicht-modelliert 20000537/p3@LST40008755/abs2: Hinwirken auf die Änderung bestehender Pensionsvereinbarungen; Bemühenspflicht.
@nicht-modelliert 20000325/p3@LKT40015511/abs3/satz1: Einleitung: ausschließlich Vertragselemente nach den Ziffern.
@nicht-modelliert 20000137/p2@LOO40019270/abs3/satz1: Einleitung: ausschließlich Vertragselemente nach den Ziffern.
@nicht-modelliert 20000137/p2@LOO40019270/abs3/s1: Anmerkung ohne Regelung.
@nicht-modelliert 20000137/p3@LOO40001972/abs1/satz1: Einleitung: ausschließlich Vertragselemente nach den Ziffern.
@nicht-modelliert 20000537/p2@LST40008754/abs3/satz1: Einleitung: ausschließlich Vertragselemente nach den Ziffern.
@nicht-modelliert 20000537/p3@LST40008755/abs1/satz1: Einleitung: ausschließlich Vertragselemente nach den Ziffern.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entgelt nach den Vertragsschablonen Kärnten (Klassen, Obergrenze, Erfolg) und Steiermark | `krntEntgeltGewahrt`, `vertragsschablonen_klasse_unter_obergrenze`

namespace AustrianLawLean.Vertragsschablonen.Entgelt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Vertragsschablonen.Schema

/-- Klasse nach der direkt zuzuordnenden Mitarbeiterzahl in Vollzeitäquivalenten: bis 30 Klasse 1, bis 200 Klasse 2, darüber Klasse 3. -/
def klasseNachMitarbeitern (vzae : Nat) : Nat := if vzae ≤ 30 then 1 else if vzae ≤ 200 then 2 else 3

/-- Klasse nach den direkten Umsatzerlösen in Cent: bis 10 Mio. Euro Klasse 1, bis 50 Mio. Euro Klasse 2, darüber Klasse 3. -/
def klasseNachUmsatz (umsatzCent : Nat) : Nat := if umsatzCent ≤ 1000000000 then 1 else if umsatzCent ≤ 5000000000 then 2 else 3

/-- Höchstbetrag der Klasse in Zehnteln des Gesamtjahresbezugs des Landeshauptmanns: abzüglich 50 %, abzüglich 20 %, voll. -/
def klassenZehntel : Nat → Nat
  | 1 => 5
  | 2 => 8
  | _ => 10

/-- Die Grenze einer Klasse: In Klasse 1 und 2 steht der Gesamtjahresbezug in der Tabelle (ob Erfolgsleistungen mitzählen, ist offen), in
Klasse 3 die Obergrenze einschließlich der Erfolgsleistungen. `lhCent` ist der Gesamtjahresbezug des Landeshauptmanns. -/
def klasseGewahrt (klasse bezugCent erfolgCent lhCent : Nat) : Wertung :=
  if 10 * bezugCent > lhCent * klassenZehntel klasse then nein
  else if 10 * (bezugCent + erfolgCent) ≤ lhCent * klassenZehntel klasse then ja
  else if klasse ≥ 3 then nein else offen

/-- Beide Maßstäbe: Die niedrigere Klasse gibt die strengere, die höhere die mildere Grenze; `ja` nur unter der strengeren, `nein` nur
über der milderen. -/
def klassenGewahrt (vzae umsatzCent bezugCent erfolgCent : Nat) (lhCent : Option Nat) : Wertung :=
  match lhCent with
  | none => offen
  | some lh =>
    let a := klasseNachMitarbeitern vzae
    let b := klasseNachUmsatz umsatzCent
    let streng := klasseGewahrt (Nat.min a b) bezugCent erfolgCent lh
    let mild := klasseGewahrt (Nat.max a b) bezugCent erfolgCent lh
    if streng = ja then ja else if mild = nein then nein else offen

/-- Erfolgsleistungen bei Rechtsträgern mit Obergrenze: höchstens zwei Monatsgehälter. Ob ein Monatsgehalt ein Vierzehntel oder ein
Zwölftel des Jahresbezugs ist, sagt der Text nicht: dazwischen `offen`. -/
def zweiMonatsgehaelter (bezugCent erfolgCent : Nat) : Wertung :=
  if 7 * erfolgCent ≤ bezugCent then ja else if 6 * erfolgCent > bezugCent then nein else offen

/-- Variable Bezüge bei den anderen Unternehmungen: höchstens 70 % des Gesamtjahresbezugs. -/
def siebzigProzent (bezugCent erfolgCent : Nat) : Wertung := if 10 * erfolgCent ≤ 7 * bezugCent then ja else nein

/-- Die Zahlengrenzen für das Entgelt nach der Kärntner Verordnung. `z2` ist eine Anstalt oder ein Fonds nach § 1 Abs 1 Z 2; `imWettbewerb`
und `ausBudget` sind die Merkmale „überwiegend im Wettbewerb“ und „überwiegend aus Budgetmitteln“; `vzae` und `umsatzCent` die direkt
zuzuordnende Mitarbeiterzahl und die direkten Umsatzerlöse; `bezugCent` der Gesamtjahresbezug samt Sachzuwendungen, `erfolgCent` die
erfolgsabhängigen Leistungen, `lhCent` der Gesamtjahresbezug des Landeshauptmanns (`none`, wenn Sie ihn nicht kennen). `ja` heißt nur:
Diese Zahlengrenzen stehen nicht entgegen.
@key 20000325/p3@LKT40015511/abs3/z4 -/
def krntEntgeltGewahrt (abschluss : Datum) (z2 : Bool) (imWettbewerb ausBudget : Wertung) (vzae umsatzCent bezugCent erfolgCent : Nat)
    (lhCent : Option Nat) : Wertung :=
  if !gilt .kaernten abschluss then offen
  else
    let mitObergrenze :=
      Wertung.und (AustrianLawLean.KrntStBesG.Vertraege.hoechstbezugGewahrt abschluss ja bezugCent erfolgCent lhCent)
        (Wertung.und (klassenGewahrt vzae umsatzCent bezugCent erfolgCent lhCent) (zweiMonatsgehaelter bezugCent erfolgCent))
    let ohneObergrenze := siebzigProzent bezugCent erfolgCent
    match AustrianLawLean.KrntStBesG.Vertraege.hoechstbezugGilt z2 imWettbewerb ausBudget with
    | ja => mitObergrenze
    | nein => ohneObergrenze
    | offen => if mitObergrenze = ohneObergrenze then mitObergrenze else offen

/-- **Beispiel:** 25 Beschäftigte und 5 Mio. Euro Umsatz sind Klasse 1: Bei 200 000 Euro Bezug des Landeshauptmanns sind 100 000 Euro das
Höchste; ein Cent darüber nicht. -/
theorem vertragsschablonen_klasse1_beispiel :
    krntEntgeltGewahrt ⟨2026, 3, 2⟩ false nein nein 25 500000000 10000000 0 (some 20000000) = ja ∧
      krntEntgeltGewahrt ⟨2026, 3, 2⟩ false nein nein 25 500000000 10000001 0 (some 20000000) = nein := by
  decide

/-- **Beispiel:** Unter der gesetzlichen Obergrenze, aber über der Klassengrenze: unzulässig. -/
theorem vertragsschablonen_klasse_unter_obergrenze :
    AustrianLawLean.KrntStBesG.Vertraege.hoechstbezugGewahrt ⟨2026, 3, 2⟩ ja 15000000 0 (some 20000000) = ja ∧
      krntEntgeltGewahrt ⟨2026, 3, 2⟩ false nein nein 25 500000000 15000000 0 (some 20000000) = nein := by
  decide

/-- **Beispiel:** Die Maßstäbe ergeben verschiedene Klassen (25 Beschäftigte, 60 Mio. Euro Umsatz): unter 100 000 zulässig, über 200 000
unzulässig, dazwischen offen. -/
theorem vertragsschablonen_klassen_verschieden :
    krntEntgeltGewahrt ⟨2026, 3, 2⟩ false nein nein 25 6000000000 10000000 0 (some 20000000) = ja ∧
      krntEntgeltGewahrt ⟨2026, 3, 2⟩ false nein nein 25 6000000000 15000000 0 (some 20000000) = offen ∧
      krntEntgeltGewahrt ⟨2026, 3, 2⟩ false nein nein 25 6000000000 20000001 0 (some 20000000) = nein := by
  decide

/-- **Beispiel:** Klassengrenzen bei 30, 200 Beschäftigten und 10, 50 Mio. Euro Umsatz. -/
theorem vertragsschablonen_klassengrenzen :
    klasseNachMitarbeitern 30 = 1 ∧ klasseNachMitarbeitern 31 = 2 ∧ klasseNachMitarbeitern 200 = 2 ∧ klasseNachMitarbeitern 201 = 3 ∧
      klasseNachUmsatz 1000000000 = 1 ∧ klasseNachUmsatz 1000000001 = 2 ∧ klasseNachUmsatz 5000000000 = 2 ∧
      klasseNachUmsatz 5000000001 = 3 := by
  decide

/-- **Beispiel:** Klasse 1: Bezug darunter, mit Erfolg darüber: offen; Klasse 3: dann unzulässig. -/
theorem vertragsschablonen_erfolg_in_der_klasse :
    klasseGewahrt 1 10000000 1 20000000 = offen ∧ klasseGewahrt 1 9000000 1000000 20000000 = ja ∧
      klasseGewahrt 3 20000000 1 20000000 = nein ∧ klasseGewahrt 2 16000001 0 20000000 = nein := by
  decide

/-- **Beispiel:** Bei 140 000 Euro Bezug sind 20 000 Euro Erfolg höchstens zwei Monatsgehälter, auch gerechnet mit 14 Teilen; ab 23 333,34
Euro sind es mehr; dazwischen offen. Ohne Obergrenze gilt 70 %. -/
theorem vertragsschablonen_erfolg_beispiel :
    zweiMonatsgehaelter 14000000 2000000 = ja ∧ zweiMonatsgehaelter 14000000 2000001 = offen ∧
      zweiMonatsgehaelter 14000000 2333333 = offen ∧ zweiMonatsgehaelter 14000000 2333334 = nein ∧
      siebzigProzent 10000000 7000000 = ja ∧ siebzigProzent 10000000 7000001 = nein := by
  decide

/-- **Beispiel:** Im Wettbewerb und nicht aus Budgetmitteln: kein Höchstbezug, nur 70 % variable Bezüge. Ist offen, ob das so ist, und die
beiden Zweige unterscheiden sich, steht `offen`. -/
theorem vertragsschablonen_wettbewerb_beispiel :
    krntEntgeltGewahrt ⟨2026, 3, 2⟩ false ja nein 500 9000000000 90000000 63000000 (some 20000000) = ja ∧
      krntEntgeltGewahrt ⟨2026, 3, 2⟩ false ja nein 500 9000000000 90000000 63000001 (some 20000000) = nein ∧
      krntEntgeltGewahrt ⟨2026, 3, 2⟩ false offen nein 500 9000000000 90000000 0 (some 20000000) = offen ∧
      krntEntgeltGewahrt ⟨2026, 3, 2⟩ true ja nein 500 9000000000 90000000 0 (some 20000000) = nein ∧
      krntEntgeltGewahrt ⟨2026, 3, 2⟩ false nein nein 500 9000000000 10000000 0 none = offen ∧
      krntEntgeltGewahrt ⟨2018, 11, 30⟩ false nein nein 500 9000000000 1 0 (some 2) = offen := by
  decide

/-- Steiermark: Das Gesamtjahresentgelt (Grundgehalt und variable Teile) darf den höchsten Gesamtjahresbezug nach dem Steiermärkischen
Landes-Bezügegesetz nicht übersteigen. Vor dem 31. 1. 2009 `offen`.
@key 20000537/p2@LST40008754/abs3/z4 -/
def stmkEntgeltGewahrt (abschluss : Datum) (entgeltCent : Nat) (obergrenzeCent : Option Nat) : Wertung :=
  if !gilt .steiermark abschluss then offen
  else AustrianLawLean.StBesG.Geltungsbereich.stmkHoechstbezugGewahrt abschluss entgeltCent obergrenzeCent

/-- **Beispiel:** Bis zur Obergrenze zulässig, darüber nicht; ohne Obergrenze offen. -/
theorem vertragsschablonen_stmk_entgelt_beispiel :
    stmkEntgeltGewahrt ⟨2026, 3, 2⟩ 100 (some 100) = ja ∧ stmkEntgeltGewahrt ⟨2026, 3, 2⟩ 101 (some 100) = nein ∧
      stmkEntgeltGewahrt ⟨2026, 3, 2⟩ 1 none = offen ∧ stmkEntgeltGewahrt ⟨2009, 1, 30⟩ 1 (some 2) = offen := by
  decide

/-- **Beispiel:** Die Grenzen selbst sind erlaubt; zwei Monatsgehälter zu je einem Zwölftel sind offen; ohne Bezug des Landeshauptmanns
bleibt es offen; über zwei Monatsgehältern ist es auch unter 70 % unzulässig. -/
theorem vertragsschablonen_grenzwerte :
    klasseGewahrt 2 16000000 0 20000000 = ja ∧ klasseGewahrt 3 20000000 0 20000000 = ja ∧ klasseGewahrt 2 16000000 1 20000000 = offen ∧
      klassenGewahrt 1 1 1 0 none = offen ∧ klassenGewahrt 500 6000000000 15000000 0 (some 20000000) = ja ∧
      zweiMonatsgehaelter 12000000 2000000 = offen ∧
      krntEntgeltGewahrt ⟨2026, 3, 2⟩ false nein nein 500 9000000000 10000000 3000000 (some 20000000) = nein := by
  decide +kernel

end AustrianLawLean.Vertragsschablonen.Entgelt
