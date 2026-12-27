import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Begriffe des Wiener Wohnbauförderungsgesetzes (§§ 1 und 2 WWFSG)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 26. Dezember 2026, CC BY 4.0. Wiener Wohnbauförderungs- und
Wohnhaussanierungsgesetz (WWFSG; Gesetzesnummer 20000049) § 1 (`LWI40017121`, ab 1. Jänner 2025) und § 2 (`LWI40017738`, ab
1. Jänner 2026).

Zitate:
* **§ 1 Abs 2 lit a WWFSG (Auszug):** „Geschäftsräume in geförderten Gebäuden, wobei sich bei geförderten Wohnhausanlagen mit
  mehr als 100 Wohnungen die Förderung auch auf Geschäftsräume außerhalb eines geförderten Gebäudes erstrecken kann. Auf
  geförderte Geschäftsräume darf höchstens ein Viertel der geförderten Gesamtnutzfläche entfallen“.
* **§ 1 Abs 3 WWFSG:** „Auf Förderung nach dem I. Hauptstück dieses Landesgesetzes besteht kein Anspruch.“
* **§ 1 Abs 4 WWFSG (Auszug):** „dürfen für die Installation von eigenständigen mit fossilen Brennstoffen betriebenen
  Heizkesseln keine Förderungen nach dem I. Hauptstück gewährt werden.“
* **§ 2 Z 1 WWFSG (Auszug):** „deren Nutzfläche, ausgenommen bei Wohngemeinschaften in behindertengerecht ausgestatteten
  Wohnungen, zum Zeitpunkt der Fertigstellungsanzeige (§ 32) nicht mehr als 150 m² beträgt“.
* **§ 2 Z 3 WWFSG:** „als Eigenheim ein Gebäude mit ein oder zwei selbständig benützbaren Wohnungen, die zur Benützung durch den
  bzw. die Eigentümer (Bauberechtigten) bestimmt sind. Ein Gebäude mit zwei Wohnungen gilt nur dann als Eigenheim, wenn an
  beiden Wohnungen Wohnungseigentum begründet wird oder Baurecht besteht“.
* **§ 2 Z 4 WWFSG (Auszug):** „Gebäude mit höchstens drei Geschossen“, deren „Grundstückbedarf einschließlich der verbauten
  Fläche im Durchschnitt für jede Wohnung der Gesamtanlage 400 m2 nicht übersteigt“.
* **§ 2 Z 6 WWFSG (Auszug):** „als geförderte Wohnung eine Wohnung, für die a) das Förderungsdarlehen des Landes weder gekündigt
  noch vollständig zurückgezahlt ist, b) Zuschüsse weder eingestellt noch zurückgefordert wurden, c) seit der Gewährung eines
  nichtrückzahlbaren Beitrages 40 Jahre bzw. seit der Gewährung eines Baukostenzuschusses 20 Jahre noch nicht abgelaufen sind
  bzw. solange diese nicht zur Gänze zurückgezahlt wurden, d) die Bürgschaft noch nicht erloschen ist“; lit e: „seit der
  Gewährung einer Förderung nach § 7 Abs. 1 Z 1 bis 4 WWFSG 1989 40 Jahre noch nicht abgelaufen sind“.
* **§ 2 Z 9a WWFSG (Auszug):** „Dieser Zuschlag beträgt bei Heimen gemäß § 2 Z 5 lit b maximal 75 vH sowie bei sonstigen Heimen
  maximal 50 vH“.
* **§ 2 Z 11 WWFSG (Auszug):** „als nahe stehende Personen der Ehegatte, der eingetragene Partner, Verwandte in gerader Linie
  einschließlich der Wahlkinder, Verwandte im zweiten und dritten Grad der Seitenlinie und Verschwägerte in gerader Linie“.
* **§ 2 Z 12 WWFSG (Auszug):** „sowie allein erziehende Elternteile mit Kindern, in der noch kein Mitglied das 40. Lebensjahr
  vollendet hat“.
