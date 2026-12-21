import AustrianLawLean.AGesVG.Verhuellungsverbot
import AustrianLawLean.VStG.Strafverfahren

/-!
# Geldstrafe bis 150 Euro und Organstrafverfügung (§ 2 Abs 1 Satz 1 und 2 AGesVG, § 50 VStG)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, Anti-Gesichtsverhüllungsgesetz (AGesVG, BGBl. I Nr. 68/2017,
Gesetzesnummer `20009892`): § 2 (`NOR40193539`). Zum Vergleich § 50 Abs 1 VStG (siehe `VStG.Strafverfahren`, dort mit Dokumentnummer).
Der Tatbestand und die Ausnahmen stehen im Modul `Verhuellungsverbot`.

Zitate:
* **§ 2 Abs 1 Satz 1, Rechtsfolge, AGesVG:** „begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 150 Euro zu bestrafen.“
* **§ 2 Abs 1 Satz 2 AGesVG:** „Die Verwaltungsübertretung kann durch Organstrafverfügung gemäß § 50 VStG in der Höhe von bis zu 150 Euro geahndet werden.“
* **§ 50 Abs 1 Satz 1 und 2 VStG (nur zum Vergleich gelesen, so im RIS; nicht gegen den Normtext dieses Moduls geprüft):** ‚Die Behörde kann besonders geschulte Organe der öffentlichen Aufsicht ermächtigen, wegen bestimmter von ihnen dienstlich wahrgenommener oder vor ihnen eingestandener Verwaltungsübertretungen mit Organstrafverfügung Geldstrafen einzuheben. Das oberste Organ kann, soweit die Verwaltungsvorschriften nicht anderes bestimmen, durch Verordnung zur Verfahrensbeschleunigung einzelne Tatbestände von Verwaltungsübertretungen bestimmen, für die durch Organstrafverfügung eine unter Bedachtnahme auf § 19 Abs. 1 im Vorhinein festgesetzte Geldstrafe bis zu 90 Euro eingehoben werden darf.‘

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (VwGH und VfGH, Rechtssätze zu ‚Anti-GesichtsverhüllungsG §2‘; Näheres im Modul `Verhuellungsverbot`). Zur Höhe
der Strafe und zur Organstrafverfügung gibt es in den gelesenen Rechtssätzen:
* **Höchststrafe 150 Euro als milde Sanktion.** VwGH 18. 6. 2020, Ro 2020/01/0006 (ECLI:AT:VWGH:2020:RO2020010006.J06): »Die österreichische Rechtslage ist mit der vom EGMR beurteilten insofern vergleichbar, als in § 2 Abs. 1 AGesVG nur Geldstrafen bis zu maximal EUR 150,-- vorgesehen werden.« Der Rechtssatz bezieht sich auf das Urteil des EGMR S.A.S. gegen Frankreich (EGMR 1. 7. 2014, Nr. 43835/11), das nur so gelesen ist, wie der VwGH es wiedergibt.
* **Ein Fall der Strafhöhe.** VwGH Ro 2020/01/0006 (ECLI:AT:VWGH:2020:RO2020010006.J03): Der Rechtssatz nennt eine verhängte Geldstrafe von 70 Euro mit einer Ersatzfreiheitsstrafe von einem Tag und elf Stunden (Sturmhaube bei einer körperlichen Auseinandersetzung); er beanstandet die Höhe nicht.
* **Organstrafverfügung:** In den abgefragten Rechtssätzen von VwGH und VfGH zu § 2 AGesVG steht dazu nichts; VfGH E4697/2019 (ECLI:AT:VFGH:2021:E4697.2019) nennt in den Normen „VStG §50, §64“, der Rechtssatz selbst behandelt die Organstrafverfügung nicht.

## Spannungen

