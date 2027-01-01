import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landarbeitsgesetz 2021: Geltungsbereich und Betriebe der Land- und Forstwirtschaft (§§ 1 bis 4 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 1 (`NOR40232620`), § 2 (`NOR40232621`),
§ 3 (`NOR40272252`), § 4 (`NOR40232623`). Zeitliche Geltung: Das Gesetz trat am 1. Juli 2021 in Kraft (§ 430 Abs 1); § 3 gilt in dieser Fassung seit 1. Jänner
2026 (§ 430 Abs 19).

Zitate:
* **§ 1 Abs 2:** „Land- und Forstarbeiterinnen bzw. Land- und Forstarbeiter sind Personen, die auf Grund eines Arbeitsvertrages Dienstleistungen in Betrieben der Land- und Forstwirtschaft verrichten, gleichgültig, ob sie in die Hausgemeinschaft der Arbeitgeberin bzw. des Arbeitgebers aufgenommen sind oder nicht.“
* **§ 1 Abs 4 Satz 2:** „Dieses Bundesgesetz gilt hingegen nicht für Bedienstete, die in land- und forstwirtschaftlichen Betrieben des Bundes, eines Landes, einer Gemeinde oder eines Gemeindeverbandes beschäftigt sind.“
* **§ 2 Abs 1 Satz 1:** „Auf land- und forstwirtschaftliche Angestellte sind die Abschnitte 2 bis 4, 6 bis 13, 15 und 22 sowie § 423 nicht anzuwenden.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. OGH-Rechtssätze im RIS (Justiz) je Paragraph unter „LAG §…“ am 2027-01-01 abgefragt, VwGH und VfGH nicht. Für §§ 1 bis 4 kein Treffer.

## Spannungen

* **Art:** Ergänzung. **Wortlaut:** § 2 Abs 3 nimmt familieneigene Arbeitskräfte aus, „wenn sie mit ihr bzw. ihm in Hausgemeinschaft leben und in ihrem bzw. seinem land- und forstwirtschaftlichen Betrieb
  hauptberuflich in einem Arbeitsverhältnis beschäftigt sind“. **Rechtsprechung:** nicht abgefragt zur Hauptberuflichkeit. **Modell:** alle drei Merkmale sind Eingaben; Hauptberuflichkeit ist eine Wertung.
* **Art:** Ergänzung. **Wortlaut:** § 2 Abs 1 nimmt Angestellte von Abschnitt 2 (und damit von § 13) aus, § 2 Abs 4 wendet § 13 auf alle „Arbeitnehmerinnen und Arbeitnehmer nach Abs. 3“ an. **Modell:** Für familieneigene Angestellte ist § 13 `offen`.
* **Art:** Ergänzung. **Wortlaut:** § 1 Abs 2 Z 1 UrlG (`NOR40123059`) nimmt nur Arbeitsverhältnisse aus, „auf die das Landarbeitsgesetz […] anzuwenden ist“. Auf familieneigene Arbeitskräfte sind die Urlaubsregeln des LAG nicht anzuwenden;
  das spricht dafür, dass für sie das Urlaubsgesetz gilt. **Rechtsprechung:** nicht gefunden. **Modell:** `anwendbar` sagt nur, ob das LAG gilt; ein `nein` heißt nicht, dass es keinen Urlaub gibt.

## Annahmen

1. Wer „Angestellte“ (§ 1 Abs 5) ist, bleibt Eingabe: „vorwiegend“ höhere oder kaufmännische Dienste ist eine Wertung.
2. Für Bedienstete öffentlich-rechtlicher Körperschaften und Fonds gilt das Gesetz nach § 1 Abs 4 Satz 1 nur, soweit keine besonderen Vorschriften bestehen; ob solche bestehen, ist eine Wertung.
3. `anwendbar` beantwortet nur die Paragrafen dieses Pakets (§§ 5 bis 33 und 98 bis 116).

## Nicht modelliert

* `@nicht-modelliert 20011524/p1/abs1: Gegenstand des Gesetzes (Arbeitsvertragsrecht, Arbeitnehmerschutz); der Personenkreis steht in Abs 2 bis 5`
* `@nicht-modelliert 20011524/p3/abs1: Anwendung der §§ 170, 172 auf freie Dienstnehmerinnen; Mutterschutz gehört zu Paket der §§ 169 ff`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 4 LAG (Geltung, Angestellte, Familie, Genossenschaften, Betriebe) | `lag_familie_nur_telearbeit`, `lag_angestellte_ausgenommen`

namespace AustrianLawLean.LAG.Geltung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Dienstgeber der öffentlichen Hand (§ 1 Abs 4). -/
inductive Traeger where
  | privat
  /-- Land- und forstwirtschaftlicher Betrieb einer öffentlich-rechtlichen Körperschaft oder eines öffentlichen Fonds; `besondereVorschriften`: für das Rechtsgebiet bestehen eigene. -/
  | koerperschaftOderFonds (besondereVorschriften : Wertung)
  /-- Bund, Land, Gemeinde, Gemeindeverband. -/
  | gebietskoerperschaft
  deriving DecidableEq, Repr

/-- § 2 Abs 3: Wer zu den familieneigenen Arbeitskräften zählt. -/
inductive Verwandtschaft where
  | keine
  | ehegatte
  | kindOderKindeskind
  | schwiegerkind
  | elternOderGrosseltern
  | eingetragenerPartner
  deriving DecidableEq, Repr

/-- Die Person und ihr Betrieb. -/
structure Person where
  /-- Arbeitsvertrag (§ 1 Abs 2). -/
  arbeitsvertrag : Bool
  /-- Der Betrieb ist ein Betrieb der Land- und Forstwirtschaft (§ 4). -/
  betriebLandForst : Wertung
  /-- Land- oder forstwirtschaftliche Angestellte bzw. Angestellter (§ 1 Abs 5). -/
  angestellt : Bool
  /-- Wer den Betrieb führt (§ 1 Abs 4). -/
  traeger : Traeger
  /-- § 2 Abs 2: Säge, Harzverarbeitung, Mühle oder Molkerei einer Genossenschaft mit dauernd mehr als fünf Arbeitnehmerinnen und Arbeitnehmern. -/
  genossenschaftsVerarbeitung : Bool
  verwandtschaft : Verwandtschaft
  hausgemeinschaft : Bool
  /-- Hauptberuflich in einem Arbeitsverhältnis im Betrieb der Arbeitgeberin bzw. des Arbeitgebers. -/
  hauptberuflich : Wertung
  deriving Repr

/-- § 1 Abs 3: Auch Dienste für Hauswirtschaft oder Hausstand machen zur Landarbeiterin bzw. zum Landarbeiter, wenn daneben Dienste für den Betrieb geleistet werden und das Hausgehilfen- und Hausangestelltengesetz nicht gilt.
    @key 20011524/p1/abs3 -/
def hausdiensteGenuegen (diensteFuerHaushalt diensteFuerBetrieb faelltUnterHGHAG : Bool) : Wertung :=
  if diensteFuerHaushalt && diensteFuerBetrieb && !faelltUnterHGHAG then .ja else .offen

/-- § 1 Abs 2 und 5: Landarbeiterin bzw. Landarbeiter ist, wer auf Grund eines Arbeitsvertrags im Betrieb Dienste verrichtet; die Hausgemeinschaft ist dafür gleichgültig. Angestellte (Abs 5) sind gesondert eingegeben.
    @key 20011524/p1/abs2
    @key 20011524/p1/abs5 -/
def landarbeiter (p : Person) : Wertung :=
  .und (.ofBool (p.arbeitsvertrag && !p.angestellt)) p.betriebLandForst

/-- § 2 Abs 3: Familieneigene Arbeitskraft: Verwandtschaft, Hausgemeinschaft und hauptberufliches Arbeitsverhältnis im Betrieb.
    @key 20011524/p2/abs3 -/
def familieneigen (p : Person) : Wertung :=
  .und (.ofBool (p.verwandtschaft != .keine && p.hausgemeinschaft)) p.hauptberuflich

/-- Für welchen Abschnitt des Gesetzes ein Paragraf des Pakets steht (Abschnitt 2 bis 4, 10 bis 12). -/
def imPaket (paragraf : Nat) : Bool := decide (5 ≤ paragraf ∧ paragraf ≤ 33) || decide (98 ≤ paragraf ∧ paragraf ≤ 116)

/-- § 1 Abs 4, § 2 Abs 1 bis 4: Gilt der Paragraf (nur §§ 5 bis 33 und 98 bis 116) für die Person? Gebietskörperschaften und Genossenschaftsverarbeitung mit mehr als fünf Beschäftigten: nein (§ 2 Abs 2 erfasst auch Angestellte).
    Angestellte: nein (alle Abschnitte 2 bis 4 und 6 bis 13 sind ausgenommen; die Paragrafen des Pakets liegen darin; bei familieneigenen Angestellten bleibt § 13 `offen`, siehe Spannungen). Familieneigene: nur § 13 (§ 2 Abs 4). Öffentliche Körperschaft oder Fonds: nur, soweit keine besonderen Vorschriften bestehen.
    `stichtag` vor dem 1. Juli 2021 oder ein Paragraf außerhalb des Pakets: `offen`.
    @key 20011524/p1/abs4
    @key 20011524/p2/abs1
    @key 20011524/p2/abs2
    @key 20011524/p2/abs4 -/
def anwendbar (stichtag : Datum) (p : Person) (paragraf : Nat) : Wertung :=
  if Datum.lt stichtag ⟨2021, 7, 1⟩ || !imPaket paragraf then .offen
  else if p.traeger == .gebietskoerperschaft || p.genossenschaftsVerarbeitung then .nein
  else if p.angestellt then (if paragraf == 13 && familieneigen p != .nein then .offen else .nein)
  else
    let traeger : Wertung := match p.traeger with
      | .koerperschaftOderFonds b => .nicht b
      | _ => .ja
    let beruf : Wertung := .und (.ofBool p.arbeitsvertrag) p.betriebLandForst
    let familie : Wertung := if paragraf == 13 then .ja else .nicht (familieneigen p)
    .und traeger (.und beruf familie)

/-- § 2 Abs 4 Satz 2: Auf familieneigene Arbeitskräfte sind die §§ 242 bis 255 nicht anzuwenden, wenn keine sonstigen Arbeitnehmerinnen oder Arbeitnehmer beschäftigt werden (sonst gelten sie mit den Abschnitten 19 bis 22).
    @key 20011524/p2/abs4/satz2 -/
def familieAusgenommen242bis255 (paragraf : Nat) (sonstigeBeschaeftigte : Bool) : Bool :=
  decide (242 ≤ paragraf ∧ paragraf ≤ 255) && !sonstigeBeschaeftigte

/-- § 2 Abs 1 Satz 2: Abschnitt 5 (Elternkarenz) gilt nicht für Angestellte, die unter das Väter-Karenzgesetz fallen. Für andere sagt der Satz nichts (`offen`).
    @key 20011524/p2/abs1/satz2 -/
def abschnitt5FuerAngestellte (unterVKG : Bool) : Wertung := if unterVKG then .nein else .offen

/-- § 3 Abs 2: Gilt Abschnitt 13 (Kollektivvertrag) für freie Dienstnehmerinnen und freie Dienstnehmer? Nur in Betrieben der Land- und Forstwirtschaft und soweit keine höheren, kaufmännischen oder Kanzleitätigkeiten verrichtet werden. Vor dem 1. Jänner 2026 `offen`.
    @key 20011524/p3/abs2 -/
def freieKollektivvertrag (stichtag : Datum) (freiNachAsvg : Bool) (betriebLandForst aehnlichHoeherKaufmaennisch : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2026, 1, 1⟩ then .offen
  else .und (.ofBool freiNachAsvg) (.und betriebLandForst (.nicht aehnlichHoeherKaufmaennisch))

/-! ## § 4: Betriebe der Land- und Forstwirtschaft -/

/-- Die Wege, auf denen ein Betrieb als land- und forstwirtschaftlich gilt (§ 4 Abs 1 bis 6). -/
inductive Betriebsweg where
  /-- Abs 1: land- und forstwirtschaftliche Produktion (Pflanzenbau, Tierhaltung, Jagd, Fischerei, Weinbau, Gartenbau). -/
  | produktion
  /-- Abs 1: Nebenbetrieb, in der Hauptsache Verarbeitung der eigenen Erzeugnisse und nicht getrennt verwaltet. -/
  | nebenbetrieb (hauptsaechlichEigeneErzeugnisse selbstaendigGetrenntVerwaltet : Wertung)
  /-- Abs 1: Hilfsbetrieb zur Herstellung und Instandhaltung der Betriebsmittel des Hauptbetriebs. -/
  | hilfsbetrieb
  /-- Abs 1 Satz 3: der Erhaltung der Kulturlandschaft dienende Landschaftspflege mit öffentlicher Förderung. -/
  | landschaftspflege (oeffentlichGefoerdert : Bool)
  /-- Abs 2: Gartenbau-Dienstleistungen (Gärten errichten, Gräber, Kränze, Handel) nur als untergeordneter Nebenbetrieb mit überwiegend eigenen Erzeugnissen. -/
  | gaertnerischeLeistung (untergeordnetMitEigenenErzeugnissen : Wertung)
  /-- Abs 3: Betrieb einer Genossenschaft, nicht nach § 2 Abs 2 ausgenommen, vorwiegend Förderung der Mitglieder und überwiegend eine Tätigkeit der Z 1 bis 7. -/
  | genossenschaft (ausgenommen2Abs2 : Bool) (foerdertMitglieder ueberwiegendListe : Wertung)
  /-- Abs 4 Satz 1: Ein- und Verkaufsgenossenschaft oder Nachfolgeunternehmen bei beibehaltenem Unternehmensgegenstand. -/
  | einVerkauf (ueberwiegendEinkaufLagerVerkauf : Wertung) (nachfolgerSeit1990MitGleichemGegenstand : Wertung)
  /-- Abs 4 Satz 2: Agrargemeinschaft. -/
  | agrargemeinschaft
  /-- Abs 5: untergeordnete selbständige Tätigkeit in Naheverhältnis zum Hauptbetrieb aus den Z 1 bis 7 (oder Urlaub am Bauernhof). -/
  | nebentaetigkeit (untergeordnet naheverhaeltnis inListe : Wertung)
  /-- Abs 6: Arbeitgeberzusammenschluss nach Abschnitt 25. -/
  | arbeitgeberzusammenschluss

/-- § 4: Gilt der Betrieb auf dem genannten Weg als land- und forstwirtschaftlich? Ein `nein` heißt: nicht auf diesem Weg; ein anderer Weg kann greifen.
    @key 20011524/p4/abs1
    @key 20011524/p4/abs2
    @key 20011524/p4/abs3
    @key 20011524/p4/abs4
    @key 20011524/p4/abs5
    @key 20011524/p4/abs6 -/
def betriebAufDemWeg : Betriebsweg → Wertung
  | .produktion => .ja
  | .nebenbetrieb e g => .und e (.nicht g)
  | .hilfsbetrieb => .ja
  | .landschaftspflege f => .ofBool f
  | .gaertnerischeLeistung u => u
  | .genossenschaft a f l => .und (.ofBool (!a)) (.und f l)
  | .einVerkauf u n => .oder u n
  | .agrargemeinschaft => .ja
  | .nebentaetigkeit u n l => .und u (.und n l)
  | .arbeitgeberzusammenschluss => .ja

/-! ## Sätze -/

/-- Muster: Landarbeiterin eines privaten Betriebs. -/
def muster : Person := ⟨true, .ja, false, .privat, false, .keine, false, .nein⟩

/-- Befund (§ 2 Abs 4): Auf familieneigene Arbeitskräfte gilt von den Paragrafen des Pakets nur § 13 (Telearbeit). -/
theorem lag_familie_nur_telearbeit :
    anwendbar ⟨2027, 1, 1⟩ { muster with verwandtschaft := .ehegatte, hausgemeinschaft := true, hauptberuflich := .ja } 13 = .ja ∧
    anwendbar ⟨2027, 1, 1⟩ { muster with verwandtschaft := .ehegatte, hausgemeinschaft := true, hauptberuflich := .ja } 98 = .nein ∧
    anwendbar ⟨2027, 1, 1⟩ { muster with verwandtschaft := .ehegatte, hausgemeinschaft := false, hauptberuflich := .ja } 98 = .ja ∧
    anwendbar ⟨2027, 1, 1⟩ { muster with verwandtschaft := .kindOderKindeskind, hausgemeinschaft := true, hauptberuflich := .offen } 98 = .offen ∧
    anwendbar ⟨2027, 1, 1⟩ muster 98 = .ja := by decide

/-- Befund (§ 2 Abs 1 und 2, § 1 Abs 4): Angestellte, Gebietskörperschaften und ausgenommene Genossenschaften fallen bei den Paragrafen des Pakets heraus; vor dem 1. Juli 2021 ist offen. -/
theorem lag_angestellte_ausgenommen :
    anwendbar ⟨2027, 1, 1⟩ { muster with angestellt := true } 18 = .nein ∧ anwendbar ⟨2027, 1, 1⟩ { muster with angestellt := true } 13 = .nein ∧
    anwendbar ⟨2027, 1, 1⟩ { muster with angestellt := true, verwandtschaft := .ehegatte, hausgemeinschaft := true, hauptberuflich := .ja } 13 = .offen ∧
    anwendbar ⟨2027, 1, 1⟩ { muster with angestellt := true, verwandtschaft := .ehegatte, hausgemeinschaft := true, hauptberuflich := .ja } 18 = .nein ∧
    anwendbar ⟨2027, 1, 1⟩ { muster with traeger := .gebietskoerperschaft } 18 = .nein ∧
    anwendbar ⟨2027, 1, 1⟩ { muster with genossenschaftsVerarbeitung := true } 18 = .nein ∧
    anwendbar ⟨2027, 1, 1⟩ { muster with traeger := .koerperschaftOderFonds .nein } 18 = .ja ∧
    anwendbar ⟨2027, 1, 1⟩ { muster with traeger := .koerperschaftOderFonds .ja } 18 = .nein ∧
    anwendbar ⟨2027, 1, 1⟩ { muster with arbeitsvertrag := false } 18 = .nein ∧
    anwendbar ⟨2021, 6, 30⟩ muster 18 = .offen ∧ anwendbar ⟨2021, 7, 1⟩ muster 18 = .ja ∧
    anwendbar ⟨2027, 1, 1⟩ muster 4 = .offen ∧ anwendbar ⟨2027, 1, 1⟩ muster 5 = .ja ∧ anwendbar ⟨2027, 1, 1⟩ muster 34 = .offen ∧
    anwendbar ⟨2027, 1, 1⟩ muster 33 = .ja ∧ anwendbar ⟨2027, 1, 1⟩ muster 97 = .offen ∧ anwendbar ⟨2027, 1, 1⟩ muster 116 = .ja ∧
    anwendbar ⟨2027, 1, 1⟩ muster 117 = .offen := by decide

/-- Befund (§ 1 Abs 2, 3, 5; § 2 Abs 1 Satz 2, Abs 4 Satz 2; § 3 Abs 2): weitere Ausgänge an den Grenzen. -/
theorem lag_personenkreis_beispiele :
    landarbeiter muster = .ja ∧ landarbeiter { muster with angestellt := true } = .nein ∧ landarbeiter { muster with betriebLandForst := .offen } = .offen ∧
    familieneigen muster = .nein ∧
    hausdiensteGenuegen true true false = .ja ∧ hausdiensteGenuegen true false false = .offen ∧ hausdiensteGenuegen true true true = .offen ∧
    hausdiensteGenuegen false true false = .offen ∧
    familieAusgenommen242bis255 242 false = true ∧ familieAusgenommen242bis255 241 false = false ∧ familieAusgenommen242bis255 255 false = true ∧
    familieAusgenommen242bis255 256 false = false ∧ familieAusgenommen242bis255 250 true = false ∧
    abschnitt5FuerAngestellte true = .nein ∧ abschnitt5FuerAngestellte false = .offen ∧
    freieKollektivvertrag ⟨2026, 1, 1⟩ true .ja .nein = .ja ∧ freieKollektivvertrag ⟨2025, 12, 31⟩ true .ja .nein = .offen ∧
    freieKollektivvertrag ⟨2027, 1, 1⟩ true .ja .ja = .nein ∧ freieKollektivvertrag ⟨2027, 1, 1⟩ false .ja .nein = .nein := by decide

/-- Befund (§ 4): Jeder Weg kommt mit dem Fall vor, der ihn erfüllt und einem, der ihn nicht erfüllt. -/
theorem lag_betriebswege :
    betriebAufDemWeg .produktion = .ja ∧ betriebAufDemWeg (.nebenbetrieb .ja .nein) = .ja ∧ betriebAufDemWeg (.nebenbetrieb .ja .ja) = .nein ∧
    betriebAufDemWeg (.nebenbetrieb .nein .nein) = .nein ∧ betriebAufDemWeg .hilfsbetrieb = .ja ∧
    betriebAufDemWeg (.landschaftspflege false) = .nein ∧ betriebAufDemWeg (.landschaftspflege true) = .ja ∧
    betriebAufDemWeg (.gaertnerischeLeistung .nein) = .nein ∧ betriebAufDemWeg (.genossenschaft false .ja .ja) = .ja ∧
    betriebAufDemWeg (.genossenschaft true .ja .ja) = .nein ∧ betriebAufDemWeg (.genossenschaft false .ja .nein) = .nein ∧
    betriebAufDemWeg (.genossenschaft false .nein .ja) = .nein ∧ betriebAufDemWeg (.einVerkauf .nein .ja) = .ja ∧
    betriebAufDemWeg (.einVerkauf .nein .nein) = .nein ∧ betriebAufDemWeg .agrargemeinschaft = .ja ∧
    betriebAufDemWeg (.nebentaetigkeit .ja .ja .ja) = .ja ∧ betriebAufDemWeg (.nebentaetigkeit .ja .nein .ja) = .nein ∧
    betriebAufDemWeg (.nebentaetigkeit .nein .ja .ja) = .nein ∧ betriebAufDemWeg .arbeitgeberzusammenschluss = .ja := by decide

end AustrianLawLean.LAG.Geltung
