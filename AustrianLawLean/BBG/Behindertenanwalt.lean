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

Abgefragt am 25. 12. 2026: `ris.py judikatur "BBG §13c"` (Justiz), 0 Treffer; `"BBG §13b" --gericht Vwgh`, 0 Treffer. Die §§ 13d und 13e wurden nicht abgefragt.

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
* @nicht-modelliert p13c/abs7/satz2-5: Übermittlung der Unterlagen, Kommission des Behindertenrats und deren Zusammensetzung, unabhängiges Hearing.
* @nicht-modelliert p13c/abs7/satz7-8: Datenschutz und Löschung.
* @nicht-modelliert p13c/abs8: Inhalt des Gutachtens.
* @nicht-modelliert p13c/abs9: Inhalt der Veröffentlichung.
* @nicht-modelliert p13c/abs10: kein Rechtsanspruch auf Bestellung, keine Parteistellung, Verständigung.
* @nicht-modelliert p13e/abs3: Bezüge der Stellvertretung.
* Zu § 13e Abs 4 ist nur die volle Handlungsfähigkeit (§ 13c Abs 5) eigens geführt (`stellvertretungVoraussetzungen`); der Vorzug
  (Abs 6) folgt `vorzug`, die übrigen sinngemäß anzuwendenden Regeln (§ 13b, § 13c Abs 4 und 7 bis 12, Ausschreibung
  ressortintern, Sitz des Anwalts in der Kommission) sind nicht eigens modelliert.
* §§ 13a und 13b (Einrichtung des Büros, Aufgaben, Auskunftsrechte, Schlichtung, Verbandsklage, Datenverarbeitung).

## Annahmen

Die Tage sind gültige Kalendertage. Wann das 65. Lebensjahr vollendet wird, sagt das BBG nicht: Mit Beginn des Geburtstages oder
am Vortag; beide Monatsenden werden gerechnet. Ob der Jahrestag des Beginns noch zur Periode gehört, lässt das Modell offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13c bis 13e BBG: Behindertenanwalt und Stellvertretung | `laufend_fuenf`, `anwalt_ohne_weiterfuehrung`

namespace AustrianLawLean.BBG.Behindertenanwalt

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BBG.Beirat (reform)

/-- § 13c Abs 1 Satz 1 mit § 55 Abs 7: Ende der Periode, die am Tag `beginn` (ab 1. 7. 2018) begann. Nach der alten Fassung des
    § 13d Abs 1 zählt die Weiterführung durch den Vorgänger auf die neue Periode: Dann ist `beginn` der Ablauf der Vorgängerperiode,
    nicht der Bestellungstag. Lief die Periode von vier Jahren bei Inkrafttreten der Novelle noch, gelten fünf Jahre mit Anrechnung
    (*Lesart*). Fällt der vierte Jahrestag genau auf den 19. 7. 2024, ist offen, ob sie noch lief (`none`). Das Ende ist der
    Jahrestag des Beginns (Zählweise: Annahme). @key p13c/abs1/satz1 -/
def periodeEnde (beginn : Datum) : Option Datum :=
  if Datum.lt beginn ⟨2018, 7, 1⟩ then none
  else if Datum.plusJahre beginn 4 = reform then none
  else if Datum.le reform (Datum.plusJahre beginn 4) then some (Datum.plusJahre beginn 5)
  else some (Datum.plusJahre beginn 4)

theorem laufend_fuenf :
    periodeEnde ⟨2022, 1, 10⟩ = some ⟨2027, 1, 10⟩ ∧ periodeEnde ⟨2020, 1, 10⟩ = some ⟨2024, 1, 10⟩ := by decide +kernel

example : periodeEnde ⟨2024, 9, 1⟩ = some ⟨2029, 9, 1⟩ := by decide +kernel
example : periodeEnde ⟨2018, 6, 30⟩ = none ∧ periodeEnde ⟨2020, 7, 19⟩ = none ∧
    periodeEnde ⟨2020, 7, 20⟩ = some ⟨2025, 7, 20⟩ ∧ periodeEnde ⟨2020, 7, 18⟩ = some ⟨2024, 7, 18⟩ := by decide +kernel

