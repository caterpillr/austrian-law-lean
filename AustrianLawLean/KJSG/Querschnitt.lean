import AustrianLawLean.Grundlagen.Jugendschutz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Jugendschutzgesetz – K-JSG (Querschnitt: Ausgehzeiten, Alkohol, Tabak)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 3: LKT40007260, § 4: LKT12004772,
§ 8: LKT40008519, § 12: LKT40012420. (Querschnitt: die übrigen Bestimmungen des Gesetzes sind in
`stand.json` als `offen` vermerkt.)

§ 3 Abs 1 K-JSG (Auszug): „Als Kinder im Sinne dieses Gesetzes gelten Personen bis zur Vollendung des
14. Lebensjahres; als Jugendliche gelten Personen zwischen der Vollendung des 14. und des
18. Lebensjahres. Jugendliche, die verheiratet sind oder waren, sowie Jugendliche, die zum Präsenz-,
Ausbildungs- oder Zivildienst einberufen sind, sind Personen gleichzuhalten, die das 18. Lebensjahr
vollendet haben.“

§ 4 K-JSG (Auszug): „(1) Aufsichtspersonen im Sinne dieses Gesetzes sind a) die Erziehungsberechtigten
und b) volljährige Personen, denen die Aufsicht über ein Kind oder einen Jugendlichen vom
Erziehungsberechtigten vorübergehend oder auf Dauer übertragen wurde.
(2) In begründeten Ausnahmefällen dürfen die Erziehungsberechtigten vorübergehend die Aufsicht über
ihre Kinder auch von nicht volljährigen Personen ausüben lassen. Dabei darf die Aufsicht über noch
nicht schulpflichtige Kinder nur von mindestens zwei Jahre älteren schulpflichtigen Kindern oder
Jugendlichen und die Aufsicht über schulpflichtige Kinder nur von mindestens zwei Jahre älteren
Kindern oder Jugendlichen ausgeübt werden.“

§ 8 Abs 1 und 2 K-JSG: „(1) Der Aufenthalt an allgemein zugänglichen Orten, in Gastgewerbebetrieben,
Buschenschanken oder Vereinslokalen und der Besuch von öffentlichen Veranstaltungen sind
a) für Kinder in der Zeit von 23.00 Uhr bis 5.00 Uhr,
b) für Jugendliche bis zum vollendeten 16. Lebensjahr in der Zeit von 1.00 Uhr bis 5.00 Uhr
ohne Begleitung einer Aufsichtsperson verboten.
(2) Abs. 1 gilt nicht, wenn der Aufenthalt an allgemein zugänglichen Orten aus einem triftigen Grund
erforderlich ist.“

§ 12 K-JSG (Auszug): „(1) Kindern und Jugendlichen bis zum vollendeten 16. Lebensjahr ist der Erwerb,
Besitz und Konsum von alkoholischen Getränken verboten.
(2) Jugendliche ab dem vollendeten 16. Lebensjahr dürfen Getränke, die gebrannten Alkohol beinhalten
und mehr als 0,5 Volumenprozent Alkoholgehalt aufweisen, […] nicht erwerben, besitzen oder konsumieren.
Jedenfalls dürfen Jugendliche ab dem vollendeten 16. Lebensjahr alkoholische Getränke nur bis zu einer
Menge konsumieren, dass der Alkoholgehalt des Blutes weniger als 0,5 g/l (0,5 Promille) oder der
Alkoholgehalt der Atemluft weniger als 0,25 mg/l beträgt.
(3) Kindern und Jugendlichen ist der Erwerb, Besitz, Konsum und die Weitergabe von Tabakerzeugnissen,
Shishas (Wasserpfeifen), E-Shishas oder E-Zigaretten […] verboten.
(4) Kinder und Jugendliche dürfen Drogen und Stoffe […] nicht erwerben, besitzen oder zu sich nehmen.
Dies gilt nicht, soweit dies über ärztliche Anordnung zu Heilzwecken erfolgt.
(5) Rausch- und Suchtmittel und vergleichbare Stoffe sowie sonstige Waren, die Kinder oder Jugendliche
nach dieser Bestimmung nicht erwerben, besitzen und konsumieren dürfen, dürfen diesen von niemandem
angeboten, überlassen oder verkauft werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Keine Ortsbeschränkung bei Alkohol und Tabak:** Anders als in Wien, Niederösterreich und dem
  Burgenland nennt § 12 K-JSG keinen öffentlichen Ort. Nach dem Wortlaut gelten die Verbote überall,
  auch in einer Privatwohnung (`privat_auch_verboten`).
