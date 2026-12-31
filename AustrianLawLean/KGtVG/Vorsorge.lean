import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GentechnikVorsorge.Fristen

/-!
# Kärntner Gentechnik-Vorsorgegesetz (K-GtVG): Anzeige, Frist der Untersagung, Geltendmachung, Strafrahmen (§§ 4, 5, 12, 14)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Gentechnik-Vorsorgegesetz – K-GtVG (Gesetzesnummer 20000176), Text vom
30. Dezember 2026, geltend am 31. Dezember 2026. Die modellierten Stellen:
§ 4 (`LKT40012078`, ab 21. Februar 2018), § 5 (`LKT40012079`, ab 21. Februar 2018), § 12 (`LKT40009285`, ab 1. Jänner 2014),
§ 14 (`LKT40012082`, ab 21. Februar 2018). Die Schlussbestimmung § 20 Abs 2 (bereits ausgebrachte GVO: Anzeige binnen
einem Monat) ist ohne eigene Rechnung.

Zitate (Wortlaut aus dem RIS-Text):
* **§ 5 Abs 3:** „Wird die beabsichtigte Nutzung nicht binnen drei Monaten nach Einlangen der vollständigen Anzeige
  untersagt oder stellt die Landesregierung vor Ablauf der Frist fest, dass der beabsichtigten Nutzung keine
  Untersagungsgründe entgegenstehen, dürfen GVO, für die eine gentechnikrechtliche Zulassung vorliegt, unter
  Einhaltung der Bestimmungen des § 3 Abs. 1 und 2 ausgebracht werden. Dies gilt nicht, wenn vor Ablauf der Frist auf
  der Amtstafel der Landesregierung kundgemacht wird, dass die Zustellung des Untersagungsbescheides (Abs. 2)
  eingeleitet worden ist.“
* **§ 14 Abs 1:** „… ist mit einer Geldstrafe bis zu 30.000 Euro zu bestrafen, wer …“
* **§ 14 Abs 2:** „… ist mit einer Geldstrafe bis zu 3630 Euro, bei Vorliegen erschwerender Umstände und im
  Wiederholungsfall bis zu 7260 Euro zu bestrafen, wer einer Verpflichtung nach § 6 lit. a, § 7, § 8 Abs. 4, § 10
  Abs. 3 oder § 11 Abs. 2 nicht nachkommt.“
* **§ 14 Abs 3:** „Mit Ausnahme der Tatbestände des Abs. 1 lit. b und des Abs. 2 ist der Versuch strafbar.“

Die Zählweise der Monate und die Klemmregel sind im Baustein `GentechnikVorsorge.Fristen` beschrieben.

## Geltungsbeginn

Die §§ 4, 5 und 14 gelten in der hier gelesenen Fassung seit 21. Februar 2018; ein Verfahren, dessen vollständige
Anzeige früher eingelangt ist, und eine frühere Tat geben die Funktionen als `fruehereFassung` bzw. `none` zurück: die
früheren Fassungen (2005, 2014) sind nicht gelesen. § 12 gilt seit 1. Jänner 2014; ältere Fassungen sind nicht gelesen.

## Rechtsprechung

Suche nach dem Titel des Gesetzes in Vwgh, Lvwg und Vfgh (Stand des Zwischenspeichers am 30. Dezember 2026):
kein Rechtssatz zu diesem Gesetz gefunden. Kein Rechtssatz ist zitiert.

## Befunde

* **Die Ausnahme schlägt die Feststellung (`kundmachung_schlaegt_feststellung`):** Wird vor Ablauf der Frist auf der
  Amtstafel kundgemacht, dass die Zustellung eines Untersagungsbescheids eingeleitet ist, gilt der Abs 3 nicht, auch
  wenn die Landesregierung vorher feststellt, dass keine Untersagungsgründe entgegenstehen. Das folgt aus dem Wortlaut
  („Dies gilt nicht, wenn …“).