/-- Voraussetzungen und Verfahrensschritte vor der Bestellung (§ 13c Abs 4, 5, 7 und 12). -/
structure Bewerbung where
  /-- Volle Handlungsfähigkeit (Abs 5). -/
  handlungsfaehig : Wertung
  /-- Öffentliche Ausschreibung (Abs 4). -/
  ausgeschrieben : Bool
  /-- Öffentliches Hearing des Österreichischen Behindertenrats (Abs 7). -/
  hearing : Bool
  /-- Gutachten der Kommission (Abs 7). -/
  gutachten : Bool
  /-- Anhörung des Bundesbehindertenbeirates vor der Bestellung (Abs 12). -/
  beiratAngehoert : Bool
  deriving Repr

/-- § 13c Abs 5: Ohne volle Handlungsfähigkeit kann nicht bestellt werden (`nein`). `ja` heißt nur: Die hier geprüften
    Voraussetzungen liegen vor, nicht dass bestellt wird oder werden muss (kein Anspruch, Abs 10). Fehlt ein Verfahrensschritt (Abs 4,
    7, 12), nennt der Text keine Rechtsfolge: `offen`. `none` vor dem 19. 7. 2024. @key p13c/abs5 p13c/abs12 p13c/abs7/satz1 -/
def bestellungsVoraussetzungen (stichtag : Datum) (b : Bewerbung) : Option Wertung :=
  if Datum.lt stichtag reform then none
  else some (Wertung.und b.handlungsfaehig
    (if b.ausgeschrieben && b.hearing && b.gutachten && b.beiratAngehoert then .ja else .offen))

theorem ohne_anhoerung_offen (hr g a : Bool) : bestellungsVoraussetzungen ⟨2026, 1, 1⟩ ⟨.ja, a, hr, g, false⟩ = some .offen := by
  cases hr <;> cases g <;> cases a <;> decide

theorem handlungsunfaehig_nie (a hr g ba : Bool) : bestellungsVoraussetzungen ⟨2026, 1, 1⟩ ⟨.nein, a, hr, g, ba⟩ = some .nein := by
  cases a <;> cases hr <;> cases g <;> cases ba <;> decide

example : bestellungsVoraussetzungen ⟨2026, 1, 1⟩ ⟨.ja, true, true, true, true⟩ = some .ja := by decide
example : bestellungsVoraussetzungen ⟨2026, 1, 1⟩ ⟨.ja, true, true, false, true⟩ = some .offen := by decide
example : bestellungsVoraussetzungen ⟨2026, 1, 1⟩ ⟨.offen, true, true, true, true⟩ = some .offen := by decide
example : bestellungsVoraussetzungen ⟨2024, 7, 18⟩ ⟨.ja, true, true, true, true⟩ = none := by decide
example : bestellungsVoraussetzungen ⟨2024, 7, 19⟩ ⟨.ja, true, true, true, true⟩ = some .ja := by decide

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
    beim Vorschlagsrecht (Verschiebung offen). Ohne Stichtag: die Funktion prüft nicht, ab wann der Absatz gilt.
    @key p13c/abs7/satz6 -/
def gutachtenRechtzeitig (ablaufBewerbung vorlage : Datum) : Wertung :=
  Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate ablaufBewerbung 3) vorlage

example : gutachtenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja := by decide +kernel
example : gutachtenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein := by decide +kernel

/-- § 13c Abs 11 Satz 2: Eine Veröffentlichung, die am `ab` erschien und am `bis` entfernt wird, war mindestens einen und höchstens
    sechs Monate ersichtlich. Ob der erste und der letzte Tag mitzählen, sagt der Text nicht: An den Randtagen `offen`.
    `none` vor dem 19. 7. 2024. @key p13c/abs11 -/
def veroeffentlichungZulaessig (ab bis : Datum) : Option Wertung :=
  if Datum.lt ab reform then none
  else some (
    if Datum.lt bis (Datum.vortag (Datum.plusMonate ab 1)) then .nein
    else if Datum.lt bis (Datum.plusMonate ab 1) then .offen
    else if Datum.le bis (Datum.vortag (Datum.plusMonate ab 6)) then .ja
    else if Datum.le bis (Datum.plusMonate ab 6) then .offen
    else .nein)

example : veroeffentlichungZulaessig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein ∧
    veroeffentlichungZulaessig ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ = some .offen ∧ veroeffentlichungZulaessig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧
    veroeffentlichungZulaessig ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩ = some .ja ∧ veroeffentlichungZulaessig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = some .offen ∧
    veroeffentlichungZulaessig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = some .nein ∧ veroeffentlichungZulaessig ⟨2024, 1, 1⟩ ⟨2024, 3, 1⟩ = none := by
  decide +kernel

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
  /-- Bei Weiterbestellung (Z 1) das Ende der neuen Periode. -/
  weiterbestelltBis : Option Datum
  /-- Dienstverhältnis aufgelöst (Z 2). -/
  dienstverhaeltnisAufgeloest : Bool
  /-- Aus dem Dienststand ausgeschieden (Z 3). -/
  ausgeschieden : Bool
  /-- Enthoben (Z 4). -/
  enthoben : Bool
  /-- Geburtstag (Z 5). -/
  geburt : Datum
  deriving Repr