* **§ 2 Z 13 WWFSG (Auszug):** „als Haushaltsgröße die Zahl der im gemeinsamen Haushalt lebenden Personen; bei geschiedenen Ehen
  dürfen Kinder nur zugerechnet werden, wenn sie einer im gemeinsamen Haushalt lebenden Person durch Gerichtsbeschluß in Pflege
  und Erziehung zugesprochen wurden; im gemeinsamen Haushalt lebende Enkelkinder dürfen nur dann zugerechnet werden, wenn den
  Großeltern das Sorgerecht zugesprochen wurde“.
* **§ 2 Z 16 WWFSG (Auszug):** „als Baugruppen Zusammenschlüsse von Gleichgesinnten von mindestens zehn natürlichen Personen oder
  fünf zukünftigen Haushalten, maximal jedoch 60 zukünftigen Haushalten, die als juristische Person mit Sitz im Inland
  konstituiert sind“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 1 Abs 4 (keine Förderung fossiler Heizkessel) und § 2 Z 9a und Z 16 stehen erst seit dem 1. Jänner 2025 im Gesetz; die
Funktionen dazu geben vorher `none`. § 2 Z 6 lit e steht in der Fassung ab 21. März 2019 (RIS), nicht in jener von
2014. § 2 Z 1, 3, 4, 6 lit a bis d, 11, 12 und 13 lauten in den gelesenen Fassungen (2015, 2024, 2025, 2026) gleich; für Tage vor
2015 sagt das Modul nichts.

**Übergangsrecht:** LGBl. für Wien Nr. 42/2024 Art. II Abs 2 lautet: ‚Für alle zum Zeitpunkt des Inkrafttretens bereits
zugesicherten Förderungen gelten die bisherigen gesetzlichen Bestimmungen.‘ (Inkrafttreten 1. Jänner 2025.) Der Tag `zusicherung` ist deshalb der Tag der
Förderungszusicherung, ohne Zusicherung der Tag der Beurteilung. LGBl. für Wien Nr. 69/2018 Art. VII Abs 1 lässt
das alte Recht für die am 21. März 2019 anhängigen Verfahren und für bereits zugesicherte Förderungen gelten; bei einem damals
anhängigen Verfahren ist deshalb als `zusicherung` und Beurteilungstag ein Tag vor dem 21. März 2019 anzugeben. LGBl. Nr. 44/2025
Art. II (1. Jänner 2026) wendet das neue Recht auf anhängige, noch nicht genehmigte Ansuchen an und das bisherige auf bereits
Zugesichertes. Die Übergangsbestimmungen der Novellen 7/2024 (nur Wohnbeihilfe) und 9/2024 (Zugesichertes, Ergänzungsförderungen)
ändern hier kein Ergebnis. (LGBl. gelesen am 26. Dezember 2026.)

## Rechtsprechung

Abgefragt (RIS, 26. Dezember 2026): Norm `Wohnbauförderungs- und WohnhaussanierungsG Wr 1989 §2`, VwGH (32 Rechtssätze; ohne
Treffer bei Justiz) und §§ 5, 6, 9 (ohne Treffer). Zu § 2 Z 13 siehe Spannungen.

## Spannungen

### Haushaltsgröße: alle Personen im Haushalt oder nur nahe stehende
**Art:** Höchstgericht

**Wortlaut:** § 2 Z 13 WWFSG: „die Zahl der im gemeinsamen Haushalt lebenden Personen“ (`LWI40017738`)

**Rechtsprechung:** VwGH 28. Februar 2012, 2011/05/0183, ECLI:AT:VWGH:2012:2011050183.X01: »Zur Berechnung der Haushaltsgröße
gemäß § 2 Z. 13 Wr Wohnbauförderungs- und WohnhaussanierungsG 1989 ist die Zahl der im gemeinsamen Haushalt lebenden,
nahestehenden Personen heranzuziehen.« Derselbe Rechtssatz verlangt für den gemeinsamen Haushalt den Hauptwohnsitz aller
Personen: »Die Voraussetzung des gemeinsamen Haushalts ist aber nur dann erfüllt, wenn sich bei allen Personen der
Hauptwohnsitz (§ 1 Abs. 7 MeldeG 1991) in der betreffenden Wohnung befindet.« Er betrifft die frühere Wohnbeihilfe.

**Modell:** folgt dem Wortlaut (`haushaltsgroesse` zählt die Personen, die der Aufrufer als im gemeinsamen Haushalt lebend
angibt) und entscheidet nicht, ob nicht nahe stehende Personen mitzählen: Gibt es solche, ist die Zahl eine Spanne
(`haushaltsgroesseSpanne`).

