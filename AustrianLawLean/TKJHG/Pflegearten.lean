import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Tiroler Kinder- und Jugendhilfegesetz (TKJHG): Öffentliche Pflegeverhältnisse (§§ 23 bis 30)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 27. Dezember 2026. Gesetzesnummer 20000550. Dokumentnummern: § 23 `LTI40035487`, § 25
`LTI40035489`, § 26 `LTI40035490`, § 28 `LTI40035492` (ab 20. 12. 2013), § 29 `LTI40038087` (ab 30. 12. 2015), § 24
`LTI40045541`, § 27 `LTI40045542`, § 30 `LTI40045543` (ab 1. 2. 2021), § 45 `LTI40045551`, § 46 `LTI40045552`; zum Vergleich
§ 45 `LTI40035509` (Stand 1. 1. 2016) und `LTI40042065` (Stand 1. 1. 2020). Quelle: Rechtsinformationssystem des Bundes (RIS),
CC BY 4.0.

## Wortlaut

§ 25: „Für die Begründung eines öffentlichen Pflegeverhältnisses, ausgenommen ein Pflegeverhältnis nach § 24, sind
erforderlich: a) die Pflegeerklärung, b) die Eignungsbeurteilung, c) die Pflegeplatzerhebung, d) die Teilnahme an einer
Ausbildung, e) die Vermittlung eines Pflegeplatzes.“

§ 24 Abs 2: „Vor der erstmaligen Begründung eines Pflegeverhältnisses nach Abs. 1 hat die Bezirksverwaltungsbehörde die Eignung
zu prüfen und die Pflegeplatzerhebung durchzuführen. Die §§ 27 und 28 gelten sinngemäß.“

§ 24 Abs 3 Satz 1: „Bereitschaftspflegerinnen haben vor der erstmaligen Aufnahme eines Pflegekindes einen Ausbildungsnachweis
vorzulegen.“

§ 26 Satz 2: „Die Pflegeerklärung kann jederzeit widerrufen werden.“

§ 28 Abs 3: „Der Bezirksverwaltungsbehörde sind Registerbescheinigungen der Pflegewerberin und aller strafmündigen
haushaltszugehörigen Personen vorzulegen. Diese haben Auskünfte aus den im § 45 Abs. 4 lit. a bis c und 5 angeführten Registern
zu umfassen. Stattdessen kann auch die schriftliche Zustimmung zur Einholung der entsprechenden Auskünfte erteilt werden.“

§ 29 Abs 1 Satz 1: „Pflegewerberinnen haben vor der erstmaligen Aufnahme eines Pflegekindes an einer vorbereitenden Ausbildung
teilzunehmen; über die Teilnahme ist ein Ausbildungsnachweis auszustellen.“

§ 30 Abs 4 und 5: „Für die Vermittlung von Pflegeplätzen darf kein Entgelt eingehoben werden.“ „Pflegeplätze dürfen nur durch
den Kinder- und Jugendhilfeträger vermittelt werden.“

## Rechtsprechung

* Abfragen `TKJHG §28` und `TKJHG §30` (Vwgh, Lvwg): 0 Treffer in den Rechtssätzen (27. 12. 2026).

## Lesarten

* **Sozialpädagogische und Bereitschaftspflege.** § 25 nimmt „ein Pflegeverhältnis nach § 24“ aus. Für diese beiden Arten
  verlangt § 24 Abs 2 Eignung und Pflegeplatzerhebung vor der erstmaligen Begründung. § 26 verlangt die Pflegeerklärung dagegen
  ohne Ausnahme für jedes öffentliche Pflegeverhältnis (nach § 23 Abs 1 auch diese beiden Arten): Ohne Erklärung gibt das Modell
  `offen`. Für eine spätere Begründung sagt § 24 nichts (`offen`); dass die §§ 27 Abs 1 und 28 Abs 1 Eignung und Erhebung vor jedem
  öffentlichen Pflegeverhältnis verlangen, wird dort nicht eigens ausgewertet. Die Ausbildung der
  Bereitschaftspflegerin ist Voraussetzung der ersten Aufnahme eines Kindes (§ 24 Abs 3), nicht der Begründung. Ob für
  sozialpädagogische Pflege die Ausbildung nach § 29 verlangt ist, sagt § 24 nicht; § 2 Abs 8 verlangt aber eine einschlägige
  Fachausbildung: ohne sie kein `ja` (`begruendungMoeglich`), bei der Aufnahme `offen` (`ausbildungGenuegtFuerAufnahme`).
