import AustrianLawLean.Ortsbild.Anzeige

/-!
# Kärntner Ortsbildpflegegesetz 1990 (K-OBG): Werbung, Plakate, Einfriedungen, Verunstaltungsverbot

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000128, abgerufen am 16. Dezember 2026. § 3 (`LKT40009798`), § 4
(`LKT40009799`), § 6 (`LKT40009801`), § 7 (`LKT12001609`), § 7a (`LKT40009802`), § 9 (`LKT12001611`).

**Geltungsbeginn (`geltungsbeginn`, 1. April 2014):** die §§ 3, 4, 6, 7a und 15 in der verwendeten Fassung gelten nach der
Novelle LGBl Nr 11/2014 (kundgemacht am 11. März 2014, Monatserster nach der Kundmachung) seit diesem Tag; §§ 7 und 9 seit
früheren Tagen. Für einen Sachverhalt davor geben alle Funktionen dieses Moduls und von `KtnOBG.Strafen` `none` (Ausnahme:
`KtnOBG.Strafen.plakatstaenderTatbestand` nach Art II Abs 4); frühere Fassungen sind nicht modelliert.

Zitate:
* **§ 3 Abs 1:** „Die Bestimmungen dieses Gesetzes - ausgenommen die Regelungen des § 1 Abs. 2 und der §§ 11 und 12 - gelten
  für die Bereiche einer Gemeinde, die nicht zur freien Landschaft“ […] „gehören (Ortsbereich).“
* **§ 4 Abs 3 lit b:** „ortsübliche Ankündigungen von Veranstaltungen mit überwiegend örtlicher Bedeutung“ […] „die an
  Objekten, in denen die Veranstaltungen stattfinden oder über die dem Veranstalter ein Verfügungsrecht zusteht, angebracht
  werden, längstens bis zu einem Zeitraum von einer Woche nach dem angekündigten Ereignis“.
* **§ 6 Abs 1:** „Die Errichtung, Aufstellung, Anbringung oder Änderung von Werbeanlagen, Anlagen zur Anbringung von
  Werbematerial sowie die sonstige Anbringung von Werbung bedürfen einer Bewilligung. Von der Bewilligungspflicht sind
  ausgenommen Fahnen mit Werbeaufschriften, Werbungen auf nicht ortsfesten Plakatständern, Werbungen auf Transparenten (§ 5
  Abs. 1 lit. d) und auf Dachflächen (§ 5 Abs. 1 lit. k) sowie Werbungen auf Anlagen, die ausschließlich für die Anbringung
  von Werbungen bestimmt sind und die nach dem ersten Satz bewilligt wurden.“
* **§ 6 Abs 5:** „Die Bewilligung ist zu erteilen, wenn durch das Vorhaben nach Abs. 1 das erhaltenswerte Ortsbild weder
  gestört oder verunstaltet noch der Schaffung eines erhaltenswerten Ortsbildes abträglich ist.“
* **§ 7 Abs 1:** „Die Bewilligung nach § 6 ist für die beantragte Zeitdauer, höchstens aber für die Dauer von fünf Jahren zu
  erteilen.“
* **§ 7a Abs 3 und 4:** „Die Behörde hat die Aufstellung zu untersagen, wenn durch die Aufstellung das erhaltenswerte Ortsbild
  gestört oder verunstaltet oder wenn die Aufstellung der Schaffung eines erhaltenswerten Ortsbildes abträglich ist. Eine
  Untersagung darf nicht erfolgen, wenn das öffentliche Interesse an den beantragten Maßnahmen unter dem Gesichtspunkt des
  Gemeinwohles höher zu bewerten ist als das öffentliche Interesse zum Schutz des erhaltenswerten Ortsbildes vor störenden
  Eingriffen.“ „Erfolgt keine Untersagung binnen zwei Wochen nach Einlangen der vollständigen Anzeige oder stellt die Behörde
  fest, dass der Aufstellung keine Untersagungsgründe entgegenstehen, darf mit der Aufstellung begonnen werden.“
* **§ 9 Abs 5:** „Erfolgt eine Untersagung binnen vier Wochen nach Einlangen der vollständigen Anzeige nicht oder stellt die
  Behörde vor Ablauf dieser Frist fest, daß der Errichtung der Einfriedung keine Untersagungsgründe entgegenstehen, darf mit
  der Ausführung begonnen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten:**
