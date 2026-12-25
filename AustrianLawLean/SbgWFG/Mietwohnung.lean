import AustrianLawLean.SbgWFG.Personen

/-!
# Salzburger Wohnbauförderungsgesetz 2025: Mietwohnungen, Miet-Kauf, Wohnheime und Sanierung (§§ 23, 25, 26, 27, 29, 50, 51)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001522, geltende Fassung am 25. Dezember 2026. § 23 (`LSB40028964`), § 25
(`LSB40030738`, in Kraft seit 16. Juli 2026), § 26 (`LSB40028967`), § 27 (`LSB40030739`, in Kraft seit 16. Juli 2026), § 29
(`LSB40028970`), § 50 (`LSB40030320`), § 51 (`LSB40030740`). Frühere Fassungen (bis 15. Juli 2026): § 25 (`LSB40028966`), § 27
(`LSB40028968`), gelesen in der Fassung vom 1. Juli 2026. Quelle aller Zitate: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 23 Abs 1 und 2 (`LSB40028964`, Auszug):** „Für die Errichtung von Mietwohnungen in einem Bauvorhaben mit mindestens drei Wohnungen“; „die Förderungswerber Grundeigentümer der Bauliegenschaft sind oder ein Baurecht für die Dauer von zumindest 66 Jahren ab Aufnahme der Benützung des Baus besitzen;“.
* **§ 25 Abs 2 letzter Satz (`LSB40030738`):** „Eine Vermietung an nahestehende Personen des Förderungswerbers oder der Förderungswerberin und bei Unternehmen an natürliche Personen mit maßgeblichem Einfluss auf den Geschäftsbetrieb des Förderungswerbers oder der Förderungswerberin oder eine diesem Personenkreis nahestehende Person ist unzulässig.“
* **§ 25 Abs 3 Z 2 und 3 (`LSB40030738`, Auszug):** „Mietverträge für Hausstandgründungen im Sinn des § 12 sind auf fünf Jahre zu befristen.“; „ist eine Befristung auf die Dauer von zehn Jahren oder die Restlaufzeit der Förderung zulässig“;
  bis 15. Juli 2026 (`LSB40028966`): „Mietverträge für Hausstandgründungen im Sinn des § 12 sind auf vier Jahre zu befristen.“
* **§ 25 Abs 5 (`LSB40030738`, Auszug):** „Die Vereinbarung einer Kautionszahlung gemäß § 16b MRG in der Höhe bis zu drei Bruttomonatsmieten ist zulässig, wenn kein Finanzierungsbeitrag im Sinn des § 17 WGG eingehoben wird.“
* **§ 26 Abs 1 (`LSB40028967`, Auszug):** „Eine nach diesem Unterabschnitt geförderte vermietete Mietwohnung, die vor mehr als fünf Jahren erstmals für Wohnzwecke im Sinn des § 15b Abs 1 lit b WGG genutzt worden ist, kann den Mietern“ ins Eigentum übertragen werden.
* **§ 26 Abs 2 (`LSB40028967`, Auszug):** „höchstens ein Finanzierungsbeitrag in der Höhe der Grund- und Aufschließungskosten für die Wohnung verlangt werden.“
* **§ 29 Abs 2 und 3 (`LSB40028970`, Auszug):** „die Anzeige der Vollendung der baulichen Maßnahme“ … „mindestens fünfzehn Jahre zurückliegt“; ausgeschlossen sind „Gebäude, die zu mehr als der Hälfte im Eigentum des Bundes oder eines Landes stehen“ und Maßnahmen in Gebäuden, „für die eine Förderung zur Errichtung von Miet(kauf)wohnungen vor weniger als 15 Jahren beantragt und gewährt wurde“.
* **§ 50 Abs 2 (`LSB40030320`, Auszug):** „Bei Errichtung von Mietwohnungen gilt für Baurechtsverträge, die vor Inkrafttreten dieses Gesetzes bereits abgeschlossen wurden, weiterhin die Mindestlaufzeit von 40 Jahren ab Aufnahme der Benützung des Baues.“
* **§ 51 Abs 2 (`LSB40030740`, Auszug):** „Die Verlängerung der Frist gemäß § 25 Abs 3 Z 2 erster Satz von vier auf fünf Jahren ist dabei auch auf Förderungszusicherungen nach früheren Wohnbauförderungsgesetzen anzuwenden“.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2025 (§ 49 Abs 1), für früher beantragte Förderungen nach § 50 Abs 1 das S.WFG 2015 (mit
Ausnahmen, `SbgWFG.Vertrag.gilt2025`). §§ 25 und 27 haben seit dem 16. Juli 2026 eine neue Fassung (LGBl Nr 63/2026): `errichtungFoerderbar`,
`hausstandBefristungJahre`, `wohnheimFoerderbar` und `sanierungFoerderbar` nehmen den Tag als `stichtag` und geben für die Zeit
vor 2025 `none`. Die übrigen Funktionen setzen eine Förderung nach dem S.WFG 2025 voraus und prüfen keinen Tag.