* **0,5-Promille-Grenze für 16- und 17-Jährige (§ 12 Abs 2 Satz 2):** Kärnten ist das einzige
  Bundesland mit einer zahlenmäßigen Promillegrenze für den Konsum von Bier und Wein durch
  Jugendliche ab 16 (`promille_grenze_ab_16`).
* **Triftiger Grund nur an allgemein zugänglichen Orten (§ 8 Abs 2):** Bei öffentlichen
  Veranstaltungen greift der triftige Grund nach dem Wortlaut nicht.
* **Ausnahme bei der Aufsicht (§ 4 Abs 2):** In begründeten Ausnahmefällen dürfen auch Minderjährige
  die Aufsicht über Kinder übernehmen, wenn sie mindestens zwei Jahre älter sind.
* **Ausgehzeiten wie im Großteil Österreichs:** unter 14 bis 23 Uhr, 14–15 bis 1 Uhr, ab 16 frei.
  Beachte: § 8 Abs 1 formuliert als Verbot „von 23.00 Uhr bis 5.00 Uhr“ bzw. „von 1.00 Uhr bis
  5.00 Uhr“ (im Modell ohne 23:00 bzw. 1:00 und 5:00 als Grenzwert analog den anderen Ländern als
  erlaubt 5:00–23:00 bzw. 5:00–1:00 modelliert).

## Nicht modelliert

* Die Ausnahme für (ausländisch) Verheiratete und Präsenz-, Ausbildungs- oder Zivildiener (§ 3 Abs 1).
* Die Ausnahmeregelung für minderjährige Aufsichtspersonen (§ 4 Abs 2) im allgemeinen `Aufenthalt`
  (dafür gibt es das eigene Prädikat `ausnahmeAufsichtFuerKind`).
* Jugendgefährdende Betriebe und Spielautomaten (§ 8 Abs 3–5), die 0,5-Volumenprozent-Grenze,
  Strafen (§§ 16, 17) und die übrigen Bestimmungen des K-JSG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KJSG

open Grundlagen

/-- § 3 Abs 1: Kind (unter 14) oder Jugendlicher (14 bis unter 18). -/
def jung (alter : Nat) : Bool := alter < 18

/-- § 4 Abs 1: reguläre Aufsichtsperson (Erziehungsberechtigter oder volljährige betraute Person). -/
def istAufsichtsperson (b : Begleitung) : Bool :=
  b.erziehungsberechtigt || (18 ≤ b.alter && b.aufsichtAnvertraut)

/-- § 4 Abs 2: minderjährige Aufsichtsperson über ein Kind im begründeten Ausnahmefall (mindestens
    zwei Jahre älter). -/
def ausnahmeAufsichtFuerKind (alterKind alterAufsicht : Nat) (begruendeterAusnahmefall : Bool) : Bool :=
  alterKind < 14 && begruendeterAusnahmefall && alterKind + 2 ≤ alterAufsicht

/-- § 8 Abs 1: erlaubte Aufenthaltszeit ohne Begleitung und ohne triftigen Grund. -/
def erlaubteZeit (alter : Nat) (t : Uhrzeit) : Bool :=
  if alter < 14 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 23 0) t
  else if alter < 16 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 1 0) t
  else true

