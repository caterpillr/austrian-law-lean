import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Teilzeitbeschäftigung (§ 25a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
30. Dezember 2026, CC BY 4.0. § 25a (`LOO40024129`, seit 1. August 2022). Die Fassung davor (`LOO40022552`, ab 1. August 2021)
wurde gelesen.

Zitate:
* **§ 25a Abs 3**: „bis längstens zur Vollendung des achten Lebensjahres oder einem späteren Schuleintritt des Kindes zu
  gewähren.“
* **§ 25a Abs 6**: „auf einem anderen ihrer oder seiner dienstrechtlichen Stellung zumindest entsprechenden Arbeitsplatz verwendet
  werden könnte.“
* **§ 25a Abs 7**: „längstens jedoch bis zum Ablauf des zweiten Lebensjahres des Kindes, in Anspruch nimmt.“
* **§ 25a Abs 9**: „längstens jedoch bis vier Wochen nach dem Ablauf des vierten Lebensjahres des Kindes.“

## Geltungsbeginn

Die Funktionen mit einem Ergebnis `Option` geben vor dem 1. August 2021 `none` (ältere Fassungen nicht gelesen); `karenzTag` ist eine
reine Altersrechnung. Vom 1. August 2021 bis zum
31. Juli 2022 galt das siebente statt des achten Lebensjahres. Die geltende Fassung (LGBl. Nr. 47/2023) wurde erst 2023
kundgemacht, gilt aber ab 1. August 2022; der Tag der Kundmachung wurde nicht gelesen. Bis zum 31. Dezember 2023 ist das Ergebnis
deshalb offen, wo alte und neue Altersgrenze verschieden antworten.

## Rechtsprechung

Abgefragt am 30. 12. 2026 (‚Oö. LVBG §25a‘ bei Justiz und VwGH, nur Rechtssätze, keine Entscheidungstexte): kein Treffer.

## Befunde

* **Kündigungsschutz endet früher als die Teilzeit** (`schutz_hoechstens_bis_vier`): Für die in § 25a Abs 9 genannten Bediensteten
  reicht der Schutz nie über vier Wochen nach dem vierten Lebensjahr, obwohl die Teilzeit bis zum achten Jahr zusteht.
* **Ein Arbeitsplatz muss da sein** (`ohne_arbeitsplatz_nicht`): Ohne passende Verwendung ist die Teilzeit nicht zu gewähren, auch
  für die Kinderbetreuung.

## Lesarten

* Am Tag, an dem das Lebensjahr vollendet ist (dem Geburtstag), und am Tag des Schuleintritts selbst ist der Anspruch offen.
* „Binnen einer Woche“ endet am gleichen Wochentag der nächsten Woche (§ 902 ABGB); auf Samstag, Sonn- oder Feiertag folgt der
  nächste Werktag (§ 903 ABGB, für den Samstag Art 5 EuFrÜb), ebenso bei den acht Wochen des Abs 9.
* „Vier Wochen nach dem Ablauf des vierten Lebensjahres“: letzter Tag ist der 28. Tag nach dem Tag vor dem vierten Geburtstag.

## Nicht modelliert

* Die COVID-19-Sonderregeln für Fristen vom Frühjahr 2020 (Stichtage davor ergeben `none`).
* § 25a Abs 1 und 2 (Befristung, Ermessen), Abs 4 (Rückkehr zum früheren Ausmaß), Abs 5 (Vereinbarung), Abs 6 Satz 2
  (schriftliche Begründung), Abs 8 (Bestätigung), Abs 10 (Kollektivvertrag), Abs 11 (§ 23 Abs 8 AngG).
* Abs 9: Die Frage, wer zu den genannten Gruppen gehört, ist die Eingabe `gruppeAbs9`.
* Die Anwendbarkeit des Gesetzes (§ 2) ist vorausgesetzt. `teilzeit` ist für Vertragsbedienstete nach § 2 Abs 1 geschrieben: Für die
  Gruppen des Abs 9 gelten nur die Abs 2 bis 8, und Kollektivverträge können abweichen (Abs 10).
-/

-- Modultabelle: § 25a Oö. LVBG (Teilzeit zur Kinderbetreuung: Alter, Arbeitsplatz, Karenz statt Teilzeit, Kündigungsschutz) | `ohne_arbeitsplatz_nicht`, `schutz_hoechstens_bis_vier`

namespace AustrianLawLean.OoeLVBG.Teilzeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender Regel)

