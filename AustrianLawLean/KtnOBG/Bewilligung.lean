import AustrianLawLean.Ortsbild.Anzeige

/-!
# Kärntner Ortsbildpflegegesetz 1990 (K-OBG): Werbung, Plakate, Einfriedungen, Verunstaltungsverbot

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000128, abgerufen am 16. Dezember 2026. § 3 (`LKT40009798`), § 4
(`LKT40009799`), § 6 (`LKT40009801`), § 7 (`LKT12001609`), § 7a (`LKT40009802`), § 9 (`LKT12001611`).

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

* VwGH 6. 7. 2010, 2009/05/0231, und VwGH 11. 5. 2010, 2008/05/0004, betreffen § 10 und § 4; nicht modelliert.
* Zur Übergangsbestimmung des Art II Abs 4 OrtsbildpflegeÄG 1990 (halbes Jahr Bewilligungsfiktion für alte Werbungen): VwGH
  23. 2. 1993, 92/05/0014; die Frist ist abgelaufen, sie wird nicht modelliert.

## Befunde

* **Beim Plakatständer ist die Ausnahme von der Bewilligung keine Freiheit** (ausgewiesen, `plakatstaender_braucht_anzeige`): Ein Plakatständer braucht keine
  Bewilligung, aber eine Anzeige.
* **Höchstens fünf Jahre** (ausgewiesen, `bewilligung_hoechstens_fuenf_jahre`).
* **Gemeinwohl kann die Untersagung verhindern** (ausgewiesen, `gemeinwohl_schliesst_untersagung_aus`): Überwiegt es, darf nicht untersagt
  werden, gleich wie stark das Ortsbild gestört ist.

## Nicht modelliert

* § 1, § 2 (Begriff Ortsbild), § 5 Abs 1 und 2 (anzeigepflichtige Maßnahmen durch Verordnung; Abs 3 nur als Eingabe), § 8 (Geschäftsbezeichnungen), § 9
  Abs 1 bis 4, 6 und 7, § 10 (Beseitigung), § 11 bis § 14.
* § 4 Abs 1 lit a und b (Abfälle, Verwahrlosung) sind nur als Verstoß in `KtnOBG.Strafen` genannt; § 4 Abs 2 (Bauordnung).
* Übergangsbestimmungen (Anlage, Art IV der Kundmachung LGBl. Nr. 32/1990 und Art II LGBl. Nr. 15/1990): abgelaufene
  Fiktionen für damals bestehende Anlagen.
* Art II Abs 2 und 3 LGBl. Nr. 11/2014: Beim Inkrafttreten bestehende rechtskräftige Bewilligungen für nicht ortsfeste
  Plakatständer bleiben unberührt (das Ergebnis `anzeige` gilt für sie nicht), anhängige Bewilligungsverfahren laufen als
  Anzeigeverfahren weiter.
