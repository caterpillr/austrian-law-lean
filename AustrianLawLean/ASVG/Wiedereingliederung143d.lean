import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiedereingliederungsgeld (§ 143d ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 143d (`NOR40270810`).
§ 143d Abs 2 mit der Ausnahme für die Teilpension nach § 4a APG gilt seit
dem 1. Jänner 2026 (BGBl I Nr 47/2025, Schlussbestimmung; die Vorfassung kennt die Ausnahme nicht). Der Ausschluss nach
Abs 2 antwortet daher je Tag.

§ 143d gilt seit dem 1. Juli 2017 (BGBl I Nr 30/2017, Inkrafttretensdatum der ersten RIS-Fassung).

Voraussetzung ist eine Vereinbarung nach § 13a AVRAG (`NOR40268857`).

Zitate:
* **§ 143d Abs 1 Satz 1 ASVG:** „Personen, die eine Wiedereingliederungsteilzeit nach § 13a AVRAG vereinbart haben, haben für deren
  Dauer, jedoch höchstens neun Monate, ab dem Tag des tatsächlichen Dienstantritts Anspruch auf Wiedereingliederungsgeld.“
* **§ 143d Abs 1 Satz 2 ASVG:** „für zunächst höchstens sechs Monate bewilligt wurde.“
* **§ 143d Abs 2 ASVG:** „Keinen Anspruch auf Wiedereingliederungsgeld haben Personen, die Rehabilitationsgeld oder eine Eigenpension aus
  der gesetzlichen Pensionsversicherung mit Ausnahme einer Teilpension nach § 4a APG beziehen und zwar auch dann, wenn diese Leistung
  ruht.“
* **§ 143d Abs 3 ASVG:** „Bei einer Herabsetzung der wöchentlichen Normalarbeitszeit um die Hälfte gebührt das Wiedereingliederungsgeld
  in der Höhe von 50% des erhöhten Krankengeldes. Wird die wöchentliche Normalarbeitszeit um weniger als die Hälfte herabgesetzt, so ist
  das Wiedereingliederungsgeld im entsprechenden Ausmaß aliquot zu kürzen.“
* **§ 143d Abs 4 ASVG:** „so gebührt das Wiedereingliederungsgeld in unveränderter Höhe weiter, solange Anspruch auf Weiterleistung von
  mehr als 50% der vollen Geld- und Sachbezüge besteht. Danach gebührt das Wiedereingliederungsgeld in Höhe des erhöhten
  Krankengeldes;“ „§ 142 ist sinngemäß anzuwenden.“
* **§ 143d Abs 5 ASVG:** „Ein neuerlicher Anspruch auf Wiedereingliederungsgeld kann erst nach Ablauf von 18 Monaten ab dem Ende der
  Wiedereingliederungsteilzeit entstehen.“
* **§ 13a Abs 1 AVRAG:** „kann nach einer mindestens sechswöchigen ununterbrochenen Arbeitsunfähigkeit infolge Krankheit oder Unglücksfall
  (Anlassfall)“ „eine Herabsetzung der wöchentlichen Normalarbeitszeit um mindestens ein Viertel und höchstens die Hälfte
  (Wiedereingliederungsteilzeit) für die Dauer von mindestens einem Monat bis zu sechs Monaten vereinbaren, sofern das Arbeitsverhältnis
  ununterbrochen drei Monate gedauert hat. Die Wiedereingliederungsteilzeit muss spätestens einen Monat nach dem Ende der
  Arbeitsunfähigkeit im Sinne des ersten Satzes angetreten werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (‚ASVG §143d‘: 1 Treffer, gelesen). VwGH und VfGH nicht abgefragt.
* **OGH RS0132679** (`ECLI:AT:OGH0002:2019:RS0132679`): »Im Fall einer Bewilligung des Wiedereingliederungsgeldes durch sozialgerichtliches Urteil muss § 13a Abs 1 Satz 7 AVRAG einschränkend dahin verstanden werden, dass die Wiedereingliederungsteilzeit für den Anspruch auf Wiedereingliederungsgeld rückwirkend als wirksam vereinbart anzusehen ist.«

## Befunde

* **Teilpension (`asvg_teilpension_seit_2026`):** Bis 2025 schloss jede Eigenpension aus, seit 2026 nicht die Teilpension.
* **Höhe (`asvg_weg_halbe_zeit`):** Bei Halbierung der Arbeitszeit sind es 50 vH des erhöhten Krankengeldes, bei einem Viertel 25 vH.
* **Sperre (`asvg_weg_sperre_18_monate`):** Die 18 Monate laufen ab dem Ende der Teilzeit, nicht ab dem letzten Geldbezug.

## Annahmen und Lesarten

* ‚Im entsprechenden Ausmaß aliquot‘ ist gerechnet als 50 vH mal Herabsetzung durch Hälfte; in Tausendsteln der Arbeitszeit.
* Die 18 Monate sind ein Zeitraum ab dem Ende: ein neuer Anspruch kann ab dem Tag nach Ablauf entstehen (Ende plus 18 Monate, Folgetag).
  Das Ende der Teilzeit zählt nicht mit.
* Der Antritt der Teilzeit binnen eines Monats und die Voraussetzungen nach § 13a AVRAG, die nicht im ASVG stehen, sind Eingaben.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p143d/abs1/satz4: Maßstab der ärztlichen Bewilligung (medizinisch zweckmäßig); Bewilligung ist Eingabe.
* @nicht-modelliert 10008147/p143d/abs3/satz5: Gleichmäßige Leistung bei abweichender Verteilung der Arbeitszeit (§ 13a Abs 2 dritter Satz AVRAG); Durchschnitt über die Gesamtdauer, nicht gerechnet.
* @nicht-modelliert 10008147/p143d/abs4/satz4: Sinngemäße Anwendung des § 142; die Versagungsgründe rechnet `KrankengeldLuecken138.versagt`.
* @nicht-modelliert 10008147/p143d/abs6: Verständigung des Dienstgebers durch den Träger.
* @nicht-modelliert 10008147/p143d/abs7/satz1: Entsprechende Geltung für gleichartige Teilzeit nach Landes- und Bundesrecht.
* @nicht-modelliert 10008147/p143d/abs7/satz2: Verweisregel für andere Bestimmungen.
-/

-- Modultabelle: § 143d ASVG mit § 13a AVRAG (Anspruch, Höhe, Sperre), OGH RS0132679 | `asvg_teilpension_seit_2026`, `asvg_weg_halbe_zeit`, `asvg_weg_sperre_18_monate`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Wiedereingliederung143d

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)

