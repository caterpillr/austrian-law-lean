import AustrianLawLean.GewO.Gewerbe

/-!
# Öffnungszeitengesetz 2003: Geltungsbereich, Ausnahmen, Verkaufsstellen bestimmter Art (§§ 1, 2, 7 ÖZG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Öffnungszeitengesetz 2003
(Gesetzesnummer 20002816): § 1 (`NOR40042358`), § 2 (`NOR40090390`), § 7 (`NOR40042364`).

Zitate:
* **§ 1 Abs 1 ÖZG:** „Die Bestimmungen dieses Bundesgesetzes gelten, sofern sich nicht nach § 2 anderes
  ergibt, für alle ständigen und nichtständigen für den Kleinverkauf von Waren bestimmten
  Betriebseinrichtungen (Läden und sonstige Verkaufsstellen) von Unternehmungen, die der Gewerbeordnung
  1994 (GewO 1994) unterliegen.“
* **§ 1 Abs 2 ÖZG:** „Als Betriebseinrichtung im Sinne des Abs. 1 gelten auch alle Einrichtungen und
  Veranstaltungen der im Abs. 1 genannten Unternehmungen, bei denen Warenbestellungen im Kleinverkauf
  entgegengenommen werden.“
* **§ 1 Abs 3 ÖZG:** „Die Bestimmungen dieses Bundesgesetzes gelten auch für die Kleinverkaufsstellen der
  land- und forstwirtschaftlichen Erwerbs- und Wirtschaftsgenossenschaften, deren Tätigkeit lediglich
  gemäß § 2 Abs. 1 Z 4 GewO 1994 von deren Bestimmungen ausgenommen ist.“
* **§ 2 ÖZG:** „Von den Bestimmungen dieses Bundesgesetzes sind ausgenommen 1. die Warenabgabe aus
  Automaten; 2. der Warenverkauf im Rahmen eines Gastgewerbes in dem im § 111 Abs. 4 Z 4 GewO 1994
  bezeichneten Umfang und eines Konditorgewerbes in dem im § 150 Abs. 11 GewO 1994 bezeichneten Umfang; 3.
  Tankstellen für den Verkauf von Betriebsstoffen für Kraftfahrzeuge sowie für den Kleinverkauf von im § 157
  Abs. 1 Z 2 GewO 1994 angeführten Waren nach Maßgabe des § 157 Abs. 2 GewO 1994; 4. Verkaufsstellen im
  Kasernenbereich, die Waren nur an Angehörige des Bundesheeres oder der Bundespolizei und an die in der
  Kaserne tätigen Bediensteten abgeben („Marketendereien“), und 5. der Marktverkehr.“
* **§ 7 Z 1 ÖZG** (Auszug): „Abweichend von den Regelungen gemäß den §§ 4 bis 6 dürfen offen gehalten
  werden: 1. Verkaufsstellen in Bahnhöfen und Autobusbahnhöfen, auf Flughäfen und an Schiffslandeplätzen für
  den Verkauf von Lebensmitteln, Reiseandenken und notwendigem Reisebedarf […] und Artikeln des
  Trafiksortiments nach Maßgabe der Verkehrszeiten; die dem Verkauf dieser Waren gewidmete Fläche darf pro
  Verkaufsstelle 80 Quadratmeter nicht übersteigen. Soweit es die Einkaufsbedürfnisse der Reisenden für
  bestimmte Verkehrseinrichtungen erforderlich machen, kann der Landeshauptmann durch Verordnung die
  zulässige Fläche von Verkaufsstellen in einem größeren Ausmaß als 80 Quadratmeter festlegen. Als
  Verkaufsstelle im Sinne dieser Bestimmung ist eine Verkaufsstelle nur dann anzusehen, wenn sie
  ausschließlich durch die betreffende Verkehrseinrichtung zugänglich ist;“
* **§ 7 Z 4 und 5 ÖZG:** „4. Verkaufsstellen im Rahmen von Publikumsmessen (§ 17 Abs. 4 und 6 des
  Arbeitsruhegesetzes) oder messeähnlichen Veranstaltungen (§ 17 Abs. 5 und 6 des Arbeitsruhegesetzes) an
  Samstagen während der Sommerzeit gemäß dem Zeitzählungsgesetz bis 19 Uhr; 5. Antiquitätenmessen an
  Samstagen bis 22 Uhr.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 5. 12. 2026: VwGH zu „Öffnungszeitengesetz“, „Öffnungszeitengesetz 2003“, „ÖZG §4“ und
