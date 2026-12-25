import AustrianLawLean.StudHG.Heimbetrieb
import AustrianLawLean.StudHG.Ausnahmen

/-!
# Studentenheim: Vertragsinhalt, Heimstatut, Betriebspflicht und Vergabe (§§ 5, 9, 11, 15 StudHG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Studentenheimgesetz (StudHG, BGBl. Nr. 291/1986,
Gesetzesnummer `10009618`, zuletzt geändert durch BGBl. I Nr. 15/2019): § 5 (`NOR40212075`), § 9 (`NOR40212080`), § 11
(`NOR40212082`), § 15 (`NOR40212086`), alle ab 1. 9. 2019.

Zitate:
* **§ 5 Abs 1 und 2 StudHG:** „Die Benützung von Heimplätzen ist durch schriftlichen Vertrag (Benützungsvertrag) zwischen
  Studentenheimbetreiber und Studierendem zu regeln.“ und „Der Benützungsvertrag hat Angaben über den Heimplatz, den
  Vertragszeitraum, die Möglichkeit der Vertragsverlängerung, die Kündigungsfristen, die Höhe des Entgelts, die
  Zahlungsmodalitäten, die Kaution, die Kautionszinsen sowie die Schlichtungsklausel zu enthalten.“
* **§ 5 Abs 3 StudHG:** „Das Heimstatut ist Bestandteil des Benützungsvertrages. Es ist dem Benützungsvertrag zumindest in
  elektronischer Form beizulegen.“
* **§ 9 Abs 1 Satz 1 StudHG:** „Studentenheime, deren Errichtung oder Generalsanierung zu mehr als der Hälfte des
  Gesamtaufwandes durch Subventionen einer oder mehrerer Gebietskörperschaften gefördert wird oder wurde, dürfen nur als
  Studentenheime Verwendung finden und keinen anderen Zwecken mit Ausnahme der Fälle des § 10 Abs. 1 zugeführt werden.“
* **§ 9 Abs 1 Satz 2 und 3 StudHG:** „Die kurzfristige Vergabe von während des Studentenheimjahres freigewordenen Heimplätzen
  auch an andere als in § 4 genannte Personen ist zulässig. Die fallweise Verwendung von Gemeinschaftseinrichtungen auch für
  religiöse, kulturelle, sportliche sowie andere gesellschaftliche Veranstaltungen von Nichtheimbewohnern ist zulässig.“
* **§ 9 Abs 2 und 3 StudHG:** „Stellt ein Studentenheimbetreiber den Betrieb eines Studentenheimes, das mit Mitteln des Bundes
  gefördert wurde, ein, um es einer anderen Verwendung zuzuführen, so hat er unter Bedachtnahme auf die widmungsgemäße Dauer der
  Verwendung der Mittel und auf eine allfällige Wertminderung durch Abnutzung diese Förderungsmittel zurückzuzahlen.“ und
  „Betriebsschließungen, die zur Instandhaltung oder Renovierung eines Studentenheimes notwendig sind, bleiben von dieser
  Regelung unberührt.“
* **§ 11 Abs 1 StudHG** (Auszug): „Heimplätze in Studentenheimen, die durch Mittel des Bundes gefördert werden oder wurden, sind
  – sofern die Förderung sozialen Zwecken dient – vom Studentenheimbetreiber auf der Grundlage seines Widmungszwecks unter
  besonderer Bedachtnahme auf die soziale Bedürftigkeit zu vergeben. Bei der Vergabe ist auch auf den Studienerfolg und auf die
  Entfernung vom Studienort Rücksicht zu nehmen. […] Bezieher von Schülerbeihilfe nach dem Schülerbeihilfengesetz 1983,
  BGBl. Nr. 455, in der jeweils geltenden Fassung und Bezieher von Studienbeihilfe nach dem Studienförderungsgesetz 1992,
  BGBl. Nr. 305, in der jeweils geltenden Fassung sind vor anderen Studierenden aufzunehmen, sofern ihre Aufnahme dem
  Widmungszweck des Studentenheimbetreibers entspricht und auf Grund der Entfernung des Heimatwohnortes ein Wohnbedürfnis
  besteht.“
