import AustrianLawLean.AMG.Zulassung

/-!
# Apothekengesetz: Betriebspflicht, Stilllegung und Strafbestimmungen (§§ 13, 41 ApoG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (für 2027 und 2028 keine kundgemachte Änderung dieser Paragraphen), CC BY 4.0. Apothekengesetz (ApoG, Gesetzesnummer 10010169; im RIS „ApG 1907“): § 13 (`NOR40260755`), § 41 (`NOR40260775`).

Zitate:
* **§ 13 Abs 1 ApoG:** „Der Konzessionsinhaber, Pächter oder Leiter (§§ 17a und 17b) einer öffentlichen Apotheke hat den Betrieb der Apotheke ununterbrochen aufrecht zu erhalten.“
* **§ 13 Abs 2 ApoG:** „Beabsichtigt der Konzessionsinhaber, Pächter oder verantwortliche Leiter die Stilllegung des Betriebs, hat er dies mindestens zwei Monate vorher der Bezirksverwaltungsbehörde anzuzeigen.“
* **§ 13 Abs 3 ApoG:** „Wird die Stilllegung des Betriebs nicht oder nicht rechtzeitig angezeigt, kann die Bezirksverwaltungsbehörde zur Aufrechterhaltung der Arzneimittelversorgung der Bevölkerung von Amts wegen den Betrieb längstens bis zur Erreichung der Anzeigefrist gemäß Abs. 2 einem
  verantwortlichen Leiter übertragen. Dies gilt auch, wenn der Betrieb entgegen Abs. 1 unterbrochen wird, bis zur Wiederaufnahme durch den Berechtigten.“
* **§ 41 Abs 1 ApoG:** „Wer 1. eine öffentliche Apotheke, Filialapotheke, ärztliche Hausapotheke oder Anstaltsapotheke ohne Bewilligung betreibt, oder 2. den sonstigen Bestimmungen dieses Bundesgesetzes oder einer auf Grund dieses Bundesgesetzes erlassenen Verordnung zuwiderhandelt und dadurch
  eine schwerwiegende Gefahr für Leib, Leben oder Gesundheit einer Person herbeiführt, begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 10 000 Euro, im Wiederholungsfall bis zu 20 000 Euro, zu bestrafen.“
* **§ 41 Abs 2 ApoG:** „Wer gegen die Öffnungszeiten oder Notfallbereitschaften verstößt, begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 5 000 Euro, im Wiederholungsfall bis zu 10 000 Euro, zu bestrafen.“
* **§ 41 Abs 3 und 4 ApoG:** „Wer den sonstigen Bestimmungen dieses Bundesgesetzes oder einer auf Grund dieses Bundesgesetzes erlassenen Verordnung zuwiderhandelt, begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 3 500 Euro, im Wiederholungsfall bis zu 7 000 Euro, zu bestrafen.“
  „Der Versuch ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ApG §13" --gericht Vwgh` und `"ApG §41"`, 9. Dezember 2026.
* **VwGH 2009/10/0251** (13. Dezember 2010), ECLI:AT:VWGH:2010:2009100251.X01, zu § 13 Abs 1: „§ 13 Abs. 1 ApG 1907 verpflichtet öffentliche Apotheken zu einem ununterbrochenen Betrieb, aber keinesweges zu einem ununterbrochenen Offenhalten.“ Das Modul unterscheidet deshalb die Unterbrechung des Betriebs (§ 13 Abs 1) vom Verstoß gegen die Öffnungszeiten (§ 41 Abs 2).
* **VwGH 84/08/0117** (18. Dezember 1986), ECLI:AT:VWGH:1986:1984080117.X02, zu § 41 Abs 1: „wird diese Apotheke nach dem Ausscheiden des Konzessionärs unbefugt betrieben.“ (Betrieb ohne Konzession nach § 41 Abs 1; die Zurechnung an Gesellschafter und Konzessionär ist nicht modelliert.)

## Annahmen (Lesart)