* § 7 Abs 2 und 3 (Erstreckung der Bewilligung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 6, 7, 7a, 9 Kärntner Ortsbildpflegegesetz 1990 | `bewilligung_hoechstens_fuenf_jahre`

namespace AustrianLawLean.KtnOBG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Ortsbild.Anzeige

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

/-- §§ 3, 6, 7a: Welches Verfahren? `imOrtsbereich`: nicht zur freien Landschaft gehörend. -/
def verfahren (imOrtsbereich : Bool) (w : Werbung) : Verfahren :=
  if !imOrtsbereich then .nichtAnwendbar
  else match w with
    | .werbeanlage | .anlageFuerWerbematerial | .sonstigeWerbung => .bewilligung
    | .nichtOrtsfesterPlakatstaender => .anzeige
    | .transparent | .dachflaeche => .nachVerordnung
    | .fahne | .aufBewilligterWerbeanlage => .keine

/-- Ausgewiesen (entfaltet die Zuordnung), § 6 Abs 1 und § 7a Abs 1: Die Ausnahme von der Bewilligung führt beim Plakatständer zur Anzeige. -/
theorem plakatstaender_braucht_anzeige :
    verfahren true .nichtOrtsfesterPlakatstaender = .anzeige ∧ verfahren true .werbeanlage = .bewilligung := ⟨rfl, rfl⟩

/-- § 6 Abs 5: Erteilung nur, wenn weder gestört, verunstaltet noch der Schaffung abträglich. -/
def bewilligen (stoert verunstaltet abtraeglich : Wertung) : Wertung :=
  Wertung.nicht (Wertung.oder stoert (Wertung.oder verunstaltet abtraeglich))

/-- § 7a Abs 3: Ob zu untersagen ist. `gemeinwohlUeberwiegt`: das öffentliche Interesse an der Maßnahme ist höher zu bewerten
als das am Schutz des Ortsbildes. -/
def zuUntersagen (stoert verunstaltet abtraeglich gemeinwohlUeberwiegt : Wertung) : Wertung :=
  Wertung.und (Wertung.oder stoert (Wertung.oder verunstaltet abtraeglich)) (Wertung.nicht gemeinwohlUeberwiegt)

/-- Ausgewiesen. **§ 7a Abs 3 Satz 2:** Überwiegt das Gemeinwohl, wird nicht untersagt. -/
theorem gemeinwohl_schliesst_untersagung_aus (s v a : Wertung) : zuUntersagen s v a .ja = .nein := by
  cases s <;> cases v <;> cases a <;> rfl

/-- § 7 Abs 1 und 2: Dauer der Bewilligung in Monaten: die beantragte, höchstens fünf Jahre. -/
def bewilligungsdauerMonate (beantragt : Nat) : Nat := min beantragt 60

/-- Ausgewiesen (folgt aus der Definition). **Höchstens fünf Jahre,** und was bis fünf Jahre beantragt ist, wird voll gegeben. -/
theorem bewilligung_hoechstens_fuenf_jahre (b : Nat) :
    bewilligungsdauerMonate b ≤ 60 ∧ (b ≤ 60 → bewilligungsdauerMonate b = b) := by
  simp only [bewilligungsdauerMonate]
  omega

/-- § 7a Abs 4 und § 5 Abs 3: Darf am Tag `heute` der Plakatständer aufgestellt werden? Zwei Wochen nach Einlangen der
vollständigen Anzeige; `nachVerordnungZulaessig`: ob die Verordnung des Gemeinderats nach § 5 Abs 3 das Aufstellen an diesem
Ort zulässt; `festgestelltAm`: Feststellung der Behörde, dass keine Untersagungsgründe entgegenstehen. -/
def darfAufstellen (nachVerordnungZulaessig : Wertung) (eingang : Datum) (untersagtAm festgestelltAm : Option Datum)
    (heute : Datum) : Wertung :=
  Wertung.und nachVerordnungZulaessig (darfBeginnen (Datum.plusTage eingang 14) false untersagtAm festgestelltAm heute)

/-- § 9 Abs 5: Darf am Tag `heute` die Einfriedung (keine bauliche Anlage, § 9 Abs 1) errichtet werden? Vier Wochen. -/
def darfEinfriedung (eingang : Datum) (untersagtAm festgestelltAm : Option Datum) (heute : Datum) : Wertung :=
  darfBeginnen (Datum.plusTage eingang 28) true untersagtAm festgestelltAm heute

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

/-- § 4 Abs 3: Ist das Anbringen (noch) vom Verbot ausgenommen? `ereignis`: Tag der Veranstaltung. -/
def ausgenommen (a : Ankuendigung) (ereignis heute : Datum) : Wertung :=
  match a with
  | .amtlich | .auslage => .ja
  | .veranstaltungAnderswo | .sonstiges => .nein
  | .veranstaltungAmObjekt =>
    let e := fristende (Datum.plusTage ereignis 7)
    if heute.toTag ≤ e.frueh then .ja else if heute.toTag ≤ e.spaet then .offen else .nein

/-- Beispiele zu §§ 6 und 7a. -/
example : verfahren false .werbeanlage = .nichtAnwendbar ∧ verfahren true .fahne = .keine ∧
    verfahren true .transparent = .nachVerordnung ∧ bewilligen .nein .nein .nein = .ja ∧ bewilligen .nein .offen .nein = .offen ∧
    zuUntersagen .ja .nein .nein .nein = .ja ∧ bewilligungsdauerMonate 120 = 60 ∧ bewilligungsdauerMonate 24 = 24 := by decide

/-- Beispiele: Anzeige am Montag, 4. Jänner 2027: Plakatständer ab 19. Jänner, Einfriedung ab 2. Februar. -/
example : darfAufstellen .ja ⟨2027, 1, 4⟩ none none ⟨2027, 1, 18⟩ = .nein ∧
    darfAufstellen .ja ⟨2027, 1, 4⟩ none none ⟨2027, 1, 19⟩ = .ja ∧
    darfAufstellen .ja ⟨2027, 1, 4⟩ none (some ⟨2027, 1, 5⟩) ⟨2027, 1, 5⟩ = .ja ∧
    darfAufstellen .nein ⟨2027, 1, 4⟩ none none ⟨2027, 2, 1⟩ = .nein ∧
    darfEinfriedung ⟨2027, 1, 4⟩ none none ⟨2027, 1, 19⟩ = .nein ∧
    darfEinfriedung ⟨2027, 1, 4⟩ none none ⟨2027, 2, 2⟩ = .ja := by decide +kernel

/-- Beispiele zu § 4 Abs 3 lit b: Kirtag am Samstag, 5. Juni 2027: Plakat bis Samstag, 12. Juni sicher, am 14. Juni (Montag)
offen, am 15. Juni nicht mehr. -/
example : ausgenommen .veranstaltungAmObjekt ⟨2027, 6, 5⟩ ⟨2027, 6, 12⟩ = .ja ∧
    ausgenommen .veranstaltungAmObjekt ⟨2027, 6, 5⟩ ⟨2027, 6, 14⟩ = .offen ∧
    ausgenommen .veranstaltungAmObjekt ⟨2027, 6, 5⟩ ⟨2027, 6, 15⟩ = .nein ∧
    ausgenommen .veranstaltungAnderswo ⟨2027, 6, 5⟩ ⟨2027, 6, 1⟩ = .nein := by decide +kernel

example : zuUntersagen .ja .ja .ja .ja = .nein := gemeinwohl_schliesst_untersagung_aus _ _ _

example : bewilligungsdauerMonate 36 = 36 := (bewilligung_hoechstens_fuenf_jahre 36).2 (by omega)

end AustrianLawLean.KtnOBG.Bewilligung