/-- § 13d Abs 1 Z 1 bis 5: `none` vor dem 19. 7. 2024 (die Aufzählung und die Altersgrenze stehen erst in dieser Fassung);
    sonst `ja`, wenn die Funktion am Tag `tag` beendet ist; die Z 2 bis 4 wirken ab ihrem Eintritt (Eingabe als
    Wahrheitswert für den Tag). `offen` am Jahrestag selbst (Zählweise), im Band der Zählweise nach Z 5 und wenn die Periode vor der
    Novelle ablief (Weiterführung nach alter Fassung; § 55 Abs 7 sagt dazu nichts). Ebenso `offen`, wenn die Altersgrenze schon vor
    der Novelle erreicht war (die Grenze gibt es erst seit dem 19. 7. 2024, eine Übergangsregel fehlt). @key p13d/abs1 -/
def beendet (l : Funktionslage) (tag : Datum) : Option Wertung :=
  let ende := l.weiterbestelltBis.getD l.periodeEnde
  if Datum.lt tag reform then none else some (Wertung.oder
    (Wertung.ofBool (l.dienstverhaeltnisAufgeloest || l.ausgeschieden || l.enthoben))
    (Wertung.oder
      (if Datum.lt ende tag then (if Datum.lt ende reform then .offen else .ja)
       else if tag = ende then .offen else .nein)
      (if Datum.lt (altersende l.geburt).2 tag then (if Datum.lt (altersende l.geburt).2 reform then .offen else .ja)
       else if Datum.lt (altersende l.geburt).1 tag then .offen else .nein)))

def muster : Funktionslage :=
  { periodeEnde := ⟨2029, 10, 1⟩, weiterbestelltBis := none, dienstverhaeltnisAufgeloest := false, ausgeschieden := false,
    enthoben := false, geburt := ⟨1961, 6, 1⟩ }

/-- Vor der Novelle 65 geworden: offen. -/
example : beendet { muster with geburt := ⟨1955, 1, 1⟩ } ⟨2025, 1, 1⟩ = some .offen := by decide +kernel

/-- Die Altersgrenze beendet die Funktion vor Ablauf der Periode. -/
theorem altersgrenze_vor_periode : beendet muster ⟨2026, 7, 1⟩ = some .ja ∧ beendet muster ⟨2026, 5, 31⟩ = some .nein ∧
    beendet muster ⟨2026, 6, 30⟩ = some .offen ∧ beendet muster ⟨2024, 7, 18⟩ = none := by decide +kernel

theorem enthoben_beendet (l : Funktionslage) (t : Datum) (hs : Datum.lt t reform = false) (h : l.enthoben = true) :
    beendet l t = some .ja := by
  unfold beendet
  simp [h, hs, Wertung.ofBool, Wertung.oder]

example : beendet { muster with enthoben := true } ⟨2026, 1, 1⟩ = some .ja :=
  enthoben_beendet _ _ (by decide) rfl

theorem anwalt_ohne_weiterfuehrung :
    beendet { muster with geburt := ⟨1990, 1, 1⟩ } ⟨2029, 10, 2⟩ = some .ja ∧
    beendet { muster with geburt := ⟨1990, 1, 1⟩ } ⟨2029, 10, 1⟩ = some .offen ∧
    beendet { muster with geburt := ⟨1990, 1, 1⟩ } ⟨2029, 9, 30⟩ = some .nein ∧
    beendet { muster with geburt := ⟨1990, 1, 1⟩, weiterbestelltBis := some ⟨2034, 10, 1⟩ } ⟨2029, 10, 2⟩ = some .nein ∧
    beendet { muster with geburt := ⟨1990, 1, 1⟩, weiterbestelltBis := some ⟨2034, 10, 1⟩ } ⟨2034, 10, 2⟩ = some .ja := by
  decide +kernel

example : beendet { muster with geburt := ⟨1990, 1, 1⟩, periodeEnde := ⟨2024, 1, 10⟩ } ⟨2025, 1, 1⟩ = some .offen := by decide +kernel

