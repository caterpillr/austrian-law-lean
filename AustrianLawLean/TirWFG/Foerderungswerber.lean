import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Wohnbauförderungsgesetz 1991: Förderungswerber, Eigenmittel, begünstigte Personen (§§ 6, 7, 17, 17a, 18 TWFG 1991)

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer 20000205), Fassung vom 14. Dezember 2026
(zuletzt geändert durch LGBl. Nr. 51/2026). Die Dokumentnummern der zitierten Bestimmungen:
§ 6 (`LTI40051021`), § 7 (`LTI40006180`), § 17 (`LTI40051022`), § 17a (`LTI40051023`), § 18 (`LTI40033766`).
Abgekürzt: TWFG 1991. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 7 (`LTI40006180`):** „Eine Förderung für die Errichtung oder für den Ersterwerb von Wohnhäusern und von Wohnungen in
  verdichteter Bauweise oder für die Errichtung eines Wohnheimes darf nur gewährt werden, wenn der Förderungswerber bzw. der
  zukünftige Eigentümer Eigenmittel aufbringt. Bei Eigenheimen, bei Vorhaben im Rahmen des Mietwohnbaues sowie bei Vorhaben, die
  unter Zugrundelegung eines Bestandvertrages durch Leasing finanziert werden, entfällt das Erfordernis der Aufbringung von
  Eigenmitteln.“
* **§ 17 Abs 1 (`LTI40051022`):** „Der Förderungswerber um einen Förderungskredit muss Eigentümer oder Bauberechtigter des
  Baugrundstückes sein, wobei das Baurecht auf mindestens 50 Jahre bestellt sein muss.“
* **§ 17 Abs 2 lit a (`LTI40051022`):** „Förderungskredite dürfen nur gewährt werden: a) volljährigen und entscheidungsfähigen
  österreichischen Staatsbürgern 1. für die Errichtung, den Erwerb und die Vergrößerung von Eigenheimen und Wohnungen, […]“
* **§ 17 Abs 4 (`LTI40051022`):** „Beihilfen dürfen nur gewährt werden: a) volljährigen und entscheidungsfähigen österreichischen
  Staatsbürgern und b) anderen volljährigen und entscheidungsfähigen natürlichen Personen, die seit mindestens fünf Jahren in
  Tirol ihren Hauptwohnsitz haben.“
* **§ 17a Abs 1 (`LTI40051023`, Auszug):** „Für den Geltungsbereich dieses Gesetzes sind den österreichischen Staatsbürgern
  gleichgestellt: a) volljährige und entscheidungsfähige Unionsbürger und Staatsangehörige anderer Vertragsstaaten des
  EWR-Abkommens und der Schweiz, […] c) volljährige und entscheidungsfähige Personen, die über einen Aufenthaltstitel „Artikel 50
  EUV“ […] verfügen, d) […] denen […] Asyl gewährt wurde, e) volljährige und entscheidungsfähige Ehegatten oder eingetragene
  Partner, die gemeinsam […] um die Gewährung einer Förderung ansuchen.“ Die Angehörigen nach lit b sind hier nicht aufgeführt.
* **§ 18 Abs 1 (`LTI40033766`, Auszug):** „Natürlichen Personen wird eine Förderung für die von ihnen selbst zu benützende Wohnung
  nur gewährt, wenn sie im Zeitpunkt der Einbringung des Förderungsansuchens oder der Erteilung der Zusicherung begünstigte
  Personen sind.“
* **§ 18 Abs 2 (`LTI40033766`):** „Begünstigt ist eine Person, a) wenn sie die Absicht hat, ausschließlich die für den
  Eigenbedarf bestimmte geförderte Wohnung zur Befriedigung ihres regelmäßigen Wohnbedürfnisses zu verwenden, und b) wenn ihr
  jährliches Einkommen bzw. das Familieneinkommen die in den Richtlinien nach § 35 festgelegte Höhe nicht übersteigt und die
  Wohnung unter Ausschöpfung aller Förderungsmöglichkeiten für sie finanzierbar ist.“