* Die Wochenfrist des § 4 Abs 3 lit b ist eine Höchstfrist, an deren Ende eine Handlung (Entfernen) hängt; ob sie auf einem
  freien Tag erst am nächsten Werktag endet, ist offen.
* § 7a Abs 3: Ob die Interessenabwägung zugunsten des Vorhabens ausgeht, ist eine Wertung.

## Rechtsprechung

Abgefragt am 22. 12. 2026 (`OrtsbildpflegeG Krnt` bei `Vwgh`, 71 Treffer; `OrtsbildpflegeG Krnt 1990` bei `Lvwg`, 11; bei
`Vfgh`, 2).

* VwGH 6. 7. 2010, 2009/05/0231, und VwGH 11. 5. 2010, 2008/05/0004, betreffen § 10 und § 4; zu § 10 siehe `KtnOBG.Verfahren`.
* Zur Übergangsbestimmung des Art II Abs 4 OrtsbildpflegeÄG 1990 (halbes Jahr Bewilligungsfiktion für alte Werbungen): VwGH
  23. 2. 1993, 92/05/0014; die Frist ist abgelaufen, sie wird nicht modelliert.

## Befunde

* **Beim Plakatständer ist die Ausnahme von der Bewilligung keine Freiheit** (ausgewiesen, `plakatstaender_braucht_anzeige`): Ein Plakatständer braucht keine
  Bewilligung, aber eine Anzeige.
* **Höchstens fünf Jahre** (ausgewiesen, `bewilligung_hoechstens_fuenf_jahre`).
* **Gemeinwohl kann die Untersagung verhindern** (ausgewiesen, `gemeinwohl_schliesst_untersagung_aus`): Überwiegt es, darf nicht untersagt
  werden, gleich wie stark das Ortsbild gestört ist.

## Nicht modelliert

* § 1, § 2 (Begriff Ortsbild), § 9 Abs 1 und 4, § 11 und § 13. Die §§ 5, 7 Abs 2 und 3, 8, 9 Abs 3, 6 und 7, 10, 12 und 14
  stehen in `KtnOBG.Verfahren` (§ 5 Abs 3 nur als Eingabe).
* § 4 Abs 1 lit a und b (Abfälle, Verwahrlosung) sind nur als Verstoß in `KtnOBG.Strafen` genannt; § 4 Abs 2 (Bauordnung).
* Übergangsbestimmungen (Anlage, Art IV der Kundmachung LGBl. Nr. 32/1990 und Art II LGBl. Nr. 15/1990): Fiktionen für damals
  bestehende Anlagen, darunter die unbefristet geltende für alte lebende Einfriedungen (Anlage Abs 2 LGBl. Nr. 15/1990).
* Art II Abs 2 und 3 LGBl. Nr. 11/2014: Beim Inkrafttreten bestehende rechtskräftige Bewilligungen für nicht ortsfeste
  Plakatständer bleiben unberührt (das Ergebnis `anzeige` gilt für sie nicht), anhängige Bewilligungsverfahren laufen als
  Anzeigeverfahren weiter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 6, 7, 7a, 9 Kärntner Ortsbildpflegegesetz 1990 | `bewilligung_hoechstens_fuenf_jahre`

namespace AustrianLawLean.KtnOBG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Ortsbild.Anzeige

/-- Ab diesem Tag gelten alle verwendeten Fassungen (LGBl Nr 11/2014, siehe Modulkopf). -/
def geltungsbeginn : Datum := ⟨2014, 4, 1⟩

/-- Die Antwort, wenn der Sachverhalt am oder nach `geltungsbeginn` liegt, sonst `none` (nicht geregelt). -/
def geltend {α} (tag : Datum) (antwort : α) : Option α :=
  if tag.toTag < geltungsbeginn.toTag then none else some antwort

/-- Die Werbemaßnahme (§ 6 Abs 1). -/
inductive Werbung where
  | werbeanlage
  | anlageFuerWerbematerial
  | sonstigeWerbung
  | fahne
  | nichtOrtsfesterPlakatstaender
  | transparent
  | dachflaeche
  /-- Werbung auf einer bewilligten Anlage, die ausschließlich für Werbungen bestimmt ist. -/
  | aufBewilligterWerbeanlage
  deriving DecidableEq, Repr

