import AustrianLawLean.Grundlagen.Wertung

/-!
# Verkehrsopfer-Entschädigung: Selbstbehalt bei Sachschäden und Gurtenpflicht (§ 4 Abs 6, § 7 VOEG)

Fassung: RIS, Fassung vom 20. Dezember 2026, CC BY 4.0. Verkehrsopfer-Entschädigungsgesetz (VOEG), Gesetzesnummer 20005369:
§ 4 Abs 6 (`NOR40256436`, Fassung seit 23. 12. 2023), § 7 (`NOR40088429`, seit 1. 7. 2007). Zitate:

* **§ 4 Abs 6:** „Sachschäden sind in den Fällen des § 4 Abs. 1 Z 3 und 4 nur mit dem 220 Euro übersteigenden Betrag zu ersetzen. Im Fall
  des § 4 Abs. 1 Z 2 sind Sachschäden nur mit dem 220 Euro übersteigenden Betrag und nur dann zu ersetzen, wenn durch dasselbe
  Schadensereignis eine Person getötet wurde oder eine schwere Körperverletzung im Sinn des § 84 Abs. 1 des Strafgesetzbuches (StGB),
  BGBl. Nr. 60/1974, erlitt.“
* **§ 7 Abs 1:** „Der Fachverband hat Entschädigung für Personenschäden zu leisten, die durch die bestimmungsgemäße Verwendung eines
  Sicherheitsgurts oder Sturzhelms verursacht wurden, soweit der Schaden ohne Verwendung des Sicherheitsgurts oder Sturzhelms
  wahrscheinlich nicht oder wahrscheinlich nicht in dieser Schwere eingetreten wäre.“
* **§ 7 Abs 2 und 3:** „Der Geschädigte ist jedoch nicht nach Abs. 1 zu entschädigen, wenn ihm 1. Schadenersatzansprüche nach den §§ 1293 ff.
  ABGB, nach dem EKHG oder nach vergleichbaren Haftpflichtbestimmungen zustehen, die durch eine Haftpflichtversicherung gedeckt sind oder
  die unverzüglich, spätestens nach Mahnung erfüllt werden, oder 2. Ansprüche gegen einen Sozialversicherungsträger auf Leistungen, die
  denselben Schaden ausgleichen sollen, oder ähnliche Versorgungsansprüche zustehen.“ (Abs 2) und „Überdies ist der Geschädigte nicht nach Abs. 1 zu
  entschädigen, wenn er 1. den Schaden vorsätzlich oder grob fahrlässig herbeiführte, etwa indem er das Fahrzeug in einem durch Alkohol
  beeinträchtigten Zustand lenkte, oder 2. das Fahrzeug benützte oder mit ihm befördert wurde, obwohl er wusste, dass dies gegen den
  Willen des Halters geschah.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
* **Beträge in Cent.** 220 Euro sind 22 000 Cent. Die Schwelle wird vom Betrag abgezogen (‚mit dem … übersteigenden Betrag‘); das
  Ergebnis ist nie negativ.
* **Die Ziffer bestimmt die Regel.** Trifft mehr als eine Ziffer zu, rechnet das Modell nach der Ziffer, die der Aufrufer nennt; welche
  Ziffer vorrangig gilt, sagt der Text nicht.
* **Z 1 und Z 5 ohne Schwelle (Lesart).** § 4 Abs 6 nennt nur Z 2, 3 und 4. Das Modell rechnet dort den vollen Betrag und gibt das als
  Lesart aus, nicht als Regel des Textes.
* **Tod** ist eine Tatsache, die **schwere Körperverletzung** (§ 84 Abs 1 StGB) eine Wertung.
* **§ 7:** Kausalität (Abs 1), das Bestehen der Haftpflichtansprüche und deren Deckung oder Erfüllung (Abs 2 Z 1), die Ansprüche
  nach Abs 2 Z 2, ‚vorsätzlich oder grob fahrlässig‘ und ‚wusste‘ (Abs 3) sind Wertungen.
* **Beispiel Alkohol** in § 7 Abs 3 Z 1 ist ein Beispiel des Textes, keine eigene Regel.

## Befunde

* **Sachschaden bei Z 2 ohne Tod oder schwere Verletzung gibt es nicht (`z2_ohne_tod_nie`):** Das Ergebnis ist `nichtZuErsetzen`,
  nicht ‚0 Euro‘ (ausgewiesen). Ist die schwere Körperverletzung offen, niemand getötet und der Schaden über 220 Euro, ist das
  Ergebnis `offen` (`z2_verletzung_offen`, ausgewiesen).