* **Vermittlung.** § 30 Abs 2 Satz 2 („nur vorzunehmen, wenn“) nennt eine notwendige Bedingung: Fehlt die begründete Aussicht,
  ist die Vermittlung ausgeschlossen; liegt sie vor, folgt daraus noch keine Pflicht (`offen`).
* **Strafmündigkeit.** ‚Strafmündig‘ heißt nach dem JGG ab vollendetem 14. Lebensjahr; das Lebensjahr ist für das JGG erst mit
  Ablauf des Geburtstags vollendet (OGH RS0103987). Am 14. Geburtstag verlangt das Modell die Bescheinigung noch nicht.
* **Erstes Jahr.** § 29 Abs 1 Satz 4 verlangt die Fortbildung „im ersten Jahr“. Am Jahrestag des Beginns lässt das Modell offen,
  ob er noch zum ersten Jahr zählt.

## Befunde

* **Mutmaßlicher Verweisfehler in § 28 Abs 3:** Der Satz verweist für die Register auf § 45 Abs 4 lit a bis c und Abs 5. In der
  Fassung `LTI40035509` (Stand 1. 1. 2016) standen dort die Register (Aktenindex, Gewaltschutzdatei, Strafregister) und die
  Sonderauskünfte zu Sexualstraftätern. In der Fassung `LTI40042065` (Stand 1. 1. 2020) standen in § 45 Abs 4 Datenarten und in
  Abs 5 die Abfrage aus dem Melderegister (Register in Abs 6, Sonderauskunft in Abs 7); heute stehen in § 45 Abs 4 Datenarten
  und in Abs 5 die Übermittlung, die Register in § 46 Abs 2 lit a bis c und die Sonderauskunft in
  § 46 Abs 3. Das Modell verlangt deshalb keine bestimmte Liste, sondern nur ‚Bescheinigung oder Zustimmung‘.
* § 25 verlangt Ausbildung und Vermittlung nicht für die sozialpädagogische Pflege und die Bereitschaftspflege; ob dort die
  Pflegeerklärung nach § 26 nötig ist, bleibt offen (`paragraph24_ohne_erklaerung_nie_ja`).

## Geltungsbeginn

§ 23, § 25, § 26 und § 28 gelten in dieser Fassung seit 20. 12. 2013, § 29 seit 30. 12. 2015, § 24 und § 30 in der heutigen
Fassung seit 1. 2. 2021 (RIS). Die Funktionen zu §§ 23, 28 und 30 rechnen ab 20. 12. 2013; die, die §§ 24 und 25 oder § 29
Abs 3 mit § 24 Abs 4 verbinden, ab 1. 2. 2021; die Fortbildung des § 29 Abs 1 ab 30. 12. 2015. Die
Fassungen von § 24 und § 30 zum 1. 1. 2020 unterschieden sich nur in Wortlaut ohne Wirkung auf die hier gerechneten Regeln (§ 24: „zur Unterbringung“ statt „zur Betreuung“; § 30 Abs 3 ohne den Satz zur
Informationsbereitstellung). Für Tage davor geben die Funktionen `offen` oder `none`. § 50 Abs 1:
Frühere Bewilligungen zur Übernahme in fremde Pflege bleiben aufrecht.

## Nicht modelliert

* § 24 Abs 3 Satz 2 ff. und Abs 5, § 29 Abs 2 und 4 (Verordnungen; die 60 Stunden stehen in `TKJHG.Pflege`), Fortbildungen und
  Reflexionsrunden der Bereitschaftspflege.
* § 28 Abs 1, 2, 4 und 5 (Durchführung der Erhebung), § 30 Abs 1 und 3 (Auswahl, Vorbereitung).
-/

-- Modultabelle: §§ 23 bis 30 TKJHG | `allgemein_ohne_erklaerung_nein`, `paragraph24_ohne_erklaerung_nie_ja`