## Befunde

* **Geförderte Wohnung bei mehreren Förderungsarten:** Die Buchstaben a bis d sind je für eine Förderungsart geschrieben. Ob
  eine Wohnung mit zwei Förderungsarten gefördert bleibt, wenn nur eine davon ausgelaufen ist, sagt Z 6 nicht (`gefoerdert`
  antwortet `offen`).
* **Ein Beitrag kann länger oder kürzer als 40 Jahre wirken:** ‚40 Jahre noch nicht abgelaufen sind bzw. solange diese nicht zur
  Gänze zurückgezahlt wurden‘ lässt zwei Lesarten: Fällt eines von beiden (Zeit noch offen, aber zurückgezahlt; Zeit um, aber
  nicht zurückgezahlt), antwortet das Modul `offen`.
* **Bauvorschriften:** Für die Wohnbeihilfe las der VwGH (Ra 2023/11/0033) den Verweis des § 2 Z 1 auf die Bauvorschriften nicht
  als Verweis auf die jeweils geltenden, sondern auf die Bauvorschriften im Zeitpunkt der Errichtung; welche gelten, steckt in der Eingabe `bauvorschriftsgemaess`.
* **Zuschlag beim Heim:** ‚maximal 75 vH‘ nennt keine Bezugsgröße. *Lesart:* Hundertsatz der Wohnfläche der Heimbewohner.

**Lesarten und Annahmen:** (1) Flächen in Hundertstel Quadratmeter. (2) Das 40. Lebensjahr ist mit Beginn des 40. Geburtstags
vollendet (§ 902 Abs 2, § 903 ABGB). (3) Die 40 und 20 Jahre werden wie Fristen nach § 902 Abs 2 ABGB gerechnet; am Jahrestag
läuft die Frist noch, ab dem Folgetag ist sie abgelaufen (an ihrem Ende hängt keine Handlung, deshalb ohne Verschiebung).

## Nicht modelliert

* § 2 Z 2, 3a, 4a, 5, 7, 8, 8a, 9, 10, 14, 15, 15a, 17 (Begriffe ohne eigene Rechenregel oder an anderer Stelle: Einkommen in
  `WWFSG.Beguenstigte`, Mietbegriffe in `WWFSG.Mietzins`).
* § 2 Z 6 lit f (die lit a bis d gelten auch für Geschäftsräume, Heime und Eigenheime): Verweis, durch die Eingaben erfüllt.
* § 1 Abs 1 (Aufgabe des Landes) und § 1 Abs 2 lit b (Einrichtungen der kommunalen Infrastruktur).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 WWFSG (Begriffe: Wohnung, Eigenheim, geförderte Wohnung, Jungfamilie, Baugruppe) | `geschaeftsraum_grenze`, `gefoerdert_beitrag_grenze`, `baugruppe_obergrenze`

namespace AustrianLawLean.WWFSG.Grundbegriffe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Seit diesem Tag gelten § 1 Abs 4 und § 2 Z 9a, Z 16. -/
def inkraft2025 : Datum := ⟨2025, 1, 1⟩

/-- Seit diesem Tag steht § 2 Z 6 lit e im Gesetz (RIS-Fassung ab diesem Tag). -/
def inkraft2019 : Datum := ⟨2019, 3, 21⟩

/-! ## Geschäftsräume (§ 1 Abs 2 lit a) -/

/-- § 1 Abs 2 lit a Satz 2: Darf auf geförderte Geschäftsräume diese Fläche entfallen? Höchstens ein Viertel der geförderten
    Gesamtnutzfläche; Räume der Stadt Wien für soziale Dienste zählen nicht mit (der Aufrufer lässt sie bei beiden Zahlen weg).
    Flächen in Hundertstel Quadratmeter. -/
def geschaeftsflaecheZulaessig (geschaeft gesamt : Nat) : Bool := 4 * geschaeft ≤ gesamt

/-- § 1 Abs 2 lit a Satz 1: Kann ein Geschäftsraum außerhalb eines geförderten Gebäudes gefördert werden? Nur bei Anlagen mit
    mehr als 100 Wohnungen; ob er gefördert wird, ist Ermessen (kein Anspruch, § 1 Abs 3). -/