* **Die Grenze liegt bei 220 Euro (`selbstbehalt_grenze`):** 220,00 Euro ergeben bei Z 3 nichts, 220,01 Euro einen Cent.
* **Bis 220 Euro gibt es bei Z 3 und Z 4 nichts (`selbstbehalt_null`):** Für jeden Betrag bis 22 000 Cent ist der Ersatz null.
* **Der Gurt-Ausschluss schlägt die Kausalität (`gurt_ausschluss_vor_kausalitaet`):** Steht ein Ausschluss fest, ist der Anspruch
  ‚nein‘, auch wenn die Kausalität offen ist. Bei verwendetem Gurt und bejahter
  Kausalität macht ein offener Ausschluss den Anspruch offen (`gurt_ausschluss_offen`).

## Rechtsprechung

Zu § 4 Abs 6 enthält keiner der sieben Rechtssätze zu ‚VOEG §4‘ (abgefragt am 22. 12. 2026) eine Aussage; § 7 wurde nicht eigens
abgefragt.

## Nicht modelliert

* § 7 betrifft nur Personenschäden. Ob ein Personenschaden vorliegt, ist eine Annahme des Aufrufers, keine Eingabe.
* Die Höhe von Personenschäden: § 4 Abs 6 betrifft nur Sachschäden; der Betrag eines Personenschadens ist nicht modelliert.
  Auch der Umfang ‚soweit‘ des § 7 Abs 1 (Schaden, der ohne Gurt nur weniger schwer gewesen wäre) wird nicht beziffert.
* Der Anspruch bei grob fahrlässiger Pflichtverletzung nach § 10 Abs 2 (Umfang des Schadens): nicht modelliert.
* Verjährung, Fristen für die Geltendmachung und § 4 Abs 6 in der Fassung vor dem 23. 12. 2023 (§ 19 Abs 6): nicht modelliert; das
  Modell rechnet mit der geltenden Fassung, und Z 5 gilt nach § 19 Abs 6 Z 1 nur für Anträge ab dem 23. 12. 2023.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 6, § 7 VOEG | `selbstbehalt_grenze`, `selbstbehalt_null`, `gurt_ausschluss_vor_kausalitaet`

namespace AustrianLawLean.VOEG.Sachschaden

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Ziffern des § 4 Abs 1 VOEG, nach denen der Sachschaden berechnet wird. -/
inductive Fall where
  | z1
  | z2
  | z3
  | z4
  | z5
  deriving DecidableEq, Repr

/-- Ergebnis des Sachschadenersatzes nach § 4 Abs 6 VOEG. -/
inductive Sachersatz where
  /-- Ersatz in Cent. -/
  | betrag (cent : Nat)
  /-- Der Text erlaubt keinen Ersatz (Z 2 ohne Tod und ohne schwere Körperverletzung). -/
  | nichtZuErsetzen
  /-- Die Voraussetzung (Tod oder schwere Körperverletzung) ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Selbstbehalt des § 4 Abs 6 in Cent: 220 Euro. -/
def selbstbehaltCent : Nat := 22000

/-- § 4 Abs 6 VOEG: Ersatz des Sachschadens. `getoetet` (Tatsache) und `schwerVerletzt` (Wertung, § 84 Abs 1 StGB) werden nur für
Z 2 gebraucht. Lesart: Z 1 und Z 5 ohne Selbstbehalt, weil Abs 6 sie nicht nennt. -/
def sachersatzCent (f : Fall) (getoetet : Bool) (schwerVerletzt : Wertung) (betragCent : Nat) : Sachersatz :=
  match f with
  | .z1 => .betrag betragCent
  | .z5 => .betrag betragCent
  | .z3 => .betrag (betragCent - selbstbehaltCent)
  | .z4 => .betrag (betragCent - selbstbehaltCent)
  | .z2 => match oder (ofBool getoetet) schwerVerletzt with
    | ja => .betrag (betragCent - selbstbehaltCent)
    | nein => .nichtZuErsetzen
    | offen => if betragCent ≤ selbstbehaltCent then .betrag 0 else .offen

/-- **Satz (Z 2 ohne Tod und ohne schwere Verletzung, ausgewiesen):** Dann gibt es keinen Sachschadenersatz. -/
theorem z2_ohne_tod_nie (b : Nat) : sachersatzCent .z2 false nein b = .nichtZuErsetzen := by
  rfl