Keine Abweichung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Gemäß § 50 VStG in der Höhe von bis zu 150 Euro‘ gegen die Grenze von 90 Euro in § 50 Abs 1 Satz 2 VStG (§ 2 Abs 1 Satz 2):** Das AGesVG nennt selbst die Höhe von 150 Euro und die Organstrafverfügung „gemäß § 50 VStG“; § 50 Abs 1 Satz 2 VStG nennt „bis zu 90 Euro“ und den Vorbehalt ‚soweit die Verwaltungsvorschriften nicht anderes bestimmen‘. Das Modell liest den Vorbehalt so, dass das AGesVG die Grenze von 90 Euro für diesen Tatbestand verdrängt; die übrigen Voraussetzungen des § 50 Abs 1 Satz 1 VStG (ermächtigtes Organ, dienstliche Wahrnehmung oder Geständnis) gelten weiter. Das ist eine Lesart ohne Rechtssatz (Annahme 1); der Satz `ueber_vstg_grenze` zeigt den Unterschied: Die allgemeine Funktion des VStG verneint 150 Euro, die des AGesVG bejaht sie. Ob § 50 Abs 1 Satz 2 VStG (‚durch Verordnung bestimmen‘) neben dem Gesetz noch eine Verordnung verlangt, sagt der Text nicht; das Modell prüft es nicht.
* **‚Bis zu 150 Euro‘ (§ 2 Abs 1 Satz 1):** Der Text nennt nur eine Obergrenze. Eine Untergrenze steht nicht im AGesVG; ob das VStG eine allgemeine Mindeststrafe kennt, ist nicht untersucht. Das Modell prüft nur die Obergrenze.
* **‚Kann … geahndet werden‘ (§ 2 Abs 1 Satz 2):** Befugnis, keine Pflicht. Das Modell sagt nur, ob die Organstrafverfügung möglich ist, nicht, dass sie verhängt werden muss.

## Befunde

* **Die Obergrenze gilt beidseitig (`strafe_grenze`):** 150 Euro (15 000 Cent) sind noch zulässig, 150,01 Euro nicht; null Cent liegt im Rahmen, weil der Text keine Untergrenze nennt.
* **Nur bei erfüllten Voraussetzungen (`strafe_nur_bei_verstoss`, `strafe_offen_bei_offenem_verstoss`):** Ohne Verstoß ist die Strafe nach § 2 nicht zulässig; bei offenem Verstoß ist sie offen, es sei denn, der Betrag liegt über 150 Euro (dann feststehend nein).
* **Die Organstrafverfügung liegt nie über dem Strafrahmen (`organstrafverfuegung_unter_strafrahmen`).**
* **Das VStG ist enger als das AGesVG (`ueber_vstg_grenze`, `vstg_grenze_unter_agesvg`):** Was § 50 Abs 1 VStG (bis 90 Euro) zulässt, lässt das AGesVG auch zu; 150 Euro lässt nur das AGesVG zu (Lesart zum Vorbehalt ‚soweit die Verwaltungsvorschriften nicht anderes bestimmen‘).
* **Die Voraussetzungen des § 50 VStG bleiben (`organstrafverfuegung_nur_bei_wahrnehmung_oder_gestaendnis`, `organstrafverfuegung_nur_mit_ermaechtigtem_organ`):** Ohne dienstliche Wahrnehmung oder Geständnis (etwa bei Anzeige eines Privaten) oder ohne ermächtigtes Organ ist sie nicht möglich.
* **Beispiele:** `strafe_beispiele`, `organstrafverfuegung_beispiele`.

**Annahmen:** (1) § 2 Abs 1 Satz 2 verweist „gemäß § 50 VStG“ auf die Organstrafverfügung; das Modell übernimmt aus § 50 Abs 1 Satz 1 VStG die Voraussetzungen, dass ein besonders geschultes, ermächtigtes Organ die Übertretung selbst wahrgenommen hat oder sie vor ihm eingestanden wurde, und nicht den Teil über die Verordnung (siehe die Wortlautfrage zur Grenze von 90 Euro). (2) Fehlt eine dieser Voraussetzungen, ist die Organstrafverfügung nicht möglich; das heißt nicht, dass die Übertretung nicht verfolgt werden kann. (3) Beträge in Cent.

## Nicht modelliert