def ausserhalbErfassbar (wohnungen : Nat) : Bool := 100 < wohnungen

theorem geschaeftsraum_grenze (gesamt : Nat) (h : 4 ∣ gesamt) :
    geschaeftsflaecheZulaessig (gesamt / 4) gesamt = true ∧ geschaeftsflaecheZulaessig (gesamt / 4 + 1) gesamt = false := by
  obtain ⟨k, rfl⟩ := h
  simp [geschaeftsflaecheZulaessig]

example : geschaeftsflaecheZulaessig 25000 100000 = true ∧ geschaeftsflaecheZulaessig 25001 100000 = false ∧
    ausserhalbErfassbar 100 = false ∧ ausserhalbErfassbar 101 = true := by decide

/-- § 1 Abs 4: Kann die Installation eines eigenständigen fossilen Heizkessels nach dem I. Hauptstück gefördert werden? Ab dem
    1. Jänner 2025 nein; vorher sagt das Modul nichts (`none`). -/
def fossilKesselFoerderbar (zusicherung : Datum) : Option Bool :=
  if Datum.le inkraft2025 zusicherung then some false else none

example : fossilKesselFoerderbar ⟨2025, 1, 1⟩ = some false ∧ fossilKesselFoerderbar ⟨2024, 12, 31⟩ = none := by decide

/-! ## Wohnung, Eigenheim, Flachbauweise (§ 2 Z 1, 3, 4) -/

/-- Die Merkmale des § 2 Z 1. -/
structure Wohnungsmerkmale where
  ganzjaehrig : Wertung
  baulichAbgeschlossen : Wertung
  bauvorschriftsgemaess : Wertung
  /-- Nutzfläche zur Zeit der Fertigstellungsanzeige, in Hundertstel Quadratmeter. -/
  flaeche : Nat
  /-- Wohngemeinschaft in behindertengerecht ausgestatteter Wohnung. -/
  wgBarrierefrei : Bool
  /-- Mit Geschäftsräumlichkeiten vereinigt. -/
  mitGeschaeftsraum : Bool
  deriving Repr

/-- § 2 Z 1: Ist die Einheit eine Wohnung? Die Höchstfläche von 150 m² entfällt bei der barrierefreien Wohngemeinschaft. Halbsatz
    zwei: Innerhalb der Höchstfläche kann die Abgeschlossenheit bei Vereinigung mit Geschäftsräumen entfallen (‚kann‘: offen). -/
def istWohnung (m : Wohnungsmerkmale) : Wertung :=
  let flaecheOk := m.wgBarrierefrei || decide (m.flaeche ≤ 15000)
  let abgeschlossen :=
    if m.mitGeschaeftsraum && decide (m.flaeche ≤ 15000) then Wertung.oder m.baulichAbgeschlossen .offen
    else m.baulichAbgeschlossen
  Wertung.und (Wertung.ofBool flaecheOk) (Wertung.und m.ganzjaehrig (Wertung.und abgeschlossen m.bauvorschriftsgemaess))

/-- Musterwohnung: 90 m², alle Merkmale erfüllt. -/
def musterWohnung : Wohnungsmerkmale := ⟨.ja, .ja, .ja, 9000, false, false⟩

example : istWohnung musterWohnung = .ja ∧ istWohnung { musterWohnung with flaeche := 15000 } = .ja ∧
    istWohnung { musterWohnung with flaeche := 15001 } = .nein ∧
    istWohnung { musterWohnung with flaeche := 15001, wgBarrierefrei := true } = .ja ∧
    istWohnung { musterWohnung with baulichAbgeschlossen := .nein } = .nein ∧
    istWohnung { musterWohnung with baulichAbgeschlossen := .nein, mitGeschaeftsraum := true } = .offen ∧
    istWohnung { musterWohnung with baulichAbgeschlossen := .nein, mitGeschaeftsraum := true, flaeche := 15001 } = .nein ∧
    istWohnung { musterWohnung with ganzjaehrig := .offen } = .offen := by decide