## Rechtsprechung

Abgefragt (25. 12. 2026), siehe `SbgWFG.Personen`: keine Entscheidung zu diesen Bestimmungen.

## Befunde

* **Hausstandgründungen: seit dem 16. Juli 2026 fünf statt vier Jahre** (`hausstand_fassungen`).
* **Wohnheime: seit dem 16. Juli 2026 auch natürliche Personen und jede juristische Person des Privatrechts**
  (`wohnheim_fassungen`).
* **Baurechte vor 2025 genügen bei Mietwohnungen mit 40 Jahren** (`baurecht_uebergang`).
* **Die Sanierungsfrist von 15 Jahren gilt nicht für barrierefreie Maßnahmen** (`sanierung_15_jahre`).

## Nicht modelliert

* § 6 Abs 1 (die behördlichen Genehmigungen müssen vorliegen): Ein `ja` von `errichtungFoerderbar`, `wohnheimFoerderbar` und
  `sanierungFoerderbar` heißt nur, dass die modellierten Voraussetzungen erfüllt sind.
* § 50 Abs 1 Z 3: Der 31. Mai 2025 war ein Samstag; bei Baubeginn bis Montag, 2. Juni 2025, macht das Modell keine Aussage.
* § 23 Abs 1 Z 1 bis 4 (wer Mietwohnungen gefördert errichten kann) prüft `errichtungFoerderbar` nicht; § 25 Abs 3 Z 1 (Befristung bei
  Wohnungen mit Anspruch auf Übertragung) hat keine eigene Funktion.
* § 6 Abs 3 (offene Mängel nach dem WGG), § 20 (Baubeginn vor dem Förderungsvertrag), § 29 Abs 1 (Antragsberechtigte, Zustimmung
  bei Reihenhäusern), § 25 Abs 3 Z 2 Satz 2 (Umwandlung nur mit Nachweis der Gemeinschaft), § 51 Abs 2 (höchstens fünfzehn Jahre
  Gesamtmietdauer bei Startwohnungen).
* § 23 Abs 2 Z 2 und 3 (Höchstgrenzen nach Verordnung), § 24, § 28 (Art und Höhe nach Verordnung).
* § 25 Abs 1 (Geltung des MRG), Abs 4 (Zusammensetzung des Hauptmietzinses), § 26 Abs 3 und 4 (Kaufpreis, Zustimmung).
* § 29 Abs 3 Z 2 (Gebäude fremder Staaten und Exterritorialer) als eigene Prüfung: Tatsache.

## Lesarten

* **Lesart: Befristung kürzer oder länger als zehn Jahre.** Kürzer nur auf Verlangen der Landesregierung oder in begründeten
  Ausnahmefällen mit ihrer Zustimmung; zu
  einer anderen längeren Dauer schweigt Z 3, das Modell gibt `offen`.
* **Lesart: Kaution bei Finanzierungsbeitrag.** Der Satz erlaubt die Kaution nur, „wenn kein Finanzierungsbeitrag“ eingehoben wird;
  mit Beitrag liest das Modell ‚nicht vereinbar‘, obwohl § 16b MRG sonst gilt (Abs 1).
* **Lesart: ‚vor mehr als fünf Jahren‘ ist strikt**: am fünften Jahrestag noch nicht.
-/

-- Modultabelle: §§ 23, 25, 26, 27, 29 SWFG 2025 | `hausstand_fassungen`, `wohnheim_fassungen`, `baurecht_uebergang`