* Die Zahlungsfrist von zwei Wochen, der Ausschluss von Rechtsmitteln und die Anzeige bei Verweigerung der Zahlung (§ 50 Abs 6 VStG): siehe `VStG.Strafverfahren`.
* Die Strafbemessung im Einzelnen (§ 19 VStG), die Ersatzfreiheitsstrafe (§ 16 VStG) und andere Verfahrensarten (Anonymverfügung, Strafverfügung): nicht untersucht, nur die Obergrenze des § 2 Abs 1 Satz 1 ist modelliert.
* Das Verhältnis zu Strafen nach anderen Gesetzen bei demselben Sachverhalt (§ 22 VStG): siehe `Versammlung` für das Vermummungsverbot nach § 9 VersG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 1 Satz 1 und 2 AGesVG (Geldstrafe bis 150 Euro, Organstrafverfügung nach § 50 VStG), VwGH Ro 2020/01/0006 | `strafe_grenze`, `strafe_nur_bei_verstoss`, `organstrafverfuegung_unter_strafrahmen`, `ueber_vstg_grenze`, `vstg_grenze_unter_agesvg`

namespace AustrianLawLean.AGesVG.Strafe

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Lesarten
open AustrianLawLean.AGesVG.Verhuellungsverbot
open AustrianLawLean.VStG.Strafverfahren (Anzeigegrund)

/-- Höchste Geldstrafe in Cent: „Geldstrafe bis zu 150 Euro“ (§ 2 Abs 1 Satz 1). -/
def hoechststrafeCent : Nat := 15000

/-- Höchster Betrag der Organstrafverfügung in Cent: „in der Höhe von bis zu 150 Euro“ (§ 2 Abs 1 Satz 2). -/
def organstrafverfuegungHoechstCent : Nat := 15000

/-- § 2 Abs 1 Satz 1: Ist eine Geldstrafe in dieser Höhe (Cent) nach § 2 zulässig? Bei einer Verwaltungsübertretung bis zur Obergrenze: ja, darüber nein;
    ohne Verstoß nein; bei offenem Verstoß offen, außer der Betrag liegt über der Obergrenze (dann nein, feststehend schlägt offen). Der Text nennt keine Untergrenze.
    @key p2/abs1/satz1 -/
def geldstrafeZulaessig (e : Ergebnis) (cent : Nat) : Wertung :=
  if cent ≤ hoechststrafeCent then
    match e with
    | .verwaltungsuebertretung => .ja
    | .keinVerstoss => .nein
    | .offen => .offen
  else .nein

/-- Die Zulässigkeit der Geldstrafe über beide Lesarten von Abs 2 (siehe `Verhuellungsverbot.pruefungLesarten`): `ja` oder `nein`, wenn beide gleich ausgehen, sonst `offen`. -/
def geldstrafeW (t : Tat) (lage : Ausnahmegrund → Wertung) (cent : Nat) : Wertung :=
  (pruefungLesarten t lage).sichtVon fun e => geldstrafeZulaessig e cent

/-- § 2 Abs 1 Satz 2 mit § 50 Abs 1 Satz 1 VStG: Ist eine Organstrafverfügung in dieser Höhe (Cent) möglich? Voraussetzungen: dienstliche Wahrnehmung oder Geständnis,
    ermächtigtes Organ, Betrag bis zur Obergrenze, und ein Verstoß (`ja`: möglich, keine Pflicht). Fehlt eine Voraussetzung feststehend: nein; bei offenem Verstoß offen.
    @key p2/abs1/satz2 -/
def organstrafverfuegungMoeglich (e : Ergebnis) (g : Anzeigegrund) (organErmaechtigt : Bool) (cent : Nat) : Wertung :=
  if (g == .dienstlicheWahrnehmung || g == .gestaendnis) && organErmaechtigt && decide (cent ≤ organstrafverfuegungHoechstCent) then
    match e with
    | .verwaltungsuebertretung => .ja
    | .keinVerstoss => .nein
    | .offen => .offen
  else .nein

/-- Euro in Cent (für den Vergleich mit den Beträgen des VStG in Euro). -/
def euroInCent (euro : Nat) : Nat := euro * 100

/-! ## Sätze zur Geldstrafe -/

