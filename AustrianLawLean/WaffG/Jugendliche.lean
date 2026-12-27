import AustrianLawLean.WaffG.Dokumente

/-!
# Darf ein Jugendlicher eine Waffe haben? (§§ 10, 11 WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 10 (`NOR12066047`) in Kraft ab 1. Juli 1997. § 11 (`NOR40271899`) in Kraft ab 28. April 2026.

Herangezogen: § 45 (`NOR40271945`) und § 34 (`NOR40271915`).

* **Verbot:** Unter 18 darf niemand Waffen, Munition oder Knallpatronen besitzen.
* **Ausnahme:** Ab 16 kann die Behörde auf Antrag des gesetzlichen Vertreters Gewehre der Kategorie C und minderwirksame Waffen (§ 45) für Jagd oder Sport bewilligen. Der Jugendliche muss verlässlich und reif genug sein.
* **Ausbildung:** In einer anerkannten Lehre gilt das Verbot nicht, soweit die Ausbildung Waffen oder Munition braucht. Knallpatronen nennt die Ausnahme nicht.
* **Verträge**, die gegen das Verbot verstoßen, sind nichtig.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 10 und 11 WaffG.

* **LVwG Tirol LVwG-2023/26/0072-4** (`ECLI:AT:LVWGTI:2023:LVwG.2023.26.0072.4`): Ein Fünfzehnjähriger hatte eine Druckluftfederpistole im Schrank seines Zimmers. Das Gericht bestätigte die Geldstrafe von 50 Euro.
* **VwGH 2008/03/0127** (Dokumentnummer `JWR_2008030127_20090923X03`): Verboten ist es, »Waffen bzw Munition Jugendlichen (§ 11 WaffG)« zu überlassen. Wer sie jemandem gibt, der sie besitzen darf, macht sich nicht strafbar.
* **VwGH 2009/03/0051** (Dokumentnummer `JWR_2009030051_20120620X02`): Der Vater, der seinen zwölfjährigen Sohn schießen lässt, gilt selbst als nicht verlässlich.
* **LVwG Niederösterreich LVwG-AV-1243/001-2025** (Dokumentnummer `LVWGR_NI_20260226_LVwG_AV_1243_001_2025_01`): »Es ist dem Waffenrecht fremd, einen Bedarf von Waffen für andere Personen geltend zu machen«. Ein Vater bekommt für den Sport seiner Tochter keine zusätzlichen Plätze auf seiner Waffenbesitzkarte.
* **VwGH Ra 2022/03/0220** (`ECLI:AT:VWGH:2023:RA2022030220.L01`), zu § 10: Verneint die Behörde den Bedarf für einen Waffenpass, muss sie noch prüfen, ob sie ihn nach Ermessen ausstellt (§ 21 Abs 2). Zu Jugendlichen sagt die Entscheidung nichts.

## Befunde

* **Auch Pfefferspray und Luftdruckgewehr sind unter 18 verboten** (`waffg_unter_18`). Das Einverständnis der Eltern ändert daran nichts.
* **Für Pfefferspray gibt es keine Ausnahme** (`waffg_ausnahme_ab_16`): § 11 Abs 2 lässt nur Schusswaffen der Kategorie C und Waffen nach § 45 zu.
* **Schützenvereinigung** (`waffg_schuetzenvereinigung`): Wer dafür eine Bewilligung hat, darf die Waffe nur beim Ausrücken und bei den Übungen dafür haben.
* **Die Eltern verwahren** (`waffg_verwahrung_jugendliche`): Mit einer Ausnahme nach Abs 2 trägt der gesetzliche Vertreter die Verantwortung für die sichere Verwahrung.

## Auslegung

