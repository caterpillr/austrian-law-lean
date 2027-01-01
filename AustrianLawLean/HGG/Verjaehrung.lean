import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Heeresgebühren: Übergenuss, Härteausgleich und Verjährung (§§ 55, 56, 56a HGG 2001)

Fassung: RIS, Gesamtfassung zum 24. Dezember 2026, CC BY 4.0. Heeresgebührengesetz 2001 (HGG 2001), BGBl. I Nr. 31/2001,
Gesetzesnummer `20001214`: § 55 (`NOR40218296`), § 56 (`NOR40262485`), § 56a (`NOR40218299`).

## Geltungsbeginn

§ 56a gilt seit 1. 12. 2019 (§ 60 Abs 2t, BGBl. I Nr. 102/2019). Vorher stand die Verjährung der Rückforderung in § 55
Abs 4 (außer Kraft mit Ablauf des 30. November 2019, § 60 Abs 4g) mit demselben Inhalt wie § 56a Abs 2 bis 4; eine
Verjährung des Anspruchs auf Leistungen enthielt das Gesetz nicht. § 56 Abs 4 und 5 gelten seit 1. 9. 2024 (§ 60 Abs 2x).

Zitate:
* **§ 55 Abs 1 (Satz 1):** „Zu Unrecht empfangene Beträge (Übergenüsse) sind, soweit sie nicht im guten Glauben empfangen
  worden sind, dem Bund zu ersetzen.“
* **§ 56 Abs 1 (Satz 2) und Abs 3:** „Ein Rechtsanspruch auf einen solchen Ausgleich besteht nicht.“ „Der Ausgleich darf
  unter Einrechnung einer bereits auf Grund des 2. bis 7. Hauptstückes dieses Bundesgesetzes gebührenden Leistung das
  jeweils vorgesehene Ausmaß dieser Leistung nicht überschreiten.“
* **§ 56a Abs 1:** „Der Anspruch auf Leistungen verjährt, wenn er nicht innerhalb von drei Jahren geltend gemacht wird,
  nachdem die anspruchsbegründende Leistung erbracht worden oder der anspruchsbegründende Tatbestand entstanden ist.“
* **§ 56a Abs 3:** „Was trotz Verjährung geleistet worden ist, kann nicht zurückgefordert werden.“

Lesarten:
1. Die drei Jahre enden rechnerisch am gleich bezeichneten Tag drei Jahre später; ob das Ende an einem freien Tag auf den
   nächsten Werktag rückt (§ 33 Abs 2 AVG, Art 5 EuFrÜb oder gar nicht), ist nicht entschieden: Zwischen dem rechnerischen und
   dem spätesten verschobenen Tag ist die Antwort `offen` (`hgg_verjaehrung_wochenende`).
2. Tage der Hemmung (§ 56a Abs 4 mit ABGB) verlängern die Frist um dieselbe Zahl von Tagen vor der Verschiebung.
3. Ansprüche aus Zeiten vor dem 1. 12. 2019: Das Gesetz enthält dafür keine Übergangsregel; das Modell antwortet `offen`.
4. § 56 Abs 4 und 5 (seit 1. 9. 2024): Der Text nennt keinen Stichtag; das Modell nimmt den Tag des Antrags und antwortet davor
   `nein` (Annahme).

## Rechtsprechung

Abgefragt auf der RIS-Webseite (24. 12. 2026): VwGH, Norm HGG 2001 § 55 (29 Treffer, 13 Geschäftszahlen; Rechtssätze zu
sechs davon gelesen), § 56a (0 Treffer).

* **VwGH 27. 1. 2009, 2005/11/0138** (ECLI:AT:VWGH:2009:2005110138.X02): »HGG 2001 und HGG 1992 sehen lediglich die Verjährung
  des Rechts auf Rückforderung von zu Unrecht empfangenen Leistungen (Übergenüssen) vor« (zur Fassung vor 2019).
* **VwGH 20. 5. 2008, 2006/11/0124** (ECLI:AT:VWGH:2008:2006110124.X01): Beim Erstattungsbetrag des § 6 Abs 4 kommt es auf den
  guten Glauben nicht an; siehe `HGG.Besoldung.erstattung`.