namespace AustrianLawLean.TKJHG.Pflegearten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Arten öffentlicher Pflegeverhältnisse (§ 23 Abs 1 Satz 2, §§ 24 und 25). -/
inductive Art where
  | allgemein
  | sozialpaedagogisch
  | bereitschaft
  deriving DecidableEq, Repr

/-- Was bisher vorliegt. -/
structure Schritte where
  /-- § 26: Die Pflegeerklärung ist abgegeben und nicht widerrufen. -/
  erklaerung : Bool
  /-- § 27 Abs 1: Die allgemeine Eignung wurde beurteilt und bejaht. -/
  eignung : Wertung
  /-- § 28: Die Pflegeplatzerhebung ist durchgeführt und fällt positiv aus. -/
  erhebung : Wertung
  /-- § 29 (bzw. § 24 Abs 3): Ausbildungsnachweis oder anerkannte gleichwertige Ausbildung. -/
  ausbildung : Bool
  /-- § 30: Ein Pflegeplatz wurde vermittelt. -/
  vermittelt : Bool
  /-- § 24 Abs 2: Es ist die erstmalige Begründung eines solchen Verhältnisses. -/
  erstmalig : Bool

/-- § 24 Abs 2 und § 25: Liegen die Voraussetzungen für die Begründung des Pflegeverhältnisses vor? `ja` heißt nur, dass keine
der genannten Voraussetzungen fehlt. Bei der sozialpädagogischen Pflege steht `ausbildung` für die einschlägige
Fachausbildung des § 2 Abs 8 (nicht für die Ausbildung nach § 29); ohne sie gibt es kein `ja`. **Annahme** bei den Arten des
§ 24: Das Verhältnis wird mit dem Träger von Einrichtungen begründet (§ 24 Abs 1). -/
def begruendungMoeglich (stichtag : Datum) (art : Art) (s : Schritte) : Wertung :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then .offen
  else match art with
    | .allgemein => Wertung.und (Wertung.ofBool (s.erklaerung && s.ausbildung && s.vermittelt))
        (Wertung.und s.eignung s.erhebung)
    | .sozialpaedagogisch =>
      if s.erstmalig then
        Wertung.und (Wertung.und (if s.ausbildung then .ja else .offen) (if s.erklaerung then .ja else .offen))
          (Wertung.und s.eignung s.erhebung)
      else .offen
    | .bereitschaft =>
      if s.erstmalig then
        Wertung.und (if s.erklaerung then .ja else .offen) (Wertung.und s.eignung s.erhebung)
      else .offen

