import AustrianLawLean.KtnSHG.Fassungen
import AustrianLawLean.Grundlagen.Wertung
/-!
# K-SHG 2021: Einsatz der eigenen Mittel und Rechtsverfolgung (§§ 8 und 9)

Fassung: RIS, Stand 25. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 (Gesetzesnummer 20000380), § 8
(`LKT40019896`, ab 1. Jänner 2025; davor `LKT40015147` und `LKT40018059`), § 9 (`LKT40015148`).

Zitate (wörtlich, Auszüge):
* **§ 8 Abs 4:** „Nicht als Einkommen oder Leistung Dritter sind zu berücksichtigen“
* **§ 8 Abs 4 Z 5:** „freiwillige Geldleistungen der freien Wohlfahrtspflege oder von Dritten, außer diese Leistungen werden bereits
  für einen ununterbrochenen Zeitraum von vier Monaten gewährt oder erreichen ein Ausmaß, dass keine Leistungen der Sozialhilfe mehr
  erforderlich werden“
* **§ 8 Abs 5 Satz 1:** „Hilfe suchenden Personen, die während des Bezuges von Leistungen nach § 12 eine Erwerbstätigkeit aufnehmen,
  ist ein Freibetrag von 35 vH des hieraus erzielten monatlichen Nettoeinkommens, höchstens jedoch von 20 vH des Betrages nach § 12
  Abs. 2 Z 1, für eine Dauer von zwölf Monaten einzuräumen.“
* **§ 8 Abs 5 Satz 2 (seit 1. Mai 2023):** „Die neuerliche Einräumung des Freibetrages setzt einen Abstand von mindestens 24 Monaten
  zur letzten Gewährung eines Freibetrages voraus.“
* **§ 8 Abs 6 Z 3:** „soweit das verwertbare Vermögen einen Wert von 600 vH des Betrages nach § 12 Abs. 2 Z 1 nicht übersteigt.“
* **§ 9 Abs 1 Satz 1:** „Hilfe suchende Personen haben Ansprüche gegen Dritte, bei deren Erfüllung Leistungen nach §§ 12 oder 16
  Abs. 1 oder 2 nicht oder nicht in diesem Ausmaß zu leisten wären, zu verfolgen, soweit dies nicht offenbar aussichtslos oder
  unzumutbar ist.“

Der Betrag nach § 12 Abs 2 Z 1 ist der Netto-Ausgleichszulagen-Richtsatz für Alleinstehende; er ist ein Parameter in Cent. Rundungen
regelt das Gesetz nicht; die Division rundet ab (**Lesart**).

## Geltungsbeginn
Die Funktionen mit Stichtag geben vor dem 1. Jänner 2021 `none`. Z 9 und Z 10 des § 8 Abs 4 und Satz 2 des Abs 5 gibt es seit
1. Mai 2023, Z 11 und Z 12 seit 1. Jänner 2025. Bis 30. April 2023 stand in § 8 Abs 3 Z 2 eine Anrechnung von Partner- und
Elterneinkommen. Für bei Inkrafttreten laufende Leistungen nach dem 1. Mai 2023 gilt Art. IV Abs. 3 LGBl. Nr. 29/2023 (siehe
`KtnSHG.Verfahren`).

## Rechtsprechung
Siehe `KtnSHG.Fassungen` (RIS-Abkürzung „SHG Krnt 2021“). KLVwG-1157/4/2022 (8. September 2022, Stammfassung) rechnet freiwillige
Leistungen über vier Monate an; das entspricht `anzurechnen`.

Zur Anrechnung des Angehörigeneinkommens (§ 8 Abs 3 Z 2 der Stammfassung) zwei Erkenntnisse des VfGH zu gleichartigen Regeln anderer
Gesetze:
* VfGH 20. September 2024, G147/2022 (ECLI:AT:VFGH:2024:G147.2022): Die Anrechnung des ganzen den eigenen Bedarf übersteigenden
  Elterneinkommens ohne Rücksicht auf weitere Unterhaltspflichten im Kärntner Chancengleichheitsgesetz (§ 6 Abs 1 lit b idF LGBl.
  Nr. 23/2021) war verfassungswidrig.