## Befunde

* Vor dem 1. 12. 2019 regelte das HGG nur die Verjährung der Rückforderung (VwGH 2005/11/0138; das Modell rechnet sie,
  `rueckforderung_vor_2019`); ob ein früher
  entstandener Anspruch auf Leistungen verjährt ist, lässt das Modell offen (`anspruch_vor_2019_offen`).
* Ein Härteausgleich kommt für Übergenüsse nicht in Betracht (`kein_ausgleich_bei_uebergenuss`) und hebt nie über das vorgesehene
  Ausmaß hinaus (`haerte_hoechstens_ausmass`).

## Nicht modelliert

* Wann jemand in gutem Glauben ist (§ 55 Abs 1) und was eine besondere Härte ist (§ 55 Abs 3, § 56 Abs 2): Wertungen.
* Abzug und Vollstreckung nach dem VVG (§ 55 Abs 2 Satz 1 und 4 bis 8), der Vorrang vor anderen Forderungen.
* Die gesetzlichen Unterbrechungen von Fristen während der Pandemie 2020; sie wären Teil der gehemmten Tage.
* Die Hemmungs- und Unterbrechungsgründe des ABGB selbst (§ 56a Abs 4); das Modell nimmt die gehemmten Tage als Eingabe.
* Die Unterbrechung der Verjährung (etwa durch Anerkenntnis, § 1497 ABGB): Die Frist beginnt dann neu; wer das hat, gibt den
  neuen Beginn ein.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55, 56, 56a HGG 2001 | `rueckforderung_vor_2019`, `verjaehrung_grenzen`, `haerte_hoechstens_ausmass`

namespace AustrianLawLean.HGG.Verjaehrung

open Grundlagen Grundlagen.Datum Grundlagen.Wertung Grundlagen.Fristende

/-! ## § 55: Übergenuss -/

/-- § 55 Abs 1: Ersatzpflicht für zu Unrecht empfangene Beträge, soweit sie nicht in gutem Glauben empfangen wurden.
    @key 20001214/p55/abs1 -/
def ersatzpflichtig (zuUnrecht : Bool) (guterGlaube : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool zuUnrecht) guterGlaube.nicht

/-- § 55 Abs 3 Satz 2: Ein Verzicht setzt eine besondere Härte oder unverhältnismäßige Kosten voraus und steht im Ermessen.
    @key 20001214/p55/abs3/satz2
    @nicht-modelliert 20001214/p55/abs3/satz3: Anmerkung des RIS zur Aufhebung von Abs 4. -/
def verzichtMoeglich (haerte unverhaeltnismaessigeKosten : Wertung) : Wertung := Wertung.oder haerte unverhaeltnismaessigeKosten

/-- § 55 Abs 3 Satz 1: „Aus berücksichtigungswürdigen Gründen kann die Rückzahlung gestundet werden.“ Ohne solche Gründe `nein`, sonst `offen`
    (Ermessen), nie `ja`.
    @key 20001214/p55/abs3/satz1 -/
def stundungMoeglich (beruecksichtigungswuerdig : Wertung) : Wertung :=
  match beruecksichtigungswuerdig with
  | .nein => .nein
  | _ => .offen

/-- § 55 Abs 2 Satz 2: Bei der Hereinbringung durch Abzug „können Raten festgesetzt werden“ (Ermessen): nie `ja`, und kein Verbot außerhalb
    des Abzugs (`offen`).
    @key 20001214/p55/abs2/satz2
    @nicht-modelliert 20001214/p55/abs2/satz1: Abzug von laufenden Beträgen ohne eigene Rechnung.
    @nicht-modelliert 20001214/p55/abs2/satz3-8: Rücksicht auf die wirtschaftlichen Verhältnisse bei der Ratenhöhe (Wertung), Ersatz, Vollstreckung nach dem VVG, Bescheid und Vorrang. -/
def ratenMoeglich : Wertung := .offen

/-- Wer in gutem Glauben empfangen hat, ersetzt nie; wer nicht zu Unrecht empfangen hat, auch nicht. -/
theorem guter_glaube_schuetzt (z : Bool) (g : Wertung) :
    ersatzpflichtig z .ja = .nein ∧ ersatzpflichtig false g = .nein ∧ ersatzpflichtig true .offen = .offen := by
  cases z <;> cases g <;> decide