* **Munition und Knallpatronen:** § 11 Abs 1 verbietet auch sie, Abs 2 nennt bei der Ausnahme aber nur Waffen. Ob eine Bewilligung für das Gewehr die passende Munition mitdeckt, ist nicht geregelt. Das Modell antwortet `offen`, ebenso bei Knallpatronen.
* **Kategorie C ab 16:** § 34 Abs 1 zählt die Ausnahme nach § 11 Abs 2 nicht unter den Berechtigungen auf. Nach dem Ausschussbericht 2025 (AB 204 BlgNR XXVIII. GP, zu § 35) können junge Menschen ab 16 ‚bereits aufgrund der geltenden Regelung in § 11 Abs. 2 eine Ausnahmegenehmigung‘ beantragen. Das Modell nimmt deshalb an, dass die Bewilligung genügt.
* **Kann bewilligen:** Auch wenn alles erfüllt ist, entscheidet die Behörde nach Ermessen. `Antrag.darfBewilligen` sagt, ob sie darf, nicht ob sie muss.
* **Nichtige Verträge:** Abs 4 stellt nur auf die Ausnahme nach Abs 2 ab. Ein Geschäft für die Ausbildung (Abs 3) verstößt aber gar nicht gegen Abs 1 und ist deshalb im Modell gültig.
* **Schießstätte:** Auf genehmigten Schießstätten gilt das Verbot für Schusswaffen nicht; siehe `WaffG.SportschuetzeUndSchiessstaette`.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung ab 28. April 2026 wieder. Neu sind seither die Ausnahme für Waffen nach § 45 und die Pflicht des gesetzlichen Vertreters, die Waffe zu verwahren.

## Nicht modelliert

* Was minderwirksam ist (§ 45) und wer sonst Schusswaffen der Kategorie C besitzen darf (§§ 33 bis 34).
* Ausnahmen für bestimmte Personen (§ 47), etwa für Dienstwaffen und für Beschäftigte im Waffengewerbe.
* Die Strafen (§§ 50, 51), auch für den, der die Waffe überlässt; siehe `WaffG.Strafen`.
* Welche Strafe einem Menschen unter 18 droht; dafür gelten auch die Regeln des Verwaltungsstrafrechts für Jugendliche.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 11 WaffG, LVwG Tirol 2023/26/0072-4, VwGH 2008/03/0127, 2009/03/0051, Ra 2022/03/0220 | `waffg_unter_18`, `waffg_ausnahme_ab_16`, `waffg_schuetzenvereinigung`, `waffg_antrag`, `waffg_kauf_nichtig`, `waffg_verwahrung_jugendliche`, `waffg_ab_18_nie`, `waffg_verbot_wie_dokumente`

namespace AustrianLawLean.WaffG.Jugendliche

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Kategorien (Kategorie)

/-- Was jemand besitzen will. -/
inductive Sache where
  | schusswaffe (kategorie : Kategorie)
  /-- Minderwirksame Waffe nach § 45, etwa Luftdruckgewehr unter 6 mm oder Schusswaffe von vor 1871. -/
  | minderwirksam
  /-- Andere Waffe, etwa Pfefferspray oder Dolch. -/
  | andereWaffe
  /-- Munition. `fuerErlaubteWaffe`: für eine Waffe der Kategorie C oder nach § 45. Kugeln für ein Luftdruckgewehr sind keine Munition. -/
  | munition (fuerErlaubteWaffe : Bool)
  | knallpatrone
  /-- Keine Waffe, etwa ein Küchenmesser. -/
  | keineWaffe
  deriving DecidableEq, Repr

/-- § 11 Abs 1: Fällt die Sache unter das Verbot? -/
def Sache.erfasst : Sache → Bool
  | .keineWaffe => false
  | _ => true

/-- § 11 Abs 2: Kann die Behörde dafür eine Ausnahme bewilligen? Der Satz nennt nur Waffen. Für Munition zu einer erlaubten Waffe und für Knallpatronen ist es offen. -/
def Sache.ausnahmefaehig : Sache → Wertung
  | .schusswaffe k => ofBool (k == .c)
  | .minderwirksam => ja
  | .munition fuerErlaubteWaffe => if fuerErlaubteWaffe then offen else nein
  | .knallpatrone => offen
  | .andereWaffe => nein
  | .keineWaffe => nein

/-- § 11 Abs 3: Kann die Sache in der Ausbildung erlaubt sein? Der Satz nennt Waffen und Munition, keine Knallpatronen. -/
def Sache.inAusbildungFrei : Sache → Bool
  | .knallpatrone => false
  | _ => true

