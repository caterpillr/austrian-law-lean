import AustrianLawLean.NOeStrG.Enteignung

/-!
# Vorarlberger Straßengesetz: Enteignung, Rückübereignung, Bausperre und Entschädigungsfristen (§§ 46 bis 49, 52)

Fassung: RIS, Landesrecht Vorarlberg, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000752. § 46 `LVB40009724` (gültig ab
10. 9. 2014), § 47 `LVB40042550` (ab 1. 7. 2022), § 48 `LVB40041437` (ab 18. 2. 2021), § 49 `LVB40042551` (ab 1. 7. 2022), § 52
`LVB40009727` (ab 1. 1. 2014). Nach § 52 Abs 2 lit f gelten für die Rückübereignung die Bestimmungen des Eisenbahn-Enteignungsentschädigungsgesetzes
sinngemäß, ausgenommen § 37 Abs 4 erster Satz; § 37 `NOR40046995` (Bundesrecht, BGBl. Nr. 71/1954).
Zitate (RIS):
* **§ 46 Abs 2:** „Ein solcher Anspruch ist bei sonstigem Verlust des Anspruchs innerhalb von zwei Jahren nach Kenntnis vom Eintritt des Schadens geltend zu machen. Kommt eine Einigung über die Entschädigung nicht zustande, so kann der Anspruchsberechtigte bei sonstigem Verlust des Anspruchs spätestens ein Jahr nach Geltendmachung des Anspruchs die Festsetzung der Entschädigung bei der Landesregierung beantragen.“ (gleichlautend § 47 Abs 3 und § 48 Abs 2)
* **§ 47 Abs 2:** „Mindestens eine Woche vor der Durchführung von Vorarbeiten sind die betroffenen Grundeigentümer oder Nutzungsberechtigten, außerbücherlich Berechtigte aber nur, wenn sie dem Straßenerhalter bekannt sind, persönlich zu verständigen.“ „Alternativ kann die Verständigung durch den Bürgermeister durch Veröffentlichung der Durchführung der Vorarbeiten auf dem Veröffentlichungsportal im Internet erfolgen (§ 32e des Gemeindegesetzes); die Veröffentlichung ist während mindestens einer Woche vor der Durchführung der Vorarbeiten vorzunehmen.“
* **§ 64 Abs 8** (`LVB40009730`): „Verfahren, die bereits vor dem 1. Jänner 2013 nach den §§ 6 Abs. 2 bis 7, 10 Abs. 2 bis 6, 11 oder nach Bestimmungen des 10. Abschnitts in der Fassung vor LGBl.Nr. 72/2012 eingeleitet wurden, sind nach den bisher geltenden Vorschriften zu beenden.“
* **§ 49 Abs 2:** „Eine Bausperre tritt, wenn sie nicht früher aufgehoben wird, drei Jahre nach ihrer Erlassung außer Kraft. Sie kann vor Ablauf dieser Frist einmal auf die Höchstdauer von zwei Jahren verlängert werden, wenn der Grund für ihre Erlassung weiterhin besteht.“
* **§ 52 Abs 3:** „Diese Frist darf nicht mehr als sechs Jahre, gerechnet ab Rechtskraft der Entscheidung über die Enteignung, betragen. Sie kann jedoch bei Vorliegen wichtiger Gründe auf Antrag der Person, auf deren Antrag die Enteignung erfolgt (Abs. 1) um höchstens drei Jahre verlängert werden.“
* **§ 52 Abs 5:** „ihm gebührt voller Kostenersatz, soweit der Enteignungsantrag ab- oder zurückgewiesen oder in einem nicht nur geringfügigen Umfang zurückgezogen wird, in allen anderen Fällen gebührt dem Enteignungsgegner eine Pauschalvergütung in Höhe von 1,5 % der festgesetzten Enteignungsentschädigung, mindestens aber 500 Euro und höchstens 7.500 Euro.“
* **§ 37 Abs 1 EisbEG:** „nach Ablauf der für die Bauausführung und Betriebseröffnung festgelegten oder verlängerten Frist oder – wenn keine solche Frist festgelegt worden ist – nach Ablauf von drei Jahren nach Eintritt der Rechtskraft des Enteignungsbescheides bei der Behörde die Rückübereignung des Enteignungsgegenstandes oder seines Teils beantragen“; „Der Anspruch erlischt, wenn ihn der Enteignete nicht innerhalb eines Jahres ab dem Zugang einer Aufforderung durch das Eisenbahnunternehmen bei der Behörde geltend macht, spätestens aber zehn Jahre nach Rechtskraft des Enteignungsbescheids.“