„Öffnungszeitengesetz §11“, OGH (Justiz) zu „Öffnungszeitengesetz“: jeweils 0 Treffer. Keine Rechtsprechung
im RIS-Rechtssatzbestand gefunden; das Modell setzt nur den Wortlaut um.

## Befunde

* **Erfasst heißt nicht erlaubt (`geltung`, `ausnahme_nur_wenn_erfasst`):** Das Modell unterscheidet
  `gilt`, `ausgenommen` (§ 2) und `nichtErfasst` (kein GewO-Unternehmen oder keine Verkaufsstelle). Ein
  Automat ist nur dann „ausgenommen“, wenn die Betriebseinrichtung sonst unter § 1 fiele; ein nicht
  erfasster Betrieb ist weder erlaubt noch verboten, das Gesetz regelt ihn schlicht nicht.
* **Genossenschaften (`genossenschaft_erfasst`):** Kleinverkaufsstellen land- und forstwirtschaftlicher
  Genossenschaften fallen nach Abs 3 unter das Gesetz, obwohl sie nach § 2 Abs 1 Z 4 GewO von der GewO
  ausgenommen sind.
* **Bahnhofsläden (`bahnhof_flaeche`):** Die 80 Quadratmeter-Grenze des § 7 Z 1 gilt nur, wenn der Landeshauptmann
  keine größere Fläche festlegt; sie wird nie kleiner als 80.

**Annahmen:** Ob eine Tätigkeit der GewO unterliegt, wird über `GewO.Gewerbe.gewerbsmaessig` und die dortige
`Ausnahme` entschieden (nur eine Auswahl der Ausnahmen des § 2 GewO); die Frage, ob eine Einrichtung für den
Kleinverkauf bestimmt ist, liefert der Aufrufer.

## Nicht modelliert

* Die Umschreibung der Ausnahmen in § 2 Z 2 und 3 (Umfang nach § 111 Abs 4 Z 4, § 150 Abs 11, § 157 GewO),
  was ein „Markt“ ist (§ 286 GewO), § 7 Z 2 und 3 (Verkaufsstellen in Theatern, Museen, Zollfreiläden: nach
  Maßgabe der Verkehrs- und Veranstaltungszeiten), die Frage, was „Kleinverkauf“ ist, und das Sommerzeit-Datum
  nach dem Zeitzählungsgesetz (Parameter).
