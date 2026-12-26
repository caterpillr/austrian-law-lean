import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gesamtschuld, Vertreterhaftung und Haftung bei Straftaten (§§ 6 bis 9a, 11 BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 6 (`NOR12043777`),
§ 7 (`NOR12043778`), § 8 (`NOR12043779`), § 9 (`NOR12043780`), § 9a (`NOR40143757`), § 11 (`NOR40104626`, gilt seit
26. März 2009). Frühere Fassung des § 11 (`NOR12043782`, historisch); EStG 1988 § 78 Abs 3 (`NOR40205208`).

Zitate:
* **§ 6 BAO:** „Personen, die nach Abgabenvorschriften dieselbe abgabenrechtliche Leistung schulden, sind
  Gesamtschuldner (Mitschuldner zur ungeteilten Hand, § 891 ABGB.).“ „Personen, die gemeinsam zu einer Abgabe
  heranzuziehen sind, sind ebenfalls Gesamtschuldner; dies gilt insbesondere auch für die Gesellschafter (Mitglieder)
  einer nach bürgerlichem Recht nicht rechtsfähigen Personenvereinigung (Personengemeinschaft) hinsichtlich jener
  Abgaben, für die diese Personenvereinigung (Personengemeinschaft) als solche abgabepflichtig ist.“
* **§ 7 BAO:** „Personen, die nach Abgabenvorschriften für eine Abgabe haften, werden durch Geltendmachung dieser
  Haftung (§ 224 Abs. 1) zu Gesamtschuldnern.“ „Persönliche Haftungen (Abs. 1) erstrecken sich auch auf Nebenansprüche
  (§ 3 Abs. 1 und 2).“
* **§ 8 BAO:** „Wenn Abgabenvorschriften eine sachliche Haftung für eine Abgabe für sich allein oder neben einer
  persönlichen Haftung vorsehen, kann die Abgabenbehörde bis zur vollständigen Entrichtung der Abgabe sowohl den
  Abgabepflichtigen in Anspruch nehmen als auch persönliche sowie sachliche Haftungen geltend machen.“
* **§ 9 Abs 1 BAO:** „Die in den §§ 80 ff. bezeichneten Vertreter haften neben den durch sie vertretenen
  Abgabepflichtigen für die diese treffenden Abgaben insoweit, als die Abgaben infolge schuldhafter Verletzung der den
  Vertretern auferlegten Pflichten nicht eingebracht werden können.“
* **§ 9 Abs 2 BAO:** „Notare, Rechtsanwälte und Wirtschaftstreuhänder haften wegen Handlungen, die sie in Ausübung
  ihres Berufes bei der Beratung in Abgabensachen vorgenommen haben, gemäß Abs. 1 nur dann, wenn diese Handlungen eine
  Verletzung ihrer Berufspflichten enthalten.“ „Ob eine solche Verletzung der Berufspflichten vorliegt, ist auf Anzeige
  der Abgabenbehörde im Disziplinarverfahren zu entscheiden.“
* **§ 9a Abs 1 BAO:** „Soweit Personen auf die Erfüllung der Pflichten der Abgabepflichtigen und der in den §§ 80 ff
  bezeichneten Vertreter tatsächlich Einfluss nehmen, haben sie diesen Einfluss dahingehend auszuüben, dass diese
  Pflichten erfüllt werden.“
* **§ 9a Abs 2 BAO:** „Die in Abs. 1 bezeichneten Personen haften für Abgaben insoweit, als die Abgaben infolge ihrer
  Einflussnahme nicht eingebracht werden können.“ „§ 9 Abs. 2 gilt sinngemäß.“
* **§ 11 BAO:** „Bei vorsätzlichen Finanzvergehen und bei vorsätzlicher Verletzung von Abgabenvorschriften der Länder
  und Gemeinden haften rechtskräftig verurteilte Täter und andere an der Tat Beteiligte für den Betrag, um den die
  Abgaben verkürzt wurden.“
* **§ 11 BAO bis 25. März 2009:** „Bei vorsätzlichen Finanzvergehen haften rechtskräftig verurteilte Täter und andere an
  der Tat Beteiligte, wenn sie nicht selbst abgabepflichtig sind, für den Betrag, um den die Abgaben verkürzt wurden.“
* **§ 78 Abs 3 EStG 1988:** „Reichen die dem Arbeitgeber zur Verfügung stehenden Mittel zur Zahlung des vollen
  vereinbarten Arbeitslohnes nicht aus, so hat er die Lohnsteuer von dem tatsächlich zur Auszahlung gelangenden niedrigeren
  Betrag zu berechnen und einzubehalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 9a gilt seit 1. Jänner 2013 (§ 323 Abs 33 BAO, BGBl. I Nr. 112/2012). § 323c BAO (Frühjahr 2020) unterbrach nur
Fristen im ordentlichen Rechtsmittelverfahren.

## Rechtsprechung

Abfragen: `ris.py judikatur "BAO §9 Abs1" --gericht Vwgh --text` (1411 Treffer, die ersten zehn gelesen); `ris.py
judikatur "BAO §9a" --gericht Vwgh --text` (2 Treffer, beide gelesen, keiner zum Inhalt des § 9a); `ris.py judikatur
"BAO §6 Abs1" --gericht Vwgh --text` (73 Treffer, die ersten zehn gelesen); `ris.py judikatur "BAO §7 Abs1" --gericht
Vwgh --text` (68 Treffer, die ersten zehn gelesen); `ris.py judikatur "BAO §11" --gericht Vwgh --text` (46 Treffer,
die ersten zehn gelesen); weitere Rechtssätze einzeln nach Geschäftszahl und eine Abfrage zu § 9 mit den Suchworten
‚Kapitalertragsteuer‘ (18 Treffer, Liste gesichtet, ein Rechtssatz gelesen). Entscheidungstexte und OGH nicht abgefragt.
* **VwGH Ra 2025/13/0139** (ECLI:AT:VWGH:2026:RA2025130139.L04): »Die Haftung nach § 9 BAO ist eine Ausfallshaftung
  und setzt die objektive Uneinbringlichkeit der betreffenden Abgaben im Zeitpunkt der Inanspruchnahme des Haftenden
  voraus.« (`bao_haftung9`: `uneinbringlich`).
* **VwGH Ra 2026/13/0092** (ECLI:AT:VWGH:2026:RA2026130092.L01): »Behauptet der Vertreter, dass die liquiden Mittel
  der Gesellschaft nicht zur Begleichung sämtlicher Schulden ausgereicht hätten, trifft ebenfalls ihn die
  Verpflichtung nachzuweisen, welcher Betrag bei Gleichbehandlung sämtlicher Gläubiger - bezogen auf die jeweiligen
  Fälligkeitszeitpunkte einerseits und das Vorhandensein liquider Mittel andererseits - an die Abgabenbehörde zu
  entrichten gewesen wäre, andernfalls er für die gesamte Abgabenforderung haftet« (`bao_haftung9_ohne_nachweis`).
* **VwGH Ra 2025/13/0139** (ECLI:AT:VWGH:2026:RA2025130139.L02): »Zudem spricht bei schuldhafter Pflichtverletzung die
  Vermutung für eine Kausalität zwischen der Pflichtverletzung und dem Abgabenausfall« Die Ursache ist im Modell keine
  eigene Eingabe.
* **VwGH Ra 2025/13/0139** (ECLI:AT:VWGH:2026:RA2025130139.L06): »Ein Rechtsirrtum bzw. das Handeln auf Grund einer
  vertretbaren Rechtsansicht kann die Annahme eines Verschuldens ausschließen.« Das Verschulden ist eine Wertung.
* **VwGH Ra 2025/13/0139** (ECLI:AT:VWGH:2026:RA2025130139.L10): »Der bloße Umstand, einen Steuerberater mit den
  steuerlichen Agenden der Gesellschaft betraut zu haben, schließt ein Verschulden des Geschäftsführers der
  Gesellschaft an der Uneinbringlichkeit der Abgaben der Gesellschaft nicht aus.« Auch das geht in die Wertung ein.
* **VwGH Ra 2024/13/0043** (ECLI:AT:VWGH:2026:RA2024130043.L01): »Geht einem Haftungsbescheid ein Abgabenbescheid
  voran, so ist die Behörde daran gebunden und hat sich in der Entscheidung über die Heranziehung zur Haftung
  grundsätzlich an den Abgabenbescheid zu halten« Die Höhe der Abgabe ist Eingabe.
* **VwGH Ra 2026/13/0005** (ECLI:AT:VWGH:2026:RA2026130005.L01): »Die Haftungsinanspruchnahme liegt im Ermessen der
  Abgabenbehörde; die Ermessensübung ist zu begründen« (`Haftung.bis`: Höchstbetrag, keine Pflicht zur
  Inanspruchnahme).
* **VwGH Ro 2025/13/0023** (ECLI:AT:VWGH:2026:RO2025130023.J02): »Ein nach Abgabenvorschriften Haftungspflichtiger
  darf nicht ohne Erlassung eines Haftungsbescheides unmittelbar als Abgabenschuldner in Anspruch genommen werden.«
* **VwGH Ro 2022/15/0004** (ECLI:AT:VWGH:2022:RO2022150004.J01): »Aufgrund des Grundsatzes der materiellen
  Akzessorietät der Haftung setzt die Geltendmachung einer abgabenrechtlichen Haftung voraus, dass eine Abgabenschuld
  (gegenüber dem Abgabenschuldner) entstanden und noch nicht erloschen ist« Entstehen und Erlöschen rechnet das Modell
  nicht; `bao_inanspruchnahmeMoeglich` prüft nur die sachliche Haftung und den offenen Betrag nach § 8.
* **VwGH 2000/15/0168** (ECLI:AT:VWGH:2004:2000150168.X03): »Die Verpflichtung eines Vertreters nach § 80 BAO
  hinsichtlich der Lohnsteuer geht über das Gebot der gleichmäßigen Behandlung aller Schulden (bzw. aller Gläubiger)
  hinaus.« (`bao_haftung9`: `lohnsteuer`).
* **VwGH Ra 2016/16/0097** (ECLI:AT:VWGH:2017:RA2016160097.L03): »Die einbehaltene Lohnsteuer ist zur Gänze zur
  späteren Abfuhr zu verwenden und unterliegt bei sich bis zum Abfuhrzeitpunkt geänderten wirtschaftlichen Verhältnissen
  nicht dem Gleichbehandlungsgebot.«
* **VwGH 2000/15/0043** (ECLI:AT:VWGH:2003:2000150043.X03): »Die Pflicht zur Einbehaltung und Abfuhr der
  Kapitalertragsteuer (§§ 95, 96 EStG 1988) haben unter der Sanktion des § 9 Abs. 1 BAO die Vertreter der juristischen
  Person zu erfüllen« Ob dabei der Gleichbehandlungsgrundsatz gilt, sagt der Rechtssatz nicht; das Modell lässt es offen.
* **VwGH 96/14/0057** (ECLI:AT:VWGH:2001:1996140057.X01): »Eine ermessenswidrige Inanspruchnahme eines Haftenden liegt
  vor, wenn aushaftende Abgabenschulden vom Primärschuldner ohne Gefährdung und ohne Schwierigkeiten rasch eingebracht
  werden könnten, die Abgabenbehörde diese Einbringung jedoch zumindest grob fahrlässig unterlässt« Ermessen; nicht
  gerechnet.
* **VfGH E559/2014** (ECLI:AT:VFGH:2015:E559.2014): »Die Nachweispflicht darf nicht überspannt und so aufgefasst werden,
  dass die Behörde im Fall einigermaßen konkreter, sachbezogen aufgestellter Behauptungen von jeder Ermittlungspflicht
  entbunden wäre.« Das Verfahren ist nicht gerechnet.
* **VfGH B287/78** (ECLI:AT:VFGH:1981:B287.1978): »keine Bedenken gegen §§9 und 80; keine denkunmögliche und keine
  gleichheitswidrige Anwendung«
* **VwGH Ra 2022/13/0106** (ECLI:AT:VWGH:2024:RA2022130106.L06): »Haften für eine Abgabenschuld zwei oder mehrere
  Gesamtschuldner, so wird sich die Behörde im Rahmen ihrer Ermessensübung nicht ohne sachgerechten Grund an jene
  Partei halten dürfen, die nach dem vertraglichen Innenverhältnis die Steuerlast nicht tragen sollte.« Ermessen bei
  Gesamtschuld; nicht gerechnet.
* **VwGH Ro 2024/13/0027** (ECLI:AT:VWGH:2025:RO2024130027.J01): »Der Täter oder andere an der Tat Beteiligte muss
  somit schon vor seiner Heranziehung zur Haftung nach § 11 BAO wegen eines vorsätzlichen Finanzvergehens
  rechtskräftig verurteilt worden sein« (`bao_haftung11`).
* **VwGH Ro 2024/13/0027** (ECLI:AT:VWGH:2025:RO2024130027.J07): »§ 11 BAO knüpft nicht an einen Abgabenbescheid,
  sondern an ein rechtskräftiges Strafurteil an, mit dem der Haftungspflichtige für ein vorsätzliches Finanzvergehen
  verurteilt wurde.«

## Befunde

* **Ohne Nachweis der Gleichbehandlung haftet der Vertreter für den ganzen Ausfall (`bao_haftung9_ohne_nachweis`):**
  Bringt er vor, die Mittel hätten nicht für alle Gläubiger gereicht, muss er beziffern, wie viel dem Abgabengläubiger
  bei Gleichbehandlung zugekommen wäre; dann haftet er nur dafür.
* **Bei der Lohnsteuer hilft dieser Nachweis nicht (`bao_haftung9_lohnsteuer`):** Sie ist zur Gänze zu entrichten; für die
  Kapitalertragsteuer bleibt offen, ob der Nachweis hilft.
* **Kein Abgabenschuldner ohne Geltendmachung (`bao_haftung_erst_mit_bescheid`):** Wer nur haftet, wird erst durch die
  Geltendmachung Gesamtschuldner.
* **Die Haftung bei Straftaten setzt Vorsatz und Rechtskraft voraus (`bao_haftung11_beispiele`).**
* **Vor dem 26. März 2009 war sie enger (`bao_haftung11_grenztag`):** nur bei Finanzvergehen und nur für Personen, die
  nicht selbst abgabepflichtig waren.

**Annahmen:** Beträge in Cent, Zeiten in Tagen. Verschulden, Ursächlichkeit und Uneinbringlichkeit sind Wertungen oder
Eingaben. Ob eine Person zum Kreis der Vertreter nach §§ 80 ff gehört, ist Eingabe.

## Nicht modelliert

* Die Vertreterpflichten selbst (§§ 80 ff, eigenes Paket), das Haftungsverfahren (§ 224, § 248), die
  Ermessensausübung (§ 20, `BAO.ErmessenUndZurechnung20` kennt ihre Voraussetzungen) und die Rechtsfolgen der
  Gesamtschuld nach bürgerlichem Recht (§§ 891 ff ABGB).
* Die übrigen Lohnabgaben (Dienstgeberbeitrag, Kommunalsteuer) und andere Abzugsteuern: nur die Lohnsteuer und die
  Kapitalertragsteuer sind eigens eingeordnet.
* Wechselt die Fassung des § 11 zwischen Tat und Urteil und gehen beide auseinander, lässt das Modell die Frage offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 8, 9, 9a, 11 BAO (Gesamtschuld, Haftungsbescheid, Vertreter, Einflussnehmer, Straftaten) | `bao_haftung_erst_mit_bescheid`, `bao_haftung9_ohne_nachweis`, `bao_haftung9_lohnsteuer`, `bao_haftung11_grenztag`

namespace AustrianLawLean.BAO.GesamtschuldUndHaftung6

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung

/-! ## Gesamtschuld (§§ 6, 7) -/

/-- Warum mehrere Personen dieselbe Abgabe schulden. -/
structure Schuldnermehrheit where
  /-- § 6 Abs 1: Sie schulden nach Abgabenvorschriften dieselbe abgabenrechtliche Leistung. -/
  dieselbeLeistung : Bool
  /-- § 6 Abs 2: Sie sind gemeinsam zu der Abgabe heranzuziehen. -/
  gemeinsamHeranzuziehen : Bool
  /-- § 6 Abs 2: Gesellschafter einer nicht rechtsfähigen Personenvereinigung, und die Vereinigung selbst ist
      für diese Abgabe abgabepflichtig. -/
  gesellschafterAbgabepflichtigerGemeinschaft : Bool
  deriving DecidableEq, Repr

/-- § 6: Gesamtschuldner; `none`, wenn § 6 nichts anordnet.
    @key p6/abs1
    @key p6/abs2 -/
def bao_gesamtschuld (s : Schuldnermehrheit) : Option Bool :=
  if s.dieselbeLeistung || s.gemeinsamHeranzuziehen || s.gesellschafterAbgabepflichtigerGemeinschaft then some true else none

/-- Jeder der drei Wege genügt, ohne alle drei sagt § 6 nichts. -/
theorem bao_gesamtschuld_beispiele :
    bao_gesamtschuld ⟨true, false, false⟩ = some true ∧ bao_gesamtschuld ⟨false, true, false⟩ = some true ∧
    bao_gesamtschuld ⟨false, false, true⟩ = some true ∧ bao_gesamtschuld ⟨false, false, false⟩ = none := by
  decide

/-- § 7 Abs 1: Wer nach Abgabenvorschriften haftet, wird durch die Geltendmachung der Haftung Gesamtschuldner. `false`
    heißt nur: nicht auf diesem Weg.
    @key p7/abs1 -/
def bao_gesamtschuldDurchHaftung (haftetNachVorschrift geltendGemacht : Bool) : Bool :=
  haftetNachVorschrift && geltendGemacht

/-- Vor der Geltendmachung (Haftungsbescheid) ist man nicht Gesamtschuldner; ohne Haftungstatbestand auch nicht danach. -/
theorem bao_haftung_erst_mit_bescheid :
    bao_gesamtschuldDurchHaftung true false = false ∧ bao_gesamtschuldDurchHaftung true true = true ∧
    bao_gesamtschuldDurchHaftung false true = false := by
  decide

/-- § 7 Abs 2: Persönliche Haftungen erstrecken sich auf Nebenansprüche; zur sachlichen Haftung sagt der Absatz nichts.
    @key p7/abs2 -/
def bao_haftungNebenansprueche (persoenlich : Bool) : Option Bool := if persoenlich then some true else none

/-- Persönlich: auch Nebenansprüche; sachlich: nicht geregelt. -/
theorem bao_nebenanspruch_beispiele :
    bao_haftungNebenansprueche true = some true ∧ bao_haftungNebenansprueche false = none := by decide

/-- § 8: Ob die Behörde bis zur vollständigen Entrichtung (noch) den Abgabepflichtigen und die persönlich oder sachlich
    Haftenden heranziehen kann. Sie kann, sie muss nicht.
    @key p8/t1 -/
def bao_inanspruchnahmeMoeglich (sachlicheHaftungVorgesehen : Bool) (offenerBetrag : Nat) : Option Bool :=
  if sachlicheHaftungVorgesehen then some (decide (0 < offenerBetrag)) else none

/-- Bis auf den letzten Cent; ohne sachliche Haftung sagt § 8 nichts. -/
theorem bao_inanspruchnahme_beispiele :
    bao_inanspruchnahmeMoeglich true 1 = some true ∧ bao_inanspruchnahmeMoeglich true 0 = some false ∧
    bao_inanspruchnahmeMoeglich false 1 = none := by decide

/-! ## Haftung der Vertreter (§ 9) -/

/-- Um welche Abgabe es geht: bei Abzugsteuern hilft die Gleichbehandlung nach der Rechtsprechung nicht oder ungeklärt. -/
inductive Abgabenart where
  /-- Lohnsteuer: zur Gänze zu entrichten (§ 78 Abs 3 EStG 1988). -/
  | lohnsteuer
  /-- Kapitalertragsteuer: ob der Nachweis hilft, ist offen. -/
  | kapitalertragsteuer
  /-- Andere Abgaben, etwa die Umsatzsteuer: Gleichbehandlung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Umstände einer Haftung nach § 9. -/
structure Vertreterlage where
  /-- Ist die Person ein in den §§ 80 ff bezeichneter Vertreter? -/
  vertreter : Bool
  /-- Hat sie ihre Pflichten schuldhaft verletzt? (Rechtsprechung: Sie muss dartun, warum ihr die Erfüllung unmöglich war.) -/
  schuldhaft : Wertung
  /-- Ist die Abgabe beim Abgabepflichtigen uneinbringlich? (Ausfallshaftung.) -/
  uneinbringlich : Wertung
  /-- Um welche Abgabe es geht. -/
  abgabe : Abgabenart
  /-- Ausgefallener Betrag, soweit er auf die Pflichtverletzung zurückgeht (Cent). -/
  ausfall : Nat
  /-- Nachgewiesener Betrag, um den die Behörde bei Gleichbehandlung aller Gläubiger mehr erhalten hätte als tatsächlich
      (das schon Entrichtete ist abgezogen); `none`: kein Nachweis. -/
  gleichbehandlung : Option Nat
  /-- Notar, Rechtsanwalt oder Wirtschaftstreuhänder, der wegen Beratungshandlungen in Abgabensachen haften soll. -/
  beratend : Bool
  /-- Enthalten die Handlungen eine Verletzung der Berufspflichten? (Im Disziplinarverfahren zu entscheiden.) -/
  berufspflichtverletzung : Wertung
  deriving DecidableEq, Repr

/-- Ergebnis einer Haftungsprüfung. -/
inductive Haftung where
  /-- § 9 erfasst die Person nicht. -/
  | keinVertreter
  /-- Eine Voraussetzung des § 9 fehlt; andere Haftungen bleiben möglich. -/
  | nein
  /-- Die Haftung besteht bis zu diesem Betrag (Cent); die Inanspruchnahme liegt im Ermessen. -/
  | bis (betrag : Nat)
  /-- Offen, weil eine Wertung nicht entschieden ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 1 und 2: Der Vertreter haftet insoweit, als die Abgaben infolge schuldhafter Pflichtverletzung nicht
    eingebracht werden können. Ohne Nachweis der Gleichbehandlung zählt der ganze Ausfall, mit Nachweis höchstens der
    nachgewiesene Betrag; bei der Lohnsteuer hilft der Nachweis nach der Rechtsprechung nicht, bei der Kapitalertragsteuer
    ist das offen. Die beratenden Berufe haften nur bei Berufspflichtverletzung. Die Inanspruchnahme liegt im Ermessen.
    @key p9/abs1
    @key p9/abs2/satz1
    @key p9/abs2/satz2 -/
def bao_haftung9 (l : Vertreterlage) : Haftung :=
  if !l.vertreter then .keinVertreter
  else
    let berufsOk : Wertung := if l.beratend then l.berufspflichtverletzung else .ja
    match Wertung.und l.schuldhaft (Wertung.und l.uneinbringlich berufsOk) with
    | .nein => .nein
    | .offen => .offen
    | .ja =>
      match l.gleichbehandlung with
      | none => .bis l.ausfall
      | some g =>
        match l.abgabe with
        | .lohnsteuer => .bis l.ausfall
        | .kapitalertragsteuer => if l.ausfall ≤ g then .bis l.ausfall else .offen
        | .sonstige => .bis (min g l.ausfall)

/-- Musterfall: Geschäftsführer, schuldhaft, Ausfall 10 000 Euro, ohne Nachweis. -/
def musterVertreter : Vertreterlage := ⟨true, .ja, .ja, .sonstige, 1000000, none, false, .nein⟩

/-- Ohne Nachweis haftet der Vertreter für den ganzen Ausfall, mit Nachweis nur für den bezifferten Betrag, nie mehr als
    den Ausfall. -/
theorem bao_haftung9_ohne_nachweis :
    bao_haftung9 musterVertreter = .bis 1000000 ∧
    bao_haftung9 { musterVertreter with gleichbehandlung := some 250000 } = .bis 250000 ∧
    bao_haftung9 { musterVertreter with gleichbehandlung := some 1000001 } = .bis 1000000 := by
  decide

/-- Kein Vertreter, kein Verschulden, noch einbringlich, offene Wertung; die beratenden Berufe brauchen die
    Berufspflichtverletzung. -/
theorem bao_haftung9_beispiele :
    bao_haftung9 { musterVertreter with vertreter := false } = .keinVertreter ∧
    bao_haftung9 { musterVertreter with schuldhaft := .nein } = .nein ∧
    bao_haftung9 { musterVertreter with uneinbringlich := .nein } = .nein ∧
    bao_haftung9 { musterVertreter with schuldhaft := .offen } = .offen ∧
    bao_haftung9 { musterVertreter with schuldhaft := .offen, uneinbringlich := .nein } = .nein ∧
    bao_haftung9 { musterVertreter with beratend := true } = .nein ∧
    bao_haftung9 { musterVertreter with beratend := true, berufspflichtverletzung := .ja } = .bis 1000000 ∧
    bao_haftung9 { musterVertreter with beratend := true, berufspflichtverletzung := .offen } = .offen := by
  decide

/-- Bei der Lohnsteuer senkt auch der Nachweis nichts; bei der Kapitalertragsteuer ist das offen, außer der Nachweis
    deckt den ganzen Ausfall. -/
theorem bao_haftung9_lohnsteuer :
    bao_haftung9 { musterVertreter with abgabe := .lohnsteuer, gleichbehandlung := some 250000 } = .bis 1000000 ∧
    bao_haftung9 { musterVertreter with abgabe := .lohnsteuer, gleichbehandlung := some 0 } = .bis 1000000 ∧
    bao_haftung9 { musterVertreter with abgabe := .lohnsteuer } = .bis 1000000 ∧
    bao_haftung9 { musterVertreter with abgabe := .kapitalertragsteuer } = .bis 1000000 ∧
    bao_haftung9 { musterVertreter with abgabe := .kapitalertragsteuer, gleichbehandlung := some 250000 } = .offen ∧
    bao_haftung9 { musterVertreter with abgabe := .kapitalertragsteuer, gleichbehandlung := some 1000000 } = .bis 1000000 := by
  decide

/-! ## Haftung bei Einflussnahme (§ 9a) -/

/-- Umstände einer Haftung nach § 9a. -/
structure Einflusslage where
  /-- Nimmt die Person tatsächlich auf die Erfüllung der Pflichten Einfluss? -/
  einfluss : Bool
  /-- Ausfall infolge dieser Einflussnahme (Cent). -/
  ausfall : Nat
  /-- Notar, Rechtsanwalt oder Wirtschaftstreuhänder bei Beratung in Abgabensachen. -/
  beratend : Bool
  /-- Berufspflichtverletzung (§ 9 Abs 2 sinngemäß). -/
  berufspflichtverletzung : Wertung
  deriving DecidableEq, Repr

/-- § 9a Abs 1: Wer Einfluss nimmt, muss ihn so ausüben, dass die Pflichten erfüllt werden.
    @key p9a/abs1 -/
def bao_einflussPflicht (l : Einflusslage) : Option Bool := if l.einfluss then some true else none

/-- Ergebnis einer Haftung nach § 9a. -/
inductive Einflusshaftung where
  /-- Vor dem 1. Jänner 2013 gab es § 9a nicht. -/
  | nochNicht
  /-- Kein Einfluss oder keine Berufspflichtverletzung des Beraters: keine Haftung nach § 9a, andere bleiben möglich. -/
  | nein
  /-- Haftung bis zu diesem Betrag; Inanspruchnahme im Ermessen. -/
  | bis (betrag : Nat)
  /-- Offene Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 9a Abs 2: Haftung insoweit, als die Abgaben infolge der Einflussnahme nicht einbringlich sind; § 9 Abs 2 gilt
    sinngemäß. `tag` ist der Tag der Einflussnahme.
    @key p9a/abs2/satz1
    @key p9a/abs2/satz2 -/
def bao_haftung9a (tag : Tag) (l : Einflusslage) : Einflusshaftung :=
  if tag < tagNr 2013 1 1 then .nochNicht
  else if !l.einfluss then .nein
  else match (if l.beratend then l.berufspflichtverletzung else .ja) with
    | .nein => .nein
    | .offen => .offen
    | .ja => .bis l.ausfall

/-- Grenztag, fehlender Einfluss, Berater. -/
theorem bao_haftung9a_beispiele :
    bao_haftung9a (tagNr 2012 12 31) ⟨true, 500, false, .nein⟩ = .nochNicht ∧
    bao_haftung9a (tagNr 2013 1 1) ⟨true, 500, false, .nein⟩ = .bis 500 ∧
    bao_haftung9a (tagNr 2026 1 1) ⟨false, 500, false, .nein⟩ = .nein ∧
    bao_haftung9a (tagNr 2026 1 1) ⟨true, 500, true, .nein⟩ = .nein ∧
    bao_haftung9a (tagNr 2026 1 1) ⟨true, 500, true, .ja⟩ = .bis 500 ∧
    bao_haftung9a (tagNr 2026 1 1) ⟨true, 500, true, .offen⟩ = .offen ∧
    bao_einflussPflicht ⟨true, 0, false, .nein⟩ = some true ∧ bao_einflussPflicht ⟨false, 0, false, .nein⟩ = none := by
  decide

/-! ## Haftung bei Straftaten (§ 11) -/

/-- Welche Tat verurteilt wurde. -/
inductive Straftatart where
  /-- Vorsätzliches Finanzvergehen. -/
  | finanzvergehen
  /-- Vorsätzliche Verletzung von Abgabenvorschriften der Länder und Gemeinden (in § 11 seit 2009). -/
  | landesGemeindeVerstoss
  deriving DecidableEq, Repr

/-- Umstände der Haftung nach § 11. -/
structure Straftatlage where
  /-- Art der Tat. -/
  art : Straftatart
  /-- Die Tat war vorsätzlich. -/
  vorsaetzlich : Bool
  /-- Täter oder anderer Beteiligter. -/
  beteiligt : Bool
  /-- Rechtskräftig verurteilt. -/
  rechtskraeftigVerurteilt : Bool
  /-- Die Person ist selbst abgabepflichtig (bis 2009 schloss das die Haftung aus). -/
  selbstAbgabepflichtig : Bool
  /-- Betrag, um den die Abgaben verkürzt wurden (Cent). -/
  verkuerzt : Nat
  /-- Tag der Tat. -/
  tat : Tag
  /-- Tag der Rechtskraft des Urteils. -/
  urteil : Tag
  deriving DecidableEq, Repr

/-- Ergebnis nach § 11. -/
inductive Strafhaftung where
  /-- § 11 ordnet keine Haftung an (andere Haftungen bleiben unberührt). -/
  | nichtNachDieserBestimmung
  /-- Haftung für diesen Betrag (Cent). -/
  | fuer (betrag : Nat)
  /-- Die Fassungen gehen auseinander, oder die Angaben passen nicht zusammen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 11 in der Fassung bis 25. März 2009. -/
def bao_haftung11Alt (l : Straftatlage) : Strafhaftung :=
  if decide (l.art = .finanzvergehen) && l.vorsaetzlich && l.beteiligt && l.rechtskraeftigVerurteilt &&
      !l.selbstAbgabepflichtig then .fuer l.verkuerzt else .nichtNachDieserBestimmung

/-- § 11 in der Fassung seit 26. März 2009.
    @key p11/t1 -/
def bao_haftung11Neu (l : Straftatlage) : Strafhaftung :=
  if l.vorsaetzlich && l.beteiligt && l.rechtskraeftigVerurteilt then .fuer l.verkuerzt
  else .nichtNachDieserBestimmung

/-- § 11: Liegen Tat und Urteil beide vor dem 26. März 2009, gilt die alte Fassung; beide danach, die neue; sonst nur, was
    beide gleich sagen (der Text nennt keine Übergangsregel). Ein Urteil vor der Tat ist nicht möglich (`offen`). -/
def bao_haftung11 (l : Straftatlage) : Strafhaftung :=
  if l.urteil < l.tat then .offen
  else if l.urteil < tagNr 2009 3 26 then bao_haftung11Alt l
  else if tagNr 2009 3 26 ≤ l.tat then bao_haftung11Neu l
  else if bao_haftung11Alt l = bao_haftung11Neu l then bao_haftung11Neu l else .offen

/-- Musterfall 2026: vorsätzliches Finanzvergehen, verurteilt, 700 Cent. -/
def musterTat : Straftatlage :=
  ⟨.finanzvergehen, true, true, true, false, 700, tagNr 2025 1 1, tagNr 2026 1 1⟩

/-- Vorsatz, Beteiligung und Rechtskraft sind je nötig. -/
theorem bao_haftung11_beispiele :
    bao_haftung11 musterTat = .fuer 700 ∧
    bao_haftung11 { musterTat with vorsaetzlich := false } = .nichtNachDieserBestimmung ∧
    bao_haftung11 { musterTat with beteiligt := false } = .nichtNachDieserBestimmung ∧
    bao_haftung11 { musterTat with rechtskraeftigVerurteilt := false } = .nichtNachDieserBestimmung ∧
    bao_haftung11 { musterTat with selbstAbgabepflichtig := true } = .fuer 700 ∧
    bao_haftung11 { musterTat with art := .landesGemeindeVerstoss } = .fuer 700 := by decide

/-- Am Grenztag wechselt die Fassung; dazwischen nur, wenn beide gleich ausgehen. -/
theorem bao_haftung11_grenztag :
    bao_haftung11 { musterTat with tat := tagNr 2009 3 26, urteil := tagNr 2009 3 26, selbstAbgabepflichtig := true } = .fuer 700 ∧
    bao_haftung11 { musterTat with tat := tagNr 2008 1 1, urteil := tagNr 2009 3 25, selbstAbgabepflichtig := true } = .nichtNachDieserBestimmung ∧
    bao_haftung11 { musterTat with tat := tagNr 2008 1 1, urteil := tagNr 2009 3 25 } = .fuer 700 ∧
    bao_haftung11 { musterTat with tat := tagNr 2008 1 1, urteil := tagNr 2009 3 26, selbstAbgabepflichtig := true } = .offen ∧
    bao_haftung11 { musterTat with tat := tagNr 2008 1 1, urteil := tagNr 2009 3 26 } = .fuer 700 ∧
    bao_haftung11 { musterTat with tat := tagNr 2009 3 25, urteil := tagNr 2010 1 1, art := .landesGemeindeVerstoss } = .offen ∧
    bao_haftung11 { musterTat with tat := tagNr 2027 1 1, urteil := tagNr 2026 1 1 } = .offen := by decide

end AustrianLawLean.BAO.GesamtschuldUndHaftung6