namespace AustrianLawLean.SbgWFG.Mietwohnung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SbgWFG.Personen (gilt)

/-- LGBl Nr 63/2026: §§ 25 und 27 in neuer Fassung ab 16. Juli 2026 (§ 51 Abs 2). -/
def novelle2026 : Datum := ⟨2026, 7, 16⟩

/-! ### Errichtung (§§ 23, 50 Abs 2) -/

/-- § 23 Abs 2 Z 1 mit § 50 Abs 2: Genügt das Baurecht (`jahre` ab Aufnahme der Benützung) oder das Grundeigentum? Für
    Baurechtsverträge von vor 2025 (`vertrag`) genügen 40 Jahre, sonst 66. -/
def grundOk (grundeigentum : Bool) (baurechtJahre : Option Nat) (vertrag : Datum) : Bool :=
  grundeigentum || match baurechtJahre with
    | some j => decide ((if Datum.lt vertrag ⟨2025, 1, 1⟩ then 40 else 66) ≤ j)
    | none => false

/-- § 23 Abs 1 und 2: Mindestens drei Wohnungen, Grund (Z 1) und die Vermietungspflicht nach § 25 (Z 4). Die Höchstgrenzen
    (Z 2 und 3) sind Wertungen. Vor 2025 und im Fenster des § 50 Abs 1 Z 3 (Ansuchen bis 31. Jänner 2025, Baubeginn bis 31. Mai
    2025: S.WFG 2015; wegen des Samstags bis 2. Juni) `none`. Baubeginn vor Vertrag (§ 20) und offene Mängel (§ 6 Abs 3) prüft das Modell nicht. -/
def errichtungFoerderbar (stichtag baubeginn : Datum) (wohnungen : Nat) (grund vermietungspflicht : Bool)
    (grundkostenInGrenze mietzinsInGrenze : Wertung) : Option Wertung :=
  if !gilt stichtag || (Datum.le stichtag ⟨2025, 1, 31⟩ && Datum.le baubeginn ⟨2025, 6, 2⟩) then none
  else some (if wohnungen < 3 || !grund || !vermietungspflicht then .nein
    else Wertung.und grundkostenInGrenze mietzinsInGrenze)

/-! ### Vermietung (§ 25) -/

/-- § 25 Abs 2 Z 1 bis 4: an wen vermietet werden darf. -/
inductive Mieter where
  | beguenstigt
  | zurWeitergabeAnDienstnehmer
  | dienstnehmerDesFoerderungswerbers
  | gemeinnuetzigeBetreuung
  | sonstige
  deriving DecidableEq, Repr

/-- § 25 Abs 2: Zulässig ist die Vermietung nur an die Gruppen der Z 1 bis 4; an nahestehende Personen des Förderungswerbers
    und an Personen mit maßgeblichem Einfluss (samt deren Nahestehenden) nie (`nahestehendOderEinfluss`). -/
def vermietungZulaessig (m : Mieter) (nahestehendOderEinfluss : Bool) : Bool :=
  !nahestehendOderEinfluss && decide (m ≠ .sonstige)

/-- § 25 Abs 3 Z 2: Dauer der Befristung bei Hausstandgründungen (§ 12), in Jahren. -/
def hausstandBefristungJahre (stichtag : Datum) : Option Nat :=
  if !gilt stichtag then none else some (if Datum.lt stichtag novelle2026 then 4 else 5)

/-- § 25 Abs 3 Z 3: Befristung sonstiger Wohnungen, vom ersten Miettag `beginn` bis zum letzten `letzterTag`. Zehn Jahre (bis
    zum Vortag des zehnten Jahrestags; Lesart, bei Beginn am 29. Februar ist das der 27. Februar) oder bis zum Ende der Förderung (`foerderungsende`) sind zulässig; kürzer nur mit
    Verlangen der Landesregierung zur Erreichung des Förderungszwecks oder in begründeten Ausnahmefällen mit ihrer Zustimmung
    (`ausnahme`); zu anderen längeren Dauern schweigt der Text. -/
def befristungZulaessig (beginn letzterTag foerderungsende : Datum) (ausnahme : Wertung) : Wertung :=
  let zehn := (beginn.plusJahre 10).vortag
  if letzterTag = zehn || letzterTag = foerderungsende then .ja
  else if Datum.lt letzterTag zehn then ausnahme
  else .offen

