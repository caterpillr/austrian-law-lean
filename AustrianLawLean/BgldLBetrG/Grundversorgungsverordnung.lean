import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländische Grundversorgungs-Verordnung: Höchstsätze und Freibeträge

Verordnung der Burgenländischen Landesregierung vom 12. Dezember 2023, LGBl. Nr. 93/2023 (Grundversorgungs-Verordnung),
Gesetzesnummer 20001441, in Kraft seit 21. Dezember 2023.

Fassung: RIS, Landesrecht Burgenland, Grundversorgungs-Verordnung (Gesetzesnummer 20001441), abgefragt am 31. Dezember 2026,
Fassung vom 1. Jänner 2027 unverändert: § 1 (`LBG40026081`), § 2 (`LBG40026082`). CC BY 4.0.

**Weitergeltung ab 2027 ist offen.** Die Verordnung stützt sich auf § 9 Abs 2 und 3 des Bgld. Landesbetreuungsgesetzes. Ab
1. Jänner 2027 heißt das Gesetz Bgld. Grundversorgungsgesetz und enthält dieselben Sätze unter § 12 Abs 2 und 3 (Wortlaut
verglichen: gleich). § 22 (Übergangsbestimmungen) regelt Bescheide und Verfahren, nicht die Verordnung; sie ist nicht
aufgehoben und steht in der RIS-Fassung vom 1. Jänner 2027. Ausdrücklich sagt das Gesetz nicht, dass sie weitergilt. Die
Beträge sind deshalb die bisherigen; `weitergeltungGesichert` antwortet ab 2027 `offen`.

Zitate (wörtlich):
* **§ 1 Z 1 lit b:** „für das Taschengeld von in Vollversorger-Quartieren und Quartieren für unbegleitete, minderjährige
  Flüchtlinge untergebrachten Personen pro Person und Monat 40,00 Euro“
* **§ 2 Abs 1:** „für die Person mit Einkünften aus einer Erwerbstätigkeit 110,00 Euro“ und „für jedes weitere im
  gemeinsamen Haushalt lebende Familienmitglied 80,00 Euro“
* **§ 2 Abs 2:** „wird die Grundversorgungsleistung um 65% des über dem Freibetrag liegenden Einkommens reduziert.“
* **§ 12 Abs 3 Bgld. GvG (`LBG40029979`):** „ist für die damit verbundenen Aufwendungen ein Freibetrag einzuräumen, dessen
  Höhe durch Verordnung der Landesregierung festgelegt werden kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Lesarten und Annahmen

* **Freibetrag:** Die Person mit Erwerbseinkommen zählt 110 Euro, jedes weitere Familienmitglied im gemeinsamen Haushalt
  80 Euro, als ein Betrag des Haushalts je Kalendermonat. Ob bei zwei Erwerbstätigen jede Person 110 Euro hat, sagt der Text
  nicht.
* **65 v. H.:** Das Ergebnis wird auf ganze Cent abgerundet (der Text rundet nicht).
* **Ohne Vertriebenenstatus** sagt § 2 nicht, wie das Einkommen über dem Freibetrag angerechnet wird (dafür gilt das Gesetz,
  § 7): Die Kürzung ist dann `none`.

## Befunde

* **Vertriebene verlieren nur 65 Prozent des übersteigenden Einkommens (`bgld_vertriebene_65`):** Wer allein lebt und 500 Euro
  verdient, hat 110 Euro frei; die Leistung wird um 253,50 Euro gekürzt.
* **Weitergeltung ab 2027 offen (`weitergeltung_2027_offen`).**

## Nicht modelliert

§ 3 (rückwirkende Verrechnung) und § 4 (Inkrafttreten); die Berechnung der Leistung selbst (die Sätze sind Höchstsätze der
Kosten, nicht Auszahlungsbeträge); die Anrechnung bei anderen als Vertriebenen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 Bgld. Grundversorgungs-Verordnung (Höchstsätze, Freibetrag) | `bgld_vertriebene_65`, `weitergeltung_2027_offen`