* VfGH 5. März 2026, G134/2025 (ECLI:AT:VFGH:2026:G134.2025): § 7 Abs 1 des Sozialhilfe-Grundsatzgesetzes wurde nicht aufgehoben,
  weil er verfassungskonform auszulegen ist: Was für weitere Unterhaltspflichten verwendet oder auf die Leistungen anderer
  Bezugsberechtigter in der Haushaltsgemeinschaft angerechnet wird, »steht es jedenfalls nicht zur Verfügung«.

§ 8 Abs 3 K-SHG selbst ist nicht aufgehoben; betroffen ist nur die Stammfassung (bis 30. April 2023). `partnerAnteilStamm` gibt deshalb
nur dann einen Betrag, wenn es keine weiteren Unterhaltspflichten und keine weiteren Bezugsberechtigten gibt, sonst `offen`.

## Befunde
* **Der Freibetrag ist ab rund 57 v. H. des Richtsatzes gedeckelt (`freibetrag_deckel_genau`):** 35 v. H. des Nettoeinkommens erreichen
  20 v. H. des Richtsatzes, wenn das Einkommen vier Siebtel des Richtsatzes erreicht; darüber bringt ein höheres Einkommen keinen höheren
  Freibetrag (`freibetrag_konstant_ueber_deckel`).
* **Der Abstand von 24 Monaten hat keinen genannten Anfangspunkt (`wiedergewaehrung_zwei_lesarten`):** ‚Zur letzten Gewährung‘ kann vom
  Beginn oder vom Ende des Zwölfmonatszeitraums gemessen werden. Das Modell gibt `ja`, wenn auch die strengere, `nein`, wenn keine
  Messung 24 Monate erreicht, sonst `offen`.

## Nicht modelliert
* § 7 Abs 1 Satz 2 (keine soziale Notlage bei ausreichender Vorsorge durch andere Gesetze oder bei dort zugelassenen Zugriffen Dritter
  unter das Leistungsniveau) und die Subsidiarität nach § 7 Abs 2.