/-- § 25 Abs 5: Kaution in Cent. Mit Finanzierungsbeitrag liest das Modell ‚nicht vereinbar‘ (Lesart: der Satz erlaubt die
    Kaution, „wenn kein Finanzierungsbeitrag“ eingehoben wird). -/
def kautionZulaessig (kautionCent mieteCent : Nat) (finanzierungsbeitrag : Bool) : Bool :=
  !finanzierungsbeitrag && decide (kautionCent ≤ 3 * mieteCent)

/-! ### Miet-Kauf (§ 26) -/

/-- § 26 Abs 1: Übertragung ins Eigentum ist möglich, wenn die Wohnung vor mehr als fünf Jahren erstmals für Wohnzwecke
    genutzt wurde und ein Anspruch (gesetzlich oder vertraglich) besteht. -/
def mietkaufMoeglich (anspruch : Bool) (erstnutzung stichtag : Datum) : Bool :=
  anspruch && Datum.lt (erstnutzung.plusJahre 5) stichtag

/-- § 26 Abs 2: Höchstbetrag des Finanzierungsbeitrags für den Anspruch auf nachträglichen Erwerb. -/
def finanzierungsbeitragZulaessig (beitragCent grundUndAufschliessungCent : Nat) : Bool :=
  decide (beitragCent ≤ grundUndAufschliessungCent)

/-- § 26 Abs 2 Z 1 und 2: Die Bankgarantie ist nicht nötig für Vermieter nach § 23 Abs 1 Z 1 (Gemeinden und ihre Gesellschaften)
    und für gemeinnützige Bauvereinigungen. -/
def bankgarantieNoetig (gemeindeVermieter wggVermieter : Bool) : Bool := !gemeindeVermieter && !wggVermieter

/-! ### Wohnheime (§ 27) -/

/-- § 27 Abs 1: Förderungswerber für Wohnheime. -/
inductive Werber where
  | gemeinde
  | bautraeger
  | sonstigeJuristischePerson
  | natuerlichePerson
  | kirchlichGemeinnuetzigMildtaetig
  deriving DecidableEq, Repr

/-- § 27 Abs 1 und 2 mit § 50 Abs 2: Wer Wohnheime gefördert errichten kann. Vor dem 16. Juli 2026 fehlen sonstige juristische
    Personen des Privatrechts und natürliche Personen. Die 66 Jahre gelten nur für Baurechtsverträge ab 2025 (`vertrag`); für ältere
    kürzere nennt das Gesetz keine Ersatzdauer (`offen`). Im Fenster des § 50 Abs 1 Z 3 `none`. -/
def wohnheimFoerderbar (stichtag baubeginn : Datum) (w : Werber) (grundeigentum : Bool) (baurechtJahre : Option Nat) (vertrag : Datum) :
    Option Wertung :=
  if !gilt stichtag || (Datum.le stichtag ⟨2025, 1, 31⟩ && Datum.le baubeginn ⟨2025, 6, 2⟩) then none
  else
    let werber := match w with
      | .sonstigeJuristischePerson | .natuerlichePerson => !Datum.lt stichtag novelle2026
      | _ => true
    let grund : Wertung := if grundeigentum then .ja else match baurechtJahre with
      | some j => if 66 ≤ j then .ja else if Datum.lt vertrag ⟨2025, 1, 1⟩ then .offen else .nein
      | none => .nein
    some (if werber then grund else .nein)

/-! ### Sanierung (§ 29) -/

/-- Die Sanierung. -/
structure Sanierung where
  /-- § 29 Abs 2 Z 1: Anzeige der Vollendung der Errichtung. -/
  vollendungsanzeige : Datum
  /-- § 29 Abs 2 Z 1 Satz 2: Maßnahme für Menschen mit Behinderung oder ältere Menschen. -/
  barrierefrei : Bool
  /-- § 29 Abs 2 Z 2: Hauptwohnsitz danach (bei Wohnheimeinheiten: keine Zweitwohnung). -/
  hauptwohnsitz : Bool
  /-- § 29 Abs 3 Z 1: mehr als die Hälfte Eigentum des Bundes oder eines Landes. -/
  mehrheitBundLand : Bool
  /-- § 29 Abs 3 Z 1: das Ansuchen stellt ein Wohnungsinhaber. -/
  vonWohnungsinhaber : Bool
  /-- § 29 Abs 3 Z 2: Gebäude fremder Staaten, internationaler Organisationen oder Exterritorialer in dieser Verwendung. -/
  diplomatisch : Bool
  /-- § 29 Abs 3 Z 3: Tag des Ansuchens auf Förderung zur Errichtung von Miet(kauf)wohnungen in diesen Gebäudeteilen, wenn die
      Förderung auch gewährt wurde. -/
  mietfoerderungAnsuchen : Option Datum
  deriving Repr