/-- § 2 Z 3: Ist das Gebäude ein Eigenheim? Ein oder zwei Wohnungen zur Benützung durch die Eigentümer; bei zwei nur, wenn an
    beiden Wohnungseigentum begründet wird oder Baurecht besteht. -/
def istEigenheim (wohnungen : Nat) (fuerEigentuemer weBeide baurecht : Bool) : Bool :=
  fuerEigentuemer && (wohnungen == 1 || (wohnungen == 2 && (weBeide || baurecht)))

example : istEigenheim 1 true false false = true ∧ istEigenheim 2 true false false = false ∧
    istEigenheim 2 true true false = true ∧ istEigenheim 2 true false true = true ∧
    istEigenheim 3 true true true = false ∧ istEigenheim 0 true true true = false ∧
    istEigenheim 1 false true true = false := by decide

/-- § 2 Z 4: Verdichtete Flachbauweise: höchstens drei Geschosse, Teile einer Gesamtanlage (geplant, eingereicht und errichtet),
    und im Durchschnitt höchstens 400 m² Grundstücksbedarf je Wohnung. Fläche in Hundertstel Quadratmeter. -/
def istVerdichteteFlachbauweise (geschosse : Nat) (gesamtanlage : Bool) (grundflaeche wohnungen : Nat) : Bool :=
  decide (geschosse ≤ 3) && gesamtanlage && decide (0 < wohnungen) && decide (grundflaeche ≤ 40000 * wohnungen)

example : istVerdichteteFlachbauweise 3 true 400000 10 = true ∧ istVerdichteteFlachbauweise 4 true 400000 10 = false ∧
    istVerdichteteFlachbauweise 3 true 400001 10 = false ∧ istVerdichteteFlachbauweise 3 false 400000 10 = false ∧
    istVerdichteteFlachbauweise 3 true 0 0 = false := by decide

/-! ## Geförderte Wohnung (§ 2 Z 6) -/

/-- Die Förderungsarten des § 2 Z 6 lit a bis d. -/
inductive Foerderung where
  /-- lit a: Förderungsdarlehen des Landes. -/
  | darlehen (gekuendigt vollZurueck : Bool)
  /-- lit b: Zuschüsse. -/
  | zuschuss (eingestellt zurueckgefordert : Bool)
  /-- lit c: nichtrückzahlbarer Beitrag (40 Jahre) oder Baukostenzuschuss (20 Jahre). -/
  | beitrag (baukostenzuschuss : Bool) (gewaehrt : Datum) (vollZurueck : Bool)
  /-- lit d: Bürgschaft. -/
  | buergschaft (erloschen : Bool)
  deriving Repr

/-- § 2 Z 6 lit a bis d für eine Förderung: läuft sie noch? Bei lit c sind die beiden Halbsätze uneinig (siehe Befunde). -/
def laeuft (tag : Datum) : Foerderung → Wertung
  | .darlehen g z => Wertung.ofBool (!g && !z)
  | .zuschuss e r => Wertung.ofBool (!e && !r)
  | .beitrag b g zurueck =>
      let jahre := if b then 20 else 40
      let abgelaufen := Datum.lt (Datum.plusJahre g jahre) tag
      if !abgelaufen && !zurueck then .ja
      else if abgelaufen && zurueck then .nein
      else .offen
  | .buergschaft e => Wertung.ofBool (!e)

/-- § 2 Z 6 lit a bis d: Ist die Wohnung wegen dieser Förderungen gefördert? Sagen alle dasselbe, gilt das; sonst lässt Z 6 offen,
    ob die eine die andere trägt. Ohne Förderung: nein. -/
def gefoerdert (tag : Datum) (fs : List Foerderung) : Wertung :=
  if fs.all (fun f => laeuft tag f == .ja) && !fs.isEmpty then .ja
  else if fs.all (fun f => laeuft tag f == .nein) then .nein
  else .offen

/-- § 2 Z 6 lit e: Wohnungen im Widmungsanteil des geförderten Wohnbaus bleiben 40 Jahre ab der Gewährung einer Förderung nach
    § 7 Abs 1 Z 1 bis 4 gefördert. `none` vor dem 21. März 2019. -/
def widmungsanteilGefoerdert (tag gewaehrt : Datum) : Option Bool :=
  if Datum.lt tag inkraft2019 then none else some (Datum.le tag (Datum.plusJahre gewaehrt 40))