example : ersatzpflichtig true .ja = .nein := (guter_glaube_schuetzt true .ja).1

/-! ## § 56: Härteausgleich -/

/-- § 56 Abs 3: höchstmöglicher Ausgleich: das vorgesehene Ausmaß abzüglich des Gebührenden.
    @key 20001214/p56/abs3 -/
def ausgleichHoechstens (vorgesehenesAusmass gebuehrend : Nat) : Nat := vorgesehenesAusmass - gebuehrend

/-- § 56 Abs 1 und 2: Ein Ausgleich kommt in Betracht bei einer besonderen Härte, nie bei Übergenüssen; er ist Ermessen, kein
    Rechtsanspruch.
    @key 20001214/p56/abs1
    @key 20001214/p56/abs2 -/
def ausgleichMoeglich (uebergenuss : Bool) (besondereHaerte : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!uebergenuss)) besondereHaerte

/-- § 56 Abs 4 und 5: Ausgleich für Härten beim Kinderbetreuungsgeld oder Familienzeitbonus, wenn die Zeit des Präsenz- oder
    Ausbildungsdienstes nicht zählt; `nurWegenWehrdienst` (der Nachteil entsteht nur dadurch) ist glaubhaft zu machen; seit
    1. 9. 2024. Abs 5 nennt diesen Fall mit „insbesondere“: Trifft er nicht zu, kann eine andere Härte nach Abs 4 vorliegen, also
    `offen`, nie `nein`. `ja` heißt: Ein Ausgleich kommt in Betracht (Ermessen, kein Rechtsanspruch).
    Annahme (Lesart 4): Maßgeblich für den 1. 9. 2024 ist der Tag des Antrags; davor `nein`.
    @key 20001214/p56/abs4
    @key 20001214/p56/abs5 -/
def ausgleichFamilie (antragstag : Datum) (nurWegenWehrdienst : Wertung) : Wertung :=
  if lt antragstag ⟨2024, 9, 1⟩ then .nein else Wertung.oder nurWegenWehrdienst .offen

/-- Ohne berücksichtigungswürdige Gründe keine Stundung, mit ihnen Ermessen. -/
theorem stundung_ermessen : stundungMoeglich .nein = .nein ∧ stundungMoeglich .ja = .offen ∧ stundungMoeglich .offen = .offen ∧
    ratenMoeglich = .offen := by decide

theorem haerte_hoechstens_ausmass (a g : Nat) : ausgleichHoechstens a g + g ≤ max a g := by
  unfold ausgleichHoechstens; omega

example : ausgleichHoechstens 100000 30000 + 30000 ≤ max 100000 30000 := haerte_hoechstens_ausmass 100000 30000

theorem haerte_beispiele :
    ausgleichHoechstens 100000 60000 = 40000 ∧ ausgleichHoechstens 100000 100000 = 0 ∧
    ausgleichMoeglich true .ja = .nein ∧ ausgleichMoeglich false .offen = .offen ∧
    ausgleichFamilie ⟨2024, 8, 31⟩ .ja = .nein ∧ ausgleichFamilie ⟨2024, 9, 1⟩ .ja = .ja ∧
    ausgleichFamilie ⟨2024, 9, 1⟩ .nein = .offen ∧ ausgleichFamilie ⟨2024, 9, 1⟩ .offen = .offen := by decide

/-! ## § 56a: Verjährung -/

/-- Beginn des § 56a (§ 60 Abs 2t). -/
def beginn56a : Datum := ⟨2019, 12, 1⟩

/-- § 56a Abs 1, 2 und 4: letzter Tag der Geltendmachung, drei Jahre nach dem Beginn, um `gehemmt` Tage verlängert
    (Lesart 2).
    @key 20001214/p56a/abs1
    @key 20001214/p56a/abs2
    @key 20001214/p56a/abs4 -/
def fristEnde (beginn : Datum) (gehemmt : Nat) : Ende :=
  let rechnerisch := plusTage (plusJahre beginn 3) gehemmt
  Ende.aus rechnerisch.toTag (endeAvgOderArt5 rechnerisch).spaet