/-- § 29 Abs 2 Z 1: Mindestens fünfzehn Jahre zurück (am fünfzehnten Jahrestag erfüllt); Frist nicht bei Barrierefreiheit. -/
def alterOk (s : Sanierung) (stichtag : Datum) : Bool :=
  s.barrierefrei || Datum.le (s.vollendungsanzeige.plusJahre 15) stichtag

/-- § 29 Abs 3 Z 3: Eine Errichtungsförderung für Mietwohnungen, die vor weniger als 15 Jahren beantragt wurde, schließt aus. -/
def mietfoerderungJung (s : Sanierung) (stichtag : Datum) : Bool :=
  match s.mietfoerderungAnsuchen with
  | some d => Datum.lt stichtag (d.plusJahre 15)
  | none => false

/-- § 29 Abs 2 und 3: Sind die Voraussetzungen und kein Ausschluss erfüllt? Vor 2025 und in den Fällen des § 50 Abs 1 Z 4 und 5
    (`altrechtZ4Z5`, als Tatsache eingegeben: S.WFG 2015) `none`. Wer antragsberechtigt ist (Abs 1), prüft das Modell nicht. -/
def sanierungFoerderbar (stichtag : Datum) (altrechtZ4Z5 : Bool) (s : Sanierung) : Option Bool :=
  if !gilt stichtag || altrechtZ4Z5 then none
  else some (alterOk s stichtag && s.hauptwohnsitz && !(s.mehrheitBundLand && !s.vonWohnungsinhaber) && !s.diplomatisch &&
    !mietfoerderungJung s stichtag)

/-! ## Sätze -/

/-- § 25 Abs 3 Z 2 mit § 51 Abs 2: vier Jahre bis 15. Juli 2026, fünf ab dem 16. Juli 2026. -/
theorem hausstand_fassungen :
    hausstandBefristungJahre ⟨2026, 7, 15⟩ = some 4 ∧ hausstandBefristungJahre ⟨2026, 7, 16⟩ = some 5 ∧
    hausstandBefristungJahre ⟨2024, 12, 31⟩ = none := by decide

/-- § 27 mit § 50 Abs 2: Natürliche und andere juristische Personen ab 16. Juli 2026; Baurecht unter 66 Jahren bei Verträgen ab 2025
    nein, bei älteren offen. -/
theorem wohnheim_fassungen :
    wohnheimFoerderbar ⟨2026, 7, 15⟩ ⟨2026, 8, 1⟩ .natuerlichePerson true none ⟨2026, 1, 1⟩ = some .nein ∧
    wohnheimFoerderbar ⟨2026, 7, 16⟩ ⟨2026, 8, 1⟩ .natuerlichePerson true none ⟨2026, 1, 1⟩ = some .ja ∧
    wohnheimFoerderbar ⟨2026, 7, 15⟩ ⟨2026, 8, 1⟩ .sonstigeJuristischePerson true none ⟨2026, 1, 1⟩ = some .nein ∧
    wohnheimFoerderbar ⟨2026, 7, 15⟩ ⟨2026, 8, 1⟩ .bautraeger false (some 66) ⟨2026, 1, 1⟩ = some .ja ∧
    wohnheimFoerderbar ⟨2026, 7, 15⟩ ⟨2026, 8, 1⟩ .gemeinde false (some 65) ⟨2025, 1, 1⟩ = some .nein ∧
    wohnheimFoerderbar ⟨2026, 7, 15⟩ ⟨2026, 8, 1⟩ .gemeinde false (some 50) ⟨2024, 12, 31⟩ = some .offen ∧
    wohnheimFoerderbar ⟨2026, 7, 15⟩ ⟨2026, 8, 1⟩ .gemeinde false none ⟨2024, 1, 1⟩ = some .nein ∧
    wohnheimFoerderbar ⟨2024, 1, 1⟩ ⟨2026, 8, 1⟩ .gemeinde true none ⟨2024, 1, 1⟩ = none := by decide