/-- Verfahren. -/
inductive Verfahren where
  | bewilligung
  /-- § 7a: Anzeige. -/
  | anzeige
  /-- Anzeigepflicht nur, wenn die Gemeinde sie durch Verordnung nach § 5 Abs 1 angeordnet hat. -/
  | nachVerordnung
  | keine
  /-- Freie Landschaft: das Gesetz gilt nicht (§ 3 Abs 1). -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- §§ 3, 6, 7a ohne Zeitprüfung (Hilfsdefinition). -/
def verfahrenInhalt (imOrtsbereich : Bool) (w : Werbung) : Verfahren :=
  if !imOrtsbereich then .nichtAnwendbar
  else match w with
    | .werbeanlage | .anlageFuerWerbematerial | .sonstigeWerbung => .bewilligung
    | .nichtOrtsfesterPlakatstaender => .anzeige
    | .transparent | .dachflaeche => .nachVerordnung
    | .fahne | .aufBewilligterWerbeanlage => .keine

/-- §§ 3, 6, 7a: Welches Verfahren am Tag `tag`? `imOrtsbereich`: nicht zur freien Landschaft gehörend. `none`: vor
`geltungsbeginn`. -/
def verfahren (tag : Datum) (imOrtsbereich : Bool) (w : Werbung) : Option Verfahren :=
  geltend tag (verfahrenInhalt imOrtsbereich w)

/-- Ausgewiesen (entfaltet die Zuordnung), § 6 Abs 1 und § 7a Abs 1: Die Ausnahme von der Bewilligung führt beim
Plakatständer zur Anzeige. -/
theorem plakatstaender_braucht_anzeige :
    verfahrenInhalt true .nichtOrtsfesterPlakatstaender = .anzeige ∧ verfahrenInhalt true .werbeanlage = .bewilligung :=
  ⟨rfl, rfl⟩

/-- § 6 Abs 5: Erteilung nur, wenn weder gestört, verunstaltet noch der Schaffung abträglich. `none`: vor `geltungsbeginn`. -/
def bewilligen (tag : Datum) (stoert verunstaltet abtraeglich : Wertung) : Option Wertung :=
  geltend tag (Wertung.nicht (Wertung.oder stoert (Wertung.oder verunstaltet abtraeglich)))

/-- § 7a Abs 3 ohne Zeitprüfung (Hilfsdefinition). -/
def zuUntersagenInhalt (stoert verunstaltet abtraeglich gemeinwohlUeberwiegt : Wertung) : Wertung :=
  Wertung.und (Wertung.oder stoert (Wertung.oder verunstaltet abtraeglich)) (Wertung.nicht gemeinwohlUeberwiegt)

/-- § 7a Abs 3: Ob zu untersagen ist. `gemeinwohlUeberwiegt`: das öffentliche Interesse an der Maßnahme ist höher zu bewerten
als das am Schutz des Ortsbildes. `none`: vor `geltungsbeginn`. -/
def zuUntersagen (tag : Datum) (stoert verunstaltet abtraeglich gemeinwohlUeberwiegt : Wertung) : Option Wertung :=
  geltend tag (zuUntersagenInhalt stoert verunstaltet abtraeglich gemeinwohlUeberwiegt)

/-- Ausgewiesen. **§ 7a Abs 3 Satz 2:** Überwiegt das Gemeinwohl, wird nicht untersagt. -/
theorem gemeinwohl_schliesst_untersagung_aus (s v a : Wertung) : zuUntersagenInhalt s v a .ja = .nein := by
  cases s <;> cases v <;> cases a <;> rfl

/-- § 7 Abs 1 und 2 ohne Zeitprüfung (Hilfsdefinition): die beantragte Dauer in Monaten, höchstens fünf Jahre. -/
def dauerInhalt (beantragt : Nat) : Nat := min beantragt 60

/-- § 7 Abs 1 und 2: Dauer der Bewilligung in Monaten am Tag `tag`. `none`: vor `geltungsbeginn`. -/
def bewilligungsdauerMonate (tag : Datum) (beantragt : Nat) : Option Nat := geltend tag (dauerInhalt beantragt)

