import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Förderung des Personalaufwands (§§ 38, 38a, 38b)

Wortlaut aus dem RIS (Landesrecht Tirol, Gesetzesnummer 20000439), abgerufen am 26. Dezember 2026, CC BY 4.0.

**Fassung:** § 38 (`LTI40053192`, ab 1. Dezember 2025); § 38a (`LTI40047747`, 1. September 2022 bis 31. Dezember 2026) und
§ 38a (`LTI40053193`, ab 1. Jänner 2027); § 38b (`LTI40050770`, ab 10. Juli 2024).

§ 38 Abs 2: „Für Kinderbetreuungseinrichtungen, die vom Bund oder vom Land Tirol erhalten werden, dürfen Förderungen nach
Abs. 1 nicht gewährt werden.“

§ 38a Abs 1: „Die Förderung des gesetzlich vorgeschriebenen Personalaufwands im Kindergartenjahr besteht aus einem a) für
jede Kinderbetreuungsgruppe zu gewährenden Beitrag zum Personalaufwand, b) Beitrag zum Personalaufwand für die
Doppelbesetzung nach § 29, c) für jede Kinderbetreuungseinrichtung zu gewährenden Beitrag zur Leitungstätigkeit nach § 30.“

§ 38a Abs 2: „Die Höhe der Beiträge nach Abs. 1 lit. a ist im Verhältnis zur Wochenöffnungszeit zu staffeln. Dabei ist für die
erste Gruppe einer Kinderbetreuungseinrichtung ein höherer Beitrag zu gewähren als für die zweite Gruppe, für die zweite
Gruppe ein höherer Beitrag als für die dritte Gruppe und für die dritte Gruppe ein höherer Beitrag als für jede weitere
Gruppe. Werden verschiedene Arten von Kinderbetreuungsgruppen geführt, so gebührt der Beitrag in der für die erste, die
zweite, die dritte und jede weitere Gruppe vorgesehenen Höhe nicht nur einmalig, sondern für die jeweils erste, zweite,
dritte und jede weitere Gruppe der jeweiligen Gruppenart (Kinderkrippen-, Kindergarten- oder Hortgruppen). Abweichend davon
gebührt für Integrationsgruppen der Beitrag immer in der sonst nur für die erste Gruppe vorgesehenen Höhe.“

§ 38a Abs 3 (bis 31. Dezember 2026): „Die Förderungen nach Abs. 1 bemessen sich in einem anteiligen Verhältnis zum
Referenzbetrag. Als Referenzbetrag ist das Monatsentgelt eines Vertragsbediensteten der Entlohnungsstufe 6 der
Entlohnungsgruppe ki2 des Gemeinde-Vertragsbedienstetengesetzes 2012, LGBl. Nr. 119/2011, in der jeweils geltenden
Fassung heranzuziehen.“ Ab 1. Jänner 2027 steht dort „Entlohnungsstufe 8“; der übrige § 38a ist gleich.

§ 38a Abs 4 lit a ist eine Tabelle für 15 bis 60 Wochenstunden (in v.H. des Referenzbetrags; `tabelle`). lit b: „für jede
Stunde Doppelbesetzung innerhalb des vorgeschriebenen Mindestpersonaleinsatzes nach § 29 1 v.H.“; lit c: „für die erste
Gruppe 7 v.H. und für jede weitere Gruppe zusätzlich 2 v. H.“

§ 38a Abs 5: „Die Förderung des gesetzlich vorgeschriebenen Personalaufwands außerhalb des Kindergartenjahres beträgt für
jede Gruppe und jede geöffnete Stunde zusätzlich 0,09 v.H. des Referenzbetrages nach Abs. 3.“

§ 38b: „Den Erhaltern von Kinderbetreuungseinrichtungen sind darüber hinaus Förderungen zu gewähren für: a) zusätzlich zum
Mindestpersonaleinsatz nach § 29 als Inklusionsmaßnahmen nach § 18 genehmigte Stützstunden; b) den organisatorischen
Aufwand, wenn 1. vom Erhalter einer Kinderbetreuungseinrichtung ein Mittagstisch angeboten wird oder 2. Kinder aus
anderen Gemeinden als der Standortgemeinde betreut werden.“

## Geltungsbeginn

