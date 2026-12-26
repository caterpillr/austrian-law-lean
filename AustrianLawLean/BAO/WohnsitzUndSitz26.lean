import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wohnsitz, gewöhnlicher Aufenthalt und Sitz (§§ 26 bis 27a BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 26 (`NOR12043723`),
§ 27 (`NOR12043798`), § 27a (`NOR40263549`).

Zitate:
* **§ 26 Abs 1 und 2 BAO:** „Einen Wohnsitz im Sinn der Abgabenvorschriften hat jemand dort, wo er eine Wohnung innehat
  unter Umständen, die darauf schließen lassen, daß er die Wohnung beibehalten und benutzen wird.“ „Den gewöhnlichen
  Aufenthalt im Sinn der Abgabenvorschriften hat jemand dort, wo er sich unter Umständen aufhält, die erkennen lassen,
  daß er an diesem Ort oder in diesem Land nicht nur vorübergehend verweilt.“ „Wenn Abgabenvorschriften die
  unbeschränkte Abgabepflicht an den gewöhnlichen Aufenthalt knüpfen, tritt diese jedoch stets dann ein, wenn der
  Aufenthalt im Inland länger als sechs Monate dauert.“ „In diesem Fall erstreckt sich die Abgabepflicht auch auf die
  ersten sechs Monate.“ „Das Bundesministerium für Finanzen ist ermächtigt, von der Anwendung dieser Bestimmung bei
  Personen abzusehen, deren Aufenthalt im Inland nicht mehr als ein Jahr beträgt, wenn diese im Inland weder ein Gewerbe
  betreiben noch einen anderen Beruf ausüben.“
* **§ 26 Abs 3 BAO:** „In einem Dienstverhältnis zu einer Körperschaft des öffentlichen Rechtes stehende österreichische
  Staatsbürger, die ihren Dienstort im Ausland haben (Auslandsbeamte), werden wie Personen behandelt, die ihren
  gewöhnlichen Aufenthalt am Ort der die Dienstbezüge anweisenden Stelle haben.“ „Das gleiche gilt für deren Ehegatten,
  sofern die Eheleute in dauernder Haushaltsgemeinschaft leben, und für deren minderjährige Kinder, die zu ihrem Haushalt
  gehören.“
* **§ 27 BAO:** „Körperschaften, Personenvereinigungen sowie Vermögensmassen haben ihren Sitz im Sinn der
  Abgabenvorschriften an dem Ort, der durch Gesetz, Vertrag, Satzung, Stiftungsbrief und dergleichen bestimmt ist.“
  „Fehlt es an einer solchen Bestimmung, so gilt als Sitz der Ort der Geschäftsleitung.“ „Als Ort der Geschäftsleitung
  ist der Ort anzunehmen, an dem sich der Mittelpunkt der geschäftlichen Oberleitung befindet.“
* **§ 27a Abs 1 BAO:** „Für ein Rechtsgebilde, das“ „seinen Sitz im Ausland und seinen Ort der Geschäftsleitung in
  Österreich hat,“ „einer inländischen juristischen Person des privaten Rechts vergleichbar ist und“ „nach dem Recht des
  Staates, in dem es seinen Sitz hat, rechtsfähig ist,“ „gilt Folgendes: Erledigungen sind an dieses zu richten, soweit
  es nach den Abgabenvorschriften der Abgabenschuldner ist.“ „Dies gilt auch dann, wenn es nach den Bestimmungen des
  bürgerlichen Rechts mangels Rechtsfähigkeit nicht als juristische Person zu behandeln ist.“ „Die für juristische
  Personen geltenden Abgabenvorschriften sind auf dieses Rechtsgebilde sinngemäß anzuwenden.“
* **§ 27a Abs 2 BAO:** „Die Beteiligten haften für die Abgabenschulden des Rechtsgebildes im Sinn des Abs. 1, insoweit
  sie bei diesem nicht eingebracht werden können, wenn das Rechtsgebilde bis unmittelbar vor dem Verlust seiner
  Rechtsfähigkeit (Abs. 1 Z 3) seinen Sitz nicht in einem Mitgliedstaat der Europäischen Union oder in einem Staat des
  Europäischen Wirtschaftsraumes hatte.“ „Das gilt auch dann, wenn das Rechtsgebilde seinen Sitz in einem Staat hat oder
  unmittelbar vor dem Verlust seiner Rechtsfähigkeit hatte, der die Europäische Union oder den Europäischen
  Wirtschaftsraum verlassen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 27a gilt ab dem Tag nach der Kundmachung des BGBl. I Nr. 113/2024 und ist auf alle Fälle anzuwenden, in denen der
Festsetzungsbescheid beim Inkrafttreten noch nicht bekannt gegeben war (§ 323 Abs 83 BAO).

## Rechtsprechung

Abfragen: `ris.py judikatur "BAO §26 Abs1" --gericht Vwgh --text` (116 Treffer, die ersten zehn gelesen); `ris.py
judikatur "BAO §26 Abs2" --gericht Vwgh --text` (62 Treffer, die ersten zehn gelesen); `ris.py judikatur "BAO §27
Abs2" --gericht Vwgh --text` (6 Treffer, alle gelesen). Zu § 27a nicht gesucht; Entscheidungstexte und OGH nicht abgefragt.
* **VwGH Ra 2021/13/0143** (ECLI:AT:VWGH:2025:RA2021130143.L01): »Unter dem "Innehaben" einer Wohnung ist die
  rechtliche und tatsächliche Möglichkeit, über diese Wohnung zu verfügen, insbesondere sie für den Wohnbedarf
  jederzeit benützen zu können, zu verstehen.« Das Innehaben ist Eingabe.
* **VwGH Ra 2023/15/0043** (ECLI:AT:VWGH:2025:RA2023150043.L05): »Die "Umstände" müssen objektiver Natur, d.h. durch
  das äußerlich wahrnehmbare Verhalten des Steuerpflichtigen erkennbar sein. Auf die subjektive Absicht des
  Steuerpflichtigen kommt es nicht an« (`bao_wohnsitz`).
* **VwGH Ra 2021/13/0143** (ECLI:AT:VWGH:2025:RA2021130143.L02): »Wird eine Wohnung durch ihren Eigentümer vermietet
  und hat der Eigentümer nicht die Möglichkeit zur jederzeitigen Benutzung der Wohnung, dann liegt für ihn
  hinsichtlich dieser Wohnung kein Wohnsitz vor«
* **VwGH Ra 2023/15/0053** (ECLI:AT:VWGH:2024:RA2023150053.L01): »Eine Wohnung (§ 26 Abs. 1 BAO) können
  Untermietzimmer sowie im Falle einer Dauermiete sogar Hotelzimmer sein«
* **VwGH Ra 2025/16/0023** (ECLI:AT:VWGH:2026:RA2025160023.L04): »Ein Aufenthalt ist demnach nicht schon dann
  "vorübergehend" im Sinne dieser Rechtsprechung, wenn er zeitlich begrenzt ist.« Der Rechtssatz betrifft § 5 Abs 3
  FLAG, nicht § 26 BAO.
* **VwGH 97/13/0200** (ECLI:AT:VWGH:2000:1997130200.X03): »der Mittelpunkt der geschäftlichen Oberleitung dort ist, wo
  der für die (laufende) Geschäftsführung entscheidende Wille gebildet wird, dh die für die Führung des Unternehmens
  notwendigen und wichtigen Maßnahmen getroffen werden« (`bao_sitz`).

## Befunde

* **Die Absicht zählt nicht, die erkennbaren Umstände zählen (`bao_wohnsitz_absicht_unerheblich`).**
* **Länger als sechs Monate macht unbeschränkt steuerpflichtig, rückwirkend ab dem ersten Tag
  (`bao_aufenthalt_beispiele`, `bao_aufenthalt_rueckwirkend`).**

**Annahmen:** Zeiten sind Tage. Die Dauer eines Aufenthalts zählt vom ersten bis zum letzten Tag; reicht er genau bis zu
dem Tag, der dem Beginntag sechs Monate später entspricht, lässt das Modell die Zählweise offen. Ob mehrere Aufenthalte
zusammenzurechnen sind, ist nicht geregelt (Eingabe ist ein zusammenhängender Aufenthalt).

## Nicht modelliert

* Die Zusammenrechnung unterbrochener Aufenthalte, die Ausübung der Ermächtigung nach § 26 Abs 2 Satz 4 und die
  Doppelbesteuerungsabkommen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 27, 27a BAO (Wohnsitz, gewöhnlicher Aufenthalt, Sitz, ausländisches Rechtsgebilde) | `bao_wohnsitz_absicht_unerheblich`, `bao_aufenthalt_beispiele`, `bao_aufenthalt_rueckwirkend`, `bao_haftung27a_beispiele`

namespace AustrianLawLean.BAO.WohnsitzUndSitz26

open AustrianLawLean.AVG.Fristen (Tag Datum plusMonate plusJahre tagNr)
open AustrianLawLean.Grundlagen.Wertung

/-! ## Wohnsitz (§ 26 Abs 1) -/

/-- § 26 Abs 1: Wohnsitz, wo jemand eine Wohnung innehat (er kann über sie verfügen und sie jederzeit für den Wohnbedarf
    benützen) unter Umständen, die auf Beibehalten und Benutzen schließen lassen. Die subjektive Absicht zählt nicht.
    @key p26/abs1 -/
def bao_wohnsitz (jederzeitBenuetzbar : Bool) (objektiveUmstaende : Wertung) (_absicht : Bool) : Wertung :=
  if !jederzeitBenuetzbar then .nein else objektiveUmstaende

/-- Nur die äußerlich erkennbaren Umstände zählen. -/
theorem bao_wohnsitz_absicht_unerheblich (b : Bool) (u : Wertung) : bao_wohnsitz b u true = bao_wohnsitz b u false := rfl

/-- Vermietet ohne jederzeitige Verfügung: kein Wohnsitz; sonst entscheiden die Umstände. -/
theorem bao_wohnsitz_beispiele :
    bao_wohnsitz false .ja true = .nein ∧ bao_wohnsitz true .ja false = .ja ∧ bao_wohnsitz true .nein true = .nein ∧
    bao_wohnsitz true .offen true = .offen := by decide

/-! ## Gewöhnlicher Aufenthalt (§ 26 Abs 2 und 3) -/

/-- § 26 Abs 2 Satz 2: Dauert der Aufenthalt länger als sechs Monate? `offen`, wenn er genau bis zum entsprechenden Tag
    sechs Monate nach Beginn reicht. -/
def bao_laengerAlsSechsMonate (beginn : Datum) (letzterTag : Tag) : Wertung :=
  let g := (plusMonate beginn 6).toTag
  if g < letzterTag then .ja else if letzterTag = g then .offen else .nein

/-- § 26 Abs 2 Satz 1 und 2: gewöhnlicher Aufenthalt, wenn Abgabenvorschriften daran die unbeschränkte Abgabepflicht
    knüpfen: bei nicht nur vorübergehendem Verweilen, jedenfalls bei mehr als sechs Monaten im Inland.
    @key p26/abs2/satz1
    @key p26/abs2/satz2 -/
def bao_gewoehnlicherAufenthalt (nichtNurVoruebergehend : Wertung) (beginn : Datum) (letzterTag : Tag) : Wertung :=
  Wertung.oder (bao_laengerAlsSechsMonate beginn letzterTag) nichtNurVoruebergehend

/-- Beginn 1. März 2026: bis 31. August nicht länger, 1. September offen, 2. September länger. -/
theorem bao_aufenthalt_beispiele :
    bao_gewoehnlicherAufenthalt .nein ⟨2026, 3, 1⟩ (tagNr 2026 8 31) = .nein ∧
    bao_gewoehnlicherAufenthalt .nein ⟨2026, 3, 1⟩ (tagNr 2026 9 1) = .offen ∧
    bao_gewoehnlicherAufenthalt .nein ⟨2026, 3, 1⟩ (tagNr 2026 9 2) = .ja ∧
    bao_gewoehnlicherAufenthalt .ja ⟨2026, 3, 1⟩ (tagNr 2026 4 1) = .ja ∧
    bao_gewoehnlicherAufenthalt .offen ⟨2026, 3, 1⟩ (tagNr 2026 4 1) = .offen := by decide

/-- § 26 Abs 2 Satz 3: Tritt die Pflicht wegen der Dauer ein, erstreckt sie sich auch auf die ersten sechs Monate, also ab
    dem ersten Tag des Aufenthalts.
    @key p26/abs2/satz3 -/
def bao_pflichtBeginn (beginn : Datum) (letzterTag : Tag) : Option Tag :=
  if bao_laengerAlsSechsMonate beginn letzterTag = .ja then some beginn.toTag else none

/-- Die Pflicht beginnt rückwirkend mit dem ersten Tag, nicht erst nach sechs Monaten. -/
theorem bao_aufenthalt_rueckwirkend :
    bao_pflichtBeginn ⟨2026, 3, 1⟩ (tagNr 2026 10 1) = some (tagNr 2026 3 1) ∧
    bao_pflichtBeginn ⟨2026, 3, 1⟩ (tagNr 2026 8 31) = none := by decide

/-- § 26 Abs 2 Satz 4: Darf das Bundesministerium von der Sechs-Monats-Regel absehen? Nur bei einem Aufenthalt von nicht
    mehr als einem Jahr ohne Gewerbe und ohne Beruf im Inland. Es muss nicht.
    @key p26/abs2/satz4 -/
def bao_absehenZulaessig (beginn : Datum) (letzterTag : Tag) (gewerbe andererBeruf : Bool) : Wertung :=
  if gewerbe || andererBeruf then .nein
  else
    let g := (plusJahre beginn 1).toTag
    if letzterTag < g then .ja else if letzterTag = g then .offen else .nein

/-- Bis zum Jahr ja, am entsprechenden Tag offen, danach nein; mit Gewerbe oder Beruf nie. -/
theorem bao_absehen_beispiele :
    bao_absehenZulaessig ⟨2026, 3, 1⟩ (tagNr 2027 2 28) false false = .ja ∧
    bao_absehenZulaessig ⟨2026, 3, 1⟩ (tagNr 2027 3 1) false false = .offen ∧
    bao_absehenZulaessig ⟨2026, 3, 1⟩ (tagNr 2027 3 2) false false = .nein ∧
    bao_absehenZulaessig ⟨2026, 3, 1⟩ (tagNr 2026 12 31) true false = .nein ∧
    bao_absehenZulaessig ⟨2026, 3, 1⟩ (tagNr 2026 12 31) false true = .nein := by decide

/-- Wer im Ausland dient. -/
inductive Auslandsperson where
  /-- Auslandsbeamter: Dienstverhältnis zu einer Körperschaft öffentlichen Rechts, österreichische Staatsbürgerschaft,
      Dienstort im Ausland. -/
  | beamter (dienstverhaeltnis oesterreicher dienstortAusland : Bool)
  /-- Ehegatte eines Auslandsbeamten. -/
  | ehegatte (vonAuslandsbeamtem dauerndeHaushaltsgemeinschaft : Bool)
  /-- Kind eines Auslandsbeamten. -/
  | kind (vonAuslandsbeamtem minderjaehrig imHaushalt : Bool)
  /-- Andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 26 Abs 3: Wird die Person so behandelt, als hätte sie den gewöhnlichen Aufenthalt am Ort der anweisenden Stelle?
    `none`: Abs 3 sagt nichts.
    @key p26/abs3/satz1
    @key p26/abs3/satz2 -/
def bao_auslandsbeamtenFiktion : Auslandsperson → Option Bool
  | .beamter d o a => if d && o && a then some true else none
  | .ehegatte v g => if v && g then some true else none
  | .kind v m h => if v && m && h then some true else none
  | .andere => none

/-- Jede Voraussetzung ist nötig. -/
theorem bao_auslandsbeamten_beispiele :
    bao_auslandsbeamtenFiktion (.beamter true true true) = some true ∧
    bao_auslandsbeamtenFiktion (.beamter true false true) = none ∧
    bao_auslandsbeamtenFiktion (.beamter false true true) = none ∧
    bao_auslandsbeamtenFiktion (.beamter true true false) = none ∧
    bao_auslandsbeamtenFiktion (.ehegatte true true) = some true ∧
    bao_auslandsbeamtenFiktion (.ehegatte true false) = none ∧
    bao_auslandsbeamtenFiktion (.kind true true true) = some true ∧
    bao_auslandsbeamtenFiktion (.kind true false true) = none ∧ bao_auslandsbeamtenFiktion .andere = none := by decide

/-! ## Sitz und Geschäftsleitung (§ 27) -/

/-- § 27 Abs 1: Der Sitz ist der durch Gesetz, Vertrag, Satzung, Stiftungsbrief und dergleichen bestimmte Ort, sonst der
    Ort der Geschäftsleitung (Mittelpunkt der geschäftlichen Oberleitung, Abs 2).
    @key p27/abs1/satz1
    @key p27/abs1/satz2
    @key p27/abs2 -/
def bao_sitz (bestimmt : Option Nat) (oberleitung : Nat) : Nat := bestimmt.getD oberleitung

/-- Die Bestimmung geht vor; sonst zählt der Mittelpunkt der Oberleitung. -/
theorem bao_sitz_beispiele : bao_sitz (some 3) 5 = 3 ∧ bao_sitz none 5 = 5 := by decide

/-! ## Ausländisches Rechtsgebilde mit Leitung in Österreich (§ 27a) -/

/-- Merkmale eines Rechtsgebildes. -/
structure Rechtsgebilde where
  /-- Sitz im Ausland. -/
  sitzAusland : Bool
  /-- Ort der Geschäftsleitung in Österreich. -/
  leitungOesterreich : Bool
  /-- Einer inländischen juristischen Person des Privatrechts vergleichbar. -/
  vergleichbar : Wertung
  /-- Nach dem Sitzstaat rechtsfähig. -/
  rechtsfaehigImSitzstaat : Bool
  deriving DecidableEq, Repr

/-- § 27a Abs 1: Gilt die Regel? Erledigungen gehen an das Gebilde, soweit es Abgabenschuldner ist, und die Vorschriften
    für juristische Personen gelten sinngemäß, auch wenn es zivilrechtlich keine juristische Person wäre.
    @key p27a/abs1/satz1
    @key p27a/abs1/z1
    @key p27a/abs1/z2
    @key p27a/abs1/z3
    @key p27a/abs1/s1/satz1
    @key p27a/abs1/s1/satz2
    @key p27a/abs1/s1/satz3 -/
def bao_rechtsgebilde27a (g : Rechtsgebilde) : Wertung :=
  if g.sitzAusland && g.leitungOesterreich && g.rechtsfaehigImSitzstaat then g.vergleichbar else .nein

/-- Alle vier Merkmale. -/
theorem bao_rechtsgebilde27a_beispiele :
    bao_rechtsgebilde27a ⟨true, true, .ja, true⟩ = .ja ∧ bao_rechtsgebilde27a ⟨false, true, .ja, true⟩ = .nein ∧
    bao_rechtsgebilde27a ⟨true, false, .ja, true⟩ = .nein ∧ bao_rechtsgebilde27a ⟨true, true, .nein, true⟩ = .nein ∧
    bao_rechtsgebilde27a ⟨true, true, .offen, true⟩ = .offen ∧ bao_rechtsgebilde27a ⟨true, true, .ja, false⟩ = .nein := by
  decide

/-- Wo das Gebilde seinen Sitz hat oder unmittelbar vor dem Verlust der Rechtsfähigkeit hatte. -/
inductive Sitzstaat where
  /-- Mitgliedstaat der EU oder Staat des EWR. -/
  | euOderEwr
  /-- Ein Staat, der EU oder EWR verlassen hat. -/
  | ausgetreten
  /-- Sonstiger Drittstaat. -/
  | drittstaat
  deriving DecidableEq, Repr

/-- § 27a Abs 2: Haftung der Beteiligten, soweit die Schulden beim Gebilde nicht einbringlich sind (Cent): nach Verlust der
    Rechtsfähigkeit, wenn der Sitz bis unmittelbar davor nicht in EU oder EWR lag, und in jedem Fall bei einem Sitz in
    einem ausgetretenen Staat. Für ein fortbestehendes Gebilde in einem anderen Drittstaat sagt Abs 2 nichts (`none`).
    @key p27a/abs2/satz1
    @key p27a/abs2/satz2 -/
def bao_haftung27a (anwendbar : Bool) (staat : Sitzstaat) (rechtsfaehigkeitVerloren : Bool) (nichtEinbringbar : Nat) :
    Option Nat :=
  if !anwendbar then none
  else match staat, rechtsfaehigkeitVerloren with
    | .euOderEwr, _ => none
    | .ausgetreten, _ => some nichtEinbringbar
    | .drittstaat, true => some nichtEinbringbar
    | .drittstaat, false => none

/-- EU: nein; ausgetretener Staat: auch solange das Gebilde besteht; anderer Drittstaat: erst nach dem Verlust. -/
theorem bao_haftung27a_beispiele :
    bao_haftung27a true .euOderEwr true 5 = none ∧ bao_haftung27a true .ausgetreten false 5 = some 5 ∧
    bao_haftung27a true .drittstaat true 5 = some 5 ∧ bao_haftung27a true .drittstaat false 5 = none ∧
    bao_haftung27a false .drittstaat true 5 = none := by decide

end AustrianLawLean.BAO.WohnsitzUndSitz26