* **§ 15 Abs 1 StudHG:** „Für jedes Studentenheim ist vom Studentenheimbetreiber im Einvernehmen mit der Heimvertretung, sofern
  eine solche eingerichtet ist, ein Heimstatut zu erlassen und auf der Website des Studentenheimbetreibers zu veröffentlichen.
  Stimmt die Heimvertretung dem Heimstatut oder der Änderung des Heimstatuts nicht zu, ist der Schlichter (§ 18) damit zu
  befassen. Kommt trotz Vermittlung durch den Schlichter keine Einigung zustande, kann der Studentenheimbetreiber das Heimstatut
  auch ohne Einvernehmen mit der Heimvertretung erlassen.“
* **§ 15 Abs 3 StudHG:** „Das Heimstatut gilt für unbestimmte Zeit. Allfällige Änderungen des Heimstatuts bedürfen der
  Einvernehmensherstellung mit der Heimvertretung. Bei Nichteinigung ist gemäß Abs. 1 vorzugehen. Sie werden, sofern nicht der
  Studentenheimbetreiber und die Heimvertretung einen früheren Zeitpunkt vereinbaren, mit Beginn des übernächsten
  Studentenheimjahres wirksam. Eine Änderung des Heimstatuts ist den Heimbewohnern vom Studentenheimbetreiber rechtzeitig vor
  Vertragsverlängerung zur Kenntnis zu bringen.“
* **§ 15 Abs 4 StudHG:** „Betreibt ein Studentenheimbetreiber mehrere Studentenheime, kann für diese ein gemeinsames Heimstatut
  verfasst werden. Das Zustimmungsrecht wird in diesem Fall vom Sprecher der Heimvertretungen, sofern ein solcher gewählt ist,
  andernfalls von einem dazu von den Vorsitzenden der betreffenden Heimvertretungen bevollmächtigten Vertreter ausgeübt.
  Zusätzlich können heimspezifische Regelungen und Angaben in einem Anhang zum gemeinsamen Heimstatut festgehalten werden.“

## Geltungsbeginn

§ 21 Abs 4 StudHG setzt die Fassung der BGBl. I Nr. 15/2019 mit dem 1. September 2019 in Kraft, ohne Übergangsbestimmung. Die
Vorfassungen unterscheiden sich: § 5 (`NOR12128397`) regelte bis 31. 8. 2019 auch die Vertragsdauer und verlangte weniger
Angaben (keine Verlängerungsmöglichkeit, Zahlungsmodalitäten, Kautionszinsen); § 9 (`NOR12121594`) nannte „durch Subventionen
einer Gebietskörperschaft gefördert werden“ (nicht auch früher gefördert und nicht mehrere) und § 11 (`NOR12128401`) kannte die
Voraussetzung des sozialen Förderzwecks nicht. § 15 alt (`NOR12128403`) verlangte weniger Inhalte. Die Funktionen mit `…Am`
geben für Stichtage vor dem 1. September 2019 `none` bzw. `offen`. Der Stichtag ist der Tag der jeweiligen Handlung.