* **Anzeigefrist (Abs 2):** „mindestens zwei Monate vorher“ ist als Rückrechnung vom Tag der Stilllegung um zwei Monate gelesen (`AMG.Zulassung.monateVor`, fehlt der Tag, der letzte Tag des Monats); die Anzeige am Rückrechnungstag ist rechtzeitig. Das Gesetz enthält keine Fristberechnungsregel für diese Frist (Lesart, keine Rechtsprechung dazu gefunden).
* **Übertragung (Abs 3):** „längstens bis zur Erreichung der Anzeigefrist gemäß Abs. 2“ wird bei verspäteter Anzeige als Tag zwei Monate nach der Anzeige gelesen (`Grundlagen.Datum.plusMonate`); bei gänzlich fehlender Anzeige nennt das Gesetz keinen Zeitpunkt, das Ergebnis trägt dann kein Datum.
* **Strafrahmen:** Beträge in Cent. Treffen mehrere Absätze zu, gilt die Reihenfolge Abs 1 Z 1, Abs 1 Z 2, Abs 2, Abs 3 (Lesart, das Gesetz ordnet keine Rangfolge an). Ein Verstoß gegen Öffnungszeiten oder Notfallbereitschaft fällt auch bei schwerwiegender Gefahr unter Abs 2, nicht unter Abs 1 Z 2 (Lesart: Abs 2 regelt diese Verstöße besonders; „sonstigen Bestimmungen“ in Abs 1 Z 2). Der Versuch (Abs 4) wird nach demselben Rahmen bestraft.
* **Wiederholungsfall:** Was ein Wiederholungsfall ist, sagt § 41 nicht; das Modul nimmt es als Parameter.

## Befunde

Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet (`wiederholung_verdoppelt`, `rahmen_abgestuft`, `betriebsurlaub_verletzt`); die übrigen Sätze und die Beispiele zeigen mehr.

* **Wiederholung verdoppelt den Rahmen (`wiederholung_verdoppelt`):** In jedem Absatz ist die Höchststrafe im Wiederholungsfall das Doppelte.
* **Rahmen abgestuft (`rahmen_abgestuft`):** Abs 1 sieht höhere Höchststrafen vor als Abs 2, Abs 2 höhere als Abs 3.
* **Betriebsurlaub ist keine zulässige Unterbrechung (`betriebsurlaub_verletzt`):** Die vorübergehende Einstellung, etwa wegen Betriebsurlaubs, ist nach der zitierten Rechtsprechung nicht zulässig; die Schließung außerhalb der Öffnungszeiten ist dagegen kein Verstoß gegen § 13 Abs 1.

## Nicht modelliert

* Verschulden und Verantwortlichkeit (VStG), die Zurechnung an Gesellschafter, Pächter und Leiter, die Öffnungszeiten und Notfallbereitschaften selbst (§ 8 ApoG und Verordnungen), die Entlohnung des verantwortlichen Leiters und der Betrieb auf Kosten des Konzessionsinhabers (Abs 4), Fortbetrieb nach § 15, die Verwendung der Geldstrafen (Abs 5), Haftungsfragen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ApothekenG.Betrieb

open AustrianLawLean.Grundlagen (Datum)

/-- Ergebnis der Anzeige einer Stilllegung (§ 13 Abs 2, 3). -/
inductive Stilllegung where
  /-- Die Anzeige erfolgte mindestens zwei Monate vor der Stilllegung (Abs 2). -/
  | rechtzeitig
  /-- Die Anzeige war verspätet: Die Behörde kann den Betrieb längstens bis zu diesem Tag einem verantwortlichen Leiter übertragen (Abs 3). -/
  | verspaetet (uebertragungBis : Datum)
  /-- Die Stilllegung wurde nicht angezeigt: Übertragung nach Abs 3 möglich, ohne Zeitpunkt im Gesetz. -/
  | nichtAngezeigt
  deriving DecidableEq, Repr

/-- § 13 Abs 2: Spätester Tag der Anzeige einer Stilllegung am Tag `stilllegung`: zwei Monate davor. -/
def spaetesteAnzeige (stilllegung : Datum) : Datum := AustrianLawLean.AMG.Zulassung.monateVor stilllegung 2

/-- § 13 Abs 2, 3: Beurteilung der Anzeige einer Stilllegung; `anzeige = none`: nicht angezeigt. -/
def stilllegung (stilllegung : Datum) (anzeige : Option Datum) : Stilllegung :=
  match anzeige with
  | none => .nichtAngezeigt
  | some a =>
    if Datum.le a (spaetesteAnzeige stilllegung) then .rechtzeitig
    else .verspaetet (Datum.plusMonate a 2)