Gerechnet wird mit dem Fördertag (`stichtag`): vor dem 1. September 2022 galten Beträge in Euro (`LTI40046687`), die
Tabelle des Modells (`beitragGruppe`, `foerderungImKindergartenjahr` für private und gemeindliche Erhalter) gibt dort `none`
(für Bund und Land gibt die Summe ohne Tagesprüfung 0; die Zuschläge und `zusatzfoerderung` prüfen keinen Tag, und
`beitragAusserhalb` prüft auch § 38 Abs 2 nicht); bis 31. Dezember 2026 gilt die Entlohnungsstufe 6, ab 1. Jänner 2027 die Stufe 8. Eine
Übergangsregel für das Kindergartenjahr 2026/27, das beide Fassungen berührt, steht in keiner der gelesenen Bestimmungen;
das Modell nimmt je Tag die an ihm geltende Fassung (*Lesart*).

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (RIS, Suchworte ‚Kinderbildungs- und Kinderbetreuungsgesetz‘, Entscheidungstexte von
LVwG, VwGH und VfGH): keine Entscheidung zu §§ 38 bis 38b gefunden.

## Befunde

* Die Tabelle ist eine Formel: Je Wochenstunde steigt jeder Satz bis 20 Stunden um 1, darüber um 3 Prozentpunkte
  (`tabelle_formel`; für die Stunden 15 bis 60 bewiesen).
* Abs 2 verlangt erste > zweite > dritte > jede weitere Gruppe; die Tabelle hält das für jede Stundenzahl ein
  (`tkbg_staffelung`).
* Die Umstellung auf die Entlohnungsstufe 8 ändert die Prozentsätze nicht, nur die Bezugsgröße (`stufe_2027`).
* Ab welcher Gruppenart gezählt wird, ist je Art getrennt: Eine zweite Gruppe einer anderen Art zählt wieder als erste
  (`zweiteArt_wieder_erste`).

## Annahmen

‚Anteil zum Referenzbetrag‘ ist hier der Anteil an einem Monatsentgelt, in v.H.; nur `beitragAusserhalb` rechnet wegen der
0,09 v.H. in Zehntausendsteln (1 % = 100). Das Gesetz sagt
nicht, für welchen Zeitraum dieser Anteil zusteht; das Modell vervielfacht ihn nicht. Wochenöffnungszeiten sind ganze
Stunden von 15 bis 60; außerhalb der Tabelle gibt das Modell `none` (keine Regel im Text). Die Gruppen sind je Art nach
der Zählung des Erhalters nummeriert. Die Förderungen zählen innerhalb des Kindergartenjahres (Abs 1 bis 4) und außerhalb
(Abs 5) getrennt.

## Nicht modelliert

* § 38 Abs 1 und 3 (Förderpflicht nach Maßgabe der §§ 38a, 38b; Richtlinien), § 38a Abs 6 (Raten), § 38b Höhe der
  Zusatzförderungen (Richtlinien).
* Die Höhe des Referenzbetrags in Euro (Gemeinde-Vertragsbedienstetengesetz 2012) und die Rundung.
* Die Beträge für Zeiten vor dem 1. September 2022.
* Die Förderung nach § 38a von Versuchen (§ 15 Abs 3), §§ 45 bis 45b (Kann-Förderungen nach Richtlinien).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38, 38a, 38b TKBG (Tirol): Beiträge je Gruppe nach Wochenöffnungszeit, Doppelbesetzung, Leitung, Referenzstufe | `beitragGruppe`, `tabelle_formel`, `tkbg_staffelung`

namespace AustrianLawLean.TKBG.Foerderung

open AustrianLawLean.Grundlagen

/-- § 38a in der Fassung mit Prozentsätzen gilt ab diesem Tag. -/
def tabellenBeginn : Datum := ⟨2022, 9, 1⟩

/-- Ab diesem Tag ist die Entlohnungsstufe 8 Referenz (`LTI40053193`). -/
def stufe8Beginn : Datum := ⟨2027, 1, 1⟩