Funktionen ohne `…Am` setzen voraus, dass die beurteilte Handlung ab dem 1. September 2019 liegt.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "StudHG"` (Justiz 1 Treffer, RS0133964 zu § 12; VwGH, VfGH, LVwG je 0). Zu den
hier modellierten Bestimmungen wurde keine Entscheidung gefunden.

## Lesarten

* **Kirchliche Betreiber (§ 20):** `verwendungNachParagraph9`, `vorzuziehen`, `ruhenDerHauptpflichten` und `platzPflicht`
  setzen voraus, dass § 20 nicht eingreift (`Schlichtung.giltUneingeschraenkt`).
* **Fehlende Angaben (§ 5 Abs 2) und Formmangel (Abs 1):** Das Gesetz nennt keine Rechtsfolge. Das Modell listet nur, was fehlt;
  es sagt nicht, dass der Vertrag unwirksam ist.
* **Mehr als die Hälfte (§ 9 Abs 1):** Gemessen wird die Summe der Subventionen am Gesamtaufwand der Errichtung oder der
  Generalsanierung; genau die Hälfte genügt nicht. Der Aufwand ist der des jeweiligen Vorhabens.
* **Vorrang (§ 11 Abs 1):** Die Vorzugsregel gilt, wenn das Heim bundesgefördert ist, die Förderung sozialen Zwecken dient, der
  Beihilfebezug vorliegt, die Aufnahme dem Widmungszweck entspricht und das Wohnbedürfnis auf der Entfernung beruht. Sie ordnet
  nur das Verhältnis zu Studierenden ohne diesen Vorrang; unter zwei Vorrangigen oder zwei Übrigen entscheidet sie nichts
  (`offen`). Dass sie nur bundesgeförderte Heime betrifft, ist Lesart (Zusammenhang mit Satz 1); nach der Gegenlesart gilt
  sie in jedem Heim.
* **Vermittlung (§ 15 Abs 1):** Der Betreiber darf erst ohne Einvernehmen erlassen, wenn die Heimvertretung nicht zugestimmt
  hat, der Schlichter befasst wurde und trotz Vermittlung keine Einigung zustande kam.
* **Früherer Zeitpunkt (§ 15 Abs 3):** Eine Vereinbarung zwischen Betreiber und Heimvertretung kann nur vorziehen; ein
  vereinbarter späterer Tag ist vom Text nicht erfasst (`none`).
* **Ohne Heimvertretung (§ 15 Abs 1 und 3):** Das Einvernehmen ist nur herzustellen, „sofern eine solche eingerichtet ist“; das
  wird auch auf Änderungen (Abs 3) bezogen.

## Befunde

* Eine Förderung von genau der Hälfte des Aufwandes begründet keine Betriebspflicht (`betriebspflicht_grenze`).
* Ohne sozialen Förderzweck gibt § 11 Abs 1 keinen Vorrang für Beihilfenbezieher (`vorrang_ohne_sozialzweck`, ausgewiesen).
* Der Betreiber kann die Zustimmung der Heimvertretung nicht allein übergehen: ohne Befassung des Schlichters ist kein
  Alleinerlass möglich (`statut_ohne_schlichter_nicht_allein`).

## Nicht modelliert

* § 9 Abs 2: die Höhe der Rückzahlung (Bedachtnahme auf Verwendungsdauer und Wertminderung ist Ermessen).
* § 11 Abs 1 Satz 3 (Kriterien im Heimstatut und auf der Website), soziale Bedürftigkeit und Studienerfolg (Wertungen), Abs 2
  (Glaubhaftmachung beim Vorschlagsrecht Dritter).
* § 15 Abs 1 Satz 1: die Veröffentlichung auf der Website.
* § 15 Abs 2 Z 3, 7 und 9 inhaltlich (welche Regeln die Benützung und die Zahlung treffen müssen); ob eine Kenntnisgabe
  „rechtzeitig“ ist (Abs 3 letzter Satz, Wertung).
* § 17 (Datenverarbeitung), § 17b (Investitionsförderungsplan).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 9, 11, 15 StudHG | `betriebspflicht_grenze`, `vorrang_ohne_sozialzweck` (ausgewiesen), `statut_ohne_schlichter_nicht_allein`

namespace AustrianLawLean.StudHG.Statut

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StudHG.Ausnahmen (inFassung)

/-! ## Inhalt und Form des Benützungsvertrags (§ 5) -/

/-- Die neun Angaben, die der Vertrag nach § 5 Abs 2 enthalten muss. -/
inductive Vertragsangabe where
  | heimplatz
  | vertragszeitraum
  | verlaengerung
  | kuendigungsfristen
  | entgelthoehe
  | zahlungsmodalitaeten
  | kaution
  | kautionszinsen
  | schlichtungsklausel
  deriving DecidableEq, Repr

/-- Die Angaben des § 5 Abs 2 in der Reihenfolge des Gesetzes. -/
def alleVertragsangaben : List Vertragsangabe :=
  [.heimplatz, .vertragszeitraum, .verlaengerung, .kuendigungsfristen, .entgelthoehe, .zahlungsmodalitaeten, .kaution,
    .kautionszinsen, .schlichtungsklausel]

/-- § 5 Abs 2: Die Angaben, die in einem Vertrag fehlen. -/
def fehlendeAngaben (enthalten : List Vertragsangabe) : List Vertragsangabe :=
  alleVertragsangaben.filter (fun a => !enthalten.contains a)

/-- Ein Vertrag mit allen Angaben hat keine Lücke, einer ohne Kautionszinsen genau diese. -/
theorem fehlende_beispiele :
    fehlendeAngaben alleVertragsangaben = [] ∧
    fehlendeAngaben (alleVertragsangaben.filter (· != .kautionszinsen)) = [.kautionszinsen] ∧
    (fehlendeAngaben []).length = 9 := by decide

/-- § 5 Abs 1 und 3: Schriftform und Beilage des Heimstatuts. `beigelegtElektronischOderPapier`: das Statut liegt mindestens
    elektronisch bei. -/
def formUndBeilageErfuellt (schriftlich beigelegtElektronischOderPapier : Bool) : Bool :=
  schriftlich && beigelegtElektronischOderPapier

/-- Beide Seiten: mündlich genügt nicht, ohne Statut genügt nicht. -/
theorem form_beispiele_studhg :
    formUndBeilageErfuellt true true = true ∧ formUndBeilageErfuellt false true = false ∧
    formUndBeilageErfuellt true false = false := by decide

/-- § 5 Abs 2 und 3 in der heutigen Fassung ab 1. 9. 2019; davor `none`. -/
def fehlendeAngabenAm (stichtag : Datum) (enthalten : List Vertragsangabe) : Option (List Vertragsangabe) :=
  if inFassung stichtag then some (fehlendeAngaben enthalten) else none

/-- Grenztag. -/
theorem fehlende_stichtag :
    fehlendeAngabenAm ⟨2019, 8, 31⟩ [] = none ∧
    (fehlendeAngabenAm ⟨2019, 9, 1⟩ []).map List.length = some 9 := by decide

/-! ## Betriebspflicht (§ 9) -/

/-- § 9 Abs 1 Satz 1: Die Betriebspflicht trifft Heime, deren Errichtung oder Generalsanierung zu mehr als der Hälfte des
    Gesamtaufwandes durch Subventionen gefördert wird oder wurde (Beträge in Cent, Summe aller Gebietskörperschaften). -/
def betriebspflicht (subventionen gesamtaufwand : Nat) : Bool := gesamtaufwand < 2 * subventionen

/-- Grenze: Bei 1 000 000,00 € Aufwand begründen 500 000,00 € keine Pflicht, 500 000,01 € schon. -/
theorem betriebspflicht_grenze :
    betriebspflicht 50000000 100000000 = false ∧ betriebspflicht 50000001 100000000 = true := by decide

/-- **Satz:** Mehr Förderung nimmt die Betriebspflicht nicht. -/
theorem betriebspflicht_monoton (s s' a : Nat) (h : s ≤ s') (hp : betriebspflicht s a = true) :
    betriebspflicht s' a = true := by
  simp only [betriebspflicht, decide_eq_true_eq] at hp ⊢
  omega

/-- Verwendung eines unter § 9 fallenden Heims. -/
inductive Verwendung where
  /-- Studentenheim. -/
  | studentenheim
  /-- Beherbergungsbetrieb nach § 10 Abs 1 in der lehrveranstaltungsfreien Zeit. -/
  | beherbergungLehrveranstaltungsfrei
  /-- Kurzfristige Vergabe eines während des Studentenheimjahres freigewordenen Platzes an andere. -/
  | kurzfristigAnAndere
  /-- Fallweise Veranstaltung von Nichtheimbewohnern in Gemeinschaftseinrichtungen. -/
  | veranstaltungFallweise
  /-- Schließung für ‚notwendige‘ Instandhaltungsarbeiten (§ 9 Abs 3); die Notwendigkeit ist vorausgesetzt. -/
  | schliessungInstandhaltung
  /-- Jede andere Verwendung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 9 Abs 1 und 3: Ist die Verwendung eines der Betriebspflicht unterliegenden Heims zulässig? -/
def verwendungZulaessig : Verwendung → Bool
  | .andere => false
  | _ => true

/-- § 9 Abs 1: Ohne Betriebspflicht beschränkt § 9 die Verwendung nicht; mit ihr nur die genannten Verwendungen. -/
def verwendungNachParagraph9 (subventionen gesamtaufwand : Nat) (v : Verwendung) : Bool :=
  !betriebspflicht subventionen gesamtaufwand || verwendungZulaessig v

/-- Beide Seiten: Büronutzung scheidet bei Förderung über der Hälfte aus, bei der Hälfte nicht (nach § 9). -/
theorem verwendung_beispiele_studhg :
    verwendungNachParagraph9 60 100 .andere = false ∧ verwendungNachParagraph9 50 100 .andere = true ∧
    verwendungNachParagraph9 60 100 .kurzfristigAnAndere = true ∧ verwendungNachParagraph9 60 100 .schliessungInstandhaltung = true := by
  decide

/-- § 9 Abs 2: Rückzahlung der Bundesmittel, wenn der Betrieb eines mit Bundesmitteln geförderten Heims eingestellt wird, um es
    anders zu verwenden. Die Höhe regelt das Modell nicht. -/
def rueckzahlungDemGrundeNach (bundesgefoerdert einstellungFuerAndereVerwendung : Bool) : Bool :=
  bundesgefoerdert && einstellungFuerAndereVerwendung

/-- Beide Seiten. -/
theorem rueckzahlung_beispiele_studhg :
    rueckzahlungDemGrundeNach true true = true ∧ rueckzahlungDemGrundeNach true false = false ∧
    rueckzahlungDemGrundeNach false true = false := by decide

/-! ## Vergabe: Vorrang (§ 11 Abs 1) -/

/-- Die Voraussetzungen des Vorrangs für Beihilfenbezieher. -/
structure Bewerbung where
  /-- Bezieher von Schülerbeihilfe (SchBG 1983) oder Studienbeihilfe (StudFG 1992). -/
  beihilfe : Bool
  /-- Die Aufnahme entspricht dem Widmungszweck des Betreibers. -/
  widmungsgemaess : Wertung
  /-- Auf Grund der Entfernung des Heimatwohnortes besteht ein Wohnbedürfnis. -/
  wohnbeduerfnis : Wertung
  deriving Repr

/-- Hat die Bewerbung den Vorrang des § 11 Abs 1? -/
def vorrangig (b : Bewerbung) : Wertung :=
  Wertung.und (Wertung.ofBool b.beihilfe) (Wertung.und b.widmungsgemaess b.wohnbeduerfnis)

/-- § 11 Abs 1: Ist `a` vor `b` aufzunehmen? Nur in bundesgeförderten Heimen mit sozialem Förderzweck und nur gegenüber
    Bewerbungen ohne Vorrang. `ja`: a geht vor; sonst bleibt es offen (die Regel entscheidet dann nicht). -/
def vorzuziehen (bundesgefoerdert sozialerZweck : Bool) (a b : Bewerbung) : Wertung :=
  if bundesgefoerdert && sozialerZweck then
    match vorrangig a, vorrangig b with
    | .ja, .nein => .ja
    | _, _ => .offen
  else .offen

/-- **Satz:** Ohne sozialen Förderzweck ordnet § 11 Abs 1 keinen Vorrang an. Ausgewiesen. -/
theorem vorrang_ohne_sozialzweck (g : Bool) (a b : Bewerbung) : vorzuziehen g false a b = .offen := by
  cases g <;> rfl

/-- **Satz:** Niemand geht vor, der selbst den Vorrang nicht hat: Ohne Beihilfebezug ergibt die Regel nie `ja`. -/
theorem ohne_beihilfe_kein_vorrang (f s : Bool) (w h : Wertung) (b : Bewerbung) :
    vorzuziehen f s ⟨false, w, h⟩ b ≠ .ja := by
  cases f <;> cases s <;> cases w <;> cases h <;> simp [vorzuziehen, vorrangig, Wertung.und, Wertung.ofBool]

/-- Beispiel: Beihilfenbezieher mit Wohnbedürfnis vor einer Bewerbung ohne Beihilfe; zwei Beihilfenbezieher bleiben unter sich
    offen; ein Bezieher ohne Wohnbedürfnis hat keinen Vorrang. -/
theorem vorrang_beispiele_studhg :
    vorzuziehen true true ⟨true, .ja, .ja⟩ ⟨false, .ja, .ja⟩ = .ja ∧
    vorzuziehen true true ⟨true, .ja, .ja⟩ ⟨true, .ja, .ja⟩ = .offen ∧
    vorzuziehen true true ⟨true, .ja, .nein⟩ ⟨false, .ja, .ja⟩ = .offen := by decide

/-- § 11 Abs 1 in der heutigen Fassung ab 1. 9. 2019; davor `offen`. -/
def vorzuziehenAm (stichtag : Datum) (bundesgefoerdert sozialerZweck : Bool) (a b : Bewerbung) : Wertung :=
  if inFassung stichtag then vorzuziehen bundesgefoerdert sozialerZweck a b else .offen

/-- Grenztag. -/
theorem vorrang_stichtag :
    vorzuziehenAm ⟨2019, 8, 31⟩ true true ⟨true, .ja, .ja⟩ ⟨false, .ja, .ja⟩ = .offen ∧
    vorzuziehenAm ⟨2019, 9, 1⟩ true true ⟨true, .ja, .ja⟩ ⟨false, .ja, .ja⟩ = .ja := by decide

/-! ## Erlassung des Heimstatuts (§ 15 Abs 1 und 4) -/

/-- Was der Betreiber mit dem Entwurf (oder der Änderung) tun kann. -/
inductive Statutstand where
  /-- Keine Heimvertretung oder Zustimmung: Das Statut kann erlassen werden. -/
  | erlassbar
  /-- Die Heimvertretung stimmt nicht zu: Der Schlichter ist zu befassen. -/
  | schlichterZuBefassen
  /-- Trotz Vermittlung keine Einigung: Der Betreiber kann auch ohne Einvernehmen erlassen. -/
  | alleinErlassbar
  /-- Der Schlichter hat vermittelt, eine Einigung steht noch aus oder ist offen. -/
  | vermittlungLaeuft
  deriving DecidableEq, Repr

/-- § 15 Abs 1: Stand der Erlassung. `einigungTrotzVermittlung`: `ja` Einigung erreicht, `nein` Vermittlung gescheitert,
    `offen` noch nicht abgeschlossen. -/
def statutErlassung (heimvertretung zustimmung schlichterBefasst : Bool) (einigungTrotzVermittlung : Wertung) : Statutstand :=
  if !heimvertretung || zustimmung then .erlassbar
  else if !schlichterBefasst then .schlichterZuBefassen
  else match einigungTrotzVermittlung with
    | .ja => .erlassbar
    | .nein => .alleinErlassbar
    | .offen => .vermittlungLaeuft

/-- **Satz (§ 15 Abs 1):** Ohne Befassung des Schlichters kann der Betreiber nicht allein erlassen. -/
theorem statut_ohne_schlichter_nicht_allein (h z : Bool) (e : Wertung) : statutErlassung h z false e ≠ .alleinErlassbar := by
  cases h <;> cases z <;> cases e <;> simp [statutErlassung]

/-- Alle Ausgänge. -/
theorem statut_beispiele :
    statutErlassung false false false .offen = .erlassbar ∧ statutErlassung true true false .offen = .erlassbar ∧
    statutErlassung true false false .offen = .schlichterZuBefassen ∧
    statutErlassung true false true .nein = .alleinErlassbar ∧ statutErlassung true false true .offen = .vermittlungLaeuft ∧
    statutErlassung true false true .ja = .erlassbar := by decide

/-- Wer beim gemeinsamen Heimstatut mehrerer Heime das Zustimmungsrecht ausübt (§ 15 Abs 4). -/
inductive Zustimmungsorgan where
  | sprecher
  | bevollmaechtigterVertreter
  deriving DecidableEq, Repr

/-- § 15 Abs 4 Satz 2. -/
def zustimmungsorgan (sprecherGewaehlt : Bool) : Zustimmungsorgan :=
  if sprecherGewaehlt then .sprecher else .bevollmaechtigterVertreter

/-- Beide Fälle. -/
theorem zustimmungsorgan_beispiele :
    zustimmungsorgan true = .sprecher ∧ zustimmungsorgan false = .bevollmaechtigterVertreter := by decide

/-! ## Inhalt des Heimstatuts (§ 15 Abs 2) -/

/-- Die neun Ziffern des § 15 Abs 2. -/
inductive Statutinhalt where
  | betreiberUndWidmung
  | heimverwaltung
  | benuetzung
  | vergabe
  | raeumlichkeiten
  | andereVorschriften
  | gemeinschaftsraeumeUndVeranstaltungen
  | studentenheimjahrUndSemesterende
  | zahlung
  deriving DecidableEq, Repr

/-- Die Ziffern 1 bis 9 in der Reihenfolge des Gesetzes. -/
def alleStatutinhalte : List Statutinhalt :=
  [.betreiberUndWidmung, .heimverwaltung, .benuetzung, .vergabe, .raeumlichkeiten, .andereVorschriften,
    .gemeinschaftsraeumeUndVeranstaltungen, .studentenheimjahrUndSemesterende, .zahlung]

/-- § 15 Abs 2: Was im Statut fehlt. -/
def fehlendeStatutinhalte (enthalten : List Statutinhalt) : List Statutinhalt :=
  alleStatutinhalte.filter (fun a => !enthalten.contains a)

/-- Vollständig oder ohne Z 8 (Studentenheimjahr und Semesterende). -/
theorem statutinhalt_beispiele :
    fehlendeStatutinhalte alleStatutinhalte = [] ∧
    fehlendeStatutinhalte (alleStatutinhalte.filter (· != .studentenheimjahrUndSemesterende))
      = [.studentenheimjahrUndSemesterende] := by decide

/-! ## Wirksamkeit von Änderungen (§ 15 Abs 3) -/

/-- § 15 Abs 3 Satz 4: Tag, an dem eine Änderung wirkt: ohne Vereinbarung der Beginn des übernächsten Studentenheimjahres (siehe
    `StudHG.Heimbetrieb.aenderungWirksam`), mit Vereinbarung von Betreiber und Heimvertretung ein früherer Tag. Ein späterer
    vereinbarter Tag ist nicht geregelt (`none`). `vereinbart` setzt eine eingerichtete Heimvertretung
    voraus; ob rückwirkend vereinbart werden kann, prüft das Modell nicht. -/
def aenderungWirksamAb (laufendesJahrBeginn : Datum) (vereinbart : Option Datum) : Option Datum :=
  match vereinbart with
  | none => some (Heimbetrieb.aenderungWirksam laufendesJahrBeginn)
  | some t => if Datum.le t (Heimbetrieb.aenderungWirksam laufendesJahrBeginn) then some t else none

/-- **Satz:** Eine vereinbarte Wirksamkeit liegt nie nach dem gesetzlichen Tag. -/
theorem aenderung_nie_spaeter (b t : Datum) (v : Option Datum) (h : aenderungWirksamAb b v = some t) :
    Datum.le t (Heimbetrieb.aenderungWirksam b) = true := by
  cases v with
  | none =>
    simp only [aenderungWirksamAb, Option.some.injEq] at h
    subst h
    simp [Datum.le]
  | some w =>
    simp only [aenderungWirksamAb] at h
    split at h
    · simp only [Option.some.injEq] at h
      subst h
      assumption
    · cases h

/-- Beispiel: Im Jahr ab 1. 9. 2026 gilt ohne Vereinbarung der 1. 9. 2028; vereinbart 1. 9. 2027 gilt dieser; ein Tag nach dem
    1. 9. 2028 ist nicht geregelt. -/
theorem aenderung_beispiele_studhg :
    aenderungWirksamAb ⟨2026, 9, 1⟩ none = some ⟨2028, 9, 1⟩ ∧
    aenderungWirksamAb ⟨2026, 9, 1⟩ (some ⟨2027, 9, 1⟩) = some ⟨2027, 9, 1⟩ ∧
    aenderungWirksamAb ⟨2026, 9, 1⟩ (some ⟨2028, 9, 2⟩) = none := by decide

end AustrianLawLean.StudHG.Statut