* **Ausbringen ohne Bescheid erst nach drei Monaten:** Wird binnen drei Monaten nichts untersagt, dürfen zugelassene
  GVO unter Einhaltung des § 3 Abs 1 und 2 ausgebracht werden, außer wenn vor Ablauf die Zustellung eines
  Untersagungsbescheids kundgemacht wird; vor dem Fristende nur nach einer Feststellung. Das Modell sagt vor dem Fristende
  `nochNicht`, wenn weder eine Feststellung noch ein Bescheid vorliegt.
* **Die Strafe für eine verspätete Anzeige ist nicht versuchbar (`versuchStrafbar`):** Abs 3 nimmt lit b
  ausdrücklich vom Versuch aus; alle anderen Tatbestände des Abs 1 sind versuchbar.

## Nicht modelliert

* § 3 Abs 1 und 2 (Vorsichtsmaßnahmen, Schutzgebiete): Tatbestand der Ausbringung, nur als Eingabe in den Tatbestand.
* § 4 Abs 2 (Unterlagen der Anzeige) und § 5 Abs 1 und 2 (Erhebung, Untersagungsgründe): Tatsachenfragen.
* § 5a (Verordnung zur Untersagung des Anbaus, 75-Tage-Frist nach Abs 3): keine Rechnung, die Verordnung ist nicht gelesen.
* § 6 bis § 11 (Informationen, Aufträge, Ersatzhaftung, Überprüfung, Wechsel): außer dem Tatbestand des § 14 Abs 2
  keine Frist.
* § 12 Abs 2 und 4 (Höhe der Entschädigung, Entscheidung der Bezirksverwaltungsbehörde): Rechenregel ohne Frist.
* § 14a und § 14b (Umwelthaftung nach dem B-UHG, Strafen bis 3.500, 15.000 und 35.000 Euro): eigene Regelung, nicht
  gelesen.
* § 17 (Strafen für die EU-Kontrollverordnung, bis 3.630 und 7.260 Euro, von der Bezirksverwaltungsbehörde): nicht
  modelliert.
* § 3 Abs 1 und 2 als Voraussetzung der Nutzung in § 5 Abs 3 Satz 1 (Ausbringen unter Einhaltung dieser Bestimmungen):
  Eingabe in den Tatbestand, nicht in `Verfahren`; die Vorsichtsmaßnahmen selbst sind nicht modelliert.
* § 12 Abs 1 (wer Entschädigung bekommt: keine Mitwirkung und keine Zustimmung) und § 14 Abs 4 und 5 (Auskunft,
  Beseitigung): Voraussetzungen, nicht als Eingabe modelliert.
* § 14 Abs 1 Satz 1 und Abs 2 Satz 1 („Sofern die Tat nicht den Tatbestand einer … strafbaren Handlung bildet“): die
  Subsidiarität gegenüber gerichtlichen Straftaten ist nicht modelliert; die Strafrahmen gelten nur, wenn sie nicht greift.
* Die Kundmachungs- und Feststellungsdaten sind Eingaben des Aktes; der Akt kann sie unvollständig zeigen (dann `offen`).
-/

namespace AustrianLawLean.KGtVG.Vorsorge

open AustrianLawLean.Grundlagen
open AustrianLawLean.GentechnikVorsorge.Fristen
open AustrianLawLean.Grundlagen.Fristende (Regel)

/-- Stichtag der hier gelesenen Fassungen von §§ 4, 5 und 14. -/
def fassungAb : Datum := ⟨2018, 2, 21⟩

/-- Stichtag der hier gelesenen Fassung von § 12. -/
def entschaedigungFassungAb : Datum := ⟨2014, 1, 1⟩