theorem gefoerdert_beitrag_grenze :
    laeuft ⟨2064, 3, 2⟩ (.beitrag false ⟨2024, 3, 2⟩ false) = .ja ∧
    laeuft ⟨2064, 3, 3⟩ (.beitrag false ⟨2024, 3, 2⟩ false) = .offen ∧
    laeuft ⟨2044, 3, 2⟩ (.beitrag true ⟨2024, 3, 2⟩ false) = .ja ∧
    laeuft ⟨2044, 3, 3⟩ (.beitrag true ⟨2024, 3, 2⟩ false) = .offen ∧
    laeuft ⟨2044, 3, 3⟩ (.beitrag true ⟨2024, 3, 2⟩ true) = .nein ∧
    laeuft ⟨2030, 1, 1⟩ (.beitrag true ⟨2024, 3, 2⟩ true) = .offen := by decide

example : gefoerdert ⟨2026, 6, 1⟩ [.darlehen false false] = .ja ∧
    gefoerdert ⟨2026, 6, 1⟩ [.darlehen true false] = .nein ∧
    gefoerdert ⟨2026, 6, 1⟩ [.darlehen false true] = .nein ∧
    gefoerdert ⟨2026, 6, 1⟩ [.zuschuss true false] = .nein ∧
    gefoerdert ⟨2026, 6, 1⟩ [.zuschuss false true] = .nein ∧
    gefoerdert ⟨2026, 6, 1⟩ [.zuschuss false false, .buergschaft false] = .ja ∧
    gefoerdert ⟨2026, 6, 1⟩ [.buergschaft true] = .nein ∧
    gefoerdert ⟨2026, 6, 1⟩ [.darlehen true false, .buergschaft false] = .offen ∧
    gefoerdert ⟨2026, 6, 1⟩ [] = .nein := by decide

example : widmungsanteilGefoerdert ⟨2060, 1, 1⟩ ⟨2020, 1, 1⟩ = some true ∧
    widmungsanteilGefoerdert ⟨2060, 1, 2⟩ ⟨2020, 1, 1⟩ = some false ∧
    widmungsanteilGefoerdert ⟨2019, 3, 20⟩ ⟨2019, 1, 1⟩ = none := by decide

/-! ## Nutzfläche bei Heimen (§ 2 Z 9a) -/

/-- § 2 Z 9a: Höchste anrechenbare Nutzfläche: Wohnfläche der Bewohner plus Zuschlag für die anderen Räume, ‚maximal‘ 75 vH
    (Pflegeheim, Z 5 lit b) bzw. 50 vH (*Lesart:* der Wohnfläche). *Annahme:* Der Zuschlag ist höchstens so groß wie die
    anderen Räume. Wie hoch er innerhalb dieser Grenzen ist, sagt Z 9a nicht. Flächen in Hundertstel Quadratmeter, abgerundet.
    `none` vor 2025. -/
def heimNutzflaecheHoechstens (zusicherung : Datum) (pflegeheim : Bool) (wohnflaeche andereRaeume : Nat) : Option Nat :=
  if Datum.lt zusicherung inkraft2025 then none
  else some (wohnflaeche + min andereRaeume (wohnflaeche * (if pflegeheim then 75 else 50) / 100))

example : heimNutzflaecheHoechstens ⟨2026, 1, 1⟩ true 100000 90000 = some 175000 ∧
    heimNutzflaecheHoechstens ⟨2026, 1, 1⟩ false 100000 90000 = some 150000 ∧
    heimNutzflaecheHoechstens ⟨2026, 1, 1⟩ false 100000 30000 = some 130000 ∧
    heimNutzflaecheHoechstens ⟨2025, 1, 1⟩ false 100 0 = some 100 ∧ heimNutzflaecheHoechstens ⟨2024, 12, 31⟩ false 100 0 = none := by decide

/-! ## Nahe stehende Personen (§ 2 Z 11) -/