/-- Grenzfälle der Obergrenze: 0, 15 000 und 15 001 Cent bei einer Verwaltungsübertretung. -/
theorem strafe_grenze :
    geldstrafeZulaessig .verwaltungsuebertretung 0 = .ja ∧ geldstrafeZulaessig .verwaltungsuebertretung 15000 = .ja ∧
    geldstrafeZulaessig .verwaltungsuebertretung 15001 = .nein := by decide

/-- Ohne Verstoß ist keine Geldstrafe nach § 2 zulässig, in jeder Höhe. -/
theorem strafe_nur_bei_verstoss (cent : Nat) : geldstrafeZulaessig .keinVerstoss cent = .nein := by
  unfold geldstrafeZulaessig; split <;> rfl

/-- Bei offenem Verstoß ist die Strafe bis zur Obergrenze offen und darüber feststehend nicht zulässig. -/
theorem strafe_offen_bei_offenem_verstoss (cent : Nat) :
    geldstrafeZulaessig .offen cent = (if cent ≤ hoechststrafeCent then .offen else .nein) := by
  unfold geldstrafeZulaessig; split <;> rfl

/-- Nie über der Obergrenze: Ist eine Geldstrafe zulässig oder offen zulässig, liegt der Betrag nicht über 150 Euro. -/
theorem strafe_nie_ueber_obergrenze (e : Ergebnis) (cent : Nat) (h : geldstrafeZulaessig e cent ≠ .nein) :
    cent ≤ hoechststrafeCent := by
  unfold geldstrafeZulaessig at h
  split at h
  · assumption
  · exact absurd rfl h

/-- Beispiele: Verwaltungsübertretung (VwGH-Fall Sturmhaube, 70 Euro), Überschreitung, kein Verstoß, offen. -/
theorem strafe_beispiele :
    geldstrafeZulaessig .verwaltungsuebertretung 7000 = .ja ∧ geldstrafeZulaessig .verwaltungsuebertretung 20000 = .nein ∧
    geldstrafeZulaessig .keinVerstoss 7000 = .nein ∧ geldstrafeZulaessig .offen 7000 = .offen ∧ geldstrafeZulaessig .offen 20000 = .nein := by decide

/-- Über beide Lesarten: Bei der Kuhmaske (Meinungsäußerung allein) ist die Strafe von 70 Euro nach der ersten Lesart zulässig, nach der zweiten nicht; die Sicht ist offen. -/
theorem strafe_tiermaske_offen :
    let t : Tat := ⟨⟨.staendig, .ja, false⟩, .kleidungOderGegenstand, .ja, false⟩
    let lage : Ausnahmegrund → Wertung := fun g => if g = .freieMeinungsaeusserung then .ja else .nein
    geldstrafeW t lage 7000 = .offen ∧ geldstrafeW t (fun _ => .nein) 7000 = .ja ∧ geldstrafeW t (fun _ => .nein) 15001 = .nein := by decide

/-! ## Sätze zur Organstrafverfügung -/

/-- Ein anderer Anzeigegrund als dienstliche Wahrnehmung oder Geständnis (etwa die Anzeige eines Privaten oder bildverarbeitende Überwachung): keine Organstrafverfügung. -/
theorem organstrafverfuegung_nur_bei_wahrnehmung_oder_gestaendnis (e : Ergebnis) (o : Bool) (cent : Nat) :
    organstrafverfuegungMoeglich e .sonstiges o cent = .nein ∧ organstrafverfuegungMoeglich e .bildverarbeitendeUeberwachung o cent = .nein := by
  unfold organstrafverfuegungMoeglich
  simp

/-- Ohne ermächtigtes Organ: keine Organstrafverfügung. -/
theorem organstrafverfuegung_nur_mit_ermaechtigtem_organ (e : Ergebnis) (g : Anzeigegrund) (cent : Nat) :
    organstrafverfuegungMoeglich e g false cent = .nein := by
  unfold organstrafverfuegungMoeglich
  simp