/-- Art einer Unterbrechung des Betriebs (§ 13 Abs 1, nach VwGH 2009/10/0251). -/
inductive Unterbrechung where
  /-- Vorübergehende Einstellung des Betriebs, etwa wegen Betriebsurlaubs. -/
  | betriebsurlaub
  /-- Die Apotheke ist nur außerhalb der Öffnungszeiten geschlossen, der Betrieb läuft weiter. -/
  | ausserhalbOeffnungszeiten
  deriving DecidableEq, Repr

/-- Ergebnis zur Betriebspflicht. -/
inductive Betriebspflicht where
  /-- Kein Verstoß gegen § 13 Abs 1. -/
  | erfuellt
  /-- Verstoß gegen § 13 Abs 1: Betrieb nicht ununterbrochen. -/
  | verletzt
  deriving DecidableEq, Repr

/-- § 13 Abs 1 nach VwGH 2009/10/0251: Betriebsurlaub verletzt die Betriebspflicht, die bloße Schließung außerhalb der Öffnungszeiten nicht. -/
def betriebspflicht : Unterbrechung → Betriebspflicht
  | .betriebsurlaub => .verletzt
  | .ausserhalbOeffnungszeiten => .erfuellt

/-- Tat im Sinn des § 41. -/
structure Tat where
  /-- Abs 1 Z 1: Betrieb einer öffentlichen Apotheke, Filialapotheke, ärztlichen Hausapotheke oder Anstaltsapotheke ohne Bewilligung. -/
  ohneBewilligung : Bool
  /-- Abs 2: Verstoß gegen die Öffnungszeiten oder Notfallbereitschaften. -/
  oeffnungszeitenNotfall : Bool
  /-- Abs 1 Z 2 und Abs 3: Zuwiderhandlung gegen sonstige Bestimmungen des Gesetzes oder einer Verordnung. -/
  sonstigeZuwiderhandlung : Bool
  /-- Abs 1 Z 2: Die Zuwiderhandlung führt eine schwerwiegende Gefahr für Leib, Leben oder Gesundheit einer Person herbei. -/
  schwerwiegendeGefahr : Bool
  deriving Repr

/-- Der anwendbare Absatz des § 41. -/
inductive Absatz where
  /-- Abs 1 Z 1: ohne Bewilligung. -/
  | abs1z1
  /-- Abs 1 Z 2: Zuwiderhandlung mit schwerwiegender Gefahr. -/
  | abs1z2
  /-- Abs 2: Öffnungszeiten oder Notfallbereitschaft. -/
  | abs2
  /-- Abs 3: sonstige Zuwiderhandlung. -/
  | abs3
  deriving DecidableEq, Repr

/-- Ergebnis der Einordnung einer Tat: keine Verwaltungsübertretung nach § 41 oder strafbar nach einem Absatz mit Höchststrafe in Cent. -/
inductive Strafbarkeit where
  /-- Keine Verwaltungsübertretung nach § 41. -/
  | keineUebertretung
  /-- Verwaltungsübertretung nach dem Absatz mit der Höchststrafe in Cent. -/
  | strafbar (absatz : Absatz) (hoechstCent : Nat)
  deriving DecidableEq, Repr

/-- Höchststrafe in Cent je Absatz: Abs 1 bis 10 000 Euro (Wiederholungsfall 20 000 Euro), Abs 2 bis 5 000 Euro (10 000 Euro), Abs 3 bis 3 500 Euro (7 000 Euro). -/
def hoechststrafe (a : Absatz) (wiederholung : Bool) : Nat :=
  match a, wiederholung with
  | .abs1z1, false | .abs1z2, false => 1000000
  | .abs1z1, true | .abs1z2, true => 2000000
  | .abs2, false => 500000
  | .abs2, true => 1000000
  | .abs3, false => 350000
  | .abs3, true => 700000

