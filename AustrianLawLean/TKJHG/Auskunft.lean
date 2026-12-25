import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Tiroler Kinder- und Jugendhilfegesetz (TKJHG): Auskunft, Akteneinsicht (§ 14) und Aufbewahrung (§ 17 Abs 5, 6, § 35 Abs 5)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Gesetzesnummer 20000550. Dokumentnummern: § 14 `LTI40052701` (ab
1. 9. 2025), § 17 `LTI40045538` (ab 1. 2. 2021), § 35 `LTI40052702` (ab 1. 9. 2025). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlaut

§ 14 Abs 4: „Die Ausübung des Rechts nach Abs. 3 steht Minderjährigen zu, sobald sie über die notwendige Entscheidungsfähigkeit
verfügen. Das Vorliegen von Entscheidungsfähigkeit ist ab der Vollendung des 14. Lebensjahres zu vermuten.“

§ 17 Abs 5 Satz 1: „Der Kinder- und Jugendhilfeträger hat Dokumentationen von Pflege- und Adoptivkindern sowie von Minderjährigen
und jungen Erwachsenen, denen volle Erziehung gewährt wurde, 50 Jahre ab dem vollendeten 18. Lebensjahr des Minderjährigen bzw.
des jungen Erwachsenen aufzubewahren.“

§ 35 Abs 5 Satz 1 bis 3: „Informationen über Eltern und Minderjährige sind zu dokumentieren und mindestens 50 Jahre ab der
rechtskräftigen Bewilligung der Adoption aufzubewahren. Adoptiveltern können aus besonders wichtigen Gründen darüber Auskunft
verlangen. Nach Vollendung des 14. Lebensjahres steht dieses Recht dem Adoptivkind selbst zu.“

## Rechtsprechung

* Abfragen `TKJHG §14` (Vwgh, Lvwg) und Wörter Akteneinsicht Tiroler Kinder- und Jugendhilfegesetz (Vwgh, Lvwg, Justiz):
  0 Treffer in den Rechtssätzen (25. 12. 2026).

## Lesarten

* **Erziehungshilfe bei Minderjährigen.** § 14 Abs 3 gewährt Akteneinsicht „Minderjährigen und Erwachsenen, denen als
  Minderjährige oder junge Erwachsene Erziehungshilfen gewährt wurden“. Ob der Relativsatz auch für Minderjährige gilt, lässt
  der Satzbau offen: Ein Minderjähriger ohne Erziehungshilfe erhält `offen`.
* **Vermutung ab 14.** Wie in der Steiermark: Die Vermutung ist widerlegbar (`vermutungWiderlegt`).
* **Aufbewahrung.** Die Frist beginnt mit dem 18. Geburtstag; am letzten Tag (Geburtstag mit 68 bzw. 28) ist noch
  aufzubewahren. Das Wochenende verschiebt nichts (keine Handlung am Ende).
* **Adoption (§ 35 Abs 5).** ‚Mindestens 50 Jahre‘ ist eine Untergrenze: danach sagt der Satz nichts (`offen`). Ob die
  Adoptiveltern ab dem 14. Lebensjahr des Kindes weiter Auskunft verlangen können, sagt der Text nicht ausdrücklich (`offen`);
  ob das Kind ‚besonders wichtige Gründe‘ braucht, ebenso.
* **Nicht genannte Fälle** (etwa eine private Einrichtung und Gefährdungsmeldungen): `none`, das Gesetz sagt dazu nichts.

## Befunde

* Der Träger und die beauftragte Einrichtung haben nicht dieselben Gegenstände: Abs 5 nennt für den Träger Gefährdungsmeldungen
  und den psychologischen Dienst, nicht aber soziale Dienste; Abs 6 nennt für die Einrichtung soziale Dienste, aber keine
  Gefährdungsmeldungen (`tkjhg_aufbewahrung_nicht_deckungsgleich`). Die Gefährdungsabklärung ist dem Träger vorbehalten
  (§ 4 Abs 2), was das Fehlen in Abs 6 erklären kann.