Die Zeitrechnung teilt das Modul mit `NOeStrG.Enteignung`. Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH zu § 37 EisbEG (Bahnrecht; die Übertragung auf Vorarlberg ist **Analogie** über den Verweis des § 52 Abs 2 lit f):

* 2. 4. 2020, Ra 2020/03/0037 (ECLI:AT:VWGH:2020:RA2020030037.L04): Der Anspruch entsteht erst mit Ablauf der Frist für die Ausführung.
  Endet sie erst nach zehn Jahren, ist der Wortlaut „spätestens aber zehn Jahre“ einschränkend zu lesen; dann erlischt der Anspruch erst nach
  erfolgloser Aufforderung (Rechtssätze L05 und L07).
* 10. 10. 2018, Ra 2018/03/0108 (ECLI:AT:VWGH:2018:RA2018030108.L14.1): Wer rechtzeitig vor Ablauf der zehn Jahre geltend macht, verliert
  den Anspruch nicht, weil erst danach entschieden wird. Das Modell stellt auf den Tag der Geltendmachung ab.
* RIS-Normsuche vom 24. 12. 2026 zu §§ 46, 47 und 52 des Vorarlberger Straßengesetzes: VwGH und OGH je 0 Treffer.

## Lesarten

* Die ‚für die Bauausführung und Betriebseröffnung festgelegte Frist‘ ist in Vorarlberg die Frist des § 52 Abs 3 für die Durchführung
  der Maßnahme.
* Verlängerung der Bausperre „auf die Höchstdauer von zwei Jahren“: höchstens zwei Jahre zusätzlich. Am Tag des Außerkrafttretens
  selbst `offen`.
* COVID-19: Für die Anträge bei der Behörde (§ 52 mit § 37 EisbEG, Festsetzung nach §§ 46 bis 48) wird der Zeitraum 22. 3. bis 30. 4.
  2020 nach § 2 Abs 1 Z 1 COVID-19-VwBG (`NOR40222503`) nicht eingerechnet; beim Anspruch selbst binnen zwei Jahren bleibt es `offen`.
* Fristende an freien Tagen wie in `KtnStrG.Enteignung.bisEnde`; die zurückberechnete Frist in `verstaendigungRechtzeitig` rechnet rückwärts.

## Geltungsbeginn

§ 52 ab 1. 1. 2014, § 46 ab 10. 9. 2014, § 48 ab 18. 2. 2021, §§ 47 und 49 ab 1. 7. 2022; davor `none`. § 37 EisbEG in der Fassung
`NOR40046995` (auch zum 1. 1. 2014). § 64 Abs 8: Ein vor dem 1. 1. 2013 eingeleitetes Enteignungsverfahren läuft nach altem Recht (`kostenersatz`: `none`). § 65 Abs 2 betrifft am 31. 12. 2013 anhängige Gerichtsverfahren (nicht modelliert).

## Befunde

* **Mit den Grenzen des § 52 Abs 3 (höchstens neun Jahre) endet die Durchführungsfrist stets vor den zehn Jahren (`frist_stets_vor_zehn_jahren`); die Einschränkung des VwGH wird in Vorarlberg nur bei einer unzulässig langen Frist relevant.**
* **Die Pauschalvergütung ist ab 500 000 Euro Entschädigung gedeckelt (`pauschal_gedeckelt`, Beispiel 1. 1. 2026; Grenzen in `pauschal_hoechstens`); Kärnten kennt keine Obergrenze (`KtnStrG.Enteignung.pauschal_ohne_hoechstbetrag`).**

## Nicht modelliert