/-- § 38a Abs 3: die Entlohnungsstufe der Entlohnungsgruppe ki2 als Referenz. Vor dem 1. September 2022: `none`. -/
def referenzStufe (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag tabellenBeginn then none
  else if Datum.lt stichtag stufe8Beginn then some 6 else some 8

/-- § 38a Abs 4 lit a: die Tabelle. Eine Zeile je Wochenstunde: erste, zweite, dritte, jede weitere Gruppe (v.H.). -/
def tabelle : List (Nat × Nat × Nat × Nat × Nat) :=
  [(60, 200, 142, 136, 130), (59, 197, 139, 133, 127), (58, 194, 136, 130, 124), (57, 191, 133, 127, 121),
   (56, 188, 130, 124, 118), (55, 185, 127, 121, 115), (54, 182, 124, 118, 112), (53, 179, 121, 115, 109),
   (52, 176, 118, 112, 106), (51, 173, 115, 109, 103), (50, 170, 112, 106, 100), (49, 167, 109, 103, 97),
   (48, 164, 106, 100, 94), (47, 161, 103, 97, 91), (46, 158, 100, 94, 88), (45, 155, 97, 91, 85),
   (44, 152, 94, 88, 82), (43, 149, 91, 85, 79), (42, 146, 88, 82, 76), (41, 143, 85, 79, 73),
   (40, 140, 82, 76, 70), (39, 137, 79, 73, 67), (38, 134, 76, 70, 64), (37, 131, 73, 67, 61),
   (36, 128, 70, 64, 58), (35, 125, 67, 61, 55), (34, 122, 64, 58, 52), (33, 119, 61, 55, 49),
   (32, 116, 58, 52, 46), (31, 113, 55, 49, 43), (30, 110, 52, 46, 40), (29, 107, 49, 43, 37),
   (28, 104, 46, 40, 34), (27, 101, 43, 37, 31), (26, 98, 40, 34, 28), (25, 95, 37, 31, 25),
   (24, 92, 34, 28, 22), (23, 89, 31, 25, 19), (22, 86, 28, 22, 16), (21, 83, 25, 19, 13),
   (20, 80, 22, 16, 10), (19, 79, 21, 15, 9), (18, 78, 20, 14, 8), (17, 77, 19, 13, 7),
   (16, 76, 18, 12, 6), (15, 75, 17, 11, 5)]

/-- Die Gruppenart, nach der die Gruppen getrennt gezählt werden (Abs 2 Satz 3). -/
inductive Art where
  | krippe
  | kindergarten
  | hort
  deriving DecidableEq, Repr

/-- Eine Gruppe der Einrichtung. -/
structure Gruppe where
  /-- Gruppenart. -/
  art : Art
  /-- Wievielte Gruppe dieser Art (1 = erste). -/
  nummer : Nat
  /-- Integrationsgruppe (Abs 2 letzter Satz: immer Satz der ersten Gruppe). -/
  integration : Bool
  /-- Wochenöffnungszeit in ganzen Stunden. -/
  wochenstunden : Nat
  /-- Stunden Doppelbesetzung innerhalb des Mindestpersonaleinsatzes (Abs 4 lit b). -/
  doppelStunden : Nat

/-- Die Spalte der Tabelle für die Gruppe: Integrationsgruppen immer die erste Spalte; die vierte für jede weitere. -/
def spalte (g : Gruppe) : Option (Nat × Nat × Nat × Nat) → Nat
  | none => 0
  | some (a, b, c, d) =>
    if g.integration then a
    else match g.nummer with
      | 1 => a
      | 2 => b
      | 3 => c
      | _ => d

/-- Die Zeile der Tabelle zur Stundenzahl. -/
def zeile (stunden : Nat) : Option (Nat × Nat × Nat × Nat) :=
  (tabelle.find? (fun z => z.1 == stunden)).map (fun z => z.2)

/-- § 38a Abs 4 lit a: Beitrag je Gruppe in v.H. des Referenzbetrags. Vor dem 1. September 2022, für Stunden außerhalb der
Tabelle oder die Gruppennummer 0: `none`. -/
def beitragGruppe (stichtag : Datum) (g : Gruppe) : Option Nat :=
  if Datum.lt stichtag tabellenBeginn || g.nummer == 0 then none
  else (zeile g.wochenstunden).map (fun z => spalte g (some z))

/-- § 38a Abs 4 lit b: ein v.H. je Stunde Doppelbesetzung. -/
def beitragDoppel (stunden : Nat) : Nat := stunden

/-- § 38a Abs 4 lit c: 7 v.H. für die erste Gruppe und je 2 v.H. für jede weitere; ohne Gruppe nichts. -/
def beitragLeitung : Nat → Nat
  | 0 => 0
  | n + 1 => 7 + 2 * n

/-- § 38a Abs 5: außerhalb des Kindergartenjahres 0,09 v.H. je Gruppe und geöffneter Stunde, hier in Zehntausendsteln
(0,09 v.H. = 9). -/
def beitragAusserhalb (gruppen stunden : Nat) : Nat := 9 * gruppen * stunden

/-- Wer die Einrichtung erhält (§ 38 Abs 2). -/
inductive Erhalter where
  /-- Bund oder Land Tirol: keine Förderung. -/
  | bundOderLand
  /-- Gemeinde, Gemeindeverband oder privat. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Stimmt die Zählung der Gruppen? Je Art gibt es nur eine erste, zweite und so weiter (Abs 2 Satz 2 und 3), und die n-te
setzt eine (n−1)-te derselben Art voraus. Integrationsgruppen zählen nicht mit (Abs 2 letzter Satz). -/
def nummerierungMoeglich (gruppen : List Gruppe) : Bool :=
  let gewoehnlich := gruppen.filter (fun g => !g.integration)
  gewoehnlich.all fun g =>
    (gewoehnlich.filter (fun h => h.art == g.art && h.nummer == g.nummer)).length == 1 &&
      (g.nummer ≤ 1 || gruppen.any (fun h => h.art == g.art && h.nummer + 1 == g.nummer))

/-- Die gesamte Förderung nach § 38a Abs 1 im Kindergartenjahr in v.H. des Referenzbetrags. `none`: vor dem 1. September
2022, eine Gruppe hat eine Stundenzahl oder Nummer außerhalb der Tabelle, oder die Zählung ist unmöglich (doppelte oder
fehlende Nummer, `nummerierungMoeglich`). Bund und Land: 0 (§ 38 Abs 2). -/
def foerderungImKindergartenjahr (stichtag : Datum) (e : Erhalter) (gruppen : List Gruppe) : Option Nat :=
  if e == .bundOderLand then some 0
  else if Datum.lt stichtag tabellenBeginn || !nummerierungMoeglich gruppen then none
  else match gruppen.mapM (beitragGruppe stichtag) with
    | none => none
    | some bs =>
      some (bs.sum + beitragDoppel (gruppen.map (·.doppelStunden)).sum + beitragLeitung gruppen.length)

/-- § 38b: Voraussetzungen einer zusätzlichen Förderung (Höhe nach Richtlinien). -/
structure Zusatz where
  /-- lit a: genehmigte Stützstunden nach § 18 zusätzlich zum Mindestpersonaleinsatz. -/
  stuetzstunden : Bool
  /-- lit b Z 1: Mittagstisch. -/
  mittagstisch : Bool
  /-- lit b Z 2: Kinder aus anderen Gemeinden als der Standortgemeinde. -/
  auswaertigeKinder : Bool

/-- § 38b: Besteht ein Anspruch auf eine zusätzliche Förderung? Bund und Land sind nach § 38 Abs 2 nur von den Förderungen
„nach Abs. 1“ (§§ 38a und 38b) ausgeschlossen. -/
def zusatzfoerderung (e : Erhalter) (z : Zusatz) : Bool :=
  e != .bundOderLand && (z.stuetzstunden || z.mittagstisch || z.auswaertigeKinder)

/-! ## Sätze -/

/-- **Die Tabelle ist eine Formel** (15 bis 60 Stunden): Der Satz der ersten Gruppe ist `60 + h` bis 20 Stunden und `80 + 3(h − 20)`
darüber; die zweite, dritte und jede weitere Gruppe liegen um 58, 64 und 70 Punkte darunter. -/
theorem tabelle_formel :
    ∀ z ∈ tabelle, z.2.1 = (if z.1 ≤ 20 then 60 + z.1 else 80 + 3 * (z.1 - 20)) ∧
      z.2.2.1 + 58 = z.2.1 ∧ z.2.2.2.1 + 64 = z.2.1 ∧ z.2.2.2.2 + 70 = z.2.1 := by
  decide

/-- Die Tabelle hat jede Stundenzahl von 15 bis 60 genau einmal. -/
theorem tkbg_tabelle_vollstaendig : tabelle.map (·.1) = (List.range 46).map (fun i => 60 - i) := by decide

/-- **§ 38a Abs 2 Satz 2 eingehalten:** In jeder Zeile ist der Satz der ersten Gruppe höher als der der zweiten, dieser höher als
der der dritten und dieser höher als der jeder weiteren. -/
theorem tkbg_staffelung : ∀ z ∈ tabelle, z.2.2.1 < z.2.1 ∧ z.2.2.2.1 < z.2.2.1 ∧ z.2.2.2.2 < z.2.2.2.1 := by decide

/-- **Wochenöffnungszeit wirkt:** Mehr Stunden geben in der Tabelle für jede Gruppennummer mehr. -/
theorem mehr_stunden_mehr :
    ∀ y ∈ tabelle, ∀ z ∈ tabelle, y.1 < z.1 → y.2.1 < z.2.1 ∧ y.2.2.2.2 < z.2.2.2.2 := by decide

/-- **Grenzen der Tabelle:** 14 und 61 Stunden haben keine Zeile; 15 und 60 haben eine. -/
theorem tabelle_grenzen :
    zeile 14 = none ∧ zeile 61 = none ∧ zeile 15 = some (75, 17, 11, 5) ∧ zeile 60 = some (200, 142, 136, 130) ∧
      zeile 20 = some (80, 22, 16, 10) ∧ zeile 21 = some (83, 25, 19, 13) := by
  decide

/-- **Referenzstufe an den Grenztagen.** -/
theorem stufe_2027 :
    referenzStufe ⟨2022, 8, 31⟩ = none ∧ referenzStufe ⟨2022, 9, 1⟩ = some 6 ∧
      referenzStufe ⟨2026, 12, 31⟩ = some 6 ∧ referenzStufe ⟨2027, 1, 1⟩ = some 8 := by
  decide

/-- **Integration** (Abs 2 letzter Satz): Die fünfte Integrationskindergartengruppe bekommt den Satz der ersten. -/
theorem integration_wie_erste :
    beitragGruppe ⟨2026, 10, 1⟩ ⟨.kindergarten, 5, true, 40, 0⟩ = some 140 ∧
      beitragGruppe ⟨2026, 10, 1⟩ ⟨.kindergarten, 5, false, 40, 0⟩ = some 70 := by
  decide

/-- **Je Art neu gezählt** (Abs 2 Satz 3): Eine zweite Gruppe anderer Art zählt wieder als erste; zwei Kindergartengruppen
haben erste und zweite. -/
theorem zweiteArt_wieder_erste :
    foerderungImKindergartenjahr ⟨2026, 10, 1⟩ .sonstiger
        [⟨.krippe, 1, false, 40, 0⟩, ⟨.kindergarten, 1, false, 40, 0⟩] = some (140 + 140 + 9) ∧
      foerderungImKindergartenjahr ⟨2026, 10, 1⟩ .sonstiger
        [⟨.kindergarten, 1, false, 40, 0⟩, ⟨.kindergarten, 2, false, 40, 0⟩] = some (140 + 82 + 9) := by
  decide

/-- Doppelbesetzung und Leitung zählen zusätzlich; Bund und Land erhalten nichts; außerhalb der Tabelle `none`. -/
theorem foerderung_faelle :
    foerderungImKindergartenjahr ⟨2027, 1, 1⟩ .sonstiger [⟨.hort, 1, false, 20, 5⟩] = some (80 + 5 + 7) ∧
      foerderungImKindergartenjahr ⟨2027, 1, 1⟩ .bundOderLand [⟨.hort, 1, false, 20, 5⟩] = some 0 ∧
      foerderungImKindergartenjahr ⟨2027, 1, 1⟩ .sonstiger [⟨.hort, 1, false, 61, 0⟩] = none ∧
      foerderungImKindergartenjahr ⟨2022, 8, 31⟩ .sonstiger [⟨.hort, 1, false, 20, 0⟩] = none ∧
      beitragGruppe ⟨2027, 1, 1⟩ ⟨.hort, 0, false, 20, 0⟩ = none ∧
      foerderungImKindergartenjahr ⟨2027, 1, 1⟩ .sonstiger [⟨.hort, 1, false, 20, 0⟩, ⟨.hort, 1, false, 20, 0⟩] = none ∧
      foerderungImKindergartenjahr ⟨2027, 1, 1⟩ .sonstiger [⟨.hort, 2, false, 20, 0⟩] = none ∧
      foerderungImKindergartenjahr ⟨2027, 1, 1⟩ .sonstiger [⟨.hort, 1, true, 20, 0⟩, ⟨.hort, 1, true, 20, 0⟩]
        = some (80 + 80 + 9) := by
  decide

/-- **Leitungsbeitrag:** eine Gruppe 7 v.H., drei Gruppen 11 v.H., keine Gruppe 0. -/
theorem tkbg_leitung_faelle : beitragLeitung 1 = 7 ∧ beitragLeitung 3 = 11 ∧ beitragLeitung 0 = 0 := by decide

/-- **Außerhalb des Kindergartenjahres:** zwei Gruppen, je 100 geöffnete Stunden: 1800 Zehntausendstel (18 v.H.). -/
theorem ausserhalb_faelle : beitragAusserhalb 2 100 = 1800 ∧ beitragAusserhalb 1 1 = 9 := by decide

/-- § 38b: Jeder der drei Fälle genügt; ohne einen keine Förderung; Bund und Land keine. -/
theorem zusatz_faelle :
    zusatzfoerderung .sonstiger ⟨true, false, false⟩ = true ∧ zusatzfoerderung .sonstiger ⟨false, true, false⟩ = true ∧
      zusatzfoerderung .sonstiger ⟨false, false, true⟩ = true ∧ zusatzfoerderung .sonstiger ⟨false, false, false⟩ = false ∧
      zusatzfoerderung .bundOderLand ⟨true, true, true⟩ = false := by
  decide

end AustrianLawLean.TKBG.Foerderung