/-- Ob das Kind zu § 25a Abs 3 Z 1 bis 3 gehört. -/
inductive Kind where
  | eigen
  | wahlOderPflege
  | imHaushalt
  | anderes
  deriving DecidableEq, Repr

/-- Ein Wunsch nach Teilzeit zur Pflege oder Betreuung an einem Tag. `verwendbar` ist die Voraussetzung des Abs 6. -/
structure Lage where
  stichtag : Datum
  kind : Kind
  geburt : Datum
  schuleintritt : Datum
  verwendbar : Wertung
  deriving Repr

/-- Ob der Tag noch vor dem Ende des Zeitraums ‚bis zur Vollendung des `n`-ten Lebensjahres oder einem späteren Schuleintritt‘
liegt. -/
def imAlter (n : Nat) (stichtag geburt schuleintritt : Datum) : Wertung :=
  if Datum.lt stichtag schuleintritt then .ja
  else if !Datum.vollendetAmAnfang geburt stichtag n then .ja
  else if !Datum.vollendetAmAnfang geburt stichtag.vortag n then .offen
  else if stichtag = schuleintritt then .offen
  else .nein

/-- § 25a Abs 3: die Altersvoraussetzung am Tag, in der Fassung dieses Tages. Vor der Geburt gibt es kein Kind, das zu pflegen ist: `nein`.
@key 10000420/p25a/abs3
@nicht-modelliert 10000420/p25a/abs2: erlaubt wiederholtes Befristen, ohne Zahl, Frist oder Bedingung
@nicht-modelliert 10000420/p25a/abs4: Recht auf das frühere Ausmaß nach Ablauf, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000420/p25a/abs5: Beginn, Dauer und Lage sind zu vereinbaren, Abwägung ohne Maß
@nicht-modelliert 10000420/p25a/abs8: Bestätigung auf Verlangen, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000420/p25a/abs10: öffnet Abweichungen durch Kollektivvertrag, deren Inhalt nicht vorliegt
@nicht-modelliert 10000420/p25a/abs11: verweist auf § 23 Abs 8 AngG, der hier nicht gelesen wurde -/
def alterErfuellt (stichtag geburt schuleintritt : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2021, 8, 1⟩ then none
  else if Datum.lt stichtag geburt then some .nein
  else if Datum.lt stichtag ⟨2022, 8, 1⟩ then some (imAlter 7 stichtag geburt schuleintritt)
  else if Datum.lt stichtag ⟨2024, 1, 1⟩ then
    some (if imAlter 7 stichtag geburt schuleintritt = imAlter 8 stichtag geburt schuleintritt then imAlter 8 stichtag geburt schuleintritt
      else .offen)
  else some (imAlter 8 stichtag geburt schuleintritt)

/-- Grenzen der Altersgrenze: 31. Juli und 1. August 2022, 31. Dezember 2023 und 1. Jänner 2024; dazwischen offen, wo das siebente und das
achte Lebensjahr verschieden antworten. -/
example : alterErfuellt ⟨2022, 7, 31⟩ ⟨2015, 1, 1⟩ ⟨2021, 9, 1⟩ = some .nein ∧
    alterErfuellt ⟨2022, 8, 1⟩ ⟨2015, 1, 1⟩ ⟨2021, 9, 1⟩ = some .offen ∧
    alterErfuellt ⟨2023, 12, 31⟩ ⟨2016, 6, 1⟩ ⟨2022, 9, 1⟩ = some .offen ∧
    alterErfuellt ⟨2024, 1, 1⟩ ⟨2016, 6, 1⟩ ⟨2022, 9, 1⟩ = some .ja ∧
    alterErfuellt ⟨2023, 6, 1⟩ ⟨2017, 1, 1⟩ ⟨2022, 9, 1⟩ = some .ja ∧
    alterErfuellt ⟨2023, 6, 1⟩ ⟨2015, 1, 1⟩ ⟨2021, 9, 1⟩ = some .nein := by decide +kernel

/-- Die Rechtsfolge für die Teilzeit. -/
inductive Ergebnis where
  /-- Abs 3: Die Teilzeit ist zu gewähren. -/
  | zuGewaehren
  /-- Abs 1: nur, soweit dienstliche Interessen nicht entgegenstehen. -/
  | nachInteressen
  /-- Abs 6: nicht zu gewähren. -/
  | nichtZuGewaehren
  | offen
  deriving DecidableEq, Repr

/-- § 25a Abs 3 und 6: Anspruch auf Teilzeit zur Pflege oder Betreuung eines Kindes. Abs 6 gilt für Abs 1 bis 3 und geht vor.
@key 10000420/p25a/abs1
@key 10000420/p25a/abs6/satz1
@nicht-modelliert 10000420/p25a/abs6/satz2-4: Pflicht zur schriftlichen Begründung ohne eigene Rechtsfolge; Satz 3 und 4 sind der Änderungsvermerk -/
def teilzeit (l : Lage) : Option Ergebnis :=
  (alterErfuellt l.stichtag l.geburt l.schuleintritt).map fun alter =>
    match l.verwendbar with
    | .nein => .nichtZuGewaehren
    | .offen => .offen
    | .ja =>
      if l.kind = .anderes then .nachInteressen
      else match alter with
        | .ja => .zuGewaehren
        | .nein => .nachInteressen
        | .offen => .offen

/-- § 25a Abs 6: Ohne passenden Arbeitsplatz ist die Teilzeit nicht zu gewähren, gleich wie alt das Kind ist. -/
theorem ohne_arbeitsplatz_nicht (l : Lage) (h : l.verwendbar = .nein) (ht : Datum.lt l.stichtag ⟨2021, 8, 1⟩ = false) :
    teilzeit l = some .nichtZuGewaehren := by
  unfold teilzeit alterErfuellt
  rw [ht, h]
  simp only [Bool.false_eq_true, ↓reduceIte]
  repeat' split
  all_goals rfl

/-- Ein eigenes Kind, geboren am 10. März 2020, Schuleintritt am 7. September 2026. -/
def musterLage : Lage :=
  { stichtag := ⟨2027, 1, 15⟩, kind := .eigen, geburt := ⟨2020, 3, 10⟩, schuleintritt := ⟨2026, 9, 7⟩, verwendbar := .ja }

/-- Anwendung: ohne passenden Arbeitsplatz. -/
example : teilzeit { musterLage with verwendbar := .nein } = some .nichtZuGewaehren :=
  ohne_arbeitsplatz_nicht _ rfl (by decide)

/-- Die Grenze des achten Lebensjahres (Kind vom 10. März 2020) und des späteren Schuleintritts, mit den alten Fassungen. -/
theorem ooelvbg_alter_grenzen :
    teilzeit musterLage = some .zuGewaehren ∧
    teilzeit { musterLage with stichtag := ⟨2028, 3, 9⟩ } = some .zuGewaehren ∧
    teilzeit { musterLage with stichtag := ⟨2028, 3, 10⟩ } = some .offen ∧
    teilzeit { musterLage with stichtag := ⟨2028, 3, 11⟩ } = some .nachInteressen ∧
    teilzeit { musterLage with stichtag := ⟨2028, 3, 10⟩, schuleintritt := ⟨2029, 9, 3⟩ } = some .zuGewaehren ∧
    teilzeit { musterLage with stichtag := ⟨2028, 9, 3⟩, schuleintritt := ⟨2028, 9, 4⟩ } = some .zuGewaehren ∧
    teilzeit { musterLage with stichtag := ⟨2028, 9, 4⟩, schuleintritt := ⟨2028, 9, 4⟩ } = some .offen ∧
    teilzeit { musterLage with stichtag := ⟨2028, 9, 5⟩, schuleintritt := ⟨2028, 9, 4⟩ } = some .nachInteressen ∧
    teilzeit { musterLage with stichtag := ⟨2022, 3, 1⟩, geburt := ⟨2015, 3, 2⟩, schuleintritt := ⟨2021, 9, 1⟩ } = some .zuGewaehren ∧
    teilzeit { musterLage with stichtag := ⟨2022, 3, 3⟩, geburt := ⟨2015, 3, 2⟩, schuleintritt := ⟨2021, 9, 1⟩ } = some .nachInteressen ∧
    teilzeit { musterLage with stichtag := ⟨2023, 3, 3⟩, geburt := ⟨2016, 3, 2⟩, schuleintritt := ⟨2022, 9, 1⟩ } = some .offen ∧
    teilzeit { musterLage with stichtag := ⟨2024, 3, 3⟩, geburt := ⟨2017, 3, 2⟩, schuleintritt := ⟨2023, 9, 1⟩ } = some .zuGewaehren ∧
    teilzeit { musterLage with stichtag := ⟨2021, 7, 31⟩ } = none ∧
    teilzeit { musterLage with geburt := ⟨2027, 1, 16⟩ } = some .nachInteressen ∧
    teilzeit { musterLage with geburt := ⟨2027, 1, 15⟩ } = some .zuGewaehren ∧
    teilzeit { musterLage with kind := .anderes } = some .nachInteressen ∧
    teilzeit { musterLage with verwendbar := .offen } = some .offen := by
  decide +kernel

/-- § 25a Abs 7: ob die Mitteilung, statt der Teilzeit Karenz zu nehmen, rechtzeitig ist. `gescheitert` ist der Tag, an dem keine
Einigung zustande kam. Ist das zweite Lebensjahr am Tag der Meldung abgelaufen, gibt es keine Karenz mehr (`none`).
@key 10000420/p25a/abs7/satz1 -/
def karenzMeldung (gescheitert meldung geburt : Datum) : Option Wertung :=
  if Datum.lt gescheitert ⟨2021, 8, 1⟩ || Datum.lt meldung gescheitert ||
      (Datum.vollendetAmAnfang geburt meldung 2 && Datum.vollendetAmAnfang geburt meldung.vortag 2) then none
  else some ((Regel.zivilrecht.ende (argKalender .offen) (gescheitert.plusTage 7).toTag).rechtzeitig meldung.toTag)

/-- § 25a Abs 7: ob ein Tag noch in der Karenz liegen kann (längstens bis zum Ablauf des zweiten Lebensjahres).
@key 10000420/p25a/abs7/satz2 -/
def karenzTag (stichtag geburt : Datum) : Wertung :=
  if !Datum.vollendetAmAnfang geburt stichtag 2 then .ja else if !Datum.vollendetAmAnfang geburt stichtag.vortag 2 then .offen else .nein

/-- Beide Seiten der Wochenfrist (Freitag, 8. Jänner 2027, eine Woche später Freitag) und der Karenzgrenze. -/
theorem ooelvbg_teilzeit_karenz_grenzen :
    karenzMeldung ⟨2027, 1, 8⟩ ⟨2027, 1, 15⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    karenzMeldung ⟨2027, 1, 8⟩ ⟨2027, 1, 16⟩ ⟨2026, 3, 10⟩ = some .nein ∧
    karenzMeldung ⟨2027, 1, 9⟩ ⟨2027, 1, 18⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    karenzMeldung ⟨2027, 1, 9⟩ ⟨2027, 1, 19⟩ ⟨2026, 3, 10⟩ = some .nein ∧
    karenzMeldung ⟨2027, 1, 8⟩ ⟨2027, 1, 15⟩ ⟨2021, 3, 10⟩ = none ∧
    karenzTag ⟨2027, 3, 9⟩ ⟨2025, 3, 10⟩ = .ja ∧
    karenzTag ⟨2027, 3, 10⟩ ⟨2025, 3, 10⟩ = .offen ∧
    karenzTag ⟨2027, 3, 11⟩ ⟨2025, 3, 10⟩ = .nein := by
  decide +kernel

/-- § 25a Abs 9: der letzte Tag des Kündigungs- und Entlassungsschutzes nach einer Teilzeit, die mit `ende` endet: vier Wochen nach
dem Ende, längstens vier Wochen nach dem Ablauf des vierten Lebensjahres. -/
def schutzLetzterTag (ende geburt : Datum) : Nat :=
  min (ende.toTag + 28) (((geburt.plusJahre 4).vortag).toTag + 28)

/-- § 25a Abs 9: ob der Schutz an einem Tag besteht. Für andere als die genannten Bediensteten regelt Abs 9 ihn nicht; den Schutz vor
dem Beginn der Teilzeit (MSchG, VKG) modelliert die Funktion nicht (`none`). Ein `true` heißt nur: innerhalb der Höchstdauer; trotz
Schutzes kann der Dienstgeber nach Abs 9 Satz 3 kündigen (`kuendigungRechtzeitig`). Für ein vor 2000 geborenes Kind antwortet sie ebenfalls `none`: Der Schutz endete
spätestens 2004, vor dem erfassten Zeitraum.
@key 10000420/p25a/abs9/satz2
@nicht-modelliert 10000420/p25a/abs9/satz1: bestimmt den Personenkreis, der hier die Eingabe `gruppeAbs9` ist
@nicht-modelliert 10000420/p25a/abs9/satz4-5: Änderungsvermerk -/
def geschuetzt (gruppeAbs9 : Bool) (stichtag beginn ende geburt : Datum) : Option Bool :=
  if Datum.lt ende ⟨2021, 8, 1⟩ || Datum.lt geburt ⟨2000, 1, 1⟩ || Datum.lt stichtag beginn || Datum.lt beginn geburt || !gruppeAbs9 then none
  else some (stichtag.toTag ≤ schutzLetzterTag ende geburt)

/-- § 25a Abs 9: Der Schutz reicht nie weiter als vier Wochen nach dem Ablauf des vierten Lebensjahres, auch wenn die Teilzeit
länger dauert. -/
theorem schutz_hoechstens_bis_vier (ende geburt : Datum) :
    schutzLetzterTag ende geburt ≤ ((geburt.plusJahre 4).vortag).toTag + 28 :=
  Nat.min_le_right _ _

/-- Anwendung: Kind vom 10. März 2023, Teilzeit bis 9. März 2031. -/
example : schutzLetzterTag ⟨2031, 3, 9⟩ ⟨2023, 3, 10⟩ ≤ ((⟨2023, 3, 10⟩ : Datum).plusJahre 4).vortag.toTag + 28 :=
  schutz_hoechstens_bis_vier _ _

/-- Beide Grenzen des Schutzes: vier Wochen nach dem Ende der Teilzeit, und die Höchstgrenze nach dem vierten Lebensjahr. -/
theorem schutz_grenzen :
    geschuetzt true ⟨2026, 4, 28⟩ ⟨2025, 3, 10⟩ ⟨2026, 3, 31⟩ ⟨2023, 3, 10⟩ = some true ∧
    geschuetzt true ⟨2026, 4, 29⟩ ⟨2025, 3, 10⟩ ⟨2026, 3, 31⟩ ⟨2023, 3, 10⟩ = some false ∧
    geschuetzt true ⟨2027, 4, 6⟩ ⟨2025, 3, 10⟩ ⟨2031, 3, 9⟩ ⟨2023, 3, 10⟩ = some true ∧
    geschuetzt true ⟨2027, 4, 7⟩ ⟨2025, 3, 10⟩ ⟨2031, 3, 9⟩ ⟨2023, 3, 10⟩ = some false ∧
    geschuetzt false ⟨2026, 4, 1⟩ ⟨2025, 3, 10⟩ ⟨2026, 3, 31⟩ ⟨2023, 3, 10⟩ = none ∧
    geschuetzt true ⟨2025, 3, 9⟩ ⟨2025, 3, 10⟩ ⟨2026, 3, 31⟩ ⟨2023, 3, 10⟩ = none := by
  decide +kernel

/-- § 25a Abs 9 Satz 3: ob eine Kündigung wegen einer ohne Zustimmung aufgenommenen Erwerbstätigkeit während der Teilzeit noch in die
acht Wochen ab Kenntnis fällt. Der Satz gilt nur für die in Abs 9 genannten Bediensteten, für eine Erwerbstätigkeit während der
Teilzeit und ohne Zustimmung; sonst `none`.
@key 10000420/p25a/abs9/satz3 -/
def kuendigungRechtzeitig (gruppeAbs9 waehrendTeilzeit ohneZustimmung : Bool) (kenntnis erklaerung : Datum) : Option Wertung :=
  if Datum.lt kenntnis ⟨2021, 8, 1⟩ || Datum.lt erklaerung kenntnis || !(gruppeAbs9 && waehrendTeilzeit && ohneZustimmung) then none
  else some ((Regel.zivilrecht.ende (argKalender .offen) (kenntnis.plusTage 56).toTag).rechtzeitig erklaerung.toTag)

/-- Acht Wochen ab Montag, 1. März 2027, enden am Montag, 26. April 2027. -/
theorem ooelvbg_kuendigung_grenzen :
    kuendigungRechtzeitig true true true ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = some .ja ∧
    kuendigungRechtzeitig true true true ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = some .nein ∧
    kuendigungRechtzeitig true true true ⟨2021, 7, 31⟩ ⟨2021, 8, 2⟩ = none ∧
    kuendigungRechtzeitig false true true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = none ∧
    kuendigungRechtzeitig true false true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = none ∧
    kuendigungRechtzeitig true true false ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = none := by
  decide +kernel

end AustrianLawLean.OoeLVBG.Teilzeit
