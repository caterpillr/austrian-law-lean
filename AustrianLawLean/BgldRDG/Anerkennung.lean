import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.BgldRDG.Strafen

/-!
# Anerkennung von Rettungsorganisationen des allgemeinen Rettungsdienstes (§ 2 Z 9 und § 5 Bgld. RettungsG 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 20001447. Dokumentnummern: § 2 (`LBG40026271`),
§ 5 (`LBG40026274`).

Zitate:
* **§ 5 Abs 1:** „Eine juristische Person kann auf ihren Antrag von der Landesregierung durch Verordnung als Rettungsorganisation
  anerkannt werden, wenn“ die Z 1 bis 7 erfüllt sind.
* **§ 5 Abs 6:** „Die Anerkennung ist durch das Land Burgenland mittels Verordnung zu widerrufen, wenn eine Voraussetzung für ihre
  Erteilung weggefallen ist. Die Anerkennung ist ferner zu widerrufen, wenn die anerkannte Rettungsorganisation nicht innerhalb eines
  Jahres ab ihrer Anerkennung mit mindestens einer Gemeinde einen Vertrag gemäß § 6 abgeschlossen oder wiederholt Bedingungen oder
  Auflagen der Anerkennungsentscheidung nicht erfüllt hat.“
* **§ 5 Abs 9:** „Eine anerkannte Rettungsorganisation ist für das Gebiet, für welches die Anerkennung ausgesprochen wurde,
  verpflichtet, mit jeder Gemeinde auf deren Einladung einen Vertrag gemäß § 6 abzuschließen. Diese Abschlussverpflichtung gilt auch
  für Verträge mit dem Land gemäß § 7.“
* **§ 2 Z 9:** „Jeder Rettungsdienststandort verfügt über zumindest ein Einsatzfahrzeug. Bei jedem Standort können bei Bedarf bis zu
  drei Rettungsorganisationen eingesetzt werden.“

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Juli 2024 (§ 21 Abs 1). Die Funktionen mit `stichtag` geben davor `nichtGeregelt`; das Burgenländische
Rettungsgesetz 1995 ist nicht geprüft. Verordnungen auf Grund des alten Gesetzes gelten nach § 21 Abs 3 weiter, bis neue erlassen
sind; ob darunter auch eine Anerkennung fällt, ist nicht geprüft.

## Rechtsprechung

Abfrage am 28. 12. 2026 (RIS, VfGH, VwGH, LVwG, OGH): keine Entscheidung zu § 5 Bgld. RettungsG 2024.
* VwGH 23. 1. 2001, 2000/11/0190, ECLI:AT:VWGH:2001:2000110190.X02, zum Burgenländischen Rettungsgesetz 1995 (**Analogie**): Die
  Aussicht, mit einer Gemeinde einen Vertrag zu schließen, ist für die Prüfung der Anerkennungsvoraussetzungen ohne Bedeutung. Das
  Modell führt dafür keine Eingabe (`Antrag`). Zur damaligen Z 7 verlangt das Erkenntnis nicht, dass schon vor der Anerkennung die
  Ausstattung für das ganze Gebiet bereitsteht; die Wertung `bezirkErwartet` ist eine Prognose.
* Das Gesetz von 1995 sagte „ist … anzuerkennen“, § 5 Abs 1 des Gesetzes 2024 sagt „kann“. Aus der Entscheidung folgt daher für das
  geltende Recht kein Anspruch auf Anerkennung.

## Lesarten

* „Kann … anerkannt werden“ ist eine Befugnis: Liegen alle Voraussetzungen vor, sagt das Modell `anerkennungMoeglich`, nie, dass
  anerkannt werden muss. Fehlt eine, ist die Anerkennung nach diesem Absatz nicht möglich („wenn“).
* Die Jahresfrist des Abs 6 läuft „ab ihrer Anerkennung“. Fällt ihr letzter Tag auf einen Samstag, Sonntag oder Feiertag, sagt das
  Gesetz nicht, ob er sich verschiebt: Zwischen dem rechnerischen und dem nach § 33 Abs 2 AVG verschobenen Tag ist das Ergebnis
  `offen`.
