import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wasserbuch, Eisenbahnanlagen und Luftfahrt (§§ 124 bis 128 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 124 (`NOR40127575`), § 125 (`NOR12141233`), § 126 (`NOR40044158`), § 127 (`NOR40191821`), § 128 (`NOR12141139`). Laut RIS gilt § 124 seit 31. März 2011 in dieser Fassung. Die Rechenfunktionen geben vor dem 26. April 2017 keine Antwort (§ 127 in dieser Fassung); die Verzeichnisse `bestandteile` und `evidenzAngaben` nennen nur den heutigen Stand.

Zitate:
* § 124 Abs 1 Satz 1: „Der Landeshauptmann hat für jeden Verwaltungsbezirk ein Wasserbuch als öffentliches Register zu führen.“
* § 125 Abs 3 Satz 2: „Die Urkunden sind mindestens zehn Jahre, vom Zeitpunkt des Erlöschens bzw. der Erfüllung allfälliger letztmaliger Vorkehrungen (§ 29 Abs. 1 und 4) an gerechnet, weiterhin aufzubewahren.“
* § 125 Abs 4: „Angaben in der Evidenz gelten – sofern sie mit dem Grundbuch nicht im Widerspruch stehen – bis zum Beweis des Gegenteils als richtig; rechtsgestaltende Wirkung kommt ihnen nicht zu.“
* § 126 Abs 1: „Die Einsichtnahme in das Wasserbuch sowie die Abschriftnahme ist jedermann nach Maßgabe bestehender gesetzlicher Beschränkungen, insbesondere des Umweltinformationsgesetzes (UIG), BGBl. Nr. 495/1993, in der jeweils geltenden Fassung sowie des Datenschutzgesetzes 2000 (DSG 2000), BGBl. I Nr. 165/1999 gestattet.“
* § 126 Abs 6 Satz 1: „Vor dem 1. Juli 1990 erfolgte Eintragungen im Wasserbuch gelten als Evidenz im Sinne des § 124.“
* § 127 Abs 1 lit a: „sind diese Bauten mit einer Wasserentnahme aus einem derartigen Gewässer oder mit einer Einleitung in ein solches verbunden oder bezwecken sie die Ausnutzung der motorischen Kraft des Wassers, so bedürfen sie im vollen Umfange der Wasserbenutzung einer besonderen wasserrechtlichen Bewilligung nach den Bestimmungen dieses Bundesgesetzes.“
* § 127 Abs 1 lit b Satz 1: „in allen übrigen Fällen sind im eisenbahnrechtlichen Bauverfahren auch die materiellrechtlichen Bestimmungen dieses Bundesgesetzes anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH, Normen „WRG 1959 §125“, „§126“, „§127“ und OGH „WRG §126“, „§127“; nur Rechtssätze, nicht alle Treffer. Abgerufen am 26. Dezember 2026 (RIS OGD).
* **VwGH 2010/07/0039 (23. 2. 2012; ECLI:AT:VWGH:2012:2010070039.X01):** »Eine Eintragung im Wasserbuch kann daher eine wasserrechtliche Bewilligung nicht ersetzen«
* **VwGH 2010/07/0155 (24. 3. 2011; ECLI:AT:VWGH:2011:2010070155.X04):** »sie ist daher nicht geeignet, eine Verbindung zwischen einem Wasserbenutzungsrecht und einer Liegenschaft bzw Betriebsanlage zu begründen« Die Eintragung kann aber ein Indiz sein.
* **VwGH Ro 2019/07/0007 (23. 2. 2022; ECLI:AT:VWGH:2022:RO2019070007.J01):** »Der Ausweisung der Grenzen im Wasserbuch kommt nur vorläufige Aussagekraft zu« Zu den Hochwasserabflussgebieten.
* **VwGH Ra 2020/07/0023 (24. 9. 2020; ECLI:AT:VWGH:2020:RA2020070023.L03):** »Der Wasserbucheintragung kommt nur deklarative und widerlegbare Wirkung zu«
* **VwGH 97/07/0077 (15. 7. 1999; ECLI:AT:VWGH:1999:1997070077.X02):** »Die Klärung strittiger Wasserrechte ist nicht Gegenstand eines Verfahrens zur Berichtigung des Wasserbuches.« Deckt `unbestritten` in `berichtigungImVerfahrenKlaerbar`.
* **OGH, RS0111774 (ECLI:AT:OGH0002:1999:RS0111774):** »Da das Wasserbuch ein effizientes Auskunftsinstrument ist und den Charakter eines öffentlichen, dem Grundbuch nachgebildeten Buches hat, kann der Erwerber einer Liegenschaft mangels besonderer Umstände, die Bedenken erwecken müssen, auf die Richtigkeit der - wengleich bloß deklarativ wirkenden - Eintragungen vertrauen.«
* **OGH, RS0082374 (ECLI:AT:OGH0002:1978:RS0082374), zu einer früheren Fassung (§ 126 Abs 1):** »Die Bestimmung des § 126 Abs 1 WRG ist nichts anderes als eine Beweisregel« Die heutige Regel steht in § 125 Abs 4.
* **OGH, RS0082371 (ECLI:AT:OGH0002:1978:RS0082371), zu einer früheren Fassung:** »Das Wasserbuch hat den Charakter eines öffentlichen Buches; Eintragungen haben aber nur deklarativ Wirkung.«
* **OGH, RS0111133 (ECLI:AT:OGH0002:1998:RS0111133):** »Die zur Erteilung einer eisenbahnbaubehördlichen Genehmigung zuständige Behörde ist nicht verpflichtet, vor Erlassung eines Bewilligungsbescheids die Erteilung einer für das Bauvorhaben allenfalls nötigen wasserrechtlichen Bewilligung abzuwarten.« Zum Zusammenspiel mit dem Eisenbahnverfahren; nicht gerechnet.
* **VwGH 92/07/0208 (27. 6. 1995; ECLI:AT:VWGH:1995:1992070208.X01):** »so sind auf diese Abwasserentsorgung nicht die Grundsätze des § 127 Abs 1 lit b, sondern jene des § 127 Abs 1 lit a WRG anzuwenden« Deckt `einleitungOderEntnahmeOderKraft`.
* **VwGH 2003/03/0209 (30. 6. 2006; ECLI:AT:VWGH:2006:2003030209.X06):** »Die verfahrensrechtliche Sonderregelung des § 127 WRG gilt nicht für bewilligungspflichtige "Einwirkungen" auf das Grundwasser im Sinne des § 32 WRG« Deckt `grundwasserAufBahngrund`.
* **VwGH 2002/03/0213 (30. 6. 2006; ECLI:AT:VWGH:2006:2002030213.X33):** »unter bestimmten Voraussetzungen einer gesonderten wasserrechtlichen Bewilligung« Zum Verhältnis von lit a und b.

## Annahmen

* Ob eine Angabe dem Grundbuch widerspricht und ob der Gegenbeweis gelingt, ist Sache des Sachverhalts.

## Befunde

* **Befund in Alltagssprache (`wrg_wasserbuch125_richtig`):** Was im Wasserbuch steht, gilt nur bis zum Beweis des Gegenteils und nicht, wenn es dem Grundbuch widerspricht; ein Recht entsteht durch die Eintragung nicht.

## Spannungen

### Kein Recht durch die Eintragung, aber Vertrauen beim Kauf
**Art:** Höchstgericht

**Stellen:** § 125 Abs 4 WRG, OGH RS0111774

**Wortlaut:** „rechtsgestaltende Wirkung kommt ihnen nicht zu“ (`NOR12141233`).

**Rechtsprechung:** OGH RS0111774: »auf die Richtigkeit der - wengleich bloß deklarativ wirkenden - Eintragungen vertrauen«.

**Modell:** `WRG.Wasserbuch124.giltAlsRichtig` rechnet nur die Beweisregel; den Vertrauensschutz beim Liegenschaftserwerb rechnet keine Funktion.

## Nicht modelliert

Die Führung, die Zuleitung der Bescheide, die Einsicht im Einzelnen und die Mitwirkung der Eisenbahnbehörde sind nur genannt.

@nicht-modelliert p124/abs1/satz1: Zuständigkeit zur Führung
@nicht-modelliert p124/abs1/satz2: Gegenstand des Wasserbuchs, ohne eigene Regel
@nicht-modelliert p124/abs1/satz3: Bestimmung der Behörde bei mehreren Ländern
@nicht-modelliert p124/abs3/s1: weitere Angaben sind nach gesetzlichen Beschränkungen zulässig
@nicht-modelliert p124/abs4: Inhalt der Urkundensammlung
@nicht-modelliert p124/abs5/satz2: Form der Ersichtlichmachung
@nicht-modelliert p124/abs5/satz3: räumlicher Umfang der Verordnung
@nicht-modelliert p125/abs1/satz1: Zuleitung der Bescheide
@nicht-modelliert p125/abs1/satz2: unverzügliche Eintragung
@nicht-modelliert p125/abs2: Datenverarbeitung zulässig
@nicht-modelliert p125/abs3/satz1: das Erlöschen ist ersichtlich zu machen
@nicht-modelliert p126/abs1: Einsicht für jedermann nach Maßgabe gesetzlicher Beschränkungen, keine Rechenfrage
@nicht-modelliert p126/abs2: beglaubigte Abschriften nach dem AVG
@nicht-modelliert p126/abs3: keine Entnahme von Teilen
@nicht-modelliert p126/abs5/satz2: Bescheid bei Ablehnung
@nicht-modelliert p126/abs6/satz2: die Frist bis 31. Dezember 2002 ist abgelaufen
@nicht-modelliert p127/abs1/satz1: Anwendungsbereich, als Eingaben in `verfahren127`
@nicht-modelliert p127/abs1/litb/satz2: Beiziehung eines Vertreters der Wasserrechtsbehörde
@nicht-modelliert p127/abs1/litb/satz3: Einvernehmen bei abweichender Stellungnahme
@nicht-modelliert p127/abs3: Enteignungsrecht nach dem Eisenbahn-Enteignungsentschädigungsgesetz
@nicht-modelliert p127/abs4/satz1: Einverständnis der Eisenbahnbehörde bei Schutzgebieten
@nicht-modelliert p127/abs4/satz2: ebenso bei Zwangsmitgliedschaft in Genossenschaft oder Verband
@nicht-modelliert p127/abs5: Verfahren nach dem Eisenbahngesetz im Gefährdungsbereich
@nicht-modelliert p128/t1: die Benutzung für die Luftfahrt unterliegt auch dem WRG, keine eigene Regel

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 124 bis 128 WRG, VwGH 97/07/0077, OGH RS0111774 | `wrg_wasserbuch125_richtig`, `wrg_eisenbahn127_stufen`

namespace AustrianLawLean.WRG.Wasserbuch124

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 124 Abs 2: Woraus das Wasserbuch besteht.
    @key p124/abs2/satz1
    @key p124/abs2/z1
    @key p124/abs2/z2
    @key p124/abs2/z3
    @key p124/abs2/z4
    @key p124/abs2/z5 -/
def bestandteile : List String :=
  ["Evidenz der Rechte nach §§ 9, 10, 32, 32b und aus der Deponiebewilligung nach dem AWG 2002", "Urkundensammlung", "Karten und Hilfsmittel",
   "Übersicht über Wassergenossenschaften und Wasserverbände", "Übersicht über Beschränkungen, Schutzgebiete, Hochwassergrenzen und Pläne"]

/-- § 124 Abs 3: Was die Evidenz jedenfalls angibt.
    @key p124/abs3/satz1
    @key p124/abs3/z1
    @key p124/abs3/z2
    @key p124/abs3/z3
    @key p124/abs3/z4
    @key p124/abs3/z5
    @key p124/abs3/z6
    @key p124/abs3/z7 -/
def evidenzAngaben : List String :=
  ["betroffenes Gewässer, bei Indirekteinleitungen die Kanalisation", "Ort der Entnahme, Benutzung oder Einwirkung", "Name und Anschrift der berechtigten Person",
   "verbundene Liegenschaft oder Betriebsanlage (§ 22)", "Menge, Art oder Umfang des Rechts", "Dauer der Bewilligung", "Übersicht über die Urkundensammlung"]

/-- Die Fassung, die die Rechenfunktionen lesen. -/
def stand : Datum := ⟨2017, 4, 26⟩

/-- Ergebnis nur für Tage ab `stand`. -/
def abStand {α : Type} (tag : Datum) (x : α) : Option α := if Datum.lt tag stand then none else some x

/-- Die Art des Rechts für die Frage, ob es ins Wasserbuch kommt. -/
inductive RechtArt where
  /-- Nach §§ 9, 10, 32 oder 32b verliehen, oder aus der Deponiebewilligung nach dem AWG 2002. -/
  | evidenzrecht
  /-- Ein anderes verliehenes Recht. -/
  | anderesVerliehenes
  /-- Ständige, nicht bewilligungspflichtige Wasserbenutzung. -/
  | bewilligungsfreiStaendig
  deriving DecidableEq, Repr

/-- § 124 Abs 2 Z 1 und Abs 5 Satz 1: Kommt das Recht in die Evidenz? Andere Rechte nur bei Verordnung des Landeshauptmanns, bewilligungsfreie zusätzlich nur auf Antrag.
    @key p124/abs5/satz1 -/
def inEvidenz (tag : Datum) (art : RechtArt) (verordnungAbs5 antrag : Wertung) : Option Wertung :=
  abStand tag (match art with
  | .evidenzrecht => .ja
  | .anderesVerliehenes => verordnungAbs5
  | .bewilligungsfreiStaendig => verordnungAbs5.und antrag)

/-- § 125 Abs 3 Satz 2: Bis mindestens wann werden die Urkunden aufbewahrt? Zehn Jahre ab dem Erlöschen, bei letztmaligen Vorkehrungen ab deren Erfüllung. `vorkehrungen`: `none` keine,
    `some none` noch nicht erfüllt (die Frist läuft noch nicht, `some none` als Ergebnis).
    @key p125/abs3/satz2 -/
def urkundenMindestBis (tag erloschen : Datum) (vorkehrungen : Option (Option Datum)) : Option (Option Datum) :=
  abStand tag (match vorkehrungen with
  | none => some (erloschen.plusJahre 10)
  | some none => none
  | some (some d) => some (d.plusJahre 10))

/-- § 125 Abs 4: Gilt eine Angabe der Evidenz als richtig? Nicht bei Widerspruch zum Grundbuch oder nach erbrachtem Gegenbeweis.
    @key p125/abs4 -/
def giltAlsRichtig (tag : Datum) (inDerEvidenz widerspruchGrundbuch gegenbeweis : Wertung) : Option Wertung :=
  abStand tag (inDerEvidenz.und (widerspruchGrundbuch.nicht.und gegenbeweis.nicht))

/-- § 126 Abs 5 Satz 1: Lässt sich eine fehlende oder unrichtige Ersichtlichmachung im Berichtigungsverfahren klären? Beantragen kann sie die wasserberechtigte Person; über strittige Rechte entscheidet dieses Verfahren aber nicht (VwGH 97/07/0077),
    also `nein` = nicht in diesem Verfahren klärbar.
    @key p126/abs5/satz1 -/
def berichtigungImVerfahrenKlaerbar (tag : Datum) (wasserberechtigt fehltOderUnrichtig nachweise unbestritten : Wertung) : Option Wertung :=
  abStand tag (wasserberechtigt.und (fehltOderUnrichtig.und (nachweise.und unbestritten)))

/-- § 126 Abs 4: Muss der Landeshauptmann von Amts wegen berichtigen und die Betroffenen verständigen? Bei ihm zur Kenntnis gekommenen offenkundigen Unrichtigkeiten oder Änderungen des Wasserrechtsbestandes.
    @key p126/abs4 -/
def berichtigungVonAmtsWegen (tag : Datum) (zurKenntnis offenkundigUnrichtig aenderung : Wertung) : Option Wertung :=
  abStand tag (zurKenntnis.und (offenkundigUnrichtig.oder aenderung))

/-- § 126 Abs 6 Satz 1: Gilt eine Eintragung allein wegen ihres Alters als Evidenz? Eintragungen vor dem 1. Juli 1990.
    @key p126/abs6/satz1 -/
def alteintragung (tag eingetragen : Datum) : Option Bool := abStand tag (Datum.lt eingetragen ⟨1990, 7, 1⟩)

/-- Ergebnis zum Eisenbahnbau. -/
inductive Eisenbahn where
  | nichtErfasst
  /-- Besondere wasserrechtliche Bewilligung (lit a). -/
  | eigeneBewilligung
  /-- Das materielle Wasserrecht wird im eisenbahnrechtlichen Bauverfahren angewendet (lit b). -/
  | imEisenbahnverfahren
  | offen
  deriving DecidableEq, Repr

/-- § 127 Abs 1: `bahnbau`: Eisenbahnbau oder Bau auf Bahngrund mit eisenbahnbaubehördlicher Bewilligung; `beruehrtGewaesser`: öffentliches Gewässer oder obertägiges Privatgewässer; dann
    Wasserentnahme, Einleitung oder Ausnutzung der Wasserkraft.
    @key p127/abs1/lita
    @key p127/abs1/litb/satz1 -/
def verfahren127 (tag : Datum) (bahnbau beruehrtGewaesser einleitungOderEntnahmeOderKraft : Wertung) : Option Eisenbahn :=
  abStand tag (match bahnbau.und beruehrtGewaesser with
  | .nein => .nichtErfasst
  | .offen => .offen
  | .ja => match einleitungOderEntnahmeOderKraft with
    | .ja => .eigeneBewilligung
    | .nein => .imEisenbahnverfahren
    | .offen => .offen)

/-- § 127 Abs 2: Erschließung oder Benutzung von Grundwasser auf Bahngrund für Bau- und Betriebszwecke einer Eisenbahn, die in die Zuständigkeit der Eisenbahnbehörde fällt, folgt lit b; Einwirkungen nach § 32 auf das Grundwasser nicht.
    @key p127/abs2 -/
def grundwasserAufBahngrund (tag : Datum) (erschliessungOderBenutzung aufBahngrund bauOderBetriebszweck eisenbahnbehoerdeZustaendig einwirkung32 : Wertung) : Option Eisenbahn :=
  abStand tag (match einwirkung32 with
  | .ja => .nichtErfasst
  | .offen => .offen
  | .nein => match erschliessungOderBenutzung.und (aufBahngrund.und (bauOderBetriebszweck.und eisenbahnbehoerdeZustaendig)) with
    | .ja => .imEisenbahnverfahren
    | .nein => .nichtErfasst
    | .offen => .offen)

/-- Was im Wasserbuch steht, gilt als richtig nur ohne Widerspruch zum Grundbuch und ohne Gegenbeweis. -/
theorem wrg_wasserbuch125_richtig :
    giltAlsRichtig stand .ja .nein .nein = some .ja ∧ giltAlsRichtig stand .ja .ja .nein = some .nein ∧ giltAlsRichtig stand .ja .nein .ja = some .nein ∧ giltAlsRichtig stand .nein .nein .nein = some .nein ∧
    giltAlsRichtig stand .ja .offen .nein = some .offen ∧ giltAlsRichtig ⟨2017, 4, 25⟩ .ja .nein .nein = none := by decide

/-- Zehn Jahre ab Erlöschen oder ab den letzten Vorkehrungen; vor deren Erfüllung läuft die Frist nicht; Alteintragungen bis 30. Juni 1990. -/
theorem wrg_wasserbuch_urkunden :
    urkundenMindestBis stand ⟨2026, 3, 1⟩ none = some (some ⟨2036, 3, 1⟩) ∧ urkundenMindestBis stand ⟨2026, 3, 1⟩ (some (some ⟨2027, 5, 1⟩)) = some (some ⟨2037, 5, 1⟩) ∧
    urkundenMindestBis stand ⟨2026, 3, 1⟩ (some none) = some none ∧ urkundenMindestBis ⟨2017, 4, 25⟩ ⟨2016, 1, 1⟩ none = none ∧
    alteintragung stand ⟨1990, 6, 30⟩ = some true ∧ alteintragung stand ⟨1990, 7, 1⟩ = some false ∧ alteintragung ⟨2017, 4, 25⟩ ⟨1990, 1, 1⟩ = none := by decide

/-- Eintragung und Berichtigung nach ihren Voraussetzungen. -/
theorem wrg_wasserbuch_eintragung :
    inEvidenz stand .evidenzrecht .nein .nein = some .ja ∧ inEvidenz stand .anderesVerliehenes .ja .nein = some .ja ∧ inEvidenz stand .bewilligungsfreiStaendig .ja .nein = some .nein ∧ inEvidenz stand .bewilligungsfreiStaendig .ja .ja = some .ja ∧
    inEvidenz ⟨2017, 4, 25⟩ .evidenzrecht .nein .nein = none ∧
    berichtigungImVerfahrenKlaerbar stand .ja .ja .ja .ja = some .ja ∧ berichtigungImVerfahrenKlaerbar stand .ja .ja .ja .nein = some .nein ∧ berichtigungImVerfahrenKlaerbar stand .nein .ja .ja .ja = some .nein ∧
    berichtigungVonAmtsWegen stand .ja .ja .nein = some .ja ∧ berichtigungVonAmtsWegen stand .ja .nein .ja = some .ja ∧ berichtigungVonAmtsWegen stand .ja .nein .nein = some .nein ∧ berichtigungVonAmtsWegen stand .nein .ja .ja = some .nein ∧
    bestandteile.length = 5 ∧ evidenzAngaben.length = 7 := by decide

/-- Wasserentnahme, Einleitung oder Kraftnutzung braucht eine eigene Bewilligung, sonst wird das Wasserrecht im Eisenbahnverfahren angewendet. -/
theorem wrg_eisenbahn127_stufen :
    verfahren127 stand .ja .ja .ja = some .eigeneBewilligung ∧ verfahren127 stand .ja .ja .nein = some .imEisenbahnverfahren ∧ verfahren127 stand .ja .nein .ja = some .nichtErfasst ∧ verfahren127 stand .nein .ja .ja = some .nichtErfasst ∧
    verfahren127 stand .ja .ja .offen = some .offen ∧ verfahren127 ⟨2017, 4, 25⟩ .ja .ja .ja = none ∧
    grundwasserAufBahngrund stand .ja .ja .ja .ja .nein = some .imEisenbahnverfahren ∧ grundwasserAufBahngrund stand .ja .ja .ja .ja .ja = some .nichtErfasst ∧
    grundwasserAufBahngrund stand .ja .nein .ja .ja .nein = some .nichtErfasst ∧ grundwasserAufBahngrund stand .ja .ja .nein .ja .nein = some .nichtErfasst ∧ grundwasserAufBahngrund stand .ja .ja .ja .nein .nein = some .nichtErfasst := by decide

/-- Ohne Erschließung oder Benutzung von Grundwasser greift § 127 Abs 2 nicht. -/
theorem wrg_eisenbahn127_ohne_grundwasser : grundwasserAufBahngrund stand .nein .ja .ja .ja .nein = some .nichtErfasst := by decide

end AustrianLawLean.WRG.Wasserbuch124