/-- § 56a Abs 1: Ist der Anspruch auf eine Leistung am Tag `geltend` noch nicht verjährt? `stichtag`: Tag der Leistung oder des
    Entstehens. Vor dem 1. 12. 2019 `offen` (Lesart 3).
    @key 20001214/p56a/abs1 -/
def anspruchRechtzeitig (stichtag geltend : Datum) (gehemmt : Nat) : Wertung :=
  if lt stichtag beginn56a then .offen else (fristEnde stichtag gehemmt).rechtzeitig geltend.toTag

/-- § 56a Abs 2 (früher § 55 Abs 4): Rückforderung eines Übergenusses drei Jahre ab Auszahlung; derselbe Wortlaut galt vorher,
    daher ohne Stichtag.
    @key 20001214/p56a/abs2 -/
def rueckforderungRechtzeitig (auszahlung geltend : Datum) (gehemmt : Nat) : Wertung :=
  if lt auszahlung ⟨2000, 1, 1⟩ then .offen else (fristEnde auszahlung gehemmt).rechtzeitig geltend.toTag

/-- § 56a Abs 3: Was trotz Verjährung geleistet wurde, ist nicht zurückzufordern (`some false`). Sonst sagt Abs 3 nichts.
    @key 20001214/p56a/abs3 -/
def zurueckforderbar (geleistet verjaehrt : Bool) : Option Bool := if geleistet && verjaehrt then some false else none

theorem verjaehrt_geleistet : zurueckforderbar true true = some false ∧ zurueckforderbar true false = none := by decide

theorem anspruch_vor_2019_offen : anspruchRechtzeitig ⟨2019, 11, 30⟩ ⟨2019, 12, 1⟩ 0 = .offen := by decide

theorem rueckforderung_vor_2019 : rueckforderungRechtzeitig ⟨2018, 3, 1⟩ ⟨2021, 3, 1⟩ 0 = .ja ∧
    rueckforderungRechtzeitig ⟨2018, 3, 1⟩ ⟨2021, 3, 3⟩ 0 = .nein := by decide

/-- Leistung am 3. 5. 2027: letzter Tag Freitag, 3. 5. 2030; mit zehn gehemmten Tagen Montag, 13. 5. 2030. -/
theorem verjaehrung_grenzen :
    anspruchRechtzeitig ⟨2027, 5, 3⟩ ⟨2030, 5, 3⟩ 0 = .ja ∧ anspruchRechtzeitig ⟨2027, 5, 3⟩ ⟨2030, 5, 4⟩ 0 = .nein ∧
    anspruchRechtzeitig ⟨2027, 5, 3⟩ ⟨2030, 5, 13⟩ 10 = .ja ∧ anspruchRechtzeitig ⟨2027, 5, 3⟩ ⟨2030, 5, 14⟩ 10 = .nein := by
  decide

/-- § 56a Abs 1 und 2, Lesart 1: Auszahlung am 4. 5. 2027, rechnerisches Ende Samstag, 4. 5. 2030: an diesem Tag rechtzeitig,
    am Montag, 6. 5., offen, am Dienstag, 7. 5., verjährt. -/
theorem hgg_verjaehrung_wochenende :
    rueckforderungRechtzeitig ⟨2027, 5, 4⟩ ⟨2030, 5, 4⟩ 0 = .ja ∧
    rueckforderungRechtzeitig ⟨2027, 5, 4⟩ ⟨2030, 5, 6⟩ 0 = .offen ∧
    rueckforderungRechtzeitig ⟨2027, 5, 4⟩ ⟨2030, 5, 7⟩ 0 = .nein ∧
    anspruchRechtzeitig ⟨2027, 5, 4⟩ ⟨2030, 5, 6⟩ 0 = .offen := by decide

/-- § 56 Abs 1: Bei Übergenüssen kommt ein Härteausgleich nie in Betracht. -/
theorem kein_ausgleich_bei_uebergenuss (w : Wertung) : ausgleichMoeglich true w = .nein := by
  cases w <;> rfl

example : ausgleichMoeglich true .ja = .nein := kein_ausgleich_bei_uebergenuss .ja

end AustrianLawLean.HGG.Verjaehrung