/-- Was der Akt über ein Verfahren nach § 5 Abs 2 und 3 zeigt. -/
structure Verfahren where
  /-- Tag des Einlangens der vollständigen Anzeige (Beginn der Frist). -/
  vollstaendig : Datum
  /-- Tag der Feststellung, dass keine Untersagungsgründe entgegenstehen; `none`, wenn es keine gibt. -/
  feststellung : Option Datum
  /-- Tag der Kundmachung auf der Amtstafel, dass die Zustellung des Untersagungsbescheids eingeleitet ist; `none`, wenn keine. -/
  kundmachung : Option Datum
  /-- Ergeht innerhalb der Frist ein Untersagungsbescheid (Abs 2)? `offen`, wenn der Akt es nicht zeigt. -/
  untersagung : Wertung.Wertung
  /-- Liegt eine gentechnikrechtliche Zulassung für die GVO vor? `offen`, wenn der Akt es nicht zeigt. -/
  zulassung : Wertung.Wertung

/-- Ergebnis nach § 5 Abs 3: `erlaubtNachAbs3` heißt, der Abs 3 gibt das Recht zu gleichen Bedingungen wie in § 3;
    `nichtNachAbs3` heißt, dieser Absatz gibt kein Recht (kein Fall oder die Ausnahme greift); `nochNicht` heißt, die
    Frist läuft noch und es ist weder festgestellt noch untersagt. Ein Ergebnis gilt nicht über den Abs 3 hinaus. -/
inductive Ausgang where
  | erlaubtNachAbs3
  | nichtNachAbs3
  | nochNicht
  | offen
  | fruehereFassung
  deriving DecidableEq, Repr

/-- Das Ende der dreimonatigen Frist ab dem Einlangen der vollständigen Anzeige (Lesart: Klemmregel vorwärts). -/
def Verfahren.ende (v : Verfahren) : Datum := Datum.plusMonate v.vollstaendig 3

/-- Das späteste Ende: die Frist endet, wenn ihr Tag frei ist, am nächsten Werktag (Lesart: Regel des Zivilrechts als
    Eingabe der Verschiebung; ebenso möglich ist § 33 Abs 2 AVG, der auch den 24. Dezember freistellt; es zählt das spätere
    der beiden Enden), und bei geklemmtem Monatsende am überlaufenden Tag. -/
def Verfahren.spaet (v : Verfahren) : Datum :=
  let zivil := spaetesEnde Regel.zivilrecht v.ende
    (Datum.ofTag (Datum.toTag v.ende + (v.vollstaendig.tag - v.ende.tag)))
  let avg := AustrianLawLean.Grundlagen.Fristende.fristendeAvg33 v.ende
  if Datum.le avg zivil then zivil else avg

/-- Der Ausgang des Verfahrens am Tag `heute`. Reihenfolge: Zulassung, die Ausnahme der Kundmachung, die Untersagung,
    die Feststellung, dann die Zeit nach der Frist. Eine Feststellung oder Kundmachung vor dem Einlangen der
    vollständigen Anzeige ist ein Widerspruch im Akt: `offen`. -/
def Verfahren.ausgang (v : Verfahren) (heute : Datum) : Ausgang :=
  let kundm : Wertung.Wertung := match v.kundmachung with
    | none => .nein
    | some k => if Datum.lt k v.vollstaendig then .offen
      else if Datum.lt heute k then .nein else vorAblaufCovid v.vollstaendig k v.ende v.spaet
  let fest : Wertung.Wertung := match v.feststellung with
    | none => .nein
    | some f => if Datum.lt f v.vollstaendig then .offen
      else if Datum.lt heute f then .nein else vorAblaufCovid v.vollstaendig f v.ende v.spaet
  let nachFrist : Wertung.Wertung := Wertung.Wertung.nicht (vorAblaufCovid v.vollstaendig heute v.ende v.spaet)
  if Datum.lt v.vollstaendig fassungAb then .fruehereFassung
  else if v.zulassung = .nein then .nichtNachAbs3
  else if kundm = .ja then .nichtNachAbs3
  else if v.zulassung = .offen then .offen
  else if kundm = .offen then .offen
  else if v.untersagung = .ja then .nichtNachAbs3
  else if fest = .ja then .erlaubtNachAbs3
  else if fest = .offen then .offen
  else if v.untersagung = .offen then .offen
  else if nachFrist = .ja then .erlaubtNachAbs3
  else if nachFrist = .nein then .nochNicht
  else .offen