/-- § 13d Abs 2: Enthebung auf schriftliches Ersuchen oder bei Verfehlungen solcher Art und Schwere, dass die weitere Ausübung den
    Interessen der Funktion abträglich wäre (eine Wertung). @key p13d/abs2 -/
def mussEnthoben (schriftlichErsucht : Bool) (abtraeglicheVerfehlungen : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool schriftlichErsucht) abtraeglicheVerfehlungen

example : mussEnthoben true .nein = .ja ∧ mussEnthoben false .offen = .offen ∧ mussEnthoben false .nein = .nein := by decide

example : beendet { muster with ausgeschieden := true } ⟨2025, 1, 1⟩ = some .ja ∧
    beendet { muster with dienstverhaeltnisAufgeloest := true } ⟨2025, 1, 1⟩ = some .ja := by decide +kernel

/-- § 13e Abs 1 Satz 1 und Abs 4 mit § 13c Abs 5: Die persönlichen Voraussetzungen (bedienstete Person des Ressorts, volle
    Handlungsfähigkeit). `ja` heißt nur, dass diese vorliegen; das Verfahren (Ausschreibung, Kommission) ist nicht geprüft.
    `none` vor dem 19. 7. 2024. @key p13e/abs1/satz1 p13e/abs4 -/
def stellvertretungVoraussetzungen (stichtag : Datum) (bedienstetImRessort : Bool) (handlungsfaehig : Wertung) : Option Wertung :=
  if Datum.lt stichtag reform then none else some (Wertung.und (Wertung.ofBool bedienstetImRessort) handlungsfaehig)

example : stellvertretungVoraussetzungen ⟨2026, 1, 1⟩ true .ja = some .ja ∧ stellvertretungVoraussetzungen ⟨2026, 1, 1⟩ false .ja = some .nein ∧
    stellvertretungVoraussetzungen ⟨2024, 7, 18⟩ true .ja = none ∧
    stellvertretungVoraussetzungen ⟨2024, 7, 19⟩ true .ja = some .ja := by decide

/-- § 13e Abs 1 Satz 1 mit § 55 Abs 7: letzter Tag oder Jahrestag der fünfjährigen Periode. Eine vor dem 19. 7. 2024 auf unbestimmte
    Zeit erfolgte Bestellung (`aufUnbestimmteZeit`) beginnt mit diesem Tag, der mitzählt: Ende mit dem 18. 7. 2029. Für eine spätere
    Bestellung ist es der Jahrestag (Zählweise: Annahme). Für eine frühere befristete Bestellung, bei der die bisherige Zeit
    anzurechnen wäre, rechnet das Modell nicht (`none`). @key p13e/abs1/satz1 p55/abs7/satz2 -/
def stellvertretungEnde (bestellt : Datum) (aufUnbestimmteZeit : Bool) : Option Datum :=
  if Datum.lt bestellt reform then
    if aufUnbestimmteZeit then some (Datum.vortag (Datum.plusJahre reform 5)) else none
  else some (Datum.plusJahre bestellt 5)

example : stellvertretungEnde ⟨2015, 3, 1⟩ true = some ⟨2029, 7, 18⟩ := by decide +kernel
example : stellvertretungEnde ⟨2024, 1, 1⟩ false = none := by decide
example : stellvertretungEnde ⟨2025, 3, 1⟩ false = some ⟨2030, 3, 1⟩ := by decide +kernel

/-- § 13e Abs 1 Satz 2: Weiterausübung nach Ablauf, bis eine neue Bestellung erfolgt ist. @key p13e/abs1/satz2 -/
def stellvertretungImAmt (abgelaufen neueBestellt : Bool) : Bool := !abgelaufen || !neueBestellt

/-- § 13e Abs 2 Satz 1: Vertretung nur bei längerfristiger, durchgehender Verhinderung. @key p13e/abs2/satz1 -/
def vertritt (stichtag : Datum) (laengerfristig durchgehend : Wertung) : Option Wertung :=
  if Datum.lt stichtag reform then none else some (Wertung.und laengerfristig durchgehend)

example : stellvertretungImAmt true false = true ∧ stellvertretungImAmt true true = false := by decide
example : vertritt ⟨2026, 1, 1⟩ .ja .ja = some .ja ∧ vertritt ⟨2026, 1, 1⟩ .ja .nein = some .nein ∧
    vertritt ⟨2026, 1, 1⟩ .offen .ja = some .offen ∧ vertritt ⟨2024, 1, 1⟩ .ja .ja = none := by decide

end AustrianLawLean.BBG.Behindertenanwalt
