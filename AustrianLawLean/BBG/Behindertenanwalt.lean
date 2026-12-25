import AustrianLawLean.BBG.Beirat

/-!
# Behindertenanwalt: Bestellung, Funktionsdauer, Ende und Stellvertretung (§§ 13a bis 13e BBG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Bundesbehindertengesetz (BBG), Gesetzesnummer `10008713`:
§ 13c (`NOR40263939`), § 13d (`NOR40263940`), § 13e (`NOR40263943`), § 55 (`NOR40263963`). Zum Vergleich gelesen: die Fassung am
18. Juli 2024 (dort § 13d `NOR40205183`, seit 1. 7. 2018: Bestellung für vier Jahre).

Zitate:
* **§ 13c Abs 1 BBG:** „Der Behindertenanwalt oder die Behindertenanwältin ist auf die Dauer von fünf Jahren zu bestellen.“
* **§ 13c Abs 5 BBG:** „Zum Behindertenanwalt oder zur Behindertenanwältin kann nur bestellt werden, wer volle Handlungsfähigkeit
  besitzt.“
* **§ 13c Abs 6 BBG:** „Bei gleicher Eignung ist einem Menschen mit Behinderungen bei der Bestellung der Vorzug zu geben.“
* **§ 13c Abs 11 BBG:** „Die Veröffentlichungen haben gleichzeitig mindestens einen Monat und maximal sechs Monate ersichtlich zu
  bleiben.“
* **§ 13d Abs 1 Z 5 BBG:** „mit Ablauf des Monats, in dem er oder sie das 65. Lebensjahr vollendet.“
* **§ 13e Abs 1 BBG:** „Nach Ablauf der fünfjährigen Funktionsperiode hat der stellvertretende Behindertenanwalt oder die
  stellvertretende Behindertenanwältin die Vertretungsfunktion so lange weiter auszuüben, bis ein neuer stellvertretender
  Behindertenanwalt oder eine neue stellvertretende Behindertenanwältin bestellt ist.“
* **§ 13e Abs 2 BBG:** „Der stellvertretende Behindertenanwalt oder die stellvertretende Behindertenanwältin vertritt den
  Behindertenanwalt oder die Behindertenanwältin in Fällen einer längerfristigen, durchgehenden Verhinderung.“