* Die Rechtsfolgen der Sondervorschriften des ARG für Messen (§ 17 ARG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OeZG.Geltung

/-- Die Ausnahmen des § 2 ÖZG (nach Ziffer). -/
inductive Ausnahme where
  /-- § 2 Z 1: Warenabgabe aus Automaten. -/
  | automat
  /-- § 2 Z 2 erster Teil: Warenverkauf im Rahmen eines Gastgewerbes (im Umfang des § 111 Abs 4 Z 4 GewO). -/
  | gastgewerbe
  /-- § 2 Z 2 zweiter Teil: Warenverkauf im Rahmen eines Konditorgewerbes (im Umfang des § 150 Abs 11 GewO). -/
  | konditor
  /-- § 2 Z 3: Tankstellen (Betriebsstoffe, Waren nach § 157 Abs 1 Z 2 GewO). -/
  | tankstelle
  /-- § 2 Z 4: Verkaufsstellen im Kasernenbereich („Marketendereien“). -/
  | marketenderei
  /-- § 2 Z 5: Marktverkehr. -/
  | marktverkehr
  deriving DecidableEq, Repr

/-- Eine Betriebseinrichtung (Laden oder sonstige Verkaufsstelle) und ihr Unternehmen. -/
structure Betrieb where
  /-- Die Tätigkeit des Unternehmens (Anschluss an `GewO.Gewerbe`, § 1 GewO). -/
  taetigkeit : GewO.Gewerbe.Taetigkeit
  /-- Eine Ausnahme des § 2 GewO (Anschluss an `GewO.Gewerbe.Ausnahme`); `none`: keine. -/
  gewOAusnahme : Option GewO.Gewerbe.Ausnahme := none
  /-- § 1 Abs 1: ständig oder nichtständig für den Kleinverkauf von Waren bestimmt. -/
  kleinverkauf : Bool := true
  /-- § 1 Abs 2: Einrichtung oder Veranstaltung, bei der Warenbestellungen im Kleinverkauf entgegengenommen
      werden. -/
  bestellungenKleinverkauf : Bool := false
  /-- § 1 Abs 3: Kleinverkaufsstelle einer land- und forstwirtschaftlichen Erwerbs- oder
      Wirtschaftsgenossenschaft. -/
  landForstGenossenschaft : Bool := false
  /-- § 2: Trifft eine der Ausnahmen zu? -/
  ausnahme : Option Ausnahme := none
  deriving DecidableEq, Repr

/-- § 1 Abs 1: Das Unternehmen unterliegt der GewO 1994 (gewerbsmäßige Tätigkeit ohne Ausnahme nach § 2 GewO). -/
def unterliegtGewO (b : Betrieb) : Bool :=
  GewO.Gewerbe.gewerbsmaessig b.taetigkeit && b.gewOAusnahme.isNone

/-- § 1 Abs 1 bis 3: Die Betriebseinrichtung ist von § 1 erfasst (vor Anwendung der Ausnahmen des § 2). -/
def erfasst (b : Betrieb) : Bool :=
  (unterliegtGewO b && (b.kleinverkauf || b.bestellungenKleinverkauf)) ||
  (b.landForstGenossenschaft && b.kleinverkauf)

/-- Ergebnis der Geltungsprüfung. `nichtErfasst` und `ausgenommen` heißen nicht „erlaubt“, sondern: das
    Gesetz regelt die Öffnungszeiten dieser Einrichtung nicht. -/
inductive Geltung where
  /-- Das Gesetz gilt (§ 1). -/
  | gilt
  /-- Von § 1 erfasst, aber nach § 2 ausgenommen. -/
  | ausgenommen (grund : Ausnahme)
  /-- Von § 1 nicht erfasst. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1 mit § 2: Erst § 1 (erfasst), dann die Ausnahmen des § 2. -/
def geltung (b : Betrieb) : Geltung :=
  if erfasst b then
    match b.ausnahme with
    | some a => .ausgenommen a
    | none => .gilt
  else .nichtErfasst

/-- § 7 Z 1: zulässige Fläche einer Verkaufsstelle in Bahnhöfen, Flughäfen und dergleichen in Quadratmetern:
    80, oder die vom Landeshauptmann durch Verordnung festgelegte größere Fläche (Parameter). -/
def bahnhofFlaeche (verordnung : Option Nat) : Nat :=
  match verordnung with
  | some f => max 80 f
  | none => 80

/-- § 7 Z 1: Eine Verkaufsstelle im Bahnhof und dergleichen fällt nur unter die Abweichung, wenn sie
    ausschließlich durch die Verkehrseinrichtung zugänglich ist und die Fläche für die genannten Waren die
    Grenze nicht übersteigt. -/
def bahnhofSonderregel (flaeche : Nat) (verordnung : Option Nat) (nurUeberVerkehrseinrichtung : Bool) : Bool :=
  nurUeberVerkehrseinrichtung && decide (flaeche ≤ bahnhofFlaeche verordnung)

/-- Art der Verkaufsstelle nach § 7 Z 4 und 5. -/
inductive Messe where
  /-- § 7 Z 4: Publikumsmesse (§ 17 Abs 4 und 6 ARG) oder messeähnliche Veranstaltung (§ 17 Abs 5 und 6 ARG). -/
  | publikumsOderMesseaehnlich
  /-- § 7 Z 5: Antiquitätenmesse. -/
  | antiquitaeten
  deriving DecidableEq, Repr

/-- § 7 Z 4 und 5: Ende der Offenhaltezeit am Samstag in Minuten ab 0 Uhr. `none`: Das Gesetz sieht für diesen
    Fall (Publikumsmesse außerhalb der Sommerzeit) in § 7 keine Verlängerung vor; es bleibt bei den §§ 4 und 5
    (kein Erlaubnissatz). -/
def messeSamstagEnde (m : Messe) (sommerzeit : Bool) : Option Nat :=
  match m with
  | .publikumsOderMesseaehnlich => if sommerzeit then some (19 * 60) else none
  | .antiquitaeten => some (22 * 60)

/-! ### Sätze -/

/-- Eine Ausnahme nach § 2 gibt es nur für Betriebseinrichtungen, die sonst unter § 1 fielen. -/
theorem ausnahme_nur_wenn_erfasst (b : Betrieb) (a : Ausnahme) (h : geltung b = .ausgenommen a) :
    erfasst b = true := by
  unfold geltung at h
  by_cases e : erfasst b = true
  · exact e
  · simp [e] at h

/-- Das Gesetz gilt genau dann, wenn die Einrichtung erfasst ist und keine Ausnahme des § 2 zutrifft. -/
theorem geltung_gilt_iff (b : Betrieb) :
    geltung b = .gilt ↔ erfasst b = true ∧ b.ausnahme = none := by
  unfold geltung
  by_cases e : erfasst b = true
  · cases b.ausnahme <;> simp [e]
  · simp [e]

/-- § 1 Abs 3: Eine Kleinverkaufsstelle einer land- und forstwirtschaftlichen Genossenschaft ist erfasst, auch
    wenn das Unternehmen nach § 2 GewO von der GewO ausgenommen ist. -/
theorem genossenschaft_erfasst (b : Betrieb) (h1 : b.landForstGenossenschaft = true)
    (h2 : b.kleinverkauf = true) : erfasst b = true := by
  simp [erfasst, h1, h2]

/-- § 7 Z 1: Die zulässige Fläche liegt nie unter 80 Quadratmetern. -/
theorem bahnhof_flaeche (v : Option Nat) : 80 ≤ bahnhofFlaeche v := by
  unfold bahnhofFlaeche
  cases v <;> simp <;> omega

/-! ### Beispiele (Nicht-Leerheit) -/

/-- Ein Blumengeschäft: selbständig, regelmäßig, mit Ertragsabsicht. -/
def blumenladen : Betrieb :=
  { taetigkeit := { selbstaendig := true, regelmaessig := true, ertragsabsicht := true } }

/-- Beispiele: Der Blumenladen fällt unter das Gesetz (`gilt`); aus einem Automaten ist die Warenabgabe
    ausgenommen (`ausgenommen`); ein Betrieb ohne gewerbsmäßige Tätigkeit ist nicht erfasst (`nichtErfasst`);
    die Genossenschaft nach Abs 3 ist erfasst. -/
example :
    geltung blumenladen = .gilt ∧
    geltung { blumenladen with ausnahme := some .automat } = .ausgenommen .automat ∧
    geltung { blumenladen with ausnahme := some .marktverkehr } = .ausgenommen .marktverkehr ∧
    geltung { blumenladen with taetigkeit := { selbstaendig := true, ertragsabsicht := true } } = .nichtErfasst ∧
    geltung { blumenladen with kleinverkauf := false } = .nichtErfasst ∧
    geltung { blumenladen with kleinverkauf := false, bestellungenKleinverkauf := true } = .gilt ∧
    geltung { blumenladen with gewOAusnahme := some .landUndForstwirtschaft } = .nichtErfasst ∧
    geltung { blumenladen with gewOAusnahme := some .landUndForstwirtschaft, landForstGenossenschaft := true }
      = .gilt := by
  decide

/-- Beispiele zu § 7: 60 Quadratmeter genügen, 100 nur mit Verordnung (120), und nur wenn der Laden nur über den
    Bahnhof zugänglich ist; Messen: Samstag 19 Uhr nur in der Sommerzeit, Antiquitätenmesse immer 22 Uhr. -/
example :
    bahnhofSonderregel 60 none true = true ∧ bahnhofSonderregel 100 none true = false ∧
    bahnhofSonderregel 100 (some 120) true = true ∧ bahnhofSonderregel 60 none false = false ∧
    bahnhofFlaeche (some 50) = 80 ∧
    messeSamstagEnde .publikumsOderMesseaehnlich true = some 1140 ∧
    messeSamstagEnde .publikumsOderMesseaehnlich false = none ∧
    messeSamstagEnde .antiquitaeten false = some 1320 := by
  decide

end AustrianLawLean.OeZG.Geltung