* **§ 18 Abs 3 (`LTI40033766`, Auszug):** Natürliche Personen erhalten eine Förderung für Errichtung oder Erwerb eines Eigenheimes
  oder einer Wohnung nur, wenn sie sich verpflichten, ihr Eigentums- oder Nutzungsrecht an der bisher zur Befriedigung ihres
  regelmäßigen Wohnbedürfnisses verwendeten Wohnung binnen sechs Monaten nach dem Bezug der geförderten Wohnung aufzugeben.
  Ausnahmen sind „insbesondere“ zulässig (Aufzählung nicht im Modell).
* **§ 6 Abs 1 (`LTI40051021`, Auszug):** Förderung für Errichtung und Ersterwerb nur, wenn der Gesamtpreis angemessen ist, die
  Gestaltung zeitgemäßen Wohnbedürfnissen entspricht und bei mehr als zwei Wohnungen qualitätsvoll ist. Das Modell prüft das
  nicht (siehe Nicht modelliert).

## Rechtsprechung

Abgefragt (14. 12. 2026): `ris.py judikatur` mit den Suchworten Wohnbauförderungsgesetz 1991 Tirol beim `Vwgh` (ein
Treffer: VwGH 2005/16/0509, ECLI:AT:VWGH:2005:2003160509.X03, zu einer Grunderwerbsteuer-Befreiung nach „WFG Tir 1991 § 3“)
und mit den Suchworten Wohnbauförderung Eigenmittel Förderungskredit beim `Lvwg` (kein Treffer). Der Treffer betrifft § 3 und nicht die hier
modellierten §§ 7, 17 und 18; er ist deshalb kein Rechtsprechungssatz zu dieser Datei. Ob die Eigenmittel nach § 7 oder das
Baurecht von 50 Jahren nach § 17 Abs 1 im Einzelfall anders gesehen werden, ist nicht abgefragt.

## Befunde

* **Ein Förderungskredit braucht Grund oder ein langes Baurecht** (`kredit_ohne_grund_nein`): § 17 Abs 1 verlangt Eigentum oder
  ein Baurecht von mindestens 50 Jahren. Ein kürzeres Baurecht ist ein feststehender Mangel (`nein`), keine Wertung.
* **Eigenmittel fehlen nur bei Errichtung oder Ersterwerb in verdichteter Bauweise und beim Wohnheim** (`eigenmittel_pflicht`):
  Bei Eigenheim, Mietwohnbau und Leasing entfällt das Erfordernis (§ 7 Satz 2). Ohne Eigenmittel ist die Förderung dort
  `nein`; bei Sanierung wird die Pflicht im Modell nicht geprüft.
* **Natürliche Personen brauchen die Staatsbürgerschaft oder eine Gleichstellung nach § 17a** (`ohne_staatsbuerger_nein`):
  Bei Förderungskrediten für natürliche Personen ist das bei jedem Vorhaben ein feststehender Ausschluss, weil § 17 Abs 2 lit a
  alle Vorhaben (Eigenheime, Wohnungen, Wohnheime, Sanierung) den österreichischen Staatsbürgern vorbehält. Die Gleichstellung
  ist als Tatsache eingegeben, nicht aus § 17a ausgerechnet.
* **Begünstigung ist eine Richtlinienfrage** (`beguenstigung_offen_bleibt`): Die Einkommensgrenze steht nicht im Gesetz, sondern in
  den Richtlinien nach § 35. Das Modell fragt sie als Wertung ab. Ist sie `offen`, bleibt das Ergebnis `offen`, auch wenn alle
  anderen Voraussetzungen erfüllt sind.

## Nicht modelliert

* Die Richtlinien nach § 35 (Einkommensgrenzen, Förderhöhe, Annuitätensätze): nur als Wertung der Begünstigung abgefragt.
* § 6 Abs 1 bis 5 (Angemessenheit des Gesamtpreises, Gestaltung, Finanzierungssicherung, Kreditbedingungen): nicht modelliert.
* Die Gleichstellung nach § 17a im Einzelnen (Abs 1 lit a bis e, Abs 2 für Gesellschaften): Die Gleichstellung ist eine
  Tatsache im Modell (`staatsbuergerOderGleichgestellt`).