/-- Wofür der Jugendliche die Ausnahme will. -/
inductive Zweck where
  | jagd
  | sport
  /-- Mitglied einer traditionellen Schützenvereinigung (§ 11 Abs 5). -/
  | schuetzenvereinigung
  | anderer
  deriving DecidableEq, Repr

/-- § 11 Abs 2 und 5: Ist das ein jagdlicher oder sportlicher Zweck?
    * @key p11/abs5 -/
def Zweck.zulaessig : Zweck → Bool
  | .anderer => false
  | _ => true

/-- Antrag auf eine Ausnahme. -/
structure Antrag where
  alter : Nat
  vomGesetzlichenVertreter : Bool
  zweck : Zweck
  verlaesslich : Wertung
  /-- Reif genug, die Gefahr zu verstehen und sich danach zu verhalten. -/
  reif : Wertung
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 1: Liegen die Voraussetzungen vor? Auch dann „kann“ die Behörde bewilligen, sie muss nicht.
    * @key p11/abs2/satz1 -/
def Antrag.voraussetzungen (a : Antrag) (s : Sache) : Wertung :=
  und (ofBool (decide (16 ≤ a.alter) && a.vomGesetzlichenVertreter && a.zweck.zulaessig)) (und s.ausnahmefaehig (und a.verlaesslich a.reif))

/-- § 10: Darf die Behörde beim Ermessen auf private Interessen Rücksicht nehmen? Nur, wenn der Schutz vor Waffengefahren dadurch nicht unverhältnismäßig leidet.
    * @key p10 -/
def privateInteressenZaehlen (schutzLeidetUnverhaeltnismaessig : Wertung) : Wertung := nicht schutzLeidetUnverhaeltnismaessig

/-- §§ 10, 11 Abs 2: Darf die Behörde die Ausnahme bewilligen? -/
def Antrag.darfBewilligen (a : Antrag) (s : Sache) (schutzLeidet : Wertung) : Wertung := und (a.voraussetzungen s) (privateInteressenZaehlen schutzLeidet)

/-- Wobei ein Mitglied einer Schützenvereinigung die Waffe verwendet. -/
inductive Anlass where
  /-- Ausrücken zu einem Fest oder einer Feier. -/
  | ausruecken
  /-- Übung, die dafür nötig ist. -/
  | uebung
  | sonstiger
  deriving DecidableEq, Repr

/-- § 11 Abs 5: Deckt die Bewilligung diesen Anlass? Nur bei Schützenvereinigungen ist sie beschränkt (§ 34 Abs 2 Z 3).
    * @key p11/abs5 -/
def Zweck.deckt : Zweck → Anlass → Bool
  | .schuetzenvereinigung, .sonstiger => false
  | .anderer, _ => false
  | _, _ => true

/-- Ein junger Mensch und eine Sache. -/
structure Fall where
  alter : Nat
  sache : Sache
  /-- Bewilligte Ausnahme: für welchen Zweck, falls es eine gibt. -/
  bewilligt : Option Zweck
  anlass : Anlass
  /-- In der Lehre oder einer anerkannten Ausbildung und dort nötig, etwa als Büchsenmacherlehrling (Abs 3). -/
  fuerAusbildungNoetig : Bool
  deriving DecidableEq, Repr

/-- § 11 Abs 2 und 5: Deckt die Bewilligung den Besitz? -/
def Fall.bewilligungDeckt (f : Fall) : Wertung :=
  match f.bewilligt with
  | none => nein
  | some z => und (ofBool (decide (16 ≤ f.alter) && z.deckt f.anlass)) f.sache.ausnahmefaehig

/-- § 11 Abs 1 bis 3 und 5: Ist der Besitz verboten?
    * @key p11/abs1
    * @key p11/abs3 -/
def Fall.verboten (f : Fall) : Wertung := und (ofBool (decide (f.alter < 18) && f.sache.erfasst && !(f.fuerAusbildungNoetig && f.sache.inAusbildungFrei))) (nicht f.bewilligungDeckt)