/-- Beziehung zur Eigentümerin, zum Eigentümer oder zur Mieterin. -/
inductive Beziehung where
  | ehegatte
  | eingetragenerPartner
  /-- Verwandte in gerader Linie, auch Wahlkinder. -/
  | geradeLinie
  /-- Seitenlinie im angegebenen Grad. -/
  | seitenlinie (grad : Nat)
  | verschwaegertGerade
  | verschwaegertSeiten
  /-- Haushaltsgemeinschaft, in wirtschaftlicher Hinsicht ähnlich einer Ehe. -/
  | eheaehnlich
  | sonstige
  deriving DecidableEq, Repr

/-- § 2 Z 11: Steht die Person nahe? -/
def naheStehend : Beziehung → Bool
  | .ehegatte | .eingetragenerPartner | .geradeLinie | .verschwaegertGerade | .eheaehnlich => true
  | .seitenlinie g => g == 2 || g == 3
  | .verschwaegertSeiten | .sonstige => false

example : naheStehend .ehegatte = true ∧ naheStehend .eingetragenerPartner = true ∧ naheStehend .geradeLinie = true ∧
    naheStehend (.seitenlinie 2) = true ∧ naheStehend (.seitenlinie 3) = true ∧ naheStehend (.seitenlinie 4) = false ∧
    naheStehend .verschwaegertGerade = true ∧ naheStehend .verschwaegertSeiten = false ∧ naheStehend .eheaehnlich = true ∧
    naheStehend .sonstige = false := by decide

/-! ## Jungfamilie und Haushaltsgröße (§ 2 Z 12, 13) -/

/-- Art des Haushalts nach § 2 Z 12. -/
inductive Haushaltsart where
  /-- Ehe, eingetragene Partnerschaft oder ähnlich eingerichtete Haushaltsgemeinschaft, mit oder ohne Kinder. -/
  | paar
  | alleinerziehendMitKindern
  | andere
  deriving DecidableEq, Repr

/-- § 2 Z 12: Jungfamilie am `tag`: Paar oder allein erziehender Elternteil mit Kindern, und noch kein Mitglied hat das 40.
    Lebensjahr vollendet. `geburten` sind die Geburtstage aller Mitglieder. -/
def jungfamilie (art : Haushaltsart) (geburten : List Datum) (tag : Datum) : Bool :=
  art != .andere && !geburten.isEmpty && geburten.all (fun g => !Datum.vollendetAmAnfang g tag 40)

theorem jungfamilie_vierzigster_geburtstag :
    jungfamilie .paar [⟨1986, 3, 10⟩, ⟨1995, 1, 1⟩] ⟨2026, 3, 9⟩ = true ∧
    jungfamilie .paar [⟨1986, 3, 10⟩, ⟨1995, 1, 1⟩] ⟨2026, 3, 10⟩ = false := by decide

example : jungfamilie .alleinerziehendMitKindern [⟨1990, 1, 1⟩, ⟨2020, 1, 1⟩] ⟨2026, 1, 1⟩ = true ∧
    jungfamilie .andere [⟨1990, 1, 1⟩] ⟨2026, 1, 1⟩ = false ∧ jungfamilie .paar [] ⟨2026, 1, 1⟩ = false := by decide

/-- Eine Person im gemeinsamen Haushalt, soweit § 2 Z 13 unterscheidet. -/
structure Mitbewohner where
  beziehung : Beziehung
  /-- Kind aus geschiedener Ehe. -/
  kindNachScheidung : Bool
  /-- Einer Person im Haushalt durch Gerichtsbeschluss in Pflege und Erziehung zugesprochen. -/
  zugesprochen : Bool
  /-- Enkelkind. -/
  enkel : Bool
  /-- Den Großeltern wurde das Sorgerecht zugesprochen. -/
  sorgerechtGrosseltern : Bool
  deriving Repr

/-- § 2 Z 13: Darf die Person zugerechnet werden? -/
def zaehlt (m : Mitbewohner) : Bool :=
  (!m.kindNachScheidung || m.zugesprochen) && (!m.enkel || m.sorgerechtGrosseltern)

/-- § 2 Z 13: Haushaltsgröße: die Person selbst und jede zurechenbare Person im gemeinsamen Haushalt. Die Liste enthält nur
    Personen, die dort leben (nach VwGH 2011/05/0183: mit Hauptwohnsitz). -/
def haushaltsgroesse (mitbewohner : List Mitbewohner) : Nat := 1 + (mitbewohner.filter zaehlt).length