/-- § 41 Abs 1 bis 3: Einordnung einer Tat. Der Versuch (Abs 4) wird nach demselben Rahmen bestraft. -/
def einordnung (t : Tat) (wiederholung : Bool) : Strafbarkeit :=
  if t.ohneBewilligung then .strafbar .abs1z1 (hoechststrafe .abs1z1 wiederholung)
  else if t.sonstigeZuwiderhandlung && t.schwerwiegendeGefahr && !t.oeffnungszeitenNotfall then
    .strafbar .abs1z2 (hoechststrafe .abs1z2 wiederholung)
  else if t.oeffnungszeitenNotfall then .strafbar .abs2 (hoechststrafe .abs2 wiederholung)
  else if t.sonstigeZuwiderhandlung then .strafbar .abs3 (hoechststrafe .abs3 wiederholung)
  else .keineUebertretung

/-- Befund: In jedem Absatz ist die Höchststrafe im Wiederholungsfall das Doppelte. (ausgewiesen: entfaltet die Definition) -/
theorem wiederholung_verdoppelt (a : Absatz) : hoechststrafe a true = 2 * hoechststrafe a false := by
  cases a <;> rfl

/-- Befund: Abs 1 sieht höhere Höchststrafen vor als Abs 2, Abs 2 höhere als Abs 3 (ohne und mit Wiederholung). (ausgewiesen: entfaltet die Definition) -/
theorem rahmen_abgestuft (w : Bool) :
    hoechststrafe .abs3 w < hoechststrafe .abs2 w ∧ hoechststrafe .abs2 w < hoechststrafe .abs1z1 w ∧
    hoechststrafe .abs1z1 w = hoechststrafe .abs1z2 w := by
  cases w <;> decide

/-- Befund: Betriebsurlaub verletzt die Betriebspflicht, die Schließung außerhalb der Öffnungszeiten nicht. (ausgewiesen: entfaltet die Definition) -/
theorem betriebsurlaub_verletzt :
    betriebspflicht .betriebsurlaub = .verletzt ∧ betriebspflicht .ausserhalbOeffnungszeiten = .erfuellt := by
  decide

/-- Beispiele zur Anzeige (fiktive Daten): Stilllegung am 1. März 2027: Anzeige bis 1. Januar 2027 rechtzeitig; am 2. Januar 2027 verspätet, Übertragung bis 2. März 2027; keine Anzeige; Stilllegung am 31. März 2027: spätester Tag der 31. Januar 2027 (zwei Monate zurück). -/
theorem stilllegung_beispiele :
    stilllegung ⟨2027, 3, 1⟩ (some ⟨2027, 1, 1⟩) = .rechtzeitig ∧
    stilllegung ⟨2027, 3, 1⟩ (some ⟨2027, 1, 2⟩) = .verspaetet ⟨2027, 3, 2⟩ ∧
    stilllegung ⟨2027, 3, 1⟩ none = .nichtAngezeigt ∧
    spaetesteAnzeige ⟨2027, 3, 31⟩ = ⟨2027, 1, 31⟩ ∧
    spaetesteAnzeige ⟨2027, 4, 30⟩ = ⟨2027, 2, 28⟩ := by
  decide

/-- Beispiele zu § 41, jeder Ausgang einmal (fiktive Fälle): Betrieb ohne Bewilligung, Wiederholung: 20 000 Euro; Zuwiderhandlung mit schwerwiegender Gefahr: 10 000 Euro; Öffnungszeiten: 5 000 Euro, wiederholt 10 000 Euro; sonstige Zuwiderhandlung: 3 500 Euro; nichts davon: keine Übertretung. -/
theorem einordnung_beispiele :
    einordnung ⟨true, false, false, false⟩ true = .strafbar .abs1z1 2000000 ∧
    einordnung ⟨false, false, true, true⟩ false = .strafbar .abs1z2 1000000 ∧
    einordnung ⟨false, true, false, false⟩ false = .strafbar .abs2 500000 ∧
    einordnung ⟨false, true, false, false⟩ true = .strafbar .abs2 1000000 ∧
    einordnung ⟨false, true, true, true⟩ false = .strafbar .abs2 500000 ∧
    einordnung ⟨false, false, true, false⟩ false = .strafbar .abs3 350000 ∧
    einordnung ⟨false, false, false, false⟩ false = .keineUebertretung := by
  decide

end AustrianLawLean.ApothekenG.Betrieb