/-- Die Ausnahme (Kundmachung vor Ablauf) schlägt eine Feststellung: ist die Kundmachung vor Ablauf, gibt Abs 3 kein Recht,
    gleich was festgestellt wurde. Gilt für eine vorliegende Zulassung und ein Einlangen nach dem Stichtag. -/
theorem kundmachung_schlaegt_feststellung (v : Verfahren) (heute k : Datum)
    (hf : Datum.lt v.vollstaendig fassungAb = false) (hz : v.zulassung = .ja)
    (hk : v.kundmachung = some k) (hkl : Datum.lt k v.vollstaendig = false)
    (hh : Datum.lt heute k = false) (hkv : vorAblaufCovid v.vollstaendig k v.ende v.spaet = .ja) :
    v.ausgang heute = .nichtNachAbs3 := by
  unfold Verfahren.ausgang
  simp only [hf, hz, hk, hkl, hh, hkv]
  simp

/-! ## Beispiele und Grenzfälle -/

/-- Anzeige am 15. Jänner 2026 für Mitte April: spätestens 15. Jänner, also rechtzeitig. Am 16. Jänner nicht mehr. -/
example : anzeigeRechtzeitig fassungAb ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = .ja := by decide
example : anzeigeRechtzeitig fassungAb ⟨2026, 1, 16⟩ ⟨2026, 4, 15⟩ = .nein := by decide
/-- Vor dem 21. Februar 2018 eingebracht: die frühere Fassung ist nicht gelesen. -/
example : anzeigeRechtzeitig fassungAb ⟨2017, 12, 1⟩ ⟨2018, 3, 1⟩ = .offen := by decide

/-- Vollständige Anzeige am 15. Jänner 2026, Frist bis 15. April 2026. Ohne Bescheid, ohne Feststellung: vor dem Ende
    `nochNicht`, danach `erlaubtNachAbs3`. -/
def beispielVerfahren : Verfahren :=
  { vollstaendig := ⟨2026, 1, 15⟩, feststellung := none, kundmachung := none,
    untersagung := .nein, zulassung := .ja }

example : beispielVerfahren.ausgang ⟨2026, 3, 1⟩ = .nochNicht := by decide
example : beispielVerfahren.ausgang ⟨2026, 4, 16⟩ = .erlaubtNachAbs3 := by decide
example : beispielVerfahren.ausgang ⟨2026, 4, 15⟩ = .nochNicht := by decide
/-- Eine Kundmachung oder Feststellung am letzten Tag liegt vor Ablauf. -/
example : ({ beispielVerfahren with kundmachung := some ⟨2026, 4, 15⟩ }).ausgang ⟨2026, 4, 15⟩ = .nichtNachAbs3 := by
  decide
example : ({ beispielVerfahren with feststellung := some ⟨2026, 4, 15⟩ }).ausgang ⟨2026, 4, 15⟩ = .erlaubtNachAbs3 := by
  decide
/-- 24. Dezember: nach § 33 Abs 2 AVG läuft die Frist bis 28. Dezember, nach der zivilrechtlichen Regel nicht. -/
example : ({ beispielVerfahren with vollstaendig := ⟨2026, 9, 24⟩ }).ausgang ⟨2026, 12, 25⟩ = .offen := by decide
example : ({ beispielVerfahren with vollstaendig := ⟨2026, 9, 24⟩ }).ausgang ⟨2026, 12, 29⟩ = .erlaubtNachAbs3 := by
  decide