/-- § 50 Abs 1 Z 3: Ansuchen im Jänner 2025 und Baubeginn im März 2025: keine Aussage. -/
theorem wohnheim_uebergang :
    wohnheimFoerderbar ⟨2025, 1, 15⟩ ⟨2025, 3, 1⟩ .bautraeger true none ⟨2024, 1, 1⟩ = none ∧
    wohnheimFoerderbar ⟨2025, 1, 15⟩ ⟨2025, 6, 3⟩ .bautraeger true none ⟨2024, 1, 1⟩ = some .ja := by decide

/-- § 23 Abs 2 Z 1 mit § 50 Abs 2: 66 Jahre; bei Verträgen vor 2025 genügen 40. -/
theorem baurecht_uebergang :
    grundOk false (some 40) ⟨2024, 12, 31⟩ = true ∧ grundOk false (some 40) ⟨2025, 1, 1⟩ = false ∧
    grundOk false (some 66) ⟨2025, 1, 1⟩ = true ∧ grundOk false (some 39) ⟨2024, 12, 31⟩ = false ∧
    grundOk false none ⟨2024, 1, 1⟩ = false ∧ grundOk true none ⟨2026, 1, 1⟩ = true := by decide

/-- § 23 Abs 1: Zwei Wohnungen reichen nicht, auch bei sonst offenen Grenzen. -/
theorem drei_wohnungen (s b : Datum) (g v : Bool) (k m : Wertung) (h : gilt s = true)
    (h3 : (Datum.le s ⟨2025, 1, 31⟩ && Datum.le b ⟨2025, 6, 2⟩) = false) :
    errichtungFoerderbar s b 2 g v k m = some .nein := by
  unfold errichtungFoerderbar
  simp [h, h3]

example : errichtungFoerderbar ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ 2 true true .ja .ja = some .nein := by decide

theorem errichtung_beispiele :
    errichtungFoerderbar ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ 3 true true .ja .ja = some .ja ∧
    errichtungFoerderbar ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ 3 true true .offen .ja = some .offen ∧
    errichtungFoerderbar ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ 3 false true .ja .ja = some .nein ∧
    errichtungFoerderbar ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ 3 true false .ja .ja = some .nein ∧
    errichtungFoerderbar ⟨2024, 1, 1⟩ ⟨2026, 3, 1⟩ 3 true true .ja .ja = none ∧
    errichtungFoerderbar ⟨2025, 1, 31⟩ ⟨2025, 5, 31⟩ 3 true true .ja .ja = none ∧
    errichtungFoerderbar ⟨2025, 1, 31⟩ ⟨2025, 6, 2⟩ 3 true true .ja .ja = none ∧
    errichtungFoerderbar ⟨2025, 1, 31⟩ ⟨2025, 6, 3⟩ 3 true true .ja .ja = some .ja ∧
    errichtungFoerderbar ⟨2025, 2, 1⟩ ⟨2025, 5, 1⟩ 3 true true .ja .ja = some .ja := by decide

/-- § 25 Abs 2: Begünstigte ja, andere nein, Nahestehende auch dann nein, wenn sie begünstigt sind. -/
theorem vermietung_an_wen :
    vermietungZulaessig .beguenstigt false = true ∧ vermietungZulaessig .gemeinnuetzigeBetreuung false = true ∧
    vermietungZulaessig .zurWeitergabeAnDienstnehmer false = true ∧
    vermietungZulaessig .dienstnehmerDesFoerderungswerbers false = true ∧
    vermietungZulaessig .sonstige false = false ∧ vermietungZulaessig .beguenstigt true = false := by decide