namespace AustrianLawLean.BgldLBetrG.Grundversorgungsverordnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Verordnung gilt seit dem 21. Dezember 2023. -/
def inkraft : Datum := ⟨2023, 12, 21⟩

/-- Gilt die Verordnung am `tag` sicher? Bis 31. Dezember 2026 ja, ab 2027 `offen` (siehe Kopf), vor dem Inkrafttreten `nein`. -/
def weitergeltungGesichert (tag : Datum) : Wertung :=
  if Datum.lt tag inkraft then nein else if Datum.lt tag ⟨2027, 1, 1⟩ then ja else offen

/-- **Satz (ab 2027 offen):** Am 1. Jänner 2027 ist offen, ob die Verordnung weitergilt; am 31. Dezember 2026 galt sie. -/
theorem weitergeltung_2027_offen :
    weitergeltungGesichert ⟨2026, 12, 31⟩ = ja ∧ weitergeltungGesichert ⟨2027, 1, 1⟩ = offen := by decide

example : weitergeltungGesichert ⟨2023, 12, 21⟩ = ja ∧ weitergeltungGesichert ⟨2023, 12, 20⟩ = nein := by decide

/-! ## Höchstsätze (§ 1) -/

/-- Die Posten des § 1. -/
inductive Posten where
  | unterbringungVerpflegungOrganisiert
  | taschengeld
  | freizeit
  | mieteEinzelperson
  | mieteFamilie
  | verpflegungErwachsene
  | verpflegungMinderjaehrige
  | verpflegungUnbegleitet
  | wohngruppe10
  | wohngruppe15
  | betreutesWohnen
  | pflegebeduerftige
  | schulbedarf
  | bekleidung
  deriving DecidableEq, Repr

/-- **§ 1:** Höchstsatz in Cent (je Person und Tag, Monat oder Jahr, wie im Text). Am `tag` vor dem Inkrafttreten `none`; ab 2027
ist es der bisherige Satz (`weitergeltungGesichert`). `mieteFamilie` gilt für Familien ab zwei Personen gesamt.
@key 20001441/p1/t1/satz1
@key 20001441/p1/z1
@key 20001441/p1/z2/satz1
@key 20001441/p1/z2/lita
@key 20001441/p1/z2/litb
@key 20001441/p1/z3 -/
def hoechstsatzCent (tag : Datum) (p : Posten) : Option Nat :=
  if Datum.lt tag inkraft then none else
  some (match p with
    | .unterbringungVerpflegungOrganisiert => 2500
    | .taschengeld => 4000
    | .freizeit => 1000
    | .mieteEinzelperson => 16500
    | .mieteFamilie => 33000
    | .verpflegungErwachsene => 26000
    | .verpflegungMinderjaehrige => 14500
    | .verpflegungUnbegleitet => 26000
    | .wohngruppe10 => 9500
    | .wohngruppe15 => 6350
    | .betreutesWohnen => 4050
    | .pflegebeduerftige => 248000
    | .schulbedarf => 20000
    | .bekleidung => 15000)

example : hoechstsatzCent ⟨2027, 1, 1⟩ .unterbringungVerpflegungOrganisiert = some 2500 ∧
    hoechstsatzCent ⟨2027, 1, 1⟩ .taschengeld = some 4000 ∧ hoechstsatzCent ⟨2027, 1, 1⟩ .freizeit = some 1000 ∧
    hoechstsatzCent ⟨2027, 1, 1⟩ .mieteEinzelperson = some 16500 ∧ hoechstsatzCent ⟨2027, 1, 1⟩ .mieteFamilie = some 33000 ∧
    hoechstsatzCent ⟨2027, 1, 1⟩ .verpflegungErwachsene = some 26000 ∧
    hoechstsatzCent ⟨2027, 1, 1⟩ .verpflegungMinderjaehrige = some 14500 ∧
    hoechstsatzCent ⟨2027, 1, 1⟩ .verpflegungUnbegleitet = some 26000 ∧ hoechstsatzCent ⟨2027, 1, 1⟩ .wohngruppe10 = some 9500 ∧
    hoechstsatzCent ⟨2027, 1, 1⟩ .wohngruppe15 = some 6350 ∧ hoechstsatzCent ⟨2027, 1, 1⟩ .betreutesWohnen = some 4050 ∧
    hoechstsatzCent ⟨2027, 1, 1⟩ .pflegebeduerftige = some 248000 ∧ hoechstsatzCent ⟨2027, 1, 1⟩ .schulbedarf = some 20000 ∧
    hoechstsatzCent ⟨2027, 1, 1⟩ .bekleidung = some 15000 ∧ hoechstsatzCent ⟨2023, 12, 21⟩ .bekleidung = some 15000 ∧
    hoechstsatzCent ⟨2023, 12, 20⟩ .bekleidung = none := by decide