* § 46 Abs 1: Duldungspflichten der Anrainer; ob Ablagerung auf der Straße möglich ist, ist Wertung
* § 46 Abs 3: Zustimmung des Straßenerhalters zu gefährlichen Arbeiten
* § 46 Abs 4: Ableitungsverbote
* § 47 Abs 1: Betretungsrecht für Vorarbeiten
* § 48 Abs 1: Bewilligung vorübergehender Inanspruchnahme
* § 50 Abs 1: Zwecke und Erforderlichkeit der Enteignung
* § 52 Abs 4: Bewertungszeitpunkt der Entschädigung
* § 46 Abs 5, § 48 Abs 3, § 49 Abs 1, § 52 Abs 1 und 6: Beseitigungsauftrag, Zuständigkeit, Wirkung der Bausperre, Antrag und Grundbuch
* § 37 Abs 2 EisbEG (Anrechnung zwischenzeitlich begründeter Rechte, Ratenzahlung), Abs 3 (Nebenberechtigte) und Abs 5 (Veräußerungsverbot)
* § 47 Abs 2 Satz 1: außerbücherlich Berechtigte sind nur zu verständigen, wenn sie dem Straßenerhalter bekannt sind
* Bei teilweiser Abweisung oder Zurückziehung des Enteignungsantrags: die Aufteilung des vollen Ersatzes und der Pauschale (`offen`)
* Der Rückersatz bei der Rückübereignung: § 37 Abs 2 EisbEG verlangt „einen angemessenen Rückersatz“ ohne Formel, anders als die
  Landesgesetze Niederösterreichs, Burgenlands und Salzburgs.
-/

-- Modultabelle: §§ 46 bis 49, 52 Vorarlberger Straßengesetz (Entschädigungsfristen, Bausperre, Enteignungsfrist, Kostenpauschale, Rückübereignung) | `frist_stets_vor_zehn_jahren`, `pauschal_hoechstens`

namespace AustrianLawLean.VbgStrG.Enteignung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Fristfunktion)
open AustrianLawLean.NOeStrG.Enteignung (Ergebnis Stand stand entscheidung fristWahrt fristWahrtOffen beispielKalender)

/-- Inkrafttreten der modellierten Fassung des § 52. -/
def giltAb : Datum := ⟨2014, 1, 1⟩

/-- **§ 52 Abs 3**: Darf die Frist für die Durchführung so lang sein? `grundEnde` ist der letzte Tag der Grundfrist (höchstens sechs Jahre
    ab Rechtskraft), `verlaengertBis` der letzte Tag nach einer Verlängerung (um höchstens drei Jahre, aus wichtigen Gründen auf Antrag der
    Person, auf deren Antrag enteignet wurde). `none` bei Rechtskraft vor dem 1. 1. 2014 und bei unmöglichen Eingaben (Grundfrist endet vor
    der Rechtskraft, Verlängerung vor der Grundfrist). -/
def durchfuehrungsfristZulaessig (rechtskraft grundEnde : Datum) (verlaengertBis : Option Datum) (antrag : Bool)
    (wichtigeGruende : Wertung) : Option Wertung :=
  if rechtskraft.lt giltAb || grundEnde.lt rechtskraft || verlaengertBis.any (fun v => v.lt grundEnde) then none
  else some (if !(grundEnde.le (rechtskraft.plusJahre 6)) then .nein
    else match verlaengertBis with
      | none => .ja
      | some v => if v.le (grundEnde.plusJahre 3) && antrag then wichtigeGruende else .nein)

/-- **§ 37 Abs 1 EisbEG**: Bis zu diesem Tag kann nicht beantragt werden: Ende der Durchführungsfrist, ohne Frist drei Jahre nach Rechtskraft. -/
def anspruchAb (rechtskraft : Datum) (fristEnde : Option Datum) : Datum :=
  fristEnde.getD (rechtskraft.plusJahre 3)

/-- Zehnjahresgrenze; nach Ra 2020/03/0037 entfällt sie, wenn die Frist nicht vor dem Ende der zehn Jahre endet. -/
def zehnEnde (rechtskraft : Datum) (fristEnde : Option Datum) : Option Datum :=
  let z := rechtskraft.plusJahre 10
  if z.le (anspruchAb rechtskraft fristEnde) then none else some z