/-- Ausgewiesen (folgt aus der Definition). **Höchstens fünf Jahre,** und was bis fünf Jahre beantragt ist, wird voll
gegeben. -/
theorem bewilligung_hoechstens_fuenf_jahre (b : Nat) : dauerInhalt b ≤ 60 ∧ (b ≤ 60 → dauerInhalt b = b) := by
  simp only [dauerInhalt]
  omega

/-- § 7a Abs 4 und § 5 Abs 3: Darf am Tag `heute` der Plakatständer aufgestellt werden? Zwei Wochen nach Einlangen der
vollständigen Anzeige; `nachVerordnungZulaessig`: ob die Verordnung des Gemeinderats nach § 5 Abs 3 das Aufstellen an diesem
Ort zulässt; `festgestelltAm`: Feststellung der Behörde, dass keine Untersagungsgründe entgegenstehen. `none`: Anzeige vor
`geltungsbeginn`. -/
def darfAufstellen (nachVerordnungZulaessig : Wertung) (eingang : Datum) (untersagtAm festgestelltAm : Option Datum)
    (heute : Datum) : Option Wertung :=
  geltend eingang
    (Wertung.und nachVerordnungZulaessig (darfBeginnen (Datum.plusTage eingang 14) false untersagtAm festgestelltAm heute))

/-- § 9 Abs 5: Darf am Tag `heute` die Einfriedung (keine bauliche Anlage, § 9 Abs 1) errichtet werden? Vier Wochen.
`none`: Anzeige vor `geltungsbeginn`. -/
def darfEinfriedung (eingang : Datum) (untersagtAm festgestelltAm : Option Datum) (heute : Datum) : Option Wertung :=
  geltend eingang (darfBeginnen (Datum.plusTage eingang 28) true untersagtAm festgestelltAm heute)

/-- § 4 Abs 3: Ausnahmen vom Verbot, Plakate außerhalb von Anlagen anzubringen. -/
inductive Ankuendigung where
  /-- lit a: amtliche oder im amtlichen Auftrag vorgenommene. -/
  | amtlich
  /-- lit b: ortsübliche Ankündigung einer Veranstaltung mit überwiegend örtlicher Bedeutung, an Veranstaltungsobjekt oder Objekt mit Verfügungsrecht des Veranstalters. -/
  | veranstaltungAmObjekt
  /-- lit b, aber an einem anderen Objekt. -/
  | veranstaltungAnderswo
  /-- lit c: Werbung in Auslagen, Schaufenstern, Vitrinen. -/
  | auslage
  | sonstiges
  deriving DecidableEq, Repr

/-- § 4 Abs 3: Ist das Anbringen am Tag `heute` (noch) vom Verbot ausgenommen? `ereignis`: Tag der Veranstaltung. `none`: vor
`geltungsbeginn`. -/
def ausgenommen (a : Ankuendigung) (ereignis heute : Datum) : Option Wertung :=
  geltend heute <|
    match a with
    | .amtlich | .auslage => .ja
    | .veranstaltungAnderswo | .sonstiges => .nein
    | .veranstaltungAmObjekt =>
      let e := fristende (Datum.plusTage ereignis 7)
      if heute.toTag ≤ e.frueh then .ja else if heute.toTag ≤ e.spaet then .offen else .nein

/-- Beispiele zu §§ 6, 7 und 7a. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    verfahren t false .werbeanlage = some .nichtAnwendbar ∧ verfahren t true .fahne = some .keine ∧
    verfahren t true .transparent = some .nachVerordnung ∧ verfahren t true .werbeanlage = some .bewilligung ∧
    bewilligen t .nein .nein .nein = some .ja ∧ bewilligen t .nein .offen .nein = some .offen ∧
    zuUntersagen t .ja .nein .nein .nein = some .ja ∧ zuUntersagen t .ja .ja .ja .ja = some .nein ∧
    bewilligungsdauerMonate t 120 = some 60 ∧ bewilligungsdauerMonate t 24 = some 24 := by decide +kernel