/-- Die Voraussetzungen der Vereinbarung nach § 13a Abs 1 AVRAG (die übrigen Formalien sind `uebrigeAvrag`). -/
structure Vereinbarung where
  /-- Mindestens sechs Wochen ununterbrochene Arbeitsunfähigkeit davor. -/
  arbeitsunfaehigTage : Nat
  /-- Herabsetzung der wöchentlichen Normalarbeitszeit in Tausendsteln. -/
  herabsetzung : Nat
  /-- Das Arbeitsverhältnis hat ununterbrochen drei Monate gedauert. -/
  dreiMonateDauer : Bool
  /-- Schriftform und übrige Voraussetzungen des § 13a AVRAG. -/
  uebrigeAvrag : Wertung

/-- § 13a Abs 1 AVRAG, soweit hier gerechnet: sechs Wochen (42 Tage) Arbeitsunfähigkeit, Herabsetzung um mindestens ein Viertel und
    höchstens die Hälfte, drei Monate Dauer des Arbeitsverhältnisses und die übrigen Voraussetzungen. -/
def vereinbarungWirksam (v : Vereinbarung) : Wertung :=
  if decide (v.arbeitsunfaehigTage < 42) || decide (v.herabsetzung < 250) || decide (500 < v.herabsetzung) || !v.dreiMonateDauer then nein
  else v.uebrigeAvrag

theorem asvg_weg_viertel_bis_haelfte :
    vereinbarungWirksam ⟨42, 250, true, ja⟩ = ja ∧ vereinbarungWirksam ⟨41, 250, true, ja⟩ = nein ∧
    vereinbarungWirksam ⟨42, 249, true, ja⟩ = nein ∧ vereinbarungWirksam ⟨42, 500, true, ja⟩ = ja ∧
    vereinbarungWirksam ⟨42, 501, true, ja⟩ = nein ∧ vereinbarungWirksam ⟨60, 300, false, ja⟩ = nein := by decide