/-- **Satz (Z 2, Verletzung offen, ausgewiesen):** Niemand getötet, schwere Körperverletzung offen, Schaden über 220 Euro: offen.
Bis 220 Euro steht bei Z 2 nichts zu. -/
theorem z2_verletzung_offen (b : Nat) (h : selbstbehaltCent < b) : sachersatzCent .z2 false offen b = .offen := by
  have h' : ¬ b ≤ selbstbehaltCent := by omega
  simp [sachersatzCent, oder, ofBool, h']

/-- **Satz (Selbstbehalt nach unten, Z 3):** Der Ersatz ist nie größer als der Schaden. -/
theorem selbstbehalt_nie_mehr_z3 (b x : Nat) (h : sachersatzCent .z3 false nein b = .betrag x) : x ≤ b := by
  simp only [sachersatzCent, selbstbehaltCent, Sachersatz.betrag.injEq] at h
  omega

/-- **Satz (Selbstbehalt nach unten, Z 4):** Der Ersatz ist nie größer als der Schaden. -/
theorem selbstbehalt_nie_mehr_z4 (b x : Nat) (h : sachersatzCent .z4 false nein b = .betrag x) : x ≤ b := by
  simp only [sachersatzCent, selbstbehaltCent, Sachersatz.betrag.injEq] at h
  omega

/-- **Satz (bis 220 Euro null, Z 3 und Z 4):** Für jeden Betrag bis 22 000 Cent ist der Ersatz null. -/
theorem selbstbehalt_null (b : Nat) (hb : b ≤ 22000) :
    sachersatzCent .z3 false nein b = .betrag 0 ∧ sachersatzCent .z4 false nein b = .betrag 0 := by
  unfold sachersatzCent selbstbehaltCent
  simp [Nat.sub_eq_zero_of_le hb]

/-- **Satz (Grenze beidseitig, Z 3):** 220,00 Euro ergeben null, 220,01 Euro einen Cent. -/
theorem selbstbehalt_grenze :
    sachersatzCent .z3 false nein 22000 = .betrag 0 ∧ sachersatzCent .z3 false nein 22001 = .betrag 1 := by
  decide

/-- Eingaben zu § 7 VOEG. Alle Felder sind Pflichtangaben ohne Voreinstellung. -/
structure Gurt where
  /-- § 7 Abs 1: bestimmungsgemäße Verwendung des Sicherheitsgurts oder Sturzhelms (Tatsache). -/
  verwendet : Bool
  /-- § 7 Abs 2 Z 1: Dem Geschädigten stehen Schadenersatzansprüche nach ABGB, EKHG oder vergleichbaren Bestimmungen zu (Wertung). -/
  haftpflichtanspruch : Wertung
  /-- § 7 Abs 2 Z 1: Diese sind durch eine Haftpflichtversicherung gedeckt oder werden unverzüglich, spätestens nach Mahnung
  erfüllt (Wertung). -/
  gedecktOderErfuellt : Wertung
  /-- § 7 Abs 2 Z 2: Ansprüche gegen einen Sozialversicherungsträger auf ausgleichende Leistungen oder ähnliche
  Versorgungsansprüche (Wertung). -/
  sozialversicherung : Wertung
  /-- § 7 Abs 3 Z 1: Schaden vorsätzlich oder grob fahrlässig herbeigeführt (Wertung). -/
  grobFahrlaessig : Wertung
  /-- § 7 Abs 3 Z 2: Fahrzeug gegen den Willen des Halters benützt oder mit ihm befördert (Tatsache). -/
  gegenWillenDesHalters : Bool
  /-- § 7 Abs 3 Z 2: Der Geschädigte wusste das (Wertung). -/
  gewusst : Wertung
  /-- § 7 Abs 1: Wahrscheinlich wäre der Schaden ohne Gurt nicht oder nicht in dieser Schwere eingetreten (Wertung). -/
  kausal : Wertung

/-- Ausschluss nach § 7 Abs 2 und 3 als Wertung (`ja`: ausgeschlossen). -/
def gurtAusschlussW (g : Gurt) : Wertung :=
  oder (und g.haftpflichtanspruch g.gedecktOderErfuellt)
    (oder g.sozialversicherung (oder g.grobFahrlaessig (und (ofBool g.gegenWillenDesHalters) g.gewusst)))

/-- § 7 VOEG: Anspruch auf Entschädigung wegen der Gurt- oder Helmpflicht. Ein feststehender Ausschluss schlägt die Kausalität. -/
def gurtAnspruchW (g : Gurt) : Wertung :=
  und (ofBool g.verwendet) (und (nicht (gurtAusschlussW g)) g.kausal)

/-- **Satz (Ausschluss schlägt Kausalität):** Steht der Ausschluss fest, ist der Anspruch ‚nein‘, auch wenn die Kausalität offen ist. -/
theorem gurt_ausschluss_vor_kausalitaet (g : Gurt) (h : gurtAusschlussW g = ja) :
    gurtAnspruchW g = nein := by
  unfold gurtAnspruchW
  rw [h]
  cases g.verwendet <;> cases g.kausal <;> rfl

/-- **Satz (offener Ausschluss macht offen):** Ist der Ausschluss offen und die Kausalität bejaht, bleibt der Anspruch offen. -/
theorem gurt_ausschluss_offen (g : Gurt) (h : gurtAusschlussW g = offen) (hv : g.verwendet = true)
    (hk : g.kausal = ja) : gurtAnspruchW g = offen := by
  unfold gurtAnspruchW
  rw [h, hv, hk]
  rfl

/-- Beispiel: Gurt verwendet, kein Ausschluss, Kausalität offen. -/
def beispielGurtOffen : Gurt :=
  { verwendet := true, haftpflichtanspruch := nein, gedecktOderErfuellt := nein, sozialversicherung := nein,
    grobFahrlaessig := nein, gegenWillenDesHalters := false, gewusst := nein, kausal := offen }

/-- **Beispiel (offen):** Gurt verwendet, kein Ausschluss, Kausalität offen: der Anspruch ist offen. -/
example : gurtAnspruchW beispielGurtOffen = offen := by
  decide

/-- **Beispiel (ausgeschlossen):** Derselbe Fall, aber der Schaden ist grob fahrlässig herbeigeführt. -/
example : gurtAnspruchW { beispielGurtOffen with grobFahrlaessig := ja } = nein :=
  gurt_ausschluss_vor_kausalitaet _ (by decide)

/-- **Beispiel (Haftpflichtanspruch allein):** Ein Anspruch, der weder gedeckt ist noch erfüllt wird, schließt nicht aus. -/
example : gurtAnspruchW { beispielGurtOffen with haftpflichtanspruch := ja, kausal := ja } = ja ∧
    gurtAnspruchW { beispielGurtOffen with haftpflichtanspruch := ja, gedecktOderErfuellt := ja, kausal := ja } = nein := by
  decide

/-- **Beispiel (gegen den Willen des Halters):** Ohne Wissen kein Ausschluss, mit Wissen schon. -/
example : gurtAnspruchW { beispielGurtOffen with gegenWillenDesHalters := true, kausal := ja } = ja ∧
    gurtAnspruchW { beispielGurtOffen with gegenWillenDesHalters := true, gewusst := ja, kausal := ja } = nein := by
  decide

/-- **Beispiel (Versorgung offen, angewandt):** Der offene Ausschluss macht den Anspruch offen. -/
example : gurtAnspruchW { beispielGurtOffen with sozialversicherung := offen, kausal := ja } = offen :=
  gurt_ausschluss_offen _ (by decide) rfl rfl

/-- **Beispiel (Anspruch steht fest):** Kausalität bejaht, kein Ausschluss. -/
example : gurtAnspruchW { beispielGurtOffen with kausal := ja } = ja := by
  decide

/-- **Beispiel (nicht verwendet):** Ohne Verwendung des Gurts kein Anspruch. -/
example : gurtAnspruchW { beispielGurtOffen with verwendet := false, kausal := ja } = nein := by
  decide

/-- **Beispiel (Sachschaden 500 Euro, Z 4):** Abzug 220 Euro, Ersatz 280 Euro. -/
example : sachersatzCent .z4 false nein 50000 = .betrag 28000 := by
  decide

/-- **Beispiel (Lesart Z 1 und Z 5):** Kein Abzug, anders als bei Z 3. -/
example : sachersatzCent .z1 false nein 50000 = .betrag 50000 ∧ sachersatzCent .z5 false nein 50000 = .betrag 50000 ∧
    sachersatzCent .z3 false nein 50000 = .betrag 28000 := by
  decide

/-- **Beispiel (Z 2):** Mit einem Toten gilt die Schwelle; ebenso mit schwerer Verletzung. -/
example : sachersatzCent .z2 true nein 50000 = .betrag 28000 ∧ sachersatzCent .z2 false ja 50000 = .betrag 28000 := by
  decide

/-- **Beispiel (Z 2, Verletzung offen):** Das Ergebnis bleibt offen. -/
example : sachersatzCent .z2 false offen 50000 = .offen :=
  z2_verletzung_offen 50000 (by decide)

example : sachersatzCent .z2 false offen 22000 = .betrag 0 := by
  decide

/-! ## Die allgemeinen Sätze an Beträgen -/

example : (28000 : Nat) ≤ 50000 := selbstbehalt_nie_mehr_z3 50000 28000 (by decide)
example : (28000 : Nat) ≤ 50000 := selbstbehalt_nie_mehr_z4 50000 28000 (by decide)
example : sachersatzCent .z3 false nein 15000 = .betrag 0 ∧ sachersatzCent .z4 false nein 15000 = .betrag 0 :=
  selbstbehalt_null 15000 (by decide)
example : sachersatzCent .z2 false nein 50000 = .nichtZuErsetzen := z2_ohne_tod_nie _

end AustrianLawLean.VOEG.Sachschaden