/-- § 11 Abs 4: Ist ein Kauf oder anderes Geschäft nichtig, das ihm die Sache verschafft?
    * @key p11/abs4 -/
def Fall.geschaeftNichtig (f : Fall) : Wertung := f.verboten

/-- Wer für die sichere Verwahrung verantwortlich ist. -/
inductive Verantwortlich where
  | gesetzlicherVertreter
  /-- Der Besitzer selbst nach der allgemeinen Regel (§ 15). -/
  | besitzer
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 2: Wer muss die Waffe sicher verwahren?
    * @key p11/abs2/satz2 -/
def verwahrung (ausnahmeNachAbs2 : Bool) (alter : Nat) : Verantwortlich :=
  if ausnahmeNachAbs2 && decide (alter < 18) then .gesetzlicherVertreter else .besitzer

/-- 17 Jahre, Luftdruckgewehr, keine Bewilligung. -/
def siebzehnMitLuftdruckgewehr : Fall := { alter := 17, sache := .minderwirksam, bewilligt := none, anlass := .sonstiger, fuerAusbildungNoetig := false }

/-- Antrag der Eltern für den Schießsport, alles erfüllt. -/
def antragSport : Antrag := { alter := 16, vomGesetzlichenVertreter := true, zweck := .sport, verlaesslich := ja, reif := ja }

/-- Befund: Unter 18 ist auch Pfefferspray, ein Luftdruckgewehr und eine Knallpatrone verboten. Ein Küchenmesser nicht. Ab 18 gilt das Verbot nicht mehr. -/
theorem waffg_unter_18 :
    siebzehnMitLuftdruckgewehr.verboten = ja ∧ { siebzehnMitLuftdruckgewehr with sache := .andereWaffe }.verboten = ja ∧ { siebzehnMitLuftdruckgewehr with sache := .knallpatrone }.verboten = ja ∧
    { siebzehnMitLuftdruckgewehr with sache := .munition false }.verboten = ja ∧ { siebzehnMitLuftdruckgewehr with sache := .keineWaffe }.verboten = nein ∧ { siebzehnMitLuftdruckgewehr with alter := 18 }.verboten = nein := by
  decide

/-- Befund: Mit Bewilligung geht es ab 16, aber nur für Kategorie C und Waffen nach § 45. Für Pfefferspray gibt es keine Ausnahme. -/
theorem waffg_ausnahme_ab_16 :
    { siebzehnMitLuftdruckgewehr with bewilligt := some .sport }.verboten = nein ∧ { siebzehnMitLuftdruckgewehr with bewilligt := some .sport, alter := 16 }.verboten = nein ∧
    { siebzehnMitLuftdruckgewehr with bewilligt := some .sport, alter := 15 }.verboten = ja ∧ { siebzehnMitLuftdruckgewehr with bewilligt := some .jagd, sache := .schusswaffe .c }.verboten = nein ∧
    { siebzehnMitLuftdruckgewehr with bewilligt := some .sport, sache := .schusswaffe .b }.verboten = ja ∧ { siebzehnMitLuftdruckgewehr with bewilligt := some .sport, sache := .andereWaffe }.verboten = ja ∧
    { siebzehnMitLuftdruckgewehr with bewilligt := some .sport, sache := .munition true }.verboten = offen ∧ { siebzehnMitLuftdruckgewehr with bewilligt := some .sport, sache := .munition false }.verboten = ja ∧
    { siebzehnMitLuftdruckgewehr with bewilligt := some .schuetzenvereinigung, anlass := .ausruecken, sache := .knallpatrone }.verboten = offen ∧ { siebzehnMitLuftdruckgewehr with bewilligt := some .anderer }.verboten = ja := by
  decide

/-- Befund: Wer für eine Schützenvereinigung ausrückt, darf die Waffe nur dabei und bei den Übungen dafür haben. -/
theorem waffg_schuetzenvereinigung :
    { siebzehnMitLuftdruckgewehr with bewilligt := some .schuetzenvereinigung, sache := .schusswaffe .c, anlass := .ausruecken }.verboten = nein ∧
    { siebzehnMitLuftdruckgewehr with bewilligt := some .schuetzenvereinigung, sache := .schusswaffe .c, anlass := .uebung }.verboten = nein ∧
    { siebzehnMitLuftdruckgewehr with bewilligt := some .schuetzenvereinigung, sache := .schusswaffe .c }.verboten = ja := by
  decide