* **§ 55 Abs 7 BBG:** „Mit Inkrafttreten dieses Gesetzes sind die in diesem Gesetz vorgesehenen
  befristeten Funktionsperioden anzuwenden, wobei die Zeit der bisherigen Funktionsperioden auf die neuen Funktionsperioden
  anzurechnen ist. Bei Bestellungen auf unbestimmte Zeit beginnt die Funktionsperiode mit Inkrafttreten des BGBl. I
  Nr. 98/2024.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "BBG §13c"` (Justiz), 0 Treffer; `"BBG §13b" --gericht Vwgh`, 0 Treffer.

## Befunde

* **Anders als Beirat, Monitoringausschuss und Stellvertretung führt der Behindertenanwalt seine Funktion nicht weiter
  (`anwalt_ohne_weiterfuehrung`):** § 13c sieht keine Fortführung nach Ablauf vor, § 13d Abs 1 Z 1 lässt die Funktion mit Ablauf
  der Periode enden, wenn nicht weiterbestellt wird.
* **Die Altersgrenze beendet die Funktion auch mitten in der Periode (`altersgrenze_vor_periode`).** Für am Monatsersten
  Geborene hängt das Ende an der Zählweise des Lebensjahres (`monatserster_zwei_lesarten`).
* **Ein am 19. Juli 2024 noch laufendes Mandat von vier Jahren dauert fünf (`laufend_fuenf`, *Lesart* des § 55 Abs 7).**

## Geltungsbeginn

§§ 13a bis 13e in dieser Fassung seit 19. Juli 2024 (§ 54 Abs 25 BBG). Vorher vier Jahre (§ 13d Abs 1 der alten Fassung); für
Bestellungen vor dem 1. Juli 2018 antwortet `periodeEnde` mit `none`.

## Nicht modelliert

* @nicht-modelliert p13c/abs1/satz2: Die dienstrechtliche Stellung eines Bundesbediensteten bleibt unverändert (ohne Rechenregel).
* @nicht-modelliert p13e/abs2/satz2: Mitteilung der Verhinderung an das Ministerium.
* @nicht-modelliert p13c/abs2: Bezahlung nach dem GehG und dem VBG, Ersatz der Reisekosten: Verweise auf Dienstrecht.
* @nicht-modelliert p13c/abs3: befristetes Dienstverhältnis zum Bund bei Bestellung von außen.
* @nicht-modelliert p13c/abs4: Ausschreibung nach dem Ausschreibungsgesetz 1989 und Einladung an Menschen mit Behinderungen.
* @nicht-modelliert p13c/abs8: Inhalt des Gutachtens.
* @nicht-modelliert p13c/abs9: Inhalt der Veröffentlichung.
* @nicht-modelliert p13c/abs10: kein Rechtsanspruch auf Bestellung, keine Parteistellung, Verständigung.
* @nicht-modelliert p13d/abs2: Enthebungsgründe (schriftliches Ersuchen, Verfehlungen): eine Eingabe `enthoben`.
* @nicht-modelliert p13e/abs3: Bezüge der Stellvertretung.
* @nicht-modelliert p13e/abs4: sinngemäße Anwendung von § 13b und § 13c Abs 4 bis 12 (Aufgaben, Ausschreibung ressortintern).
* §§ 13a und 13b (Einrichtung des Büros, Aufgaben, Auskunftsrechte, Schlichtung, Verbandsklage, Datenverarbeitung).

## Annahmen

Die Tage sind gültige Kalendertage. Wann das 65. Lebensjahr vollendet wird, sagt das BBG nicht: Mit Beginn des Geburtstages oder
am Vortag; beide Monatsenden werden gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13c bis 13e BBG: Behindertenanwalt und Stellvertretung | `laufend_fuenf`, `anwalt_ohne_weiterfuehrung`

namespace AustrianLawLean.BBG.Behindertenanwalt

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BBG.Beirat (reform)

/-- § 13c Abs 1 Satz 1 mit § 55 Abs 7: Ende der Periode eines am `bestellt` (ab 1. 7. 2018) bestellten Anwalts; lief die alte
    Periode von vier Jahren bei Inkrafttreten der Novelle noch, gelten fünf Jahre mit Anrechnung (*Lesart*). Das Ende ist der
    Jahrestag der Bestellung (Zählweise: Annahme). @key p13c/abs1/satz1 -/
def periodeEnde (bestellt : Datum) : Option Datum :=
  if Datum.lt bestellt ⟨2018, 7, 1⟩ then none
  else if Datum.le reform (Datum.plusJahre bestellt 4) then some (Datum.plusJahre bestellt 5)
  else some (Datum.plusJahre bestellt 4)

theorem laufend_fuenf :
    periodeEnde ⟨2022, 1, 10⟩ = some ⟨2027, 1, 10⟩ ∧ periodeEnde ⟨2020, 1, 10⟩ = some ⟨2024, 1, 10⟩ := by decide +kernel

example : periodeEnde ⟨2024, 9, 1⟩ = some ⟨2029, 9, 1⟩ := by decide +kernel
example : periodeEnde ⟨2018, 6, 30⟩ = none := by decide

/-- § 13c Abs 12 und Abs 7: Eine Bestellung setzt Hearing, Gutachten und Anhörung des Beirates voraus; bei voller
    Handlungsfähigkeit (Abs 5). @key p13c/abs5 p13c/abs12 p13c/abs7/satz1 -/
structure Bewerbung where
  /-- Volle Handlungsfähigkeit (Abs 5). -/
  handlungsfaehig : Wertung
  /-- Öffentliches Hearing des Österreichischen Behindertenrats (Abs 7). -/
  hearing : Bool
  /-- Anhörung des Bundesbehindertenbeirates vor der Bestellung (Abs 12). -/
  beiratAngehoert : Bool
  deriving Repr

/-- Voraussetzungen der Bestellung im Modell. @key p13c/abs5 p13c/abs12 -/
def bestellbar (b : Bewerbung) : Wertung :=
  Wertung.und b.handlungsfaehig (Wertung.ofBool (b.hearing && b.beiratAngehoert))

theorem ohne_anhoerung_nie (h : Wertung) (hr : Bool) : bestellbar ⟨h, hr, false⟩ = .nein := by
  cases h <;> cases hr <;> rfl

theorem handlungsunfaehig_nie (hr ba : Bool) : bestellbar ⟨.nein, hr, ba⟩ = .nein := by cases hr <;> cases ba <;> rfl

example : bestellbar ⟨.ja, true, true⟩ = .ja := by decide
example : bestellbar ⟨.ja, false, true⟩ = .nein := by decide
example : bestellbar ⟨.offen, true, true⟩ = .offen := by decide

/-- Bewerber mit Rang der Eignung (größer ist besser) und Behinderung. -/
structure Bewerber where
  /-- Eignung nach Abs 6 (gleich gewichtete Kriterien), als Rang. -/
  eignung : Nat
  /-- Mensch mit Behinderung. -/
  behindert : Bool
  deriving DecidableEq, Repr

/-- § 13c Abs 6: Bei gleicher Eignung Vorzug für Menschen mit Behinderungen; ob die höhere Eignung stets vorgeht, sagt der Text
    nicht (Bewerber haben nach Abs 10 keinen Anspruch). @key p13c/abs6 -/
def vorzug (a b : Bewerber) : Option Bewerber :=
  if a.eignung = b.eignung then
    (if a.behindert && !b.behindert then some a else if b.behindert && !a.behindert then some b else none)
  else none

theorem vorzug_gleiche_eignung (e : Nat) : vorzug ⟨e, true⟩ ⟨e, false⟩ = some ⟨e, true⟩ := by simp [vorzug]

theorem vorzug_nur_bei_gleicher (a b : Bewerber) (h : a.eignung ≠ b.eignung) : vorzug a b = none := by simp [vorzug, h]

example : vorzug ⟨3, false⟩ ⟨3, true⟩ = some ⟨3, true⟩ := by decide
example : vorzug ⟨3, true⟩ ⟨3, true⟩ = none := by decide
example : vorzug ⟨4, false⟩ ⟨3, true⟩ = none := by decide

/-- § 13c Abs 7 Satz 6: Das Gutachten ist „innerhalb von drei Monaten, ab dem Ablauf der Bewerbungsfrist“ vorzulegen; Lesart wie
    beim Vorschlagsrecht (Verschiebung offen). @key p13c/abs7/satz6 -/
def gutachtenRechtzeitig (ablaufBewerbung vorlage : Datum) : Wertung :=
  Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate ablaufBewerbung 3) vorlage

example : gutachtenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja := by decide +kernel
example : gutachtenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein := by decide +kernel

/-- § 13c Abs 11 Satz 2: Die Veröffentlichung bleibt mindestens einen und höchstens sechs Monate ersichtlich. @key p13c/abs11 -/
def veroeffentlichungZulaessig (monate : Nat) : Bool := decide (1 ≤ monate ∧ monate ≤ 6)

example : veroeffentlichungZulaessig 0 = false ∧ veroeffentlichungZulaessig 1 = true ∧ veroeffentlichungZulaessig 6 = true ∧
    veroeffentlichungZulaessig 7 = false := by decide

/-- Letzter Tag des Monats von `d`. -/
def monatsende (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 13d Abs 1 Z 5: Ablauf des Monats, in dem das 65. Lebensjahr vollendet wird, in beiden Zählweisen (Vortag des Geburtstages oder
    Geburtstag). Das Paar ist (frühes, spätes) Ende. @key p13d/abs1/z5 -/
def altersende (geburt : Datum) : Datum × Datum :=
  (monatsende (Datum.vortag (Datum.plusJahre geburt 65)), monatsende (Datum.plusJahre geburt 65))

/-- Für jeden Tag, der nicht der Monatserste ist, fallen die beiden Enden zusammen (Beispiel). -/
example : altersende ⟨1961, 5, 17⟩ = (⟨2026, 5, 31⟩, ⟨2026, 5, 31⟩) := by decide +kernel

theorem monatserster_zwei_lesarten : altersende ⟨1961, 6, 1⟩ = (⟨2026, 5, 31⟩, ⟨2026, 6, 30⟩) := by decide +kernel

/-- § 13d Abs 1: Wie und ob die Funktion am Tag `tag` beendet ist. -/
structure Funktionslage where
  /-- Ende der Periode. -/
  periodeEnde : Datum
  /-- Weiterbestellt (Z 1). -/
  weiterbestellt : Bool
  /-- Dienstverhältnis aufgelöst (Z 2). -/
  dienstverhaeltnisAufgeloest : Bool
  /-- Aus dem Dienststand ausgeschieden (Z 3). -/
  ausgeschieden : Bool
  /-- Enthoben (Z 4). -/
  enthoben : Bool
  /-- Geburtstag (Z 5). -/
  geburt : Datum
  deriving Repr

/-- § 13d Abs 1 Z 1 bis 5: `ja`, wenn die Funktion am Tag `tag` beendet ist; die Z 2 bis 4 wirken ab ihrem Eintritt (Eingabe als
    Wahrheitswert für den Tag). `offen` nur im Band der Zählweise nach Z 5. @key p13d/abs1 -/
def beendet (l : Funktionslage) (tag : Datum) : Wertung :=
  Wertung.oder
    (Wertung.ofBool (l.dienstverhaeltnisAufgeloest || l.ausgeschieden || l.enthoben ||
      (!l.weiterbestellt && Datum.lt l.periodeEnde tag)))
    (if Datum.lt (altersende l.geburt).2 tag then .ja
     else if Datum.lt (altersende l.geburt).1 tag then .offen else .nein)

def muster : Funktionslage :=
  { periodeEnde := ⟨2029, 10, 1⟩, weiterbestellt := false, dienstverhaeltnisAufgeloest := false, ausgeschieden := false,
    enthoben := false, geburt := ⟨1961, 6, 1⟩ }

/-- Die Altersgrenze beendet die Funktion vor Ablauf der Periode. -/
theorem altersgrenze_vor_periode : beendet muster ⟨2026, 7, 1⟩ = .ja ∧ beendet muster ⟨2026, 5, 31⟩ = .nein ∧
    beendet muster ⟨2026, 6, 30⟩ = .offen := by decide +kernel

theorem enthoben_beendet (l : Funktionslage) (t : Datum) (h : l.enthoben = true) : beendet l t = .ja := by
  unfold beendet
  rw [h]
  simp [Wertung.ofBool, Wertung.oder]

theorem anwalt_ohne_weiterfuehrung :
    beendet { muster with geburt := ⟨1990, 1, 1⟩ } ⟨2029, 10, 2⟩ = .ja ∧
    beendet { muster with geburt := ⟨1990, 1, 1⟩ } ⟨2029, 10, 1⟩ = .nein ∧
    beendet { muster with geburt := ⟨1990, 1, 1⟩, weiterbestellt := true } ⟨2029, 10, 2⟩ = .nein := by decide +kernel

example : beendet { muster with ausgeschieden := true } ⟨2025, 1, 1⟩ = .ja ∧
    beendet { muster with dienstverhaeltnisAufgeloest := true } ⟨2025, 1, 1⟩ = .ja := by decide +kernel

/-- § 13e Abs 1 Satz 1 mit § 55 Abs 7: Ende der fünfjährigen Periode der Stellvertretung; eine vor der Novelle auf unbestimmte Zeit
    erfolgte Bestellung beginnt am 19. 7. 2024. @key p13e/abs1/satz1 -/
def stellvertretungEnde (bestellt : Datum) : Datum :=
  Datum.plusJahre (if Datum.lt bestellt reform then reform else bestellt) 5

example : stellvertretungEnde ⟨2015, 3, 1⟩ = ⟨2029, 7, 19⟩ := by decide +kernel
example : stellvertretungEnde ⟨2025, 3, 1⟩ = ⟨2030, 3, 1⟩ := by decide +kernel

/-- § 13e Abs 1 Satz 2: Weiterausübung nach Ablauf, bis eine neue Bestellung erfolgt ist. @key p13e/abs1/satz2 -/
def stellvertretungImAmt (abgelaufen neueBestellt : Bool) : Bool := !abgelaufen || !neueBestellt

/-- § 13e Abs 2 Satz 1: Vertretung nur bei längerfristiger, durchgehender Verhinderung. @key p13e/abs2/satz1 -/
def vertritt (laengerfristig durchgehend : Wertung) : Wertung := Wertung.und laengerfristig durchgehend

example : stellvertretungImAmt true false = true ∧ stellvertretungImAmt true true = false := by decide
example : vertritt .ja .ja = .ja ∧ vertritt .ja .nein = .nein ∧ vertritt .offen .ja = .offen := by decide

end AustrianLawLean.BBG.Behindertenanwalt