* Die Verordnung über Form und Zeitpunkt des Zuflusses (§ 8 Abs 2 Satz 2) und die Verordnung nach Abs 4 Z 8 (nur als Tatsache ‚benannt‘).
* Die Sicherstellung von Liegenschaftsvermögen nach § 8 Abs 7 in der Stammfassung.
* § 9 Abs 2 und 3 (Anspruchsübergang, siehe `KtnSHG.Ersatz`; unmittelbare Unterstützung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 8, 9 K-SHG 2021 (Einkommen, Freibetrag, Vermögen, Rechtsverfolgung) | `freibetrag_deckel_genau`, `vermoegen_grenze`, `wiedergewaehrung_zwei_lesarten`
namespace AustrianLawLean.KtnSHG.Einsatz
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnSHG.Fassungen

/-- Zuflüsse, die § 8 Abs 4 (und in der Stammfassung Abs 3 Z 2) behandelt. Die Angaben, an denen eine Ausnahme hängt, stehen am Fall. -/
inductive Zufluss where
  /-- Familienbeihilfe (Z 1). -/
  | familienbeihilfe
  /-- Absetzbeträge nach § 33 Abs 3 und 4 EStG und Familienbonus Plus (Z 2). -/
  | absetzbetrag
  /-- Pflegegeld oder pflegebezogene Geldleistung (Z 3): bei der pflegebedürftigen Person selbst oder bei einer Person, die
      pflegebedürftige Angehörige im Sinn des § 10 Abs 5 Z 4 überwiegend betreut. -/
  | pflegegeld (selbstPflegebeduerftig ueberwiegendBetreuend : Bool)
  /-- Leistungen der Krankenversicherung nach § 16 (Z 4). -/
  | krankenversicherung
  /-- Freiwillige Geldleistungen (Z 5): Dauer des ununterbrochenen Bezugs in vollen Monaten; `macht` = so hoch, dass keine Sozialhilfe
      mehr erforderlich ist. -/
  | freiwillig (monateUnunterbrochen : Nat) (machtSozialhilfeEntbehrlich : Bool)
  /-- Leistungen nach diesem Gesetz (Z 6). -/
  | diesesGesetz
  /-- Leistungen des Sozialentschädigungsrechts (Z 7); ausgenommen einkommensabhängige mit Sozialunterstützungscharakter. -/
  | sozialentschaedigung (einkommensabhaengigMitUnterstuetzungscharakter : Wertung)
  /-- Leistung aus öffentlichen Mitteln für einen Sonderbedarf (Z 8), durch Verordnung benannt. -/
  | sonderbedarf (perVerordnungBenannt : Bool)
  /-- Krisenbedingte Leistung des Bundes (Z 9): gesamtstaatliches Interesse am Verbleib und bundesgesetzlich ausdrücklich als nicht
      anrechenbar bezeichnet. -/
  | krisenleistungBund (gesamtstaatlichesInteresse : Wertung) (ausdruecklichNichtAnrechenbar : Bool)
  /-- Unterstützung für Pflegeverhältnisse oder junge Erwachsene nach dem K-KJHG (Z 10). -/
  | kjhUnterstuetzung
  /-- Schulungszuschlag des Arbeitsmarktservice (Z 11). -/
  | schulungszuschlag
  /-- Schmerzengeld, Versehrtenrente und die weiteren Leistungen der Z 12. -/
  | schmerzengeld
  /-- Jede andere Einkunft (Abs 2 Satz 1). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Ausnahme des § 8 Abs 4 am Stichtag: `ja` = der Zufluss ist nicht zu berücksichtigen. Ziffern, die am Stichtag noch nicht im Gesetz
    standen, nehmen nichts aus (Wortlaut: Einkommen sind alle Einkünfte, „soweit dieses Gesetz nicht anderes bestimmt“). -/
def ausnahmeAb (f : Fassung) : Zufluss → Wertung
  | .familienbeihilfe => ja
  | .absetzbetrag => ja
  | .pflegegeld selbst betreuend => ofBool (selbst || betreuend)
  | .krankenversicherung => ja
  | .freiwillig monate entbehrlich => ofBool (decide (monate < 4) && !entbehrlich)
  | .diesesGesetz => ja
  | .sozialentschaedigung w => nicht w
  | .sonderbedarf b => ofBool b
  | .krisenleistungBund interesse bezeichnet =>
      if f = .stamm then nein else und interesse (ofBool bezeichnet)
  | .kjhUnterstuetzung => if f = .stamm then nein else ja
  | .schulungszuschlag => if f = .novelle2025 then ja else nein
  | .schmerzengeld => if f = .novelle2025 then ja else nein
  | .sonstige => nein

/-- § 8 Abs 2 und 4: Ist der Zufluss als eigenes Mittel zu berücksichtigen? `none` vor dem 1. Jänner 2021. -/
def anzurechnen (stichtag : Datum) (z : Zufluss) : Option Wertung :=
  (fassung stichtag).map (fun f => nicht (ausnahmeAb f z))

/-- Die Ausnahme für freiwillige Leistungen endet mit dem vierten Monat ununterbrochenen Bezugs oder wenn keine Sozialhilfe mehr nötig
    wäre. Beide Grenzen. -/
theorem freiwillig_grenze :
    anzurechnen ⟨2026, 1, 1⟩ (.freiwillig 3 false) = some nein ∧ anzurechnen ⟨2026, 1, 1⟩ (.freiwillig 4 false) = some ja ∧
    anzurechnen ⟨2026, 1, 1⟩ (.freiwillig 0 true) = some ja := by decide

/-- Pflegegeld bleibt außer Betracht beim Pflegebedürftigen selbst und bei der überwiegend betreuenden Person, sonst nicht. -/
theorem pflegegeld_wer :
    anzurechnen ⟨2026, 1, 1⟩ (.pflegegeld true false) = some nein ∧ anzurechnen ⟨2026, 1, 1⟩ (.pflegegeld false true) = some nein ∧
    anzurechnen ⟨2026, 1, 1⟩ (.pflegegeld false false) = some ja := by decide

/-- Schmerzengeld und Schulungszuschlag sind erst seit 1. Jänner 2025 ausgenommen; die Krisenleistungen und die Kinder- und
    Jugendhilfe-Unterstützung seit 1. Mai 2023. -/
theorem ausnahmen_nach_fassung :
    anzurechnen ⟨2024, 12, 31⟩ .schmerzengeld = some ja ∧ anzurechnen ⟨2025, 1, 1⟩ .schmerzengeld = some nein ∧
    anzurechnen ⟨2024, 12, 31⟩ .schulungszuschlag = some ja ∧ anzurechnen ⟨2025, 1, 1⟩ .schulungszuschlag = some nein ∧
    anzurechnen ⟨2023, 4, 30⟩ .kjhUnterstuetzung = some ja ∧ anzurechnen ⟨2023, 5, 1⟩ .kjhUnterstuetzung = some nein ∧
    anzurechnen ⟨2023, 4, 30⟩ (.krisenleistungBund ja true) = some ja ∧
    anzurechnen ⟨2023, 5, 1⟩ (.krisenleistungBund ja true) = some nein ∧
    anzurechnen ⟨2023, 5, 1⟩ (.krisenleistungBund offen true) = some offen ∧
    anzurechnen ⟨2023, 5, 1⟩ (.krisenleistungBund offen false) = some ja ∧
    anzurechnen ⟨2020, 12, 31⟩ .familienbeihilfe = none := by decide

/-- Keine Fassung nimmt eine sonstige Einkunft aus: In jeder der drei Fassungen ist sie anzurechnen. -/
theorem sonstige_immer (d : Datum) (w : Wertung) (h : anzurechnen d .sonstige = some w) : w = ja := by
  simp only [anzurechnen, Option.map_eq_some_iff] at h
  obtain ⟨f, _, rfl⟩ := h
  cases f <;> rfl

example : anzurechnen ⟨2022, 3, 1⟩ .sonstige = some ja := by decide

/-- Wessen Einkommen § 8 Abs 3 Z 2 der Stammfassung nennt. -/
inductive Angehoerig where
  /-- Unterhaltspflichtige Ehegatten, eingetragene Partner oder Lebensgefährten. -/
  | partner
  /-- Unterhaltspflichtiger Elternteil; zählt nur bei nicht im Sinn des § 24 Abs 2 Z 4 lit b selbsterhaltungsfähigen Hilfesuchenden. -/
  | elternteil (selbsterhaltungsfaehig : Wertung)
  deriving DecidableEq, Repr

/-- § 8 Abs 3 Z 2 der Stammfassung (bis 30. April 2023): Vom Einkommen der im gemeinsamen Haushalt lebenden unterhaltspflichtigen
    Ehegatten, eingetragenen Partner, Lebensgefährten oder Elternteile (Haushalt und Unterhaltspflicht vorausgesetzt) zählt der Teil, der
    den für diese Person nach § 12 vorgesehenen Betrag übersteigt; bei Elternteilen nur, wenn die Hilfe suchende Person nicht
    selbsterhaltungsfähig ist. `weitere` sagt, ob der Angehörige weitere Unterhaltspflichten gegenüber Dritten hat oder sein Einkommen
    auf Leistungen anderer Bezugsberechtigter der Haushaltsgemeinschaft angerechnet wird; dann ist der Anteil offen (VfGH G134/2025,
    Kopf). `none` ab 1. Mai 2023 (die Ziffer ‚entfällt‘) und vor 2021; `some none` = offen. -/
def partnerAnteilStamm (stichtag : Datum) (wer : Angehoerig) (einkommenCent bedarfCent : Nat) (weitere : Wertung) :
    Option (Option Nat) :=
  if fassung stichtag ≠ some .stamm then none else
  let anteil := einkommenCent - bedarfCent
  if anteil = 0 ∨ wer = .elternteil .ja then some (some 0)
  else if wer = .elternteil .offen then some none
  else if weitere = .nein then some (some anteil) else some none

/-- Bis zum eigenen Bedarf zählt nichts, darüber jeder Cent; beim Elternteil nur ohne Selbsterhaltungsfähigkeit; ab 1. Mai 2023
    keine Aussage. -/
theorem partner_grenze :
    partnerAnteilStamm ⟨2023, 4, 30⟩ .partner 100000 100000 nein = some (some 0) ∧
    partnerAnteilStamm ⟨2023, 4, 30⟩ .partner 100001 100000 nein = some (some 1) ∧
    partnerAnteilStamm ⟨2023, 4, 30⟩ .partner 100001 100000 ja = some none ∧
    partnerAnteilStamm ⟨2023, 4, 30⟩ .partner 100001 100000 offen = some none ∧
    partnerAnteilStamm ⟨2023, 4, 30⟩ .partner 100000 100000 ja = some (some 0) ∧
    partnerAnteilStamm ⟨2023, 4, 30⟩ (.elternteil nein) 100001 100000 nein = some (some 1) ∧
    partnerAnteilStamm ⟨2023, 4, 30⟩ (.elternteil nein) 100001 100000 ja = some none ∧
    partnerAnteilStamm ⟨2023, 4, 30⟩ (.elternteil ja) 100001 100000 ja = some (some 0) ∧
    partnerAnteilStamm ⟨2023, 4, 30⟩ (.elternteil offen) 100001 100000 nein = some none ∧
    partnerAnteilStamm ⟨2023, 5, 1⟩ .partner 100001 100000 nein = none := by decide

/-- § 8 Abs 5 Satz 1: 35 v. H. des Nettoeinkommens aus der aufgenommenen Erwerbstätigkeit, höchstens 20 v. H. des Richtsatzes (Cent,
    abgerundet). -/
def freibetrag (nettoCent richtsatzCent : Nat) : Nat := min (nettoCent * 35 / 100) (richtsatzCent * 20 / 100)

/-- Der Freibetrag übersteigt nie den Deckel und nie 35 v. H. des Einkommens. -/
theorem ktn_freibetrag_grenzen (n r : Nat) : freibetrag n r ≤ r * 20 / 100 ∧ freibetrag n r ≤ n * 35 / 100 := by
  unfold freibetrag; omega

/-- Mehr Einkommen mindert den Freibetrag nie. -/
theorem freibetrag_steigt (n m r : Nat) (h : n ≤ m) : freibetrag n r ≤ freibetrag m r := by
  unfold freibetrag; omega

/-- **Wo der Deckel greift** (Richtsatz `700 · k` Cent, damit die Rechnung aufgeht): Bei einem Nettoeinkommen von `400 · k`, also vier
    Siebteln des Richtsatzes, sind 35 v. H. genau 20 v. H. des Richtsatzes. -/
theorem freibetrag_deckel_genau (k : Nat) : (400 * k) * 35 / 100 = (700 * k) * 20 / 100 := by omega

/-- Ab diesem Einkommen bleibt der Freibetrag beim Deckel. -/
theorem freibetrag_konstant_ueber_deckel (n k : Nat) (h : 400 * k ≤ n) : freibetrag n (700 * k) = 140 * k := by
  unfold freibetrag; omega

example : freibetrag 40000 70000 = 14000 ∧ freibetrag 39999 70000 = 13999 ∧ freibetrag 90000 70000 = 14000 := by decide
example : freibetrag 90000 (700 * 100) = 140 * 100 := freibetrag_konstant_ueber_deckel 90000 100 (by decide)

/-- § 8 Abs 5: Läuft der Freibetrag im Monat `m` seit der Aufnahme der Erwerbstätigkeit (erster Monat ist 1)? Die Person muss die
    Tätigkeit während des Bezugs von Leistungen nach § 12 aufgenommen haben. `none` vor 2021. -/
def freibetragLaeuft (stichtag : Datum) (waehrendBezugAufgenommen : Bool) (monat : Nat) : Option Bool :=
  (fassung stichtag).map (fun _ => waehrendBezugAufgenommen && decide (1 ≤ monat) && decide (monat ≤ 12))

/-- Der zwölfte Monat zählt, der dreizehnte nicht; wer die Arbeit nicht während des Bezugs aufnimmt, bekommt keinen Freibetrag. -/
theorem freibetrag_dauer :
    freibetragLaeuft ⟨2026, 1, 1⟩ true 12 = some true ∧ freibetragLaeuft ⟨2026, 1, 1⟩ true 13 = some false ∧
    freibetragLaeuft ⟨2026, 1, 1⟩ false 1 = some false := by decide

/-- § 8 Abs 5 Satz 2: neuerliche Einräumung bei einem Abstand von mindestens 24 Monaten zur letzten Gewährung. Eingaben: volle Monate
    seit dem Beginn und seit dem Ende des letzten Zeitraums. **Lesart:** `ja`, wenn auch vom Ende 24 Monate liegen; `nein`, wenn nicht
    einmal vom Beginn; sonst `offen`. `none` vor dem 1. Mai 2023 (die Stammfassung sagt zum Abstand nichts) und vor 2021. -/
def neuerlich (stichtag : Datum) (monateSeitBeginn monateSeitEnde : Nat) : Option Wertung :=
  match fassung stichtag with
  | none => none
  | some .stamm => none
  | some _ => some (if 24 ≤ monateSeitEnde then ja else if monateSeitBeginn < 24 then nein else offen)

/-- Die Grenzen des Abstands: 24 Monate seit dem Ende reichen; 23 seit dem Beginn reichen nicht; dazwischen offen. -/
theorem wiedergewaehrung_zwei_lesarten :
    neuerlich ⟨2026, 1, 1⟩ 36 24 = some ja ∧ neuerlich ⟨2026, 1, 1⟩ 23 11 = some nein ∧
    neuerlich ⟨2026, 1, 1⟩ 30 18 = some offen ∧ neuerlich ⟨2026, 1, 1⟩ 24 12 = some offen ∧
    neuerlich ⟨2022, 1, 1⟩ 30 18 = none := by decide

/-- Tatsachen zu einem Vermögensgegenstand nach § 8 Abs 6 Z 1 und 2. -/
structure Gegenstand where
  /-- Zur Erwerbsausübung oder für angemessene geistig-kulturelle Bedürfnisse erforderlich (lit a). -/
  erwerbOderKultur : Bool
  /-- Angemessener Hausrat (lit b). -/
  hausrat : Bool
  /-- Kraftfahrzeug, berufsbedingt oder wegen besonderer Umstände erforderlich (lit c). -/
  kfzErforderlich : Bool
  /-- Dient dem unmittelbaren Wohnbedarf der Person oder ihrer unterhaltsberechtigten Angehörigen (Z 2). -/
  wohnbedarf : Bool
  /-- Würde die Verwertung sonst eine soziale Notlage auslösen, verlängern oder ihre Überwindung gefährden (Z 1)? -/
  notlageGefaehrdet : Wertung

/-- § 8 Abs 6 Z 1 und 2: Ist der Gegenstand von Anrechnung und Bewertung ausgenommen? Die lit a bis c sind Beispiele der Z 1. -/
def schonvermoegen (stichtag : Datum) (g : Gegenstand) : Option Wertung :=
  (fassung stichtag).map (fun _ =>
    oder (ofBool (g.erwerbOderKultur || g.hausrat || g.kfzErforderlich || g.wohnbedarf)) g.notlageGefaehrdet)

/-- Muster: ein Sparbuch ohne besonderen Zweck. -/
def musterSparbuch : Gegenstand :=
  { erwerbOderKultur := false, hausrat := false, kfzErforderlich := false, wohnbedarf := false, notlageGefaehrdet := nein }

/-- Jeder der vier Tatbestände reicht; ein Sparbuch ist keiner; bei offener Wertung offen. -/
theorem schonvermoegen_je_grund :
    schonvermoegen ⟨2026, 1, 1⟩ { musterSparbuch with erwerbOderKultur := true } = some ja ∧
    schonvermoegen ⟨2026, 1, 1⟩ { musterSparbuch with hausrat := true } = some ja ∧
    schonvermoegen ⟨2026, 1, 1⟩ { musterSparbuch with kfzErforderlich := true } = some ja ∧
    schonvermoegen ⟨2026, 1, 1⟩ { musterSparbuch with wohnbedarf := true } = some ja ∧
    schonvermoegen ⟨2026, 1, 1⟩ musterSparbuch = some nein ∧
    schonvermoegen ⟨2026, 1, 1⟩ { musterSparbuch with notlageGefaehrdet := offen } = some offen := by decide

/-- § 8 Abs 6 Z 3: Vom sonstigen verwertbaren Vermögen zählt nur, was 600 v. H. des Richtsatzes übersteigt. `ausZ12Cent` ist der Teil des
    Vermögens aus Zahlungen nach § 8 Abs 4 Z 12 (Schmerzengeld, Versehrtenrente und weitere); seit 1. Jänner 2025 ist er nach dem
    Schlussteil der Z 12 nicht als Vermögen zu berücksichtigen. -/
def vermoegenAnzurechnen (stichtag : Datum) (verwertbarCent ausZ12Cent richtsatzCent : Nat) : Option Nat :=
  (fassung stichtag).map (fun f =>
    verwertbarCent - (if f = .novelle2025 then ausZ12Cent else 0) - 6 * richtsatzCent)

/-- Ohne Zahlungen nach Z 12 ist nichts anzurechnen genau dann, wenn das Vermögen den Wert von sechs Richtsätzen nicht übersteigt. -/
theorem vermoegen_grenze (d : Datum) (v r a : Nat) (h : vermoegenAnzurechnen d v 0 r = some a) : a = 0 ↔ v ≤ 6 * r := by
  simp only [vermoegenAnzurechnen, Option.map_eq_some_iff] at h
  obtain ⟨_, _, rfl⟩ := h
  simp only [ite_self, Nat.sub_zero]
  omega

/-- Die Zahlungen nach Z 12 bleiben erst seit 1. Jänner 2025 außer Betracht. -/
theorem vermoegen_z12 :
    vermoegenAnzurechnen ⟨2024, 12, 31⟩ 900000 300000 100000 = some 300000 ∧
    vermoegenAnzurechnen ⟨2025, 1, 1⟩ 900000 300000 100000 = some 0 := by decide

example : vermoegenAnzurechnen ⟨2026, 1, 1⟩ 600000 0 100000 = some 0 ∧
    vermoegenAnzurechnen ⟨2026, 1, 1⟩ 600001 0 100000 = some 1 := by decide
example : (0 : Nat) = 0 ↔ 500000 ≤ 6 * 100000 := vermoegen_grenze ⟨2026, 1, 1⟩ 500000 100000 0 (by decide)

/-- § 9 Abs 1 und § 24 Abs 2: Tatsachen zu einem Anspruch gegen Dritte. -/
structure Drittanspruch where
  /-- Seine Erfüllung würde Leistungen nach §§ 12 oder 16 Abs 1 oder 2 ganz oder teilweise entbehrlich machen. -/
  mindertSozialhilfe : Bool
  /-- Offenbar aussichtslos (Abs 1 Satz 1). -/
  aussichtslos : Wertung
  /-- Unzumutbar (Abs 1 Satz 1). -/
  unzumutbar : Wertung
  /-- Ein Fall des § 24 Abs 2 liegt vor (dann wird die Unzumutbarkeit jedenfalls angenommen, Abs 1 Satz 2; Z 1 und 2 sind Wertungen). -/
  fallDes24Abs2 : Wertung

/-- § 9 Abs 1: Muss die Person den Anspruch verfolgen? -/
def verfolgungspflicht (stichtag : Datum) (a : Drittanspruch) : Option Wertung :=
  (fassung stichtag).map (fun _ =>
    und (ofBool a.mindertSozialhilfe)
      (und (nicht a.aussichtslos) (nicht (oder a.fallDes24Abs2 a.unzumutbar))))

/-- Muster: ein Lohnanspruch, weder aussichtslos noch unzumutbar. -/
def musterLohn : Drittanspruch :=
  { mindertSozialhilfe := true, aussichtslos := nein, unzumutbar := nein, fallDes24Abs2 := nein }

/-- Ein Fall des § 24 Abs 2 schließt die Pflicht aus, auch wenn die Unzumutbarkeit sonst offen wäre; Aussichtslosigkeit ebenso. -/
theorem verfolgung_grenzen :
    verfolgungspflicht ⟨2026, 1, 1⟩ musterLohn = some ja ∧
    verfolgungspflicht ⟨2026, 1, 1⟩ { musterLohn with fallDes24Abs2 := ja, unzumutbar := offen } = some nein ∧
    verfolgungspflicht ⟨2026, 1, 1⟩ { musterLohn with fallDes24Abs2 := offen } = some offen ∧
    verfolgungspflicht ⟨2026, 1, 1⟩ { musterLohn with aussichtslos := ja, unzumutbar := offen } = some nein ∧
    verfolgungspflicht ⟨2026, 1, 1⟩ { musterLohn with unzumutbar := offen } = some offen ∧
    verfolgungspflicht ⟨2026, 1, 1⟩ { musterLohn with mindertSozialhilfe := false } = some nein := by decide

end AustrianLawLean.KtnSHG.Einsatz