* Die Sanierung (§ 6 Abs 3) mit Zuschüssen und Annuitätenzuschüssen: nicht modelliert, nur Errichtung und Ersterwerb.
* Die Ausnahmen nach § 18 Abs 3 (berufliche Gründe, volljährige Verwandte) und die Pflicht zur Aufgabe anderer Wohnungen:
  nicht modelliert.
* § 17 Abs 2 lit b bis h (Gemeinden, Bauvereinigungen, Körperschaften): Das Modell kennt nur natürliche Personen und
  sonstige Werber (`sonstige`), keine Unterscheidung nach lit b bis h.
* § 17 Abs 4 (Beihilfen: Staatsbürger oder fünf Jahre Hauptwohnsitz in Tirol): nicht modelliert.
* Ersterwerb eines Wohnheimes: § 7 Satz 1 nennt nur die Errichtung eines Wohnheimes; das Modell kennt für Wohnheime nur
  die Errichtung (`istErrichtungOderErsterwerb` gilt dort als Errichtung).

## Lesarten

* **Lesart: Die Gleichstellung ist als Tatsache angenommen.** Ob eine Person nach § 17a gleichgestellt ist, muss im
  Einzelfall geprüft werden. Das Modell nimmt das Ergebnis als gegeben.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TirWFG.Foerderungswerber

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer den Förderungskredit beantragt (§ 17 Abs 2): natürliche Person oder sonstiger Werber (Gemeinde, Bauvereinigung,
    Körperschaft, Bauträger). Die Unterscheidung in § 17 Abs 2 lit b bis h ist nicht modelliert. -/
inductive Werber where
  /-- § 17 Abs 2 lit a: volljährige natürliche Person (für Eigenheime und Wohnungen nur mit Staatsbürgerschaft). -/
  | natuerlichePerson
  /-- § 17 Abs 2 lit b bis h: Gemeinden, Bauvereinigungen, Körperschaften und sonstige Bauträger. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Was gebaut oder erworben wird (§ 7 und § 17 Abs 2 lit a). -/
inductive Vorhaben where
  /-- Eigenheim: § 7 Satz 2 befreit von Eigenmitteln. -/
  | eigenheim
  /-- Errichtung oder Ersterwerb eines Wohnhauses oder einer Wohnung in verdichteter Bauweise: § 7 Satz 1, Eigenmittel nötig. -/
  | verdichteteWohnung
  /-- Mietwohnbau: § 7 Satz 2 befreit von Eigenmitteln. -/
  | mietwohnbau
  /-- Errichtung eines Wohnheimes: § 7 Satz 1, Eigenmittel nötig. -/
  | wohnheim
  deriving DecidableEq, Repr

/-- Ein Förderfall. Alle Tatsachen sind Pflichtfelder ohne Voreinstellung.
    `istErrichtungOderErsterwerb` unterscheidet von der Sanierung, für die § 7 nicht gilt. `beguenstigt` ist eine
    Wertung, weil die Einkommensgrenze in den Richtlinien nach § 35 steht und das Modell sie nicht kennt. -/
structure Fall where
  werber : Werber
  vorhaben : Vorhaben
  istErrichtungOderErsterwerb : Bool
  baugrundEigentum : Bool
  baurechtJahre : Nat
  staatsbuergerOderGleichgestellt : Bool
  eigenmittelAufgebracht : Bool
  leasing : Bool
  /-- § 18 Abs 2 Buchst a und b: Die Begünstigung, soweit sie von den Richtlinien nach § 35 abhängt. -/
  beguenstigt : Wertung
  deriving Repr

/-- § 17 Abs 1: Eigentum am Baugrundstück oder Baurecht von mindestens 50 Jahren. -/
def grundstueckOk (f : Fall) : Bool :=
  f.baugrundEigentum || decide (50 ≤ f.baurechtJahre)

/-- § 7 Satz 1 und 2: Eigenmittel werden verlangt, wenn Errichtung oder Ersterwerb geht und das Vorhaben weder Eigenheim noch
    Mietwohnbau ist und nicht geleast wird. -/
def eigenmittelNoetig (f : Fall) : Bool :=
  f.istErrichtungOderErsterwerb && !f.leasing &&
    match f.vorhaben with
    | .verdichteteWohnung => true
    | .wohnheim => true
    | .eigenheim => false
    | .mietwohnbau => false