/-- § 13a Abs 1 AVRAG (kein ASVG-Schlüssel): Die Teilzeit muss spätestens einen Monat nach dem Ende der Arbeitsunfähigkeit angetreten
    werden. Fällt das rechnerische Ende auf einen freien Tag und wird erst danach, aber bis zum nächsten Werktag angetreten: nicht
    sicher rechtzeitig (`offen`). -/
def antrittRechtzeitig (endeArbeitsunfaehigkeit antritt : Datum) : Wertung :=
  let letzter := endeArbeitsunfaehigkeit.plusMonate 1
  match inFrist argKalender letzter antritt with
  | ja => if letzter.lt antritt then offen else ja
  | w => w

theorem asvg_weg_antritt_ein_monat :
    antrittRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 4, 30⟩ = ja ∧ antrittRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 5, 1⟩ = ja ∧
    antrittRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 5, 5⟩ = nein ∧ antrittRechtzeitig ⟨2026, 4, 30⟩ ⟨2026, 6, 1⟩ = offen := by decide +kernel

/-- § 143d Abs 2: Wer Rehabilitationsgeld oder eine Eigenpension bezieht, auch wenn die Leistung ruht, hat keinen Anspruch; seit
    1. Jänner 2026 mit Ausnahme der Teilpension nach § 4a APG.
    @key 10008147/p143d/abs2 -/
def ausgeschlossen (tag : Datum) (rehabilitationsgeld eigenpension teilpension : Bool) : Bool :=
  rehabilitationsgeld || (eigenpension && !(teilpension && !tag.lt ⟨2026, 1, 1⟩))

theorem asvg_teilpension_seit_2026 :
    ausgeschlossen ⟨2025, 12, 31⟩ false true true = true ∧ ausgeschlossen ⟨2026, 1, 1⟩ false true true = false ∧
    ausgeschlossen ⟨2026, 1, 1⟩ false true false = true ∧ ausgeschlossen ⟨2026, 1, 1⟩ true false false = true := by decide

/-- § 143d Abs 1 Satz 1 bis 3: Anspruch am Tag: Vereinbarung wirksam, Bewilligung des chef- und kontrollärztlichen Dienstes für den Tag,
    ab dem tatsächlichen Dienstantritt, für die Dauer der Teilzeit, höchstens neun Monate, keine Sperre nach Abs 5 und kein Ausschluss
    nach Abs 2. Die Leistung gibt es seit 1. Juli 2017 (BGBl I Nr 30/2017): davor `nein`. Die Bewilligung gilt zunächst höchstens sechs Monate; für die Zeit darüber braucht es eine neue (Abs 1 Satz 3):
    `neuBewilligt`.
    @key 10008147/p143d/abs1/satz1
    @key 10008147/p143d/abs1/satz2
    @key 10008147/p143d/abs1/satz3 -/
def anspruch (v : Vereinbarung) (dienstantritt teilzeitEnde tag : Datum) (bewilligt neuBewilligt gesperrt : Bool)
    (rehabilitationsgeld eigenpension teilpension : Bool) : Wertung :=
  if tag.lt ⟨2017, 7, 1⟩ || ausgeschlossen tag rehabilitationsgeld eigenpension teilpension || gesperrt || !bewilligt then nein
  else if tag.lt dienstantritt || teilzeitEnde.lt tag || !tag.lt (dienstantritt.plusMonate 9) then nein
  else if !tag.lt (dienstantritt.plusMonate 6) && !neuBewilligt then nein
  else vereinbarungWirksam v

private def beispiel : Vereinbarung := ⟨50, 500, true, ja⟩

theorem asvg_weg_sechs_und_neun_monate :
    anspruch beispiel ⟨2026, 3, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 8, 31⟩ true false false false false false = ja ∧
    anspruch beispiel ⟨2026, 3, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 9, 1⟩ true false false false false false = nein ∧
    anspruch beispiel ⟨2026, 3, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 11, 30⟩ true true false false false false = ja ∧
    anspruch beispiel ⟨2026, 3, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 12, 1⟩ true true false false false false = nein ∧
    anspruch beispiel ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ ⟨2026, 6, 1⟩ true true false false false false = nein ∧
    anspruch beispiel ⟨2026, 3, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 2, 28⟩ true true false false false false = nein ∧
    anspruch beispiel ⟨2026, 3, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 4, 1⟩ false true false false false false = nein ∧
    anspruch beispiel ⟨2017, 6, 1⟩ ⟨2017, 12, 31⟩ ⟨2017, 6, 30⟩ true false false false false false = nein ∧
    anspruch beispiel ⟨2017, 6, 1⟩ ⟨2017, 12, 31⟩ ⟨2017, 7, 1⟩ true false false false false false = ja := by decide +kernel