/-- Beispiele: Anzeige am Montag, 4. Jänner 2027: Plakatständer ab 19. Jänner, Einfriedung ab 2. Februar. -/
example : let e : Datum := ⟨2027, 1, 4⟩
    darfAufstellen .ja e none none ⟨2027, 1, 18⟩ = some .nein ∧
    darfAufstellen .ja e none none ⟨2027, 1, 19⟩ = some .ja ∧
    darfAufstellen .ja e none (some ⟨2027, 1, 5⟩) ⟨2027, 1, 5⟩ = some .ja ∧
    darfAufstellen .nein e none none ⟨2027, 2, 1⟩ = some .nein ∧
    darfEinfriedung e none none ⟨2027, 1, 19⟩ = some .nein ∧
    darfEinfriedung e none none ⟨2027, 2, 2⟩ = some .ja := by decide +kernel

/-- Beispiele zu § 4 Abs 3 lit b: Kirtag am Samstag, 5. Juni 2027: Plakat bis Samstag, 12. Juni sicher, am 14. Juni (Montag)
offen, am 15. Juni nicht mehr. -/
example : let e : Datum := ⟨2027, 6, 5⟩
    ausgenommen .veranstaltungAmObjekt e ⟨2027, 6, 12⟩ = some .ja ∧
    ausgenommen .veranstaltungAmObjekt e ⟨2027, 6, 14⟩ = some .offen ∧
    ausgenommen .veranstaltungAmObjekt e ⟨2027, 6, 15⟩ = some .nein ∧
    ausgenommen .veranstaltungAnderswo e ⟨2027, 6, 1⟩ = some .nein ∧
    ausgenommen .amtlich e ⟨2027, 7, 1⟩ = some .ja := by decide +kernel

/-- Grenztage: am 31. März 2014 nicht geregelt (auch nicht der Plakatständer), am 1. April 2014 geregelt. -/
theorem ktn_ortsbild_geltungsbeginn_grenze :
    verfahren ⟨2014, 3, 31⟩ true .nichtOrtsfesterPlakatstaender = none ∧
    verfahren ⟨2014, 4, 1⟩ true .nichtOrtsfesterPlakatstaender = some .anzeige ∧
    bewilligen ⟨2014, 3, 31⟩ .nein .nein .nein = none ∧ zuUntersagen ⟨2014, 3, 31⟩ .ja .ja .ja .ja = none ∧
    bewilligungsdauerMonate ⟨2014, 3, 31⟩ 10 = none ∧
    darfAufstellen .ja ⟨2014, 3, 31⟩ none none ⟨2014, 5, 1⟩ = none ∧
    darfEinfriedung ⟨2014, 3, 31⟩ none none ⟨2014, 5, 1⟩ = none ∧
    ausgenommen .amtlich ⟨2014, 3, 31⟩ ⟨2014, 3, 31⟩ = none := by decide +kernel

example : zuUntersagenInhalt .ja .ja .ja .ja = .nein := gemeinwohl_schliesst_untersagung_aus _ _ _

example : dauerInhalt 36 = 36 := (bewilligung_hoechstens_fuenf_jahre 36).2 (by omega)

/-- Grenzen: die Einfriedung nach vier Wochen (Anzeige am 4. Jänner 2027: Ende 1. Februar); eine Feststellung nach Fristablauf
zählt bei der Einfriedung nicht, beim Plakatständer schon; das Veranstaltungsplakat ist am Sonntag, 13. Juni 2027, offen; eine
Beeinträchtigung allein genügt zur Untersagung. -/
example : let e : Datum := ⟨2027, 1, 4⟩
    darfEinfriedung e none none ⟨2027, 2, 1⟩ = some .nein ∧
    darfEinfriedung e (some ⟨2027, 1, 18⟩) (some ⟨2027, 3, 1⟩) ⟨2027, 4, 1⟩ = some .nein ∧
    darfAufstellen .ja e (some ⟨2027, 1, 11⟩) (some ⟨2027, 3, 1⟩) ⟨2027, 4, 1⟩ = some .offen ∧
    ausgenommen .veranstaltungAmObjekt ⟨2027, 6, 5⟩ ⟨2027, 6, 13⟩ = some .offen ∧
    zuUntersagen e .nein .ja .nein .nein = some .ja ∧ zuUntersagen e .nein .nein .ja .nein = some .ja := by decide +kernel

end AustrianLawLean.KtnOBG.Bewilligung