/-- § 7: Fehlen nötige Eigenmittel, ist die Förderung ausgeschlossen. -/
def eigenmittelFehlt (f : Fall) : Bool :=
  eigenmittelNoetig f && !f.eigenmittelAufgebracht

/-- § 17 Abs 2 lit a: Für einen Förderungskredit an natürliche Personen (Eigenheime und Wohnungen) braucht es die
    Staatsbürgerschaft oder eine Gleichstellung nach § 17a. -/
def staatsbuergerFehlt (f : Fall) : Bool :=
  match f.werber with
  | .natuerlichePerson => !f.staatsbuergerOderGleichgestellt
  | _ => false

/-- Feststehende Ausschlüsse für den Förderungskredit (§ 17 Abs 1, § 17 Abs 2 lit a, § 7). Sie gehen jeder Wertung vor. -/
def feststehendAusgeschlossen (f : Fall) : Bool :=
  !grundstueckOk f || staatsbuergerFehlt f || eigenmittelFehlt f

/-- Ergebnis für die Förderung nach den hier modellierten Voraussetzungen. Feststehende Ausschlüsse ergeben `nein`, bevor die
    Begünstigung (eine Richtlinienfrage) zählt (`feststehend schlägt offen`). Erfüllt der Fall alle modellierten Voraussetzungen
    und ist die Begünstigung `ja`, ist das Ergebnis `ja`. Die übrigen Voraussetzungen des § 6 und die Richtlinien sind nicht
    geprüft, ein `ja` heißt also nur, dass die hier modellierten Mindestvoraussetzungen erfüllt sind. -/
def ergebnis (f : Fall) : Wertung :=
  if feststehendAusgeschlossen f then .nein
  else
    match f.beguenstigt with
    | .ja => .ja
    | .nein => .nein
    | .offen => .offen

/-! ## Beispiele (Nicht-Leerheit, beide Seiten der Grenzen) -/

/-- Eine natürliche Person baut ein Eigenheim auf eigenem Grund, österreichische Staatsbürgerin, nach den Richtlinien begünstigt. -/
def beispielEigenheim : Fall :=
  { werber := .natuerlichePerson, vorhaben := .eigenheim, istErrichtungOderErsterwerb := true,
    baugrundEigentum := true, baurechtJahre := 0, staatsbuergerOderGleichgestellt := true,
    eigenmittelAufgebracht := false, leasing := false, beguenstigt := .ja }

/-- Eine Wohnung in verdichteter Bauweise ohne Eigenmittel: § 7 verlangt sie, das Vorhaben scheitert. -/
def beispielVerdichtetOhneEigenmittel : Fall :=
  { beispielEigenheim with vorhaben := .verdichteteWohnung, eigenmittelAufgebracht := false }

/-- Wie das vorige Beispiel, aber mit Eigenmitteln. -/
def beispielVerdichtetMitEigenmitteln : Fall :=
  { beispielVerdichtetOhneEigenmittel with eigenmittelAufgebracht := true }

/-- Ein Baurecht von 49 Jahren: knapp unter der Grenze von § 17 Abs 1. -/
def beispielBaurecht49 : Fall :=
  { beispielEigenheim with baugrundEigentum := false, baurechtJahre := 49 }

/-- Ein Baurecht von genau 50 Jahren: die Grenze wird erreicht. -/
def beispielBaurecht50 : Fall :=
  { beispielBaurecht49 with baurechtJahre := 50 }

/-- Ein Eigenheim, der Mietwohnbau und das Leasing befreien von Eigenmitteln. -/
def beispielMietwohnbauOhneEigenmittel : Fall :=
  { beispielEigenheim with
    vorhaben := .mietwohnbau,
    eigenmittelAufgebracht := false }

/-- Ausländische Person ohne Gleichstellung, Eigenheim: § 17 Abs 2 lit a schließt sie aus. -/
def beispielOhneStaatsbuerger : Fall :=
  { beispielEigenheim with staatsbuergerOderGleichgestellt := false }