/-- Die Spanne wegen der Lesart des VwGH: oben nach dem Wortlaut alle zurechenbaren, unten nur die nahe stehenden. -/
def haushaltsgroesseSpanne (mitbewohner : List Mitbewohner) : Nat × Nat :=
  (1 + (mitbewohner.filter (fun m => zaehlt m && naheStehend m.beziehung)).length, haushaltsgroesse mitbewohner)

theorem spanne_geordnet (ms : List Mitbewohner) : (haushaltsgroesseSpanne ms).1 ≤ (haushaltsgroesseSpanne ms).2 := by
  have h : (ms.filter (fun m => zaehlt m && naheStehend m.beziehung)).length ≤ (ms.filter zaehlt).length := by
    induction ms with
    | nil => simp
    | cons a t ih =>
      by_cases hz : zaehlt a = true
      · by_cases hn : naheStehend a.beziehung = true
        · simp [hz, hn]; exact ih
        · simp [hz, hn]; omega
      · simp [hz]; exact ih
  simp only [haushaltsgroesseSpanne, haushaltsgroesse]
  omega

/-- Kind aus geschiedener Ehe, Enkel und Mitbewohnerin ohne Nahverhältnis. -/
def beispielHaushalt : List Mitbewohner :=
  [⟨.ehegatte, false, false, false, false⟩, ⟨.geradeLinie, true, false, false, false⟩,
   ⟨.geradeLinie, false, false, true, false⟩, ⟨.sonstige, false, false, false, false⟩]

example : haushaltsgroesse beispielHaushalt = 3 ∧ haushaltsgroesseSpanne beispielHaushalt = (2, 3) ∧
    haushaltsgroesse [⟨.geradeLinie, true, true, false, false⟩, ⟨.geradeLinie, false, false, true, true⟩] = 3 ∧
    haushaltsgroesse [] = 1 := by decide

/-! ## Baugruppe (§ 2 Z 16) -/

/-- § 2 Z 16: Baugruppe (Zusammenschluss von Gleichgesinnten, vom Aufrufer vorausgesetzt): mindestens zehn natürliche Personen oder fünf zukünftige Haushalte, höchstens 60 zukünftige Haushalte,
    als juristische Person mit Sitz im Inland konstituiert (*Lesart:* nach § 9 Abs 4 steht der Sitz in einem EWR-Staat gleich), mit gesellschaftlichem Mehrwert wegen sozialer Nachhaltigkeit.
    `none` vor 2025. -/
def istBaugruppe (zusicherung : Datum) (natuerliche haushalte : Nat) (sitzInlandOderEwr : Bool) (mehrwert : Wertung) :
    Option Wertung :=
  if Datum.lt zusicherung inkraft2025 then none
  else some (Wertung.und
    (Wertung.ofBool ((decide (10 ≤ natuerliche) || decide (5 ≤ haushalte)) && decide (haushalte ≤ 60) && sitzInlandOderEwr))
    mehrwert)

theorem baugruppe_obergrenze (tag : Datum) (n h : Nat) (j : Bool) (m : Wertung) (ht : Datum.lt tag inkraft2025 = false)
    (hh : 60 < h) : istBaugruppe tag n h j m = some .nein := by
  have h60 : decide (h ≤ 60) = false := by simp; omega
  simp [istBaugruppe, ht, h60]
  cases m <;> rfl

example : istBaugruppe ⟨2026, 1, 1⟩ 10 0 true .ja = some .ja ∧ istBaugruppe ⟨2026, 1, 1⟩ 9 4 true .ja = some .nein ∧
    istBaugruppe ⟨2026, 1, 1⟩ 0 5 true .ja = some .ja ∧ istBaugruppe ⟨2026, 1, 1⟩ 20 60 true .ja = some .ja ∧
    istBaugruppe ⟨2026, 1, 1⟩ 200 61 true .ja = some .nein ∧ istBaugruppe ⟨2026, 1, 1⟩ 10 5 false .ja = some .nein ∧
    istBaugruppe ⟨2026, 1, 1⟩ 10 5 true .offen = some .offen ∧ istBaugruppe ⟨2024, 12, 31⟩ 10 5 true .ja = none := by decide

end AustrianLawLean.WWFSG.Grundbegriffe