* Die drei in Abs 8 genannten Organisationen „gelten“ kraft Gesetzes als anerkannt. Ob die Jahresfrist des Abs 6 auch für sie
  läuft (und ab wann), sagt das Gesetz nicht: `offen`.

## Nicht modelliert

* Ob die einzelnen Voraussetzungen vorliegen (Verlässlichkeit, genügend Personal und Ausrüstung, Erwartung der ordnungsgemäßen
  Erfüllung): Wertungen und Tatsachen als Eingaben.
* Die Verlautbarungen (Abs 4, 6 und 7), Bedingungen und Auflagen (Abs 5), die Förderung (Abs 3), die Verordnung über die
  Standorte (Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 Z 9 und 5 Bgld. RettungsG 2024 (Anerkennung, Widerruf samt Jahresfrist, Abschlusspflicht, zusätzliche Standorte) | `alle_voraussetzungen_noetig`, `frist_vertrag_spaet`

namespace AustrianLawLean.BgldRDG.Anerkennung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 21 Abs 1: Vor dem 1. Juli 2024 sagt das Gesetz nichts. -/
def vorInkrafttreten (stichtag : Datum) : Bool := Datum.lt stichtag Strafen.inkrafttreten

/-! ## § 5 Abs 1: Voraussetzungen -/

/-- § 5 Abs 1 Z 1 bis 7: die Voraussetzungen je Ziffer. Verlässlichkeit, Ausstattung und Erwartung sind Wertungen. -/
structure Antrag where
  /-- Einleitung: Die Antragstellerin ist eine juristische Person. -/
  juristischePerson : Bool
  /-- Einleitung: Sie hat einen Antrag gestellt. -/
  antrag : Bool
  /-- Z 1: Sitz oder Standort im Burgenland. -/
  sitzOderStandort : Bool
  /-- Z 2: Statutenzweck ist jedenfalls die Erbringung von Leistungen nach § 3 Abs 1. -/
  zweckErfuellt : Bool
  /-- Z 3: statutengemäß gemeinnützig (ohne Gewinnabsicht). -/
  gemeinnuetzig : Bool
  /-- Z 3: besorgt ihre Aufgaben auch mit ehrenamtlich tätigen Personen. -/
  auchEhrenamtliche : Bool
  /-- Z 4: keine Bedenken über die Verlässlichkeit der handelnden Personen. -/
  verlaesslich : Wertung
  /-- Z 5: genügend ausgebildetes Personal, Transportmittel, Einrichtungen. -/
  ausstattung : Wertung
  /-- Z 6: ständig erreichbare Einsatzstelle und Einrichtungen. -/
  einsatzstelle : Wertung
  /-- Z 7: ordnungsgemäße Erfüllung zumindest im Sprengel eines politischen Bezirkes zu erwarten. -/
  bezirkErwartet : Wertung

/-- Die festen Tatsachen des Abs 1. -/
def Antrag.tatsachen (a : Antrag) : Bool :=
  a.juristischePerson && a.antrag && a.sitzOderStandort && a.zweckErfuellt && a.gemeinnuetzig && a.auchEhrenamtliche

/-- Die Wertungen des Abs 1. -/
def Antrag.wertungen (a : Antrag) : Wertung :=
  Wertung.und a.verlaesslich (Wertung.und a.ausstattung (Wertung.und a.einsatzstelle a.bezirkErwartet))

/-- Ergebnis eines Antrags nach § 5 Abs 1. -/
inductive Antragsergebnis
  /-- Alle Voraussetzungen liegen vor; die Landesregierung „kann“ anerkennen. -/
  | anerkennungMoeglich
  /-- Eine Voraussetzung fehlt. -/
  | voraussetzungFehlt
  /-- Eine Wertung ist offen. -/
  | offen
  /-- Stichtag vor dem Inkrafttreten. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 5 Abs 1: feststehende Mängel gehen offenen Wertungen vor. -/
def Antrag.pruefen (a : Antrag) (stichtag : Datum) : Antragsergebnis :=
  if vorInkrafttreten stichtag then .nichtGeregelt
  else if !a.tatsachen then .voraussetzungFehlt
  else match a.wertungen with
    | .ja => .anerkennungMoeglich
    | .nein => .voraussetzungFehlt
    | .offen => .offen

/-- § 5 Abs 1: Die Anerkennung ist nur möglich, wenn jede Ziffer erfüllt ist. -/
theorem alle_voraussetzungen_noetig (a : Antrag) (s : Datum) (h : a.pruefen s = .anerkennungMoeglich) :
    a.juristischePerson = true ∧ a.antrag = true ∧ a.sitzOderStandort = true ∧ a.zweckErfuellt = true ∧
    a.gemeinnuetzig = true ∧ a.auchEhrenamtliche = true ∧ a.verlaesslich = .ja ∧ a.ausstattung = .ja ∧
    a.einsatzstelle = .ja ∧ a.bezirkErwartet = .ja := by
  obtain ⟨j, an, si, zw, ge, eh, v, au, es, be⟩ := a
  unfold Antrag.pruefen at h
  split at h
  · cases h
  · cases j <;> cases an <;> cases si <;> cases zw <;> cases ge <;> cases eh <;>
      simp [Antrag.tatsachen, Antrag.wertungen] at h ⊢ <;>
      cases v <;> cases au <;> cases es <;> cases be <;> simp [Wertung.und] at h ⊢

/-- Muster: ein Antrag, der alle Voraussetzungen erfüllt. -/
def musterAntrag : Antrag :=
  ⟨true, true, true, true, true, true, .ja, .ja, .ja, .ja⟩

example : musterAntrag.pruefen ⟨2025, 3, 1⟩ = .anerkennungMoeglich := rfl
example : musterAntrag.pruefen ⟨2024, 6, 30⟩ = .nichtGeregelt := rfl
example : musterAntrag.pruefen ⟨2024, 7, 1⟩ = .anerkennungMoeglich := rfl
example : { musterAntrag with auchEhrenamtliche := false, verlaesslich := .offen }.pruefen ⟨2025, 3, 1⟩ = .voraussetzungFehlt := rfl
example : { musterAntrag with bezirkErwartet := .offen }.pruefen ⟨2025, 3, 1⟩ = .offen := rfl
example : { musterAntrag with ausstattung := .nein, verlaesslich := .offen }.pruefen ⟨2025, 3, 1⟩ = .voraussetzungFehlt := rfl

/-- Anwendung von `alle_voraussetzungen_noetig` auf das Muster. -/
example : musterAntrag.gemeinnuetzig = true :=
  (alle_voraussetzungen_noetig musterAntrag ⟨2025, 3, 1⟩ rfl).2.2.2.2.1

/-! ## § 5 Abs 6: Widerruf -/

/-- Der Sachverhalt zum Widerruf an einem Prüfungstag. -/
structure Stand where
  /-- Die Anerkennung beruht unmittelbar auf § 5 Abs 8 („gelten als“), nicht auf einer Verordnung nach Abs 1. -/
  kraftGesetzes : Bool
  /-- Tag der Anerkennung (für die Jahresfrist). -/
  anerkanntAm : Datum
  /-- Tag, an dem der erste Vertrag nach § 6 mit einer Gemeinde abgeschlossen wurde; `none`: bisher keiner. -/
  ersterGemeindevertrag : Option Datum
  /-- Eine Voraussetzung für die Erteilung ist weggefallen. -/
  voraussetzungWeggefallen : Wertung
  /-- Bedingungen oder Auflagen wurden wiederholt nicht erfüllt. -/
  wiederholtAuflagenVerletzt : Wertung

/-- Rechnerisches Ende der Jahresfrist „ab ihrer Anerkennung“. -/
def Stand.fristEnde (s : Stand) : Datum := Datum.plusJahre s.anerkanntAm 1

/-- Abs 6 Satz 2, erster Fall: Hat die Organisation am Prüfungstag `heute` die Jahresfrist versäumt? Vor dem Ende der Frist steht
    das nie fest; zwischen rechnerischem und verschobenem Ende ist es offen. -/
def Stand.vertragVersaeumt (s : Stand) (heute : Datum) : Wertung :=
  let abgelaufen : Wertung := Wertung.nicht (rechtzeitigMitOderOhneVerschiebung s.fristEnde heute)
  match s.ersterGemeindevertrag with
  | some v => Wertung.nicht (rechtzeitigMitOderOhneVerschiebung s.fristEnde v)
  | none => abgelaufen

/-- Ergebnis nach § 5 Abs 6. -/
inductive Widerruf
  /-- Die Anerkennung ist zu widerrufen. -/
  | zuWiderrufen
  /-- Kein Widerrufsgrund des Abs 6 liegt vor. -/
  | keinGrund
  /-- Offen. -/
  | offen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 5 Abs 6: Einer der drei Gründe genügt. Die Jahresfrist gilt nach der Lesart oben für Organisationen nach Abs 8 nur `offen`. -/
def Stand.widerruf (s : Stand) (heute : Datum) : Widerruf :=
  if vorInkrafttreten heute then .nichtGeregelt
  else
    let frist := s.vertragVersaeumt heute
    let fristGrund := if s.kraftGesetzes then Wertung.und .offen frist else frist
    match Wertung.oder s.voraussetzungWeggefallen (Wertung.oder s.wiederholtAuflagenVerletzt fristGrund) with
    | .ja => .zuWiderrufen
    | .nein => .keinGrund
    | .offen => .offen

/-- Ein Vertrag, der erst nach dem verschobenen Fristende geschlossen wird, rettet die Anerkennung nicht: Der Widerrufsgrund bleibt. -/
theorem frist_vertrag_spaet (s : Stand) (heute v : Datum) (hk : s.kraftGesetzes = false) (hh : vorInkrafttreten heute = false)
    (hv : s.ersterGemeindevertrag = some v) (hspaet : rechtzeitigMitOderOhneVerschiebung s.fristEnde v = .nein) :
    s.widerruf heute = .zuWiderrufen := by
  unfold Stand.widerruf Stand.vertragVersaeumt
  simp only [hh, hk, hv, hspaet]
  cases s.voraussetzungWeggefallen <;> cases s.wiederholtAuflagenVerletzt <;> rfl

/-- Muster: anerkannt am 1. März 2025 (ein Samstag; die Frist endet rechnerisch am Sonntag, 1. März 2026). -/
def musterStand : Stand := ⟨false, ⟨2025, 3, 1⟩, none, .nein, .nein⟩

example : musterStand.widerruf ⟨2026, 2, 28⟩ = .keinGrund := by decide +kernel
example : musterStand.widerruf ⟨2026, 3, 1⟩ = .keinGrund := by decide +kernel
/-- Montag, 2. März 2026: das verschobene Ende; ob die Frist noch läuft, ist offen. -/
example : musterStand.widerruf ⟨2026, 3, 2⟩ = .offen := by decide +kernel
example : musterStand.widerruf ⟨2026, 3, 3⟩ = .zuWiderrufen := by decide +kernel
example : { musterStand with ersterGemeindevertrag := some ⟨2026, 3, 1⟩ }.widerruf ⟨2026, 6, 1⟩ = .keinGrund := by decide +kernel
example : { musterStand with ersterGemeindevertrag := some ⟨2026, 3, 3⟩ }.widerruf ⟨2026, 6, 1⟩ = .zuWiderrufen :=
  frist_vertrag_spaet _ _ ⟨2026, 3, 3⟩ rfl (by decide +kernel) rfl (by decide +kernel)
example : { musterStand with voraussetzungWeggefallen := .ja }.widerruf ⟨2025, 4, 1⟩ = .zuWiderrufen := by decide +kernel
example : { musterStand with wiederholtAuflagenVerletzt := .ja }.widerruf ⟨2025, 4, 1⟩ = .zuWiderrufen := by decide +kernel
example : { musterStand with kraftGesetzes := true }.widerruf ⟨2026, 6, 1⟩ = .offen := by decide +kernel
example : { musterStand with kraftGesetzes := true }.widerruf ⟨2025, 6, 1⟩ = .keinGrund := by decide +kernel
example : musterStand.widerruf ⟨2024, 6, 30⟩ = .nichtGeregelt := by decide +kernel

/-! ## § 5 Abs 9: Abschlusspflicht -/

/-- Wer einlädt. -/
inductive Einladende
  | gemeinde
  | land
  deriving DecidableEq, Repr

/-- § 5 Abs 9: Muss die anerkannte Organisation den Vertrag abschließen? Bei Gemeinden sagt Satz 1 „auf deren Einladung“; Satz 2
    erstreckt die Pflicht auf Verträge mit dem Land, ohne Einladung zu nennen: Ohne Einladung des Landes ist das `offen`. -/
def abschlusspflicht (stichtag : Datum) (wer : Einladende) (anerkannt imGebiet eingeladen : Bool) : Wertung :=
  if vorInkrafttreten stichtag then .offen
  else if !anerkannt || !imGebiet then .nein
  else match wer, eingeladen with
    | _, true => .ja
    | .gemeinde, false => .nein
    | .land, false => .offen

/-- Außerhalb des Gebiets der Anerkennung besteht keine Pflicht nach Abs 9. -/
theorem keine_pflicht_ausserhalb (s : Datum) (w : Einladende) (a e : Bool) (h : vorInkrafttreten s = false) :
    abschlusspflicht s w a false e = .nein := by
  unfold abschlusspflicht
  simp [h]

example : abschlusspflicht ⟨2025, 3, 1⟩ .gemeinde true false true = .nein := keine_pflicht_ausserhalb _ _ _ _ (by decide +kernel)
example : abschlusspflicht ⟨2025, 3, 1⟩ .gemeinde true true true = .ja := by decide +kernel
example : abschlusspflicht ⟨2025, 3, 1⟩ .gemeinde true true false = .nein := by decide +kernel
example : abschlusspflicht ⟨2025, 3, 1⟩ .land true true false = .offen := by decide +kernel
example : abschlusspflicht ⟨2025, 3, 1⟩ .gemeinde false true true = .nein := by decide +kernel

/-! ## § 2 Z 9 und § 5 Abs 10: Standorte -/

/-- § 2 Z 9: Ein Standort hat mindestens ein Einsatzfahrzeug und höchstens drei Rettungsorganisationen. Dass drei nur „bei Bedarf“
    zulässig sind, ist als Tatsache `bedarf` erfasst. -/
def standortZulaessig (fahrzeuge organisationen : Nat) (bedarf : Wertung) : Wertung :=
  if fahrzeuge = 0 then .nein
  else if 3 < organisationen then .nein
  else if organisationen ≤ 1 then .ja
  else bedarf

/-- Mehr als drei Organisationen an einem Standort sind nie zulässig, auch nicht bei Bedarf. -/
theorem hoechstens_drei (f n : Nat) (b : Wertung) (h : 3 < n) : standortZulaessig f n b = .nein := by
  unfold standortZulaessig
  split
  · rfl
  · simp

example : standortZulaessig 2 4 .ja = .nein := hoechstens_drei 2 4 .ja (by decide)
example : standortZulaessig 1 3 .ja = .ja := rfl
example : standortZulaessig 0 1 .ja = .nein := rfl
example : standortZulaessig 1 1 .nein = .ja := rfl
example : standortZulaessig 1 2 .offen = .offen := rfl

/-- § 5 Abs 10: Ein zusätzlicher Standort einer Gemeinde oder eines Gemeindeverbands: auf eigene Kosten, nur durch Vertrag mit einer
    anerkannten Organisation, der Landesregierung „im Vorfeld“ zur Kenntnis gebracht. -/
def zusatzstandortZulaessig (eigeneKosten vertragMitAnerkannter vorherMitgeteilt : Bool) : Bool :=
  eigeneKosten && vertragMitAnerkannter && vorherMitgeteilt

example : zusatzstandortZulaessig true true true = true := rfl
example : zusatzstandortZulaessig true true false = false := rfl

end AustrianLawLean.BgldRDG.Anerkennung