/-- Begünstigung offen (Richtlinienfrage), alle anderen Voraussetzungen erfüllt. -/
def beispielBeguenstigungOffen : Fall :=
  { beispielEigenheim with beguenstigt := .offen }

/-! ## Sätze -/

/-- Nicht-Leerheit der Ausgänge: `ja`, `nein` und `offen` kommen je vor. -/
theorem beispiele_erreichen_alle_ausgaenge :
    ergebnis beispielEigenheim = .ja ∧ ergebnis beispielOhneStaatsbuerger = .nein ∧
      ergebnis beispielBeguenstigungOffen = .offen := by
  decide

/-- § 17 Abs 1: Ohne Eigentum und mit einem Baurecht von weniger als 50 Jahren gibt es keinen Förderungskredit, egal wie die
    Begünstigung ausfällt. -/
theorem kredit_ohne_grund_nein (f : Fall) (h1 : f.baugrundEigentum = false) (h2 : f.baurechtJahre < 50) :
    ergebnis f = .nein := by
  unfold ergebnis feststehendAusgeschlossen grundstueckOk
  have hk : (decide (50 ≤ f.baurechtJahre)) = false := by
    simp only [decide_eq_false_iff_not, Nat.not_le]
    exact h2
  simp [h1, hk]

/-- Grenze § 17 Abs 1: Mit genau 50 Jahren Baurecht ist die Grundstücksbedingung erfüllt. -/
theorem baurecht_grenze : grundstueckOk beispielBaurecht50 = true ∧ grundstueckOk beispielBaurecht49 = false := by
  decide

/-- § 7: Eigenmittel werden bei verdichteter Wohnung verlangt, bei Eigenheim und Mietwohnbau nicht. -/
theorem eigenmittel_pflicht :
    eigenmittelNoetig beispielVerdichtetOhneEigenmittel = true ∧
      eigenmittelNoetig beispielEigenheim = false ∧
      eigenmittelNoetig beispielMietwohnbauOhneEigenmittel = false := by
  decide

/-- § 7 Satz 1: Eine verdichtete Wohnung ohne Eigenmittel bekommt keine Förderung (`nein`), mit Eigenmitteln bleibt es bei
    der Begünstigung. Die Grenze liegt bei der Eigenmittelpflicht selbst. -/
theorem verdichtet_ohne_eigenmittel_nein :
    ergebnis beispielVerdichtetOhneEigenmittel = .nein ∧ ergebnis beispielVerdichtetMitEigenmitteln = .ja := by
  decide

/-- § 17 Abs 2 lit a: Eine natürliche Person ohne Staatsbürgerschaft oder Gleichstellung bekommt für ein Eigenheim keinen
    Förderungskredit, unabhängig von der Begünstigung (`feststehend schlägt offen`). -/
theorem ohne_staatsbuerger_nein (f : Fall) (h1 : f.werber = .natuerlichePerson)
    (h3 : f.staatsbuergerOderGleichgestellt = false) : ergebnis f = .nein := by
  unfold ergebnis feststehendAusgeschlossen staatsbuergerFehlt
  simp [h1, h3]

/-- § 7 Satz 1 und 2: Das Wohnheim braucht Eigenmittel nur bei Errichtung (Modell), Leasing befreit auch die verdichtete Wohnung. -/
theorem eigenmittel_ausnahmen :
    eigenmittelNoetig { beispielVerdichtetOhneEigenmittel with vorhaben := .wohnheim } = true ∧
      eigenmittelNoetig { beispielVerdichtetOhneEigenmittel with leasing := true } = false := by
  decide

/-- Lesart zu § 18 Abs 2 Buchst b: Ist die Begünstigung offen, bleibt das Ergebnis offen, wenn alle modellierten
    Voraussetzungen erfüllt sind. Das Modell entscheidet die Richtlinie nicht. -/
theorem beguenstigung_offen_bleibt (f : Fall) (h : f.beguenstigt = .offen) (hg : grundstueckOk f = true)
    (hs : staatsbuergerFehlt f = false) (he : eigenmittelFehlt f = false) : ergebnis f = .offen := by
  unfold ergebnis feststehendAusgeschlossen
  simp [hg, hs, he, h]

end AustrianLawLean.TirWFG.Foerderungswerber