/-- **§ 52 Abs 2 lit f mit § 37 Abs 1 EisbEG**: Antrag auf Rückübereignung am `tag`. `none` vor dem 1. 1. 2014. Eine Ausführungsfrist kennt
    § 37 EisbEG nicht. -/
def rueckuebereignung (k : Fristkalender) (nichtVerwendet : Wertung) (rechtskraft : Datum) (fristEnde aufforderung : Option Datum)
    (tag : Datum) : Option Ergebnis :=
  if tag.lt giltAb then none
  else some (entscheidung nichtVerwendet
    (stand k rechtskraft (anspruchAb rechtskraft fristEnde) (zehnEnde rechtskraft fristEnde) aufforderung tag) none)

/-- Wie der Enteignungsantrag erledigt wurde. -/
inductive Erledigung where
  /-- Dem Antrag wurde stattgegeben. -/
  | stattgegeben
  /-- Zur Gänze ab- oder zurückgewiesen. -/
  | abgewiesen
  /-- Teils ab- oder zurückgewiesen. -/
  | teilweise
  /-- Der Antrag wurde zur Gänze zurückgezogen. -/
  | zurueckgezogen
  deriving DecidableEq, Repr

/-- Kostenersatz des Enteignungsgegners. -/
inductive Kostenersatz where
  /-- Voller Ersatz der notwendigen Kosten. -/
  | voll
  /-- Pauschalvergütung in Tausendstel Cent. -/
  | pauschal (milliCent : Nat)
  /-- Nicht entschieden: teilweise Abweisung, teilweise Zurückziehung in nicht sicher geringfügigem Umfang (Aufteilung). -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 52 Abs 5**: `nichtNurGeringfuegig` betrifft eine teilweise Zurückziehung (ohne sie `.nein`). Voller Ersatz gebührt nur, „soweit“
    abgewiesen oder zurückgezogen wird: ganz also bei zur Gänze erfolgter Ab-, Zurückweisung oder Zurückziehung; bei einem Teil bleibt die
    Aufteilung offen. Sonst 1,5 vH der Entschädigung,
    mindestens 500, höchstens 7 500 Euro. `none` vor dem 1. 1. 2014 (`tag`) und für vor dem 1. 1. 2013 eingeleitete Verfahren
    (`eingeleitet`, § 64 Abs 8). -/
def kostenersatz (eingeleitet tag : Datum) (e : Erledigung) (nichtNurGeringfuegig : Wertung) (entschaedigungCent : Nat) :
    Option Kostenersatz :=
  if tag.lt giltAb || eingeleitet.lt ⟨2013, 1, 1⟩ then none
  else some (
    if e = .abgewiesen ∨ e = .zurueckgezogen then .voll
    else if e = .teilweise ∨ nichtNurGeringfuegig ≠ .nein then .offen
    else .pauschal (min (max (50000 * 1000) (entschaedigungCent * 15)) (750000 * 1000)))

/-- **§ 46 Abs 2, § 47 Abs 3, § 48 Abs 2**: Anspruch binnen zwei Jahren nach Kenntnis vom Eintritt des Schadens. `ab` ist das Inkrafttreten
    der jeweiligen Fassung. Bei wem geltend zu machen ist, sagt der Satz nicht; für 2020 bleibt es darum `offen` (`fristWahrtOffen`). -/
def anspruchRechtzeitig (k : Fristkalender) (ab kenntnis tag : Datum) : Option Wertung :=
  if kenntnis.lt ab then none else some (fristWahrtOffen k kenntnis (kenntnis.plusJahre 2) tag)

/-- **Dieselben Absätze Satz 3**: Antrag an die Landesregierung spätestens ein Jahr nach der Geltendmachung. -/
def festsetzungRechtzeitig (k : Fristkalender) (ab geltendmachung tag : Datum) : Option Wertung :=
  if geltendmachung.lt ab then none else some (fristWahrt k geltendmachung (geltendmachung.plusJahre 1) tag)

/-- Inkrafttreten § 46 (Anrainer). -/
def ab46 : Datum := ⟨2014, 9, 10⟩
/-- Inkrafttreten § 47 (Vorarbeiten) und § 49 (Bausperre). -/
def ab47 : Datum := ⟨2022, 7, 1⟩
/-- Inkrafttreten § 48 (sonstige Inanspruchnahme). -/
def ab48 : Datum := ⟨2021, 2, 18⟩