/-- § 143d Abs 3 Satz 1 bis 4: Höhe aus dem erhöhten Krankengeld (60 vH der Bemessungsgrundlage der ursächlichen Arbeitsunfähigkeit,
    Cent je Tag): 50 vH bei Halbierung, bei geringerer Herabsetzung aliquot. Bei Änderung der Vereinbarung gilt die neue Herabsetzung.
    `none` außerhalb des Rahmens von § 13a.
    @key 10008147/p143d/abs3/satz1
    @key 10008147/p143d/abs3/satz2
    @key 10008147/p143d/abs3/satz3
    @key 10008147/p143d/abs3/satz4 -/
def tagesbetrag (erhoehtesKrankengeld herabsetzung : Nat) : Option Nat :=
  if decide (herabsetzung < 250) || decide (500 < herabsetzung) then none
  else some (erhoehtesKrankengeld * herabsetzung / 1000)

theorem asvg_weg_halbe_zeit :
    tagesbetrag 6000 500 = some 3000 ∧ tagesbetrag 6000 250 = some 1500 ∧ tagesbetrag 6000 501 = none ∧
    tagesbetrag 6000 249 = none := by decide

/-- § 143d Abs 4 Satz 1 und 2: Bei Krankheit, Arbeitsunfall oder Berufskrankheit während der Teilzeit bleibt die Höhe, solange mehr als
    50 vH der vollen Bezüge weitergeleistet werden; danach gebührt das erhöhte Krankengeld und ruht in Höhe der weitergeleisteten Bezüge
    (Cent je Tag).
    @key 10008147/p143d/abs4/satz1
    @key 10008147/p143d/abs4/satz2 -/
def beiErkrankung (bisher erhoehtesKrankengeld fortzahlungProzent weitergeleisteteBezuege : Nat) : Nat :=
  if decide (50 < fortzahlungProzent) then bisher else erhoehtesKrankengeld - weitergeleisteteBezuege

theorem asvg_weg_bei_krankheit :
    beiErkrankung 3000 6000 51 4000 = 3000 ∧ beiErkrankung 3000 6000 50 4000 = 2000 ∧ beiErkrankung 3000 6000 0 0 = 6000 := by decide

/-- § 143d Abs 4 Satz 3: Zeiten, in denen die Hälfte oder weniger der Bezüge gebührt, sind auf die Höchstdauer des Krankengeldes
    anzurechnen.
    @key 10008147/p143d/abs4/satz3 -/
def zaehltAufHoechstdauer (bezugProzent : Nat) : Bool := decide (bezugProzent ≤ 50)

theorem asvg_weg_haelfte_zaehlt : zaehltAufHoechstdauer 50 = true ∧ zaehltAufHoechstdauer 51 = false := by decide

/-- § 143d Abs 5: Ein neuerlicher Anspruch kann erst nach Ablauf von 18 Monaten ab dem Ende der Teilzeit entstehen. Eine Sperre
    (kein Anspruch), kein Anspruchsgrund.
    @key 10008147/p143d/abs5 -/
def sperreVorbei (teilzeitEnde tag : Datum) : Bool := (teilzeitEnde.plusMonate 18).lt tag

theorem asvg_weg_sperre_18_monate :
    sperreVorbei ⟨2026, 3, 31⟩ ⟨2027, 9, 30⟩ = false ∧ sperreVorbei ⟨2026, 3, 31⟩ ⟨2027, 10, 1⟩ = true := by decide +kernel

/-- Eine Sperre nach Abs 5 schließt für sich aus; die Ausnahme gilt nur für die Teilpension. -/
theorem asvg_wiedereingliederung_sperre_und_teilpension :
    anspruch ⟨42, 500, true, ja⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ ⟨2026, 4, 1⟩ true false true false false false = nein ∧
    anspruch ⟨42, 500, true, ja⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ ⟨2026, 4, 1⟩ true false false false true true = ja ∧
    anspruch ⟨42, 500, true, ja⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ ⟨2026, 4, 1⟩ true false false false true false = nein := by
  decide +kernel

end AustrianLawLean.ASVG.Wiedereingliederung143d