/-- **Satz:** Die Organstrafverfügung liegt nie über dem Strafrahmen: Wo sie möglich ist, ist die Geldstrafe in dieser Höhe auch nach Satz 1 zulässig. -/
theorem organstrafverfuegung_unter_strafrahmen (e : Ergebnis) (g : Anzeigegrund) (o : Bool) (cent : Nat)
    (h : organstrafverfuegungMoeglich e g o cent = .ja) : geldstrafeZulaessig e cent = .ja := by
  unfold organstrafverfuegungMoeglich at h
  unfold geldstrafeZulaessig
  by_cases hc : cent ≤ organstrafverfuegungHoechstCent
  · have hc' : cent ≤ hoechststrafeCent := hc
    simp only [hc', ite_true]
    cases e <;> first | rfl | (split at h <;> simp at h)
  · simp_all

/-- Grenzfälle: Mit ermächtigtem Organ und dienstlicher Wahrnehmung oder Geständnis bei einer Verwaltungsübertretung: ja bis 15 000 Cent, nein darüber; kein Verstoß nein, offener Verstoß offen. -/
theorem organstrafverfuegung_beispiele :
    organstrafverfuegungMoeglich .verwaltungsuebertretung .dienstlicheWahrnehmung true 15000 = .ja ∧
    organstrafverfuegungMoeglich .verwaltungsuebertretung .gestaendnis true 15000 = .ja ∧
    organstrafverfuegungMoeglich .verwaltungsuebertretung .dienstlicheWahrnehmung true 15001 = .nein ∧
    organstrafverfuegungMoeglich .keinVerstoss .dienstlicheWahrnehmung true 5000 = .nein ∧
    organstrafverfuegungMoeglich .offen .dienstlicheWahrnehmung true 5000 = .offen ∧
    organstrafverfuegungMoeglich .offen .dienstlicheWahrnehmung true 15001 = .nein := by decide

/-! ## Brücke zum VStG (§ 50 Abs 1) -/

/-- **Satz (Brücke zu `VStG.Strafverfahren`):** Was die allgemeine Regel des § 50 Abs 1 VStG (bis 90 Euro, dienstliche Wahrnehmung oder Geständnis, ermächtigtes Organ) zulässt, lässt das AGesVG bei
    einer Verwaltungsübertretung auch zu. -/
theorem vstg_grenze_unter_agesvg (g : Anzeigegrund) (d o : Bool) (euro : Nat)
    (h : VStG.Strafverfahren.organstrafverfuegungMoeglich g d o euro = true) :
    organstrafverfuegungMoeglich .verwaltungsuebertretung g o (euroInCent euro) = .ja := by
  unfold VStG.Strafverfahren.organstrafverfuegungMoeglich at h
  unfold organstrafverfuegungMoeglich euroInCent organstrafverfuegungHoechstCent
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨_, ho⟩, he⟩, hg⟩ := h
  have : euro * 100 ≤ 15000 := by omega
  simp [hg, ho, this]

/-- Die 150 Euro des AGesVG gehen über die 90 Euro des VStG: Die allgemeine Funktion verneint 150 Euro, die des AGesVG bejaht sie (Lesart zu ‚soweit die Verwaltungsvorschriften
    nicht anderes bestimmen‘); 91 bis 150 Euro liegen dazwischen. -/
theorem ueber_vstg_grenze :
    VStG.Strafverfahren.organstrafverfuegungMoeglich .dienstlicheWahrnehmung true true 150 = false ∧
    VStG.Strafverfahren.organstrafverfuegungMoeglich .dienstlicheWahrnehmung true true 91 = false ∧
    VStG.Strafverfahren.organstrafverfuegungMoeglich .dienstlicheWahrnehmung true true 90 = true ∧
    organstrafverfuegungMoeglich .verwaltungsuebertretung .dienstlicheWahrnehmung true (euroInCent 150) = .ja ∧
    organstrafverfuegungMoeglich .verwaltungsuebertretung .dienstlicheWahrnehmung true (euroInCent 91) = .ja ∧
    organstrafverfuegungMoeglich .verwaltungsuebertretung .dienstlicheWahrnehmung true (euroInCent 151) = .nein := by decide

end AustrianLawLean.AGesVG.Strafe