/-- Anzeige im April 2020: die Hemmung ist offen, aber längst vorbei. -/
example : ({ beispielVerfahren with vollstaendig := ⟨2020, 4, 1⟩ }).ausgang ⟨2026, 1, 1⟩ = .erlaubtNachAbs3 := by decide

/-- Feststellung vor Fristende: sofort erlaubt. Kundmachung vor Fristende: nicht nach Abs 3, auch mit Feststellung. -/
example : ({ beispielVerfahren with feststellung := some ⟨2026, 3, 1⟩ }).ausgang ⟨2026, 3, 2⟩ = .erlaubtNachAbs3 := by
  decide
example : ({ beispielVerfahren with feststellung := some ⟨2026, 3, 1⟩, kundmachung := some ⟨2026, 3, 2⟩ }).ausgang
    ⟨2026, 3, 3⟩ = .nichtNachAbs3 := by decide

/-- Klemmfall: vollständig am 30. November 2025, die Frist endet frühestens am 28. Februar 2026 (Samstag): an diesem Tag läuft
    sie noch, am 1. März ist es offen. -/
example : ({ beispielVerfahren with vollstaendig := ⟨2025, 11, 30⟩ }).ausgang ⟨2026, 2, 28⟩ = .nochNicht := by decide
example : ({ beispielVerfahren with vollstaendig := ⟨2025, 11, 30⟩ }).ausgang ⟨2026, 3, 1⟩ = .offen := by decide

/-- Endet die Frist am Samstag, 10. April 2027, so endet sie am nächsten Werktag, dem Montag, 12. April. Eine
    Kundmachung am 12. April ist nicht sicher vor Ablauf: `offen`. -/
example : ({ beispielVerfahren with vollstaendig := ⟨2027, 1, 10⟩, kundmachung := some ⟨2027, 4, 12⟩ }).ausgang
    ⟨2027, 4, 13⟩ = .offen := by decide
/-- Eine Feststellung, die am heutigen Tag noch nicht getroffen ist, zählt nicht. -/
example : ({ beispielVerfahren with feststellung := some ⟨2026, 3, 1⟩ }).ausgang ⟨2026, 2, 1⟩ = .nochNicht := by decide

/-- Ohne Zulassung ist Abs 3 nicht anwendbar, egal wie die Frist steht. -/
example : ({ beispielVerfahren with zulassung := .nein }).ausgang ⟨2026, 6, 1⟩ = .nichtNachAbs3 := by decide

/-! ## Strafrahmen (§ 14) -/

/-- Tatbestände des § 14. Abs 1 lit a bis e; Abs 2 mit allen Pflichten der dort genannten Vorschriften zusammen. -/
inductive Tat where
  /-- Abs 1 lit a: GVO entgegen § 3 Abs 1 oder 2 ausbringen. -/
  | ausbringenEntgegenVorsorge
  /-- Abs 1 lit b: die Nutzung nicht drei Monate vorher anzeigen. -/
  | anzeigeNichtDreiMonateVorher
  /-- Abs 1 lit c: Grundstücke entgegen der Untersagung nach § 5 Abs 2 nutzen. -/
  | untersagungMissachtet
  /-- Abs 1 lit d: einen behördlichen Auftrag nach § 8 missachten. -/
  | auftragMissachtet
  /-- Abs 1 lit e: GVO trotz eines behördlichen Verbots nach § 5a ausbringen. -/
  | ausbringenTrotzVerbot
  /-- Abs 2: eine Pflicht nach § 6 lit a, § 7, § 8 Abs 4, § 10 Abs 3 oder § 11 Abs 2 nicht erfüllen. -/
  | nebenpflicht
  deriving DecidableEq, Repr

/-- Die Stufe des Tatbestands: Abs 1 (30 000 Euro) oder Abs 2 (3 630 bzw. 7 260 Euro). -/
def Tat.stufe : Tat → Bool
  | .nebenpflicht => false
  | _ => true