/-- **§ 47 Abs 2**: Verständigung mindestens eine Woche vor den Vorarbeiten; `verstaendigung` ist der Tag der persönlichen Verständigung
    oder der Beginn der Veröffentlichung (Satz 2, **Lesart**: sie bleibt dann bis zum Beginn stehen). `none` vor dem 1. 7. 2022 (Arbeitsbeginn) und für eine Verständigung vor 2000 (Tageszählung).
    Zurückberechnete Frist (`Fristfunktion.rueckwaerts`): Ist der letzte Tag ein freier Tag, ist offen, ob schon der Werktag davor nötig ist. -/
def verstaendigungRechtzeitig (k : Fristkalender) (verstaendigung beginn : Datum) : Option Wertung :=
  if beginn.lt ab47 || verstaendigung.jahr < 2000 then none
  else some ((Fristfunktion.rueckwaerts.ende k (beginn.toTag - 7)).rechtzeitig verstaendigung.toTag)

/-- **§ 49 Abs 2**: Gilt die Bausperre am `tag` noch? Drei Jahre ab Erlassung; `verlaengerungMonate` bei einmaliger Verlängerung, `0`
    ohne. `aufgehoben`: bereits aufgehoben. `none` vor dem 1. 7. 2022 (Erlassung), bei einer Verlängerung über 24 Monate und für
    einen `tag` vor der Erlassung. -/
def bausperreGilt (erlassen : Datum) (verlaengerungMonate : Nat) (aufgehoben : Bool) (tag : Datum) : Option Wertung :=
  if erlassen.lt ab47 ∨ 24 < verlaengerungMonate ∨ tag.lt erlassen then none
  else if aufgehoben then some .nein
  else
    let ende := erlassen.plusMonate (36 + verlaengerungMonate)
    some (if tag.lt ende then .ja else if ende.lt tag then .nein else .offen)

/-- **Eine nach § 52 Abs 3 zulässige Frist (Ende höchstens neun Jahre nach Rechtskraft) hebt die Zehnjahresgrenze nicht auf.** -/
theorem frist_stets_vor_zehn_jahren (rk ende : Datum) (h : ende.le (rk.plusJahre 9) = true) :
    zehnEnde rk (some ende) = some (rk.plusJahre 10) := by
  unfold zehnEnde anspruchAb
  have h9 : (rk.plusJahre 9).jahr < (rk.plusJahre 10).jahr := by
    simp only [Datum.plusJahre, Datum.plusMonate]
    omega
  have hj : ende.jahr ≤ (rk.plusJahre 9).jahr := by
    simp [Datum.le] at h
    omega
  have h1 : ¬ (rk.plusJahre 10).jahr < ende.jahr := by omega
  have h2 : (rk.plusJahre 10).jahr ≠ ende.jahr := by omega
  have hn : (rk.plusJahre 10).le ende = false := by simp [Datum.le, h1, h2]
  simp [hn]

/-- **Die Pauschale liegt stets zwischen 500 und 7 500 Euro.** -/
theorem pauschal_hoechstens (v t : Datum) (e n : Nat) (h : kostenersatz v t .stattgegeben .nein e = some (.pauschal n)) :
    50000 * 1000 ≤ n ∧ n ≤ 750000 * 1000 := by
  unfold kostenersatz at h
  split at h
  · simp at h
  · have h' : min (max (50000 * 1000) (e * 15)) (750000 * 1000) = n := by simpa using h
    omega