## Geltungsbeginn

§ 14 in dieser Fassung seit 1. 9. 2025, § 17 seit 1. 2. 2021 (RIS). Frühere Fassungen wurden nicht gelesen: Vor diesen Tagen geben
die Funktionen `offen` bzw. `none`.

## Nicht modelliert

* § 14 Abs 1 (Amtshilfe), Abs 2 Sätze zum Verfahren (Informationsfreiheitsgesetz, Weiterleitung, Schriftform, Art 15 DSGVO).
* § 17 Abs 1 bis 4 (Inhalt der Dokumentation, Übergabe); § 45 Abs 8 (eigene Fristen für die Aufbewahrung personenbezogener
  Daten: 50 bzw. 10 Jahre ab dem 18. Lebensjahr, sonst nur solange erforderlich); § 13 (Verschwiegenheit: Strafe in `Strafen`); § 35 Abs 1 bis 4 (Mitwirkung an der Adoption).
-/

-- Modultabelle: §§ 14, 17, 35 Abs 5 TKJHG | `tkjhg_aufbewahrung_nicht_deckungsgleich`

namespace AustrianLawLean.TKJHG.Auskunft

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 14 Abs 2 Satz 1 und 2: Auskunft an Eltern, Pflegepersonen und mit der Obsorge in Pflege und Erziehung betraute Personen
(auch ehemals Betraute, Pflegepersonen schon bei der Begründung des Pflegeverhältnisses). **Annahme:** Es geht um eine
Tatsache, die § 14 erfasst. -/
def auskunftEltern (stichtag : Datum) (schutzwuerdigeInteressenGefaehrdet : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2025, 9, 1⟩ then .offen else Wertung.nicht schutzwuerdigeInteressenGefaehrdet

/-- Lage eines Antrags auf Akteneinsicht (§ 14 Abs 3 und 4). -/
structure Einsicht where
  geburt : Datum
  /-- Der Person wurde als Minderjährige oder junge Erwachsene eine Erziehungshilfe gewährt. -/
  erziehungshilfeGewaehrt : Bool
  /-- Entscheidungsfähigkeit, wenn keine Vermutung gilt (unter 14). -/
  entscheidungsfaehig : Wertung
  /-- Ist die Vermutung ab 14 widerlegt? -/
  vermutungWiderlegt : Wertung
  /-- Abs 3 Satz 2: Die Einsicht in diesen Aktenteil gefährdet die Aufgaben der Behörde, den Zweck des Verfahrens oder
  berechtigte Interessen Dritter. -/
  ausnahmeGrund : Wertung

/-- § 14 Abs 3 und 4: Ist in diesen Aktenteil Einsicht zu gewähren? **Annahme:** Es geht um Akten über Tatsachen, die § 14
erfasst. Das `nein` für Erwachsene ohne gewährte Erziehungshilfe sagt nur, dass § 14 Abs 3 ihnen keine Einsicht gibt, nicht,
dass andere Vorschriften sie ausschließen. -/
def akteneinsicht (stichtag : Datum) (e : Einsicht) : Wertung :=
  if Datum.lt stichtag ⟨2025, 9, 1⟩ then .offen
  else if Datum.vollendetAmAnfang e.geburt stichtag 18 then
    if e.erziehungshilfeGewaehrt then Wertung.nicht e.ausnahmeGrund else .nein
  else
    let faehig := if Datum.vollendetAmAnfang e.geburt stichtag 14 then Wertung.nicht e.vermutungWiderlegt else e.entscheidungsfaehig
    Wertung.und (if e.erziehungshilfeGewaehrt then .ja else .offen) (Wertung.und faehig (Wertung.nicht e.ausnahmeGrund))

/-- Was die Dokumentation betrifft. -/
inductive Gegenstand where
  /-- Pflege- oder Adoptivkind. -/
  | pflegeOderAdoptivkind
  | volleErziehung
  /-- Gefährdungsmeldungen und Gefährdungsabklärungen. -/
  | gefaehrdung
  | psychologischerDienst
  | unterstuetzungDerErziehung
  | sozialerDienst
  deriving DecidableEq, Repr

/-- Wer aufbewahrt: der Kinder- und Jugendhilfeträger (Abs 5) oder eine beauftragte Einrichtung oder Fachperson (Abs 6). -/
inductive Stelle where
  | traeger
  | beauftragt
  deriving DecidableEq, Repr

/-- § 17 Abs 5 und 6 (**Annahme:** auch für Akten aus der Zeit vor dem TKJHG wird nach dieser Fassung gerechnet, § 45 bleibt
unberücksichtigt): Aufbewahrungsdauer in Jahren ab dem vollendeten 18. Lebensjahr. `none`: nicht geregelt. -/
def jahre : Stelle → Gegenstand → Option Nat
  | .traeger, .pflegeOderAdoptivkind => some 50
  | .traeger, .volleErziehung => some 50
  | .traeger, .gefaehrdung => some 10
  | .traeger, .psychologischerDienst => some 10
  | .traeger, .unterstuetzungDerErziehung => some 10
  | .traeger, .sozialerDienst => none
  | .beauftragt, .volleErziehung => some 50
  | .beauftragt, .unterstuetzungDerErziehung => some 10
  | .beauftragt, .sozialerDienst => some 10
  | .beauftragt, .pflegeOderAdoptivkind => none
  | .beauftragt, .gefaehrdung => none
  | .beauftragt, .psychologischerDienst => none

/-- § 17 Abs 5 und 6: Ist die Dokumentation am Tag `stichtag` noch aufzubewahren? `none`: nicht geregelt oder vor dem 1. 2. 2021. -/
def aufzubewahren (stichtag geburt : Datum) (s : Stelle) (g : Gegenstand) : Option Bool :=
  if Datum.lt stichtag ⟨2021, 2, 1⟩ then none
  else (jahre s g).map (fun n => Datum.le stichtag (Datum.plusJahre (Datum.plusJahre geburt 18) n))

/-- § 35 Abs 5 Satz 1: mindestens 50 Jahre ab rechtskräftiger Bewilligung der Adoption aufzubewahren. -/
def adoptionsInformationAufzubewahren (bewilligung stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2025, 9, 1⟩ then .offen
  else if Datum.le stichtag (Datum.plusJahre bewilligung 50) then .ja else .offen

/-- Wer Auskunft über die Informationen zur Adoption verlangt. -/
inductive Auskunftswerber where
  | adoptiveltern
  | adoptivkind
  deriving DecidableEq, Repr

/-- § 35 Abs 5 Satz 2 und 3: Auskunft aus besonders wichtigen Gründen, ab 14 auch das Adoptivkind selbst. -/
def auskunftAdoption (stichtag geburt : Datum) (w : Auskunftswerber) (besondersWichtigeGruende : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2025, 9, 1⟩ then .offen
  else
    let ab14 := Datum.vollendetAmAnfang geburt stichtag 14
    match w with
    | .adoptiveltern => if ab14 then Wertung.und besondersWichtigeGruende .offen else besondersWichtigeGruende
    | .adoptivkind => if !ab14 then .nein else Wertung.oder besondersWichtigeGruende .offen

/-! ## Sätze und Beispiele -/

example :
    auskunftAdoption ⟨2026, 6, 14⟩ ⟨2012, 6, 15⟩ .adoptiveltern .ja = .ja ∧
    auskunftAdoption ⟨2026, 6, 15⟩ ⟨2012, 6, 15⟩ .adoptiveltern .ja = .offen ∧
    auskunftAdoption ⟨2026, 6, 15⟩ ⟨2012, 6, 15⟩ .adoptiveltern .nein = .nein ∧
    auskunftAdoption ⟨2026, 6, 14⟩ ⟨2012, 6, 15⟩ .adoptivkind .ja = .nein ∧
    auskunftAdoption ⟨2026, 6, 15⟩ ⟨2012, 6, 15⟩ .adoptivkind .ja = .ja ∧
    auskunftAdoption ⟨2025, 8, 31⟩ ⟨2012, 6, 15⟩ .adoptivkind .ja = .offen ∧
    adoptionsInformationAufzubewahren ⟨2026, 3, 1⟩ ⟨2076, 3, 1⟩ = .ja ∧
    adoptionsInformationAufzubewahren ⟨2026, 3, 1⟩ ⟨2076, 3, 2⟩ = .offen ∧
    adoptionsInformationAufzubewahren ⟨2020, 3, 1⟩ ⟨2025, 8, 31⟩ = .offen := by decide +kernel


/-- **Befund** (entfaltet die Tabelle `jahre`): Träger und beauftragte Einrichtung haben bei sozialen Diensten und bei Gefährdungsmeldungen verschiedene
Regeln; je eine der beiden Stellen schweigt. -/
theorem tkjhg_aufbewahrung_nicht_deckungsgleich :
    jahre .traeger .sozialerDienst = none ∧ jahre .beauftragt .sozialerDienst = some 10 ∧
    jahre .traeger .gefaehrdung = some 10 ∧ jahre .beauftragt .gefaehrdung = none := by decide

/-- Geboren am 15. 6. 2000: 18. Geburtstag 15. 6. 2018. 10 Jahre: bis einschließlich 15. 6. 2028; 50 Jahre: bis 15. 6. 2068. -/
example :
    aufzubewahren ⟨2028, 6, 15⟩ ⟨2000, 6, 15⟩ .traeger .gefaehrdung = some true ∧
    aufzubewahren ⟨2028, 6, 16⟩ ⟨2000, 6, 15⟩ .traeger .gefaehrdung = some false ∧
    aufzubewahren ⟨2068, 6, 15⟩ ⟨2000, 6, 15⟩ .beauftragt .volleErziehung = some true ∧
    aufzubewahren ⟨2068, 6, 16⟩ ⟨2000, 6, 15⟩ .beauftragt .volleErziehung = some false ∧
    aufzubewahren ⟨2026, 1, 1⟩ ⟨2000, 6, 15⟩ .beauftragt .gefaehrdung = none ∧
    aufzubewahren ⟨2021, 1, 31⟩ ⟨2000, 6, 15⟩ .traeger .volleErziehung = none := by decide +kernel

example :
    akteneinsicht ⟨2026, 6, 14⟩ ⟨⟨2012, 6, 15⟩, true, .nein, .nein, .nein⟩ = .nein ∧
    akteneinsicht ⟨2026, 6, 15⟩ ⟨⟨2012, 6, 15⟩, true, .nein, .nein, .nein⟩ = .ja ∧
    akteneinsicht ⟨2026, 6, 15⟩ ⟨⟨2012, 6, 15⟩, true, .nein, .ja, .nein⟩ = .nein ∧
    akteneinsicht ⟨2026, 6, 15⟩ ⟨⟨2012, 6, 15⟩, false, .ja, .nein, .nein⟩ = .offen ∧
    akteneinsicht ⟨2030, 6, 15⟩ ⟨⟨2012, 6, 15⟩, false, .ja, .nein, .nein⟩ = .nein ∧
    akteneinsicht ⟨2030, 6, 15⟩ ⟨⟨2012, 6, 15⟩, true, .nein, .ja, .nein⟩ = .ja ∧
    akteneinsicht ⟨2030, 6, 15⟩ ⟨⟨2012, 6, 15⟩, true, .ja, .nein, .ja⟩ = .nein ∧
    akteneinsicht ⟨2025, 8, 31⟩ ⟨⟨2000, 6, 15⟩, true, .ja, .nein, .nein⟩ = .offen ∧
    auskunftEltern ⟨2026, 1, 1⟩ .nein = .ja ∧ auskunftEltern ⟨2026, 1, 1⟩ .ja = .nein ∧
    auskunftEltern ⟨2025, 8, 31⟩ .nein = .offen := by decide +kernel

end AustrianLawLean.TKJHG.Auskunft