/-- § 29 Abs 1 Satz 1 und § 24 Abs 3 Satz 1: Darf erstmals ein Pflegekind aufgenommen werden, soweit es auf die Ausbildung
ankommt? Für die sozialpädagogische Pflege verlangt § 2 Abs 8 eine einschlägige Fachausbildung, § 24 aber keinen Ausbildungsnachweis vor
der ersten Aufnahme; ohne Nachweis gibt das Modell `offen`. -/
def ausbildungGenuegtFuerAufnahme (stichtag : Datum) (art : Art) (ausbildungsnachweis : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then .offen
  else match art with
    | .sozialpaedagogisch => if ausbildungsnachweis then .ja else .offen
    | _ => Wertung.ofBool ausbildungsnachweis

/-- Person im Haushalt der Pflegewerberin oder die Pflegewerberin selbst. -/
structure Haushaltsmitglied where
  geburt : Datum
  /-- Die Pflegewerberin selbst. -/
  werberin : Bool
  /-- Die Registerbescheinigung liegt vor. -/
  bescheinigung : Bool
  /-- Schriftliche Zustimmung zur Einholung der Auskünfte. -/
  zustimmung : Bool

/-- § 28 Abs 3: Ist für die Person eine Registerbescheinigung (oder stattdessen die Zustimmung) nötig? Für die Pflegewerberin
stets, für andere Haushaltsangehörige erst ab Strafmündigkeit. -/
def registerauskunftNoetig (stichtag : Datum) (p : Haushaltsmitglied) : Option Bool :=
  if Datum.lt stichtag ⟨2013, 12, 20⟩ then none
  else some (p.werberin || Datum.vollendetNachAblauf p.geburt stichtag 14)

/-- § 28 Abs 3: Ist die Vorlagepflicht für diese Person erfüllt? -/
def registerauskunftErfuellt (stichtag : Datum) (p : Haushaltsmitglied) : Option Bool :=
  (registerauskunftNoetig stichtag p).map (fun noetig => !noetig || p.bescheinigung || p.zustimmung)

/-- § 30 Abs 2: Darf ein Pflegeplatz vermittelt werden? `ausgeschlossen`, wenn die begründete Aussicht auf die Beziehung oder die
Entfaltung fehlt. -/
def vermittlungZulaessig (stichtag : Datum) (aussichtBeziehung entfaltungGesichert : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 20⟩ then .offen
  else match Wertung.und aussichtBeziehung entfaltungGesichert with
    | .nein => .nein
    | _ => .offen

/-- § 30 Abs 4: Höchstes zulässiges Entgelt für die Vermittlung eines Pflegeplatzes in Cent. -/
def vermittlungsentgeltHoechstensCent (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2013, 12, 20⟩ then none else some 0

/-- § 30 Abs 5 (mit § 48 Abs 1 lit b): Darf diese Stelle Pflegeplätze vermitteln? -/
def vermittlerBefugt (stichtag : Datum) (istKinderUndJugendhilfetraeger : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 20⟩ then .offen else Wertung.ofBool istKinderUndJugendhilfetraeger

/-- § 23 Abs 3: Ist ein Pflegeelternausweis auszustellen? Nur auf Verlangen und nur im öffentlichen Pflegeverhältnis. -/
def ausweisZuErteilen (stichtag : Datum) (oeffentlich verlangt : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 20⟩ then .offen else Wertung.ofBool (oeffentlich && verlangt)

/-- § 29 Abs 3 und § 24 Abs 4: Ist eine andere Ausbildung oder Schulung anzuerkennen? Sie muss nach Inhalt und Umfang im
Wesentlichen gleichwertig sein und durch Nachweise der zuständigen Stelle belegt werden. -/
def anerkennungPflicht (stichtag : Datum) (antrag : Bool) (gleichwertig : Wertung) (nachweisZustaendigeStelle : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then .offen
  else Wertung.und (Wertung.ofBool (antrag && nachweisZustaendigeStelle)) gleichwertig

/-- § 29 Abs 1 Satz 4: Wurde die Fortbildung im ersten Jahr der Tätigkeit besucht? `teilnahme` ist der Tag der Teilnahme. -/
def fortbildungImErstenJahr (beginn teilnahme : Datum) : Wertung :=
  if Datum.lt beginn ⟨2015, 12, 30⟩ then .offen
  else if Datum.lt teilnahme beginn then .nein
  else if Datum.lt teilnahme (Datum.plusJahre beginn 1) then .ja
  else if teilnahme = Datum.plusJahre beginn 1 then .offen
  else .nein

/-! ## Sätze und Beispiele -/

/-- Ausgewiesen (entfaltet `begruendungMoeglich`): In der sozialpädagogischen Pflege hängt die Begründung nicht an der
Vermittlung, in der Bereitschaftspflege weder an Ausbildung noch an Vermittlung. -/
theorem paragraph24_ohne_ausbildung_und_vermittlung (stichtag : Datum) (s : Schritte) (a v : Bool) :
    begruendungMoeglich stichtag .sozialpaedagogisch { s with vermittelt := v } =
      begruendungMoeglich stichtag .sozialpaedagogisch s ∧
    begruendungMoeglich stichtag .bereitschaft { s with ausbildung := a, vermittelt := v } =
      begruendungMoeglich stichtag .bereitschaft s := ⟨rfl, rfl⟩

/-- Ohne Pflegeerklärung ergibt keine der beiden Arten des § 24 ein sicheres `ja`. -/
theorem paragraph24_ohne_erklaerung_nie_ja (stichtag : Datum) (s : Schritte) (h : s.erklaerung = false) :
    begruendungMoeglich stichtag .sozialpaedagogisch s ≠ .ja ∧ begruendungMoeglich stichtag .bereitschaft s ≠ .ja := by
  obtain ⟨k, e, p, a, _, m⟩ := s
  simp only at h
  subst h
  constructor <;> (unfold begruendungMoeglich; split <;> cases a <;> cases m <;> cases e <;> cases p <;> simp [Wertung.und])

/-- Beim allgemeinen Pflegeverhältnis schließt das Fehlen der Erklärung, der Ausbildung oder der Vermittlung die Begründung
aus, gleich wie Eignung und Erhebung ausfallen. -/
theorem allgemein_ohne_erklaerung_nein (stichtag : Datum) (h : Datum.lt stichtag ⟨2021, 2, 1⟩ = false) (s : Schritte)
    (hf : (s.erklaerung && s.ausbildung && s.vermittelt) = false) : begruendungMoeglich stichtag .allgemein s = .nein := by
  obtain ⟨_, e, p, _, _, _⟩ := s
  simp only [begruendungMoeglich, h, Bool.false_eq_true, ite_false, hf, Wertung.ofBool]
  cases e <;> cases p <;> rfl

example :
    begruendungMoeglich ⟨2026, 1, 1⟩ .allgemein ⟨true, .ja, .ja, true, true, true⟩ = .ja ∧
    begruendungMoeglich ⟨2026, 1, 1⟩ .allgemein ⟨true, .ja, .ja, true, true, false⟩ = .ja ∧
    begruendungMoeglich ⟨2026, 1, 1⟩ .allgemein ⟨false, .ja, .ja, true, true, true⟩ = .nein ∧
    begruendungMoeglich ⟨2026, 1, 1⟩ .allgemein ⟨true, .ja, .ja, false, true, true⟩ = .nein ∧
    begruendungMoeglich ⟨2026, 1, 1⟩ .allgemein ⟨true, .ja, .ja, true, false, true⟩ = .nein ∧
    begruendungMoeglich ⟨2026, 1, 1⟩ .allgemein ⟨true, .nein, .ja, true, true, true⟩ = .nein ∧
    begruendungMoeglich ⟨2026, 1, 1⟩ .allgemein ⟨true, .ja, .offen, true, true, true⟩ = .offen ∧
    begruendungMoeglich ⟨2026, 1, 1⟩ .sozialpaedagogisch ⟨true, .ja, .ja, true, false, true⟩ = .ja ∧
    begruendungMoeglich ⟨2026, 1, 1⟩ .sozialpaedagogisch ⟨true, .ja, .ja, false, false, true⟩ = .offen ∧
    begruendungMoeglich ⟨2026, 1, 1⟩ .sozialpaedagogisch ⟨false, .ja, .ja, false, false, true⟩ = .offen ∧
    begruendungMoeglich ⟨2026, 1, 1⟩ .bereitschaft ⟨true, .ja, .ja, false, false, false⟩ = .offen ∧
    begruendungMoeglich ⟨2026, 1, 1⟩ .bereitschaft ⟨false, .ja, .nein, false, false, true⟩ = .nein ∧
    begruendungMoeglich ⟨2021, 1, 31⟩ .allgemein ⟨true, .ja, .ja, true, true, true⟩ = .offen := by decide +kernel

example :
    ausbildungGenuegtFuerAufnahme ⟨2026, 1, 1⟩ .allgemein false = .nein ∧ ausbildungGenuegtFuerAufnahme ⟨2026, 1, 1⟩ .allgemein true = .ja ∧
    ausbildungGenuegtFuerAufnahme ⟨2026, 1, 1⟩ .bereitschaft false = .nein ∧ ausbildungGenuegtFuerAufnahme ⟨2026, 1, 1⟩ .bereitschaft true = .ja ∧
    ausbildungGenuegtFuerAufnahme ⟨2026, 1, 1⟩ .sozialpaedagogisch false = .offen ∧
    ausbildungGenuegtFuerAufnahme ⟨2026, 1, 1⟩ .sozialpaedagogisch true = .ja ∧ ausbildungGenuegtFuerAufnahme ⟨2021, 1, 31⟩ .allgemein true = .offen := by
  decide +kernel

/-- Grenztage: Ein Haushaltsmitglied, geboren am 15. 6. 2012, braucht am 14. Geburtstag noch keine Bescheinigung, am Tag danach
schon. -/
example :
    registerauskunftNoetig ⟨2026, 6, 15⟩ ⟨⟨2012, 6, 15⟩, false, false, false⟩ = some false ∧
    registerauskunftNoetig ⟨2026, 6, 16⟩ ⟨⟨2012, 6, 15⟩, false, false, false⟩ = some true ∧
    registerauskunftNoetig ⟨2026, 6, 15⟩ ⟨⟨2012, 6, 15⟩, true, false, false⟩ = some true ∧
    registerauskunftErfuellt ⟨2026, 1, 1⟩ ⟨⟨1980, 1, 1⟩, true, false, false⟩ = some false ∧
    registerauskunftErfuellt ⟨2026, 1, 1⟩ ⟨⟨1980, 1, 1⟩, true, true, false⟩ = some true ∧
    registerauskunftErfuellt ⟨2026, 1, 1⟩ ⟨⟨1980, 1, 1⟩, false, false, true⟩ = some true ∧
    registerauskunftErfuellt ⟨2026, 1, 1⟩ ⟨⟨2020, 1, 1⟩, false, false, false⟩ = some true ∧
    registerauskunftErfuellt ⟨2013, 12, 19⟩ ⟨⟨1980, 1, 1⟩, true, true, true⟩ = none := by decide +kernel

/-- Ausgewiesen (entfaltet `vermittlungsentgeltHoechstensCent`): Für die Vermittlung eines Pflegeplatzes darf kein Entgelt
eingehoben werden. -/
theorem kein_entgelt (stichtag : Datum) (h : Datum.lt stichtag ⟨2013, 12, 20⟩ = false) :
    vermittlungsentgeltHoechstensCent stichtag = some 0 := by
  simp [vermittlungsentgeltHoechstensCent, h]

example :
    vermittlungsentgeltHoechstensCent ⟨2013, 12, 19⟩ = none ∧
    vermittlungZulaessig ⟨2026, 1, 1⟩ .nein .ja = .nein ∧ vermittlungZulaessig ⟨2026, 1, 1⟩ .ja .nein = .nein ∧
    vermittlungZulaessig ⟨2026, 1, 1⟩ .ja .ja = .offen ∧ vermittlungZulaessig ⟨2026, 1, 1⟩ .offen .ja = .offen ∧
    vermittlungZulaessig ⟨2013, 12, 19⟩ .nein .nein = .offen ∧
    vermittlerBefugt ⟨2026, 1, 1⟩ true = .ja ∧ vermittlerBefugt ⟨2026, 1, 1⟩ false = .nein ∧
    vermittlerBefugt ⟨2013, 12, 19⟩ false = .offen ∧
    ausweisZuErteilen ⟨2026, 1, 1⟩ true true = .ja ∧ ausweisZuErteilen ⟨2026, 1, 1⟩ false true = .nein ∧
    ausweisZuErteilen ⟨2026, 1, 1⟩ true false = .nein ∧ ausweisZuErteilen ⟨2013, 12, 19⟩ true true = .offen := by decide +kernel

example :
    anerkennungPflicht ⟨2026, 1, 1⟩ true .ja true = .ja ∧ anerkennungPflicht ⟨2026, 1, 1⟩ true .ja false = .nein ∧
    anerkennungPflicht ⟨2026, 1, 1⟩ false .ja true = .nein ∧ anerkennungPflicht ⟨2026, 1, 1⟩ true .nein true = .nein ∧
    anerkennungPflicht ⟨2026, 1, 1⟩ true .offen true = .offen ∧ anerkennungPflicht ⟨2021, 1, 31⟩ true .ja true = .offen ∧
    fortbildungImErstenJahr ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ = .ja ∧ fortbildungImErstenJahr ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen ∧
    fortbildungImErstenJahr ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧ fortbildungImErstenJahr ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    fortbildungImErstenJahr ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = .nein ∧ fortbildungImErstenJahr ⟨2015, 12, 29⟩ ⟨2016, 1, 1⟩ = .offen := by
  decide +kernel

end AustrianLawLean.TKJHG.Pflegearten