/-! ## Freibetrag (§ 2) -/

/-- **§ 2 Abs 1:** Freibetrag in Cent je Kalendermonat der Beschäftigung: 110 Euro für die Person mit Erwerbseinkommen, je 80 Euro
für jedes weitere Familienmitglied im gemeinsamen Haushalt. Vor dem Inkrafttreten `none`; ab 2027 der bisherige Betrag.
@key 20001441/p2/abs1 -/
def freibetragCent (tag : Datum) (weitereFamilienmitglieder : Nat) : Option Nat :=
  if Datum.lt tag inkraft then none else some (11000 + 8000 * weitereFamilienmitglieder)

example : freibetragCent ⟨2027, 1, 1⟩ 0 = some 11000 ∧ freibetragCent ⟨2027, 1, 1⟩ 1 = some 19000 ∧
    freibetragCent ⟨2027, 1, 1⟩ 3 = some 35000 ∧ freibetragCent ⟨2023, 12, 20⟩ 0 = none ∧
    freibetragCent ⟨2023, 12, 21⟩ 0 = some 11000 := by decide

/-- **§ 2 Abs 2:** Um diesen Betrag in Cent wird die Grundversorgungsleistung von Fremden mit Vertriebenenstatus gekürzt: 65 v. H.
des Einkommens über dem Freibetrag, auf Cent abgerundet (Lesart). Ohne Vertriebenenstatus regelt § 2 keine Kürzung: `none`.
Die Leistung sinkt nicht unter null (Aufgabe der Aufrufer). @key 20001441/p2/abs2 -/
def kuerzungVertriebeneCent (tag : Datum) (vertrieben : Bool) (einkommenCent weitereFamilienmitglieder : Nat) : Option Nat :=
  if !vertrieben then none else
  (freibetragCent tag weitereFamilienmitglieder).map fun f => (einkommenCent - f) * 65 / 100

/-- **Satz (Vertriebene):** Bei 500 Euro Einkommen einer allein lebenden Person wird um 253,50 Euro gekürzt; mit einem weiteren
Familienmitglied um 201,50 Euro. Bis zum Freibetrag wird nichts gekürzt. -/
theorem bgld_vertriebene_65 :
    kuerzungVertriebeneCent ⟨2027, 1, 1⟩ true 50000 0 = some 25350 ∧
    kuerzungVertriebeneCent ⟨2027, 1, 1⟩ true 50000 1 = some 20150 ∧
    kuerzungVertriebeneCent ⟨2027, 1, 1⟩ true 11000 0 = some 0 ∧
    kuerzungVertriebeneCent ⟨2027, 1, 1⟩ true 11100 0 = some 65 := by decide

example : kuerzungVertriebeneCent ⟨2027, 1, 1⟩ false 50000 0 = none ∧
    kuerzungVertriebeneCent ⟨2023, 12, 20⟩ true 50000 0 = none ∧ kuerzungVertriebeneCent ⟨2027, 1, 1⟩ true 11001 0 = some 0 := by
  decide

end AustrianLawLean.BgldLBetrG.Grundversorgungsverordnung