/-- Befund: Die Eltern stellen den Antrag. Es braucht Jagd, Sport oder Schützenvereinigung, dazu Verlässlichkeit und Reife. Bei zu großer Gefahr darf die Behörde nicht bewilligen. -/
theorem waffg_antrag :
    antragSport.darfBewilligen .minderwirksam nein = ja ∧ { antragSport with alter := 15 }.darfBewilligen .minderwirksam nein = nein ∧ { antragSport with vomGesetzlichenVertreter := false }.darfBewilligen .minderwirksam nein = nein ∧
    { antragSport with zweck := .anderer }.darfBewilligen .minderwirksam nein = nein ∧ { antragSport with zweck := .schuetzenvereinigung }.darfBewilligen (.schusswaffe .c) nein = ja ∧ { antragSport with reif := nein }.darfBewilligen .minderwirksam nein = nein ∧
    { antragSport with verlaesslich := nein }.darfBewilligen .minderwirksam nein = nein ∧ antragSport.darfBewilligen .minderwirksam ja = nein ∧ antragSport.darfBewilligen .andereWaffe nein = nein ∧ antragSport.darfBewilligen .keineWaffe nein = nein := by
  decide

/-- Befund: Ein verbotener Kauf ist nichtig. In der Lehre gilt das Verbot nicht, soweit die Ausbildung Waffen oder Munition braucht. Knallpatronen bleiben auch dort verboten. -/
theorem waffg_kauf_nichtig :
    siebzehnMitLuftdruckgewehr.geschaeftNichtig = ja ∧ { siebzehnMitLuftdruckgewehr with bewilligt := some .sport }.geschaeftNichtig = nein ∧ { siebzehnMitLuftdruckgewehr with fuerAusbildungNoetig := true }.geschaeftNichtig = nein ∧
    { siebzehnMitLuftdruckgewehr with fuerAusbildungNoetig := true, sache := .munition false }.geschaeftNichtig = nein ∧ { siebzehnMitLuftdruckgewehr with fuerAusbildungNoetig := true, sache := .knallpatrone }.geschaeftNichtig = ja := by
  decide

/-- Mit einer Ausnahme nach Abs 2 verwahrt bis 18 der gesetzliche Vertreter. -/
theorem waffg_verwahrung_jugendliche :
    verwahrung true 17 = .gesetzlicherVertreter ∧ verwahrung true 18 = .besitzer ∧ verwahrung false 17 = .besitzer := by
  decide

/-- Ab 18 verbietet § 11 nichts mehr. -/
theorem waffg_ab_18_nie (f : Fall) (h : 18 ≤ f.alter) : f.verboten = nein := by
  have h1 : ¬ f.alter < 18 := by omega
  simp [Fall.verboten, h1, ofBool, und]

/-- Für Schusswaffen rechnet das Modell wie `Dokumente.besitzVerboten`. -/
theorem waffg_verbot_wie_dokumente (alter : Nat) (k : Kategorie) (bewilligung ausbildung : Bool) :
    ({ alter := alter, sache := .schusswaffe k, bewilligt := if bewilligung then some .sport else none, anlass := .sonstiger, fuerAusbildungNoetig := ausbildung } : Fall).verboten = ofBool (Dokumente.besitzVerboten alter k bewilligung ausbildung) := by
  by_cases h1 : alter < 18 <;> by_cases h2 : 16 ≤ alter <;> cases bewilligung <;> cases ausbildung <;> cases k <;>
    simp [Fall.verboten, Fall.bewilligungDeckt, Dokumente.besitzVerboten, Sache.erfasst, Sache.inAusbildungFrei, Sache.ausnahmefaehig, Zweck.deckt, h1, h2, ofBool, und, nicht] <;> decide

end AustrianLawLean.WaffG.Jugendliche