/-- Höchstbetrag der Geldstrafe in Cent für die Tat zum Zeitpunkt `tat` (Fassung ab 21. Februar 2018). Abs 1: 30 000 Euro
    für jeden Tatbestand. Abs 2: 3 630 Euro, mit erschwerenden Umständen oder im Wiederholungsfall 7 260 Euro; ist das
    offen, gibt es keinen einzelnen Höchstbetrag (`none`). Lesart: „bei Vorliegen erschwerender Umstände und im
    Wiederholungsfall“ meint jeden der beiden Fälle. Vor dem Stichtag `none`: frühere Fassung nicht gelesen. -/
def hoechststrafeCent (stichtag : Datum) (t : Tat) (erschwert wiederholt : Wertung.Wertung) : Option Nat :=
  if Datum.le fassungAb stichtag then
    if t.stufe then some 3000000
    else match Wertung.Wertung.oder erschwert wiederholt with
      | .ja => some 726000
      | .nein => some 363000
      | .offen => none
  else none

/-- Der Versuch ist strafbar außer bei Abs 1 lit b und bei Abs 2 (§ 14 Abs 3). -/
def versuchStrafbar : Tat → Bool
  | .anzeigeNichtDreiMonateVorher => false
  | .nebenpflicht => false
  | _ => true

example : versuchStrafbar .anzeigeNichtDreiMonateVorher = false := rfl
example : versuchStrafbar .ausbringenEntgegenVorsorge = true := rfl
example : hoechststrafeCent ⟨2026, 5, 1⟩ .ausbringenEntgegenVorsorge .nein .nein = some 3000000 := by decide
example : hoechststrafeCent ⟨2026, 5, 1⟩ .nebenpflicht .nein .nein = some 363000 := by decide
example : hoechststrafeCent ⟨2026, 5, 1⟩ .nebenpflicht .nein .ja = some 726000 := by decide
example : hoechststrafeCent ⟨2026, 5, 1⟩ .nebenpflicht .offen .nein = none := by decide
example : hoechststrafeCent ⟨2017, 12, 1⟩ .ausbringenEntgegenVorsorge .nein .nein = none := by decide

/-- § 14 Abs 2 nennt zwei Höchstbeträge. Erst erschwerende Umstände oder eine Wiederholung heben den Abs 2 von 3 630 auf
    7 260 Euro; ohne sie bleibt es bei 3 630 Euro. Gilt ab dem Stichtag. -/
theorem erhoehung_nur_mit_erschwerung_oder_wiederholung (tat : Datum) (hs : Datum.le fassungAb tat = true) :
    hoechststrafeCent tat .nebenpflicht .nein .nein = some 363000 ∧
      hoechststrafeCent tat .nebenpflicht .ja .nein = some 726000 ∧
      hoechststrafeCent tat .nebenpflicht .nein .ja = some 726000 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [hoechststrafeCent, Tat.stufe, Wertung.Wertung.oder, hs]

/-! ## Frist zur Geltendmachung (§ 12 Abs 3) -/

/-- Entschädigung (§ 12 Abs 3): Frist ab der ersten Kenntnis. Vor dem 1. Jänner 2014 `offen` (frühere Fassung nicht gelesen). -/
def entschaedigung (regel : Regel) (kenntnis geltend : Datum) (hinderung : Wertung.Wertung) : Wertung.Wertung :=
  entschaedigungRechtzeitig entschaedigungFassungAb regel kenntnis geltend hinderung

example : entschaedigung Regel.zivilrecht ⟨2026, 1, 10⟩ ⟨2026, 3, 9⟩ .nein = .ja := by decide
example : entschaedigung Regel.zivilrecht ⟨2013, 6, 1⟩ ⟨2013, 6, 2⟩ .nein = .offen := by decide

end AustrianLawLean.KGtVG.Vorsorge