/-- § 25 Abs 3 Z 3: zehn Jahre und Restlaufzeit ja, kürzer nur mit Zustimmung, länger ungeregelt. -/
theorem befristung_beispiele :
    befristungZulaessig ⟨2026, 1, 1⟩ ⟨2035, 12, 31⟩ ⟨2050, 6, 30⟩ .nein = .ja ∧
    befristungZulaessig ⟨2026, 1, 1⟩ ⟨2050, 6, 30⟩ ⟨2050, 6, 30⟩ .nein = .ja ∧
    befristungZulaessig ⟨2026, 1, 1⟩ ⟨2035, 12, 30⟩ ⟨2050, 6, 30⟩ .nein = .nein ∧
    befristungZulaessig ⟨2026, 1, 1⟩ ⟨2030, 12, 31⟩ ⟨2050, 6, 30⟩ .ja = .ja ∧
    befristungZulaessig ⟨2026, 1, 1⟩ ⟨2036, 1, 1⟩ ⟨2050, 6, 30⟩ .ja = .offen := by decide

/-- § 25 Abs 5: Genau drei Monatsmieten sind zulässig, ein Cent mehr nicht; mit Finanzierungsbeitrag keine Kaution. -/
theorem kaution_grenze :
    kautionZulaessig 180000 60000 false = true ∧ kautionZulaessig 180001 60000 false = false ∧
    kautionZulaessig 0 60000 true = false := by decide

/-- § 26 Abs 1 und 2: Erst nach dem fünften Jahrestag; Beitrag höchstens die Grund- und Aufschließungskosten; Bankgarantie
    außer bei Gemeinden und gemeinnützigen Bauvereinigungen. -/
theorem mietkauf_grenzen :
    mietkaufMoeglich true ⟨2020, 6, 1⟩ ⟨2025, 6, 1⟩ = false ∧ mietkaufMoeglich true ⟨2020, 6, 1⟩ ⟨2025, 6, 2⟩ = true ∧
    mietkaufMoeglich false ⟨2010, 1, 1⟩ ⟨2026, 1, 1⟩ = false ∧
    finanzierungsbeitragZulaessig 100 100 = true ∧ finanzierungsbeitragZulaessig 101 100 = false ∧
    bankgarantieNoetig false false = true ∧ bankgarantieNoetig true false = false ∧
    bankgarantieNoetig false true = false := by decide

private def haus : Sanierung :=
  { vollendungsanzeige := ⟨2011, 3, 1⟩, barrierefrei := false, hauptwohnsitz := true, mehrheitBundLand := false,
    vonWohnungsinhaber := false, diplomatisch := false, mietfoerderungAnsuchen := none }

/-- § 29 Abs 2 Z 1: Am fünfzehnten Jahrestag erfüllt, einen Tag davor nicht; für barrierefreie Maßnahmen gilt keine Frist. -/
theorem sanierung_15_jahre :
    sanierungFoerderbar ⟨2026, 3, 1⟩ false haus = some true ∧ sanierungFoerderbar ⟨2026, 2, 28⟩ false haus = some false ∧
    sanierungFoerderbar ⟨2026, 2, 28⟩ false { haus with barrierefrei := true } = some true := by decide

/-- § 29 Abs 2 Z 2 und Abs 3: Hauptwohnsitz, Bund-Land-Mehrheit (außer beim Wohnungsinhaber), Diplomaten und eine junge
    Mietwohnungsförderung. -/
theorem sanierung_ausschluesse :
    sanierungFoerderbar ⟨2026, 3, 1⟩ true haus = none ∧
    sanierungFoerderbar ⟨2026, 3, 1⟩ false { haus with hauptwohnsitz := false } = some false ∧
    sanierungFoerderbar ⟨2026, 3, 1⟩ false { haus with mehrheitBundLand := true } = some false ∧
    sanierungFoerderbar ⟨2026, 3, 1⟩ false { haus with mehrheitBundLand := true, vonWohnungsinhaber := true } = some true ∧
    sanierungFoerderbar ⟨2026, 3, 1⟩ false { haus with diplomatisch := true } = some false ∧
    sanierungFoerderbar ⟨2026, 3, 1⟩ false { haus with mietfoerderungAnsuchen := some ⟨2011, 3, 2⟩ } = some false ∧
    sanierungFoerderbar ⟨2026, 3, 1⟩ false { haus with mietfoerderungAnsuchen := some ⟨2011, 3, 1⟩ } = some true := by decide

end AustrianLawLean.SbgWFG.Mietwohnung