/-- **Ab 500 000 Euro Entschädigung ist der Höchstbetrag erreicht.** -/
theorem pauschal_gedeckelt (e : Nat) (h : 50000000 ≤ e) :
    kostenersatz ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ .stattgegeben .nein e = some (.pauschal (750000 * 1000)) := by
  have hd : (⟨2026, 1, 1⟩ : Datum).lt giltAb = false := by decide
  have hv : (⟨2025, 1, 1⟩ : Datum).lt ⟨2013, 1, 1⟩ = false := by decide
  have h' : min (max (50000 * 1000) (e * 15)) (750000 * 1000) = 750000 * 1000 := by omega
  simp [kostenersatz, hd, hv, h']

example : durchfuehrungsfristZulaessig ⟨2016, 3, 1⟩ ⟨2022, 3, 1⟩ none false .nein = some .ja ∧
    durchfuehrungsfristZulaessig ⟨2016, 3, 1⟩ ⟨2022, 3, 2⟩ none true .ja = some .nein ∧
    durchfuehrungsfristZulaessig ⟨2016, 3, 1⟩ ⟨2022, 3, 1⟩ (some ⟨2025, 3, 1⟩) true .ja = some .ja ∧
    durchfuehrungsfristZulaessig ⟨2016, 3, 1⟩ ⟨2022, 3, 1⟩ (some ⟨2025, 3, 2⟩) true .ja = some .nein ∧
    durchfuehrungsfristZulaessig ⟨2016, 3, 1⟩ ⟨2022, 3, 1⟩ (some ⟨2025, 3, 1⟩) false .ja = some .nein ∧
    durchfuehrungsfristZulaessig ⟨2016, 3, 1⟩ ⟨2022, 3, 1⟩ (some ⟨2023, 3, 1⟩) true .offen = some .offen  ∧
    durchfuehrungsfristZulaessig ⟨2005, 3, 1⟩ ⟨2010, 3, 1⟩ none false .nein = none ∧
    durchfuehrungsfristZulaessig ⟨2016, 3, 1⟩ ⟨2015, 3, 1⟩ none false .nein = none ∧
    durchfuehrungsfristZulaessig ⟨2016, 3, 1⟩ ⟨2022, 3, 1⟩ (some ⟨2021, 3, 1⟩) true .ja = none := by decide
example : zehnEnde ⟨2016, 3, 1⟩ (some ⟨2025, 3, 1⟩) = some ⟨2026, 3, 1⟩ ∧ zehnEnde ⟨2016, 3, 1⟩ (some ⟨2027, 3, 1⟩) = none := by decide
example : zehnEnde ⟨2016, 3, 1⟩ (some ((⟨2016, 3, 1⟩ : Datum).plusJahre 9)) = some ((⟨2016, 3, 1⟩ : Datum).plusJahre 10) :=
  frist_stets_vor_zehn_jahren _ _ (by decide)
-- Frist sechs Jahre: am letzten Tag zu früh, danach möglich; nach zehn Jahren erloschen.
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ (some ⟨2027, 3, 1⟩) none ⟨2027, 3, 1⟩ = some .zuFrueh ∧
    rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ (some ⟨2027, 3, 1⟩) none ⟨2027, 3, 2⟩ = some .stattzugeben ∧
    rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ (some ⟨2027, 3, 1⟩) none ⟨2031, 3, 4⟩ = some .erloschen ∧
    rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ none none ⟨2024, 3, 2⟩ = some .stattzugeben := by decide
-- Frist über zehn Jahre (hier elf): Die Zehnjahresgrenze entfällt, der Antrag danach ist möglich.
example : rueckuebereignung beispielKalender .ja ⟨2014, 3, 3⟩ (some ⟨2025, 3, 3⟩) none ⟨2025, 3, 4⟩ = some .stattzugeben := by decide
example : rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ (some ⟨2027, 3, 1⟩) (some ⟨2027, 4, 4⟩) ⟨2028, 4, 4⟩ = some .stattzugeben ∧
    rueckuebereignung beispielKalender .ja ⟨2021, 3, 1⟩ (some ⟨2027, 3, 1⟩) (some ⟨2027, 4, 4⟩) ⟨2028, 4, 5⟩ = some .erloschen ∧
    rueckuebereignung beispielKalender .ja ⟨2010, 3, 1⟩ none none ⟨2013, 12, 31⟩ = none := by decide
example : kostenersatz ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ .stattgegeben .nein 1000000 = some (.pauschal (50000 * 1000)) ∧
    kostenersatz ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ .stattgegeben .nein 10000000 = some (.pauschal (10000000 * 15)) ∧
    kostenersatz ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ .abgewiesen .nein 10000000 = some .voll ∧
    kostenersatz ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ .stattgegeben .ja 10000000 = some .offen ∧
    kostenersatz ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ .zurueckgezogen .nein 10000000 = some .voll ∧
    kostenersatz ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ .teilweise .nein 10000000 = some .offen ∧
    kostenersatz ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ .stattgegeben .offen 10000000 = some .offen ∧
    kostenersatz ⟨2013, 6, 1⟩ ⟨2013, 12, 31⟩ .stattgegeben .nein 1 = none ∧
    kostenersatz ⟨2012, 12, 31⟩ ⟨2014, 6, 1⟩ .stattgegeben .nein 1 = none := by decide
example : kostenersatz ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ .stattgegeben .nein 90000000 = some (.pauschal (750000 * 1000)) :=
  pauschal_gedeckelt _ (by decide)
example : anspruchRechtzeitig beispielKalender ab46 ⟨2024, 5, 6⟩ ⟨2026, 5, 6⟩ = some .ja ∧
    anspruchRechtzeitig beispielKalender ab46 ⟨2024, 5, 6⟩ ⟨2026, 5, 7⟩ = some .nein ∧
    anspruchRechtzeitig beispielKalender ab47 ⟨2022, 6, 30⟩ ⟨2022, 8, 1⟩ = none ∧
    festsetzungRechtzeitig beispielKalender ab48 ⟨2025, 5, 6⟩ ⟨2026, 5, 6⟩ = some .ja ∧
    festsetzungRechtzeitig beispielKalender ab48 ⟨2025, 5, 6⟩ ⟨2026, 5, 7⟩ = some .nein := by decide
-- Arbeitsbeginn Montag, 11. 5. 2026: letzter Tag Montag, 4. 5. 2026. Beginn Sonntag, 17. 5. 2026: der rechnerisch letzte Tag ist Sonntag,
-- 10. 5. 2026; am Samstag davor sicher rechtzeitig, am Sonntag selbst offen, am Montag danach zu spät.
example : verstaendigungRechtzeitig beispielKalender ⟨2026, 5, 4⟩ ⟨2026, 5, 11⟩ = some .ja ∧
    verstaendigungRechtzeitig beispielKalender ⟨2026, 5, 5⟩ ⟨2026, 5, 11⟩ = some .nein ∧
    verstaendigungRechtzeitig beispielKalender ⟨2026, 5, 9⟩ ⟨2026, 5, 17⟩ = some .ja ∧
    verstaendigungRechtzeitig beispielKalender ⟨2026, 5, 10⟩ ⟨2026, 5, 17⟩ = some .offen ∧
    verstaendigungRechtzeitig beispielKalender ⟨2026, 5, 11⟩ ⟨2026, 5, 17⟩ = some .nein ∧
    verstaendigungRechtzeitig beispielKalender ⟨2022, 5, 1⟩ ⟨2022, 6, 1⟩ = none := by decide +kernel
example : bausperreGilt ⟨2023, 3, 1⟩ 0 false ⟨2026, 2, 28⟩ = some .ja ∧ bausperreGilt ⟨2023, 3, 1⟩ 0 false ⟨2026, 3, 1⟩ = some .offen ∧
    bausperreGilt ⟨2023, 3, 1⟩ 0 false ⟨2026, 3, 2⟩ = some .nein ∧ bausperreGilt ⟨2023, 3, 1⟩ 24 false ⟨2028, 2, 29⟩ = some .ja ∧
    bausperreGilt ⟨2023, 3, 1⟩ 25 false ⟨2027, 1, 1⟩ = none ∧ bausperreGilt ⟨2023, 3, 1⟩ 0 false ⟨2000, 1, 1⟩ = none ∧
    bausperreGilt ⟨2023, 3, 1⟩ 6 false ⟨2026, 8, 31⟩ = some .ja ∧ bausperreGilt ⟨2023, 3, 1⟩ 6 false ⟨2026, 9, 2⟩ = some .nein ∧ bausperreGilt ⟨2023, 3, 1⟩ 0 true ⟨2024, 1, 1⟩ = some .nein := by decide

end AustrianLawLean.VbgStrG.Enteignung