/-- § 8 Abs 1 und 2: Ist der Aufenthalt erlaubt? -/
def aufenthaltErlaubt (a : Aufenthalt) : Bool :=
  if !(a.ort.allgemeinZugaenglich || a.ort.oeffentlicheVeranstaltung) then true
  else
    let beg := match a.begleitung with | some b => istAufsichtsperson b | none => false
    let grund := a.ort.allgemeinZugaenglich && !a.ort.oeffentlicheVeranstaltung && a.rechtfertigenderGrund
    erlaubteZeit a.alter a.zeit || beg || grund

/-- § 12 Abs 1 bis 4: Ist dem jungen Menschen die Handlung verboten (ohne Ortsbeschränkung)? -/
def stoffVerboten (alter : Nat) (s : Stoff) (_h : Handlung) (_o : Ort) (medizinisch : Bool) : Bool :=
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16
    | .spirituose | .nikotin => true
    | .rauschmittel => !medizinisch

/-- § 12 Abs 2 Satz 2: Konsum von Bier oder Wein für Jugendliche (16–17) mit Blutalkohol in
    Zehntel-Promille (`blutalkoholZehntelPromille < 5`, also unter 0,5 Promille; die alternative
    Atemluft-Grenze von 0,25 mg/l ist nicht gesondert modelliert). -/
def bierWeinKonsumMitPromilleErlaubt (alter : Nat) (blutalkoholZehntelPromille : Nat) : Bool :=
  18 ≤ alter || (16 ≤ alter && blutalkoholZehntelPromille < 5)

/-- § 12 Abs 5: Ist Anbieten, Überlassen oder Verkaufen verboten (ohne Ortsbeschränkung)? -/
def abgabeVerboten (alter : Nat) (s : Stoff) (_o : Ort) : Bool :=
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16
    | .spirituose | .nikotin | .rauschmittel => true

/-- § 12 K-JSG kennt keine Ortsbeschränkung: Alkohol unter 16 sowie Spirituosen und Tabak unter 18
    sind nach dem Wortlaut auch in einer Privatwohnung verboten. -/
theorem privat_auch_verboten :
    stoffVerboten 15 .bierWein .konsumieren Ort.privat false = true ∧
    abgabeVerboten 15 .bierWein Ort.privat = true ∧
    stoffVerboten 17 .nikotin .konsumieren Ort.privat false = true := by
  decide

/-- Kärntner Besonderheit (§ 12 Abs 2 Satz 2): Mit 16 Jahren ist Bier/Wein bei 0,4 Promille erlaubt,
    ab 0,5 Promille verboten; mit 18 gilt diese Grenze im K-JSG nicht mehr. -/
theorem promille_grenze_ab_16 :
    bierWeinKonsumMitPromilleErlaubt 16 4 = true ∧
    bierWeinKonsumMitPromilleErlaubt 16 5 = false ∧
    bierWeinKonsumMitPromilleErlaubt 18 5 = true := by
  decide

/-- Ab 16 gibt es keine Ausgehzeiten mehr. -/
theorem ab_16_keine_ausgehzeit (a : Aufenthalt) (h16 : 16 ≤ a.alter) :
    aufenthaltErlaubt a = true := by
  have h14 : ¬ a.alter < 14 := by omega
  have h16' : ¬ a.alter < 16 := by omega
  simp [aufenthaltErlaubt, erlaubteZeit, h14, h16']

/-- § 12 Abs 3 nennt Tabak, Shisha und E-Zigarette, keine Nikotinbeutel; ob Abs 4 (Stoffe, die Süchtigkeit hervorrufen können)
    sie erfasst, ist offen. -/
def nikotinbeutelVerboten (alter : Nat) : Grundlagen.Wertung.Wertung :=
  if jung alter then .offen else .nein

end AustrianLawLean.KJSG
