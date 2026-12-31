import AustrianLawLean.NOeLWO.Termine
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Landwirtschaftskammer-Wahlordnung 2018: Wahlzeit, Wahlkarte und Briefwahl (§§ 37, 41 bis 44, 50 und 56 NÖ LWO 2018)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 31. Dezember 2026 (Gesamtfassung), CC BY 4.0.
NÖ Landwirtschaftskammer-Wahlordnung 2018 (Gesetzesnummer `20001219`): § 37 `LNO40037530`, § 41 `LNO40037534`, § 42 `LNO40063101`,
§ 43 `LNO40037536`, § 44 `LNO40063103`, § 50 `LNO40037543`, § 56 `LNO40063115`.

Zitate (wörtlich):
* **§ 37 Abs 3:** „Die Bildung von Wahlsprengeln mit weniger als 25 Wahlberechtigten ist unzulässig.“
* **§ 37 Abs 4:** „Wahllokale, Verbotszonen und Wahlzeit sind rechtzeitig, spätestens aber am fünften Tag vor dem Wahltag festzusetzen.“
* **§ 41 Abs 1:** „in einem von der Gemeindewahlbehörde zu bestimmenden Umkreis von höchstens 100m (Verbotszone)“
* **§ 42:** „Die Wahlzeit am Wahltag muss mindestens zwei Stunden betragen und spätestens um 12 Uhr enden.“
* **§ 43:** „Wahlberechtigte, die am Wahltag voraussichtlich verhindert sein werden“ … „und die ihr Wahlrecht im Wege der Briefwahl ausüben wollen, haben Anspruch auf Ausstellung einer Wahlkarte.“
* **§ 44 Abs 1:** „bis spätestens am vierten Tag vor dem Wahltag schriftlich, auch mit E-Mail, oder bis spätestens am zweiten Tag vor dem Wahltag, 12.00 Uhr, mündlich jeweils unter Angabe eines Grundes“ … „Eine telefonische Beantragung ist nicht zulässig.“
* **§ 44 Abs 3 Z 2:** „nicht mehr als zehn Wahlunterlagen gegen Übernahmebestätigung ausgefolgt werden“
* **§ 44 Abs 4:** „Duplikate für abhanden gekommene oder unbrauchbar gewordene Wahlkarten oder amtliche Stimmzettel dürfen nicht ausgestellt werden.“
* **§ 44 Abs 6:** „Bis zum 29. Tag nach dem Wahltag“
* **§ 50 Abs 4:** „mit einer Geldstrafe bis zu € 360,--, im Falle der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu einer Woche bestraft“
* **§ 56 Abs 2:** „dass die Wahlkarte dort spätestens bis zum Wahltag, 6:30 Uhr, einlangt“ … „bis zum Schließen des Wahllokals jener Sprengelwahlbehörde, in deren Wählerverzeichnis der Wähler oder die Wählerin eingetragen ist, übermittelt werden.“
* **§ 56 Abs 4:** „Die Stimmabgabe im Wege der Briefwahl ist nichtig, wenn“

## Geltungsbeginn

Die §§ 42, 44 und 56 sind in der Fassung seit dem 8. November 2022 modelliert: `wahlzeitZulaessig`, `antragZulaessig`,
`bevollmaechtigteUebernahmeZulaessig`, `auskunftPflichtig`, `rechtzeitigEingelangt` und `nichtig` geben für einen Wahltag davor `none`.
`anspruchWahlkarte` und `duplikatZulaessig` nehmen keinen Wahltag und geben diese Fassung wieder.

Fristen, die im Frühjahr 2020 liefen (COVID-19), werden nicht beurteilt: Die oben genannten Funktionen mit Wahltag geben für diese Wahlen
`none`.

## Befunde

* **Zwei Fristen für dieselbe Wahlkarte (`lwo_wahlkarte_antrag_grenze`):** Schriftlich bis zum vierten Tag vor dem Wahltag, mündlich bis
  zum zweiten Tag um 12 Uhr; telefonisch gar nicht. Bei persönlicher Übergabe genügt auch für den schriftlichen Antrag die zweite Frist.
* **Zwei Wege mit zwei Uhrzeiten (`lwo_briefwahl_frist_grenze`):** Am Wahltag bis 6:30 Uhr bei der Gemeindewahlbehörde oder bis zum
  Wahlschluss bei der eigenen Sprengelwahlbehörde.

## Annahmen (Lesarten)

(1) Die Uhrzeiten 12.00 Uhr (§ 44 Abs 1) und 6:30 Uhr (§ 56) zählen selbst noch mit. (2) Für die schriftliche Antragsfrist am vierten Tag nennt § 44
keine Uhrzeit: der ganze Tag (§ 87: auch außerhalb der Amtsstunden rechtzeitig). (3) „Bis zum 29. Tag nach dem Wahltag“ schließt diesen
Tag ein.

## Nicht modelliert

§ 37 Abs 1, 2 und 6 (Wahlort, Sprengelteilung bei mehreren Bezirksbauernkammern, Mitteilungen), § 38 bis § 40 (Wahllokal, Wahlzelle),
§ 44 Abs 2, 3 Z 1 und 3 sowie Abs 5 (Form der Wahlkarte, Ausfolgung, Mitteilung der Ablehnung; kein Rechtsmittel), § 45 bis § 49
(Wahlzeugen, Leitung, Beginn, Wahlkuvert, Betreten), § 50 Abs 3 (Entscheidung im Zweifel), § 51 bis § 55 (Identität, Stimmabgabe,
Vermerke, Zweifel), § 56 Abs 3 und 5 bis 7 (Behandlung eingelangter Wahlkarten). Die Voraussetzungen der Stimmabgabe sind Eingaben.

@nicht-modelliert p37/abs1: Gemeinde als Wahlort
@nicht-modelliert p37/abs2: Pflichtsprengel nach Kammerbezirken, Gebietsabgrenzung
@nicht-modelliert p37/abs3/satz1: Befugnis der Gemeindewahlbehörde zur Teilung
@nicht-modelliert p37/abs4/satz1: Zuständigkeit für Wahllokale, Verbotszonen und Wahlzeit
@nicht-modelliert p37/abs5: Kundmachung der Verfügungen
@nicht-modelliert p37/abs6: Mitteilungen zwischen Behörden
@nicht-modelliert p41/abs2: Ausnahme vom Waffenverbot für Organe
@nicht-modelliert p42/t1/satz1: Zielvorgabe für die Festsetzung, Wertung der Behörde
@nicht-modelliert p44/abs2: Gestaltung der Wahlkarte
@nicht-modelliert p44/abs3/satz1: Ausfolgung der Wahlunterlagen
@nicht-modelliert p44/abs3/satz2: Einleitungssatz
@nicht-modelliert p44/abs3/z1: Übernahmebestätigung
@nicht-modelliert p44/abs3/z3: Zustellung durch Boten oder Post
@nicht-modelliert p44/abs5: Verständigung bei Ablehnung, kein Rechtsmittel
@nicht-modelliert p44/abs6/satz1: Vermerk im Wählerverzeichnis
@nicht-modelliert p50/abs1: persönliche Ausübung, Wahlzelle
@nicht-modelliert p50/abs2/satz1: Pflicht der Behörde zu Stimmzettelschablonen
@nicht-modelliert p50/abs2/satz2: Bereitstellung der Schablonen
@nicht-modelliert p50/abs3: Entscheidung im Zweifel und Niederschrift
@nicht-modelliert p56/abs1: Grundsatz der Briefwahl
@nicht-modelliert p56/abs2/satz1: Einlegen in Kuvert und Wahlkarte
@nicht-modelliert p56/abs2/satz2: Erklärung, ihr Fehlen wirkt nach Abs 4 Z 1
@nicht-modelliert p56/abs2/satz3: Erkennbarkeit der Identität
@nicht-modelliert p56/abs2/satz6: Entleeren des Einlaufkastens
@nicht-modelliert p56/abs3: Behandlung eingelangter Wahlkarten
@nicht-modelliert p56/abs5: Auszählungsvorbereitung der Behörden
@nicht-modelliert p56/abs6: Behandlung verspäteter Wahlkarten
@nicht-modelliert p56/abs7: Verwahrung und Vernichtung

## Rechtsprechung

Im RIS (Website) gesucht am 31. Dezember 2026: Die Normsuche ‚LWKWO NÖ 2018‘ bei VfGH, VwGH und LVwG ergab keinen Treffer. Die Suche nach
Wörtern fand VfGH 23. 9. 2025, WI2/2025 (Wahlanfechtung mangels bestimmten Begehrens zurückgewiesen, keine Aussage zu den modellierten
Regeln) und LVwG NÖ 16. 1. 2015, LVwG-W-11/001-2015 (zur früheren Wahlordnung LGBl. 6050). WI-4/70 und WI-9/70 (1970) sind nicht gelesen.
Suchanfragen: `reviews/2026-12-31-noe-lwo-wahlrecht-wahlkarte.md`.
-/

-- Modultabelle: §§ 37, 41 bis 44, 50, 56 NÖ LWO 2018: Wahlzeit, Wahlkarte, Briefwahl | `lwo_wahlkarte_antrag_grenze`, `lwo_briefwahl_frist_grenze`, `lwo_briefwahl_nichtig_gdw`

namespace AustrianLawLean.NOeLWO.Stimmabgabe

open AustrianLawLean.Grundlagen AustrianLawLean.NOeLWO
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Darf ein Sprengel mit dieser Zahl von Wahlberechtigten gebildet werden (§ 37 Abs 3: unter 25 unzulässig)? `pflichtTeilung`: Die Gemeinde
    muss nach Abs 2 geteilt werden (mehrere Bezirksbauernkammern); ob die Grenze auch dort gilt, sagt der Text nicht (`offen`).
    @key p37/abs3/satz2 -/
def sprengelNichtZuKlein (wahltag : Datum) (wahlberechtigte : Nat) (pflichtTeilung : Bool) : Option Wertung :=
  abGeltungsbeginn wahltag (if 25 ≤ wahlberechtigte then .ja else if pflichtTeilung then .offen else .nein)

/-- Letzter Tag, Wahllokal, Verbotszone und Wahlzeit festzusetzen (§ 37 Abs 4: fünfter Tag vor dem Wahltag). Der Landeswahlleiter kann eine Überschreitung
    für zulässig erklären (§ 8 Abs 4; hier nicht Eingabe).
    @key p37/abs4/satz2 -/
def festsetzungBis (wahltag : Datum) : Datum := vorWahltag wahltag 5

/-- Ist der Radius der Verbotszone zulässig (§ 41 Abs 1: höchstens 100 m)?
    @key p41/abs1 -/
def verbotszoneZulaessig (wahltag : Datum) (radiusMeter : Nat) : Option Bool :=
  abGeltungsbeginn wahltag (decide (radiusMeter ≤ 100))

/-- Halten Dauer und Ende die Zahlengrenzen (§ 42: mindestens zwei Stunden, Ende spätestens 12 Uhr)? Dass die Ausübung für alle
    gesichert ist, wird nicht geprüft. Beginn und Ende in Minuten ab Mitternacht.
    @key p42/t1/satz2 -/
def wahlzeitZulaessig (wahltag : Datum) (beginn ende : Nat) : Option Bool :=
  abInkraft2022 wahltag (decide (beginn + 120 ≤ ende ∧ ende ≤ 720))

/-- Anspruch auf eine Wahlkarte (§ 43): voraussichtlich verhindert und Briefwahl gewollt.
    @key p43 -/
def anspruchWahlkarte (verhindert : Wertung) (willBriefwahl : Bool) : Wertung :=
  if willBriefwahl then verhindert else .nein

/-- Die Art des Antrags (§ 44 Abs 1). -/
inductive Antragsform where
  | schriftlich
  | muendlich
  | telefonisch
  deriving DecidableEq, Repr

/-- Ist der Antrag auf die Wahlkarte zulässig (§ 44 Abs 1)? `uebergabeMoeglich`: eine persönliche Übergabe an die Person oder eine
    Bevollmächtigte ist noch möglich. `minute`: Zeitpunkt am Tag ab Mitternacht.
    @key p44/abs1 -/
def antragZulaessig (wahltag tag : Datum) (minute : Nat) (form : Antragsform) (grundAngegeben uebergabeMoeglich : Bool) : Option Bool :=
  abInkraft2022 wahltag
    (let bisVier := Datum.le tag (vorWahltag wahltag 4)
     let bisZwei := Datum.lt tag (vorWahltag wahltag 2) || (tag == vorWahltag wahltag 2 && minute ≤ 720)
     grundAngegeben &&
       match form with
       | .telefonisch => false
       | .muendlich => bisZwei
       | .schriftlich => bisVier || (uebergabeMoeglich && bisZwei))

/-- Wie viele fremde Wahlunterlagen darf eine bevollmächtigte Person übernehmen (§ 44 Abs 3 Z 2: nicht mehr als zehn neben der eigenen)?
    @key p44/abs3/z2 -/
def bevollmaechtigteUebernahmeZulaessig (wahltag : Datum) (schriftlichBevollmaechtigt : Bool) (fremde : Nat) : Option Bool :=
  abInkraft2022 wahltag (schriftlichBevollmaechtigt && decide (fremde ≤ 10))

/-- Wird ein Duplikat ausgestellt (§ 44 Abs 4)? Nie.
    @key p44/abs4 -/
def duplikatZulaessig (_abhandenGekommen : Bool) : Bool := false

/-- Ist die Auskunft über die Ausstellung zu geben (§ 44 Abs 6: bis zum 29. Tag nach dem Wahltag, gegenüber im Wählerverzeichnis Eingetragenen, Identität
    glaubhaft)?
    @key p44/abs6/satz2 -/
def auskunftPflichtig (wahltag : Datum) (anfrage : Datum) (eingetragen identitaetGlaubhaft : Bool) : Option Bool :=
  abInkraft2022 wahltag (eingetragen && identitaetGlaubhaft && rechtzeitig (nachTag wahltag 29) anfrage)

/-- Hilfe durch eine selbst gewählte Person (§ 50 Abs 2): für Körper- oder Sinnesbehinderte, denen das Ausfüllen ohne fremde Hilfe
    nicht zugemutet werden kann, und nur, wenn die Person dem Wahlleiter namhaft gemacht wird.
    @key p50/abs2/satz3
    @key p50/abs2/satz4 -/
def begleitpersonZulaessig (ohneHilfeNichtZumutbar : Wertung) (namhaftGemacht : Bool) : Wertung :=
  if namhaftGemacht then ohneHilfeNichtZumutbar else .nein

/-- Strafrahmen bei falscher Angabe der Behinderung (§ 50 Abs 4).
    @key p50/abs4 -/
def behindertAngabeStrafeZulaessig (geldCent ersatzTage : Nat) : Bool := geldCent ≤ 36000 && ersatzTage ≤ 7

/-- Wo die Wahlkarte abgegeben wird (§ 56 Abs 2). -/
inductive Ziel where
  /-- Bei der bezeichneten Gemeindewahlbehörde, auch im Einlaufkasten der ausstellenden Gemeinde. -/
  | gemeinde
  /-- Am Wahltag bis zum Schließen des Wahllokals bei der eigenen Sprengelwahlbehörde. Das ist auch die Gemeindewahlbehörde, wenn die
      Gemeinde nicht in Sprengel unterteilt ist (§ 5 Abs 4) oder diese die Geschäfte des Sprengels besorgt (§ 6 Abs 3). -/
  | eigenerSprengel
  /-- Bei einer anderen Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Ist die Wahlkarte rechtzeitig eingelangt (§ 56 Abs 2 und Abs 4 Z 2)? Zeit am Wahltag in Minuten; `wahlschluss` ist das Ende der
    Wahlzeit des eigenen Sprengels. Langt die Karte schon vor dem Wahltag bei der
    Sprengelwahlbehörde ein, nennt § 56 Abs 2 den Fall nicht (er spricht vom Wahltag): `none`.
    @key p56/abs2/satz4
    @key p56/abs2/satz5
    @key p56/abs2/satz7
    @key p56/abs4/z2 -/
def rechtzeitigEingelangt (wahltag tag : Datum) (minute : Nat) (ziel : Ziel) (wahlschluss : Nat) : Option Bool :=
  if ziel == .eigenerSprengel && Datum.lt tag wahltag then none
  else abInkraft2022 wahltag
    (match ziel with
     | .gemeinde => Datum.lt tag wahltag || (tag == wahltag && minute ≤ 390)
     | .eigenerSprengel => tag == wahltag && minute ≤ wahlschluss
     | .andere => false)

/-- Die Mängel der Wahlkarte nach § 56 Abs 4 Z 1 und 3 bis 6. -/
structure Wahlkarte where
  /-- Eidesstattliche Erklärung abgegeben, und zwar durch den Wahlberechtigten (Z 1). -/
  erklaerungVomWahlberechtigten : Bool
  /-- Zahl der Wahlkuverts in der Wahlkarte (Z 3 und 4). -/
  wahlkuverts : Nat
  /-- Die Wahlkuvert-Sorte ist die vorgesehene (Z 3: „ein anderes“). -/
  richtigesKuvert : Bool
  /-- Stimmzettel liegen ohne Wahlkuvert in der Karte (Z 5). -/
  stimmzettelOhneKuvert : Bool
  /-- Beschädigt, sodass ein missbräuchliches Entnehmen oder Zurücklegen nicht ausgeschlossen ist (Z 6). -/
  beschaedigt : Wertung

/-- Ist die Briefwahl nichtig (§ 56 Abs 4)? `rechtzeitig` wie in `rechtzeitigEingelangt`. Ein feststehender Mangel macht sie nichtig,
    auch wenn die Beschädigung offen ist.
    @key p56/abs4 -/
def nichtig (wahltag : Datum) (w : Wahlkarte) (rechtzeitig : Bool) : Option Wertung :=
  abInkraft2022 wahltag
    (if !w.erklaerungVomWahlberechtigten ∨ !rechtzeitig ∨ w.wahlkuverts ≠ 1 ∨ !w.richtigesKuvert ∨ w.stimmzettelOhneKuvert then .ja
     else w.beschaedigt)

/-- Eine vollständige Wahlkarte für Beispiele. -/
def musterKarte : Wahlkarte where
  erklaerungVomWahlberechtigten := true
  wahlkuverts := 1
  richtigesKuvert := true
  stimmzettelOhneKuvert := false
  beschaedigt := .nein

/-- Sprengel ab 25 Wahlberechtigten; 24 sind unzulässig. Verbotszone bis 100 m, 101 nicht. -/
theorem lwo_sprengel_und_zone :
    sprengelNichtZuKlein ⟨2030, 3, 3⟩ 24 false = some .nein ∧ sprengelNichtZuKlein ⟨2030, 3, 3⟩ 25 false = some .ja ∧
      sprengelNichtZuKlein ⟨2030, 3, 3⟩ 24 true = some .offen ∧
      verbotszoneZulaessig ⟨2030, 3, 3⟩ 100 = some true ∧ verbotszoneZulaessig ⟨2030, 3, 3⟩ 101 = some false ∧
      sprengelNichtZuKlein ⟨2019, 10, 23⟩ 25 false = none := by
  decide +kernel

/-- Wahlzeit: 8 bis 10 Uhr genügt, 8 bis 9:59 und 11 bis 12:01 Uhr nicht. -/
theorem lwo_wahlzeit_grenze :
    wahlzeitZulaessig ⟨2030, 3, 3⟩ 480 600 = some true ∧ wahlzeitZulaessig ⟨2030, 3, 3⟩ 480 599 = some false ∧
      wahlzeitZulaessig ⟨2030, 3, 3⟩ 600 720 = some true ∧ wahlzeitZulaessig ⟨2030, 3, 3⟩ 601 721 = some false ∧
      wahlzeitZulaessig ⟨2022, 3, 6⟩ 480 600 = none := by
  decide +kernel

/-- Wahlkarte: Wahltag 3. März 2030. Schriftlich bis 27. Februar, mündlich bis 1. März um 12 Uhr, telefonisch nie, ohne Grund nie. -/
theorem lwo_wahlkarte_antrag_grenze :
    antragZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 27⟩ 1439 .schriftlich true false = some true ∧
      antragZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 28⟩ 0 .schriftlich true false = some false ∧
      antragZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 28⟩ 0 .schriftlich true true = some true ∧
      antragZulaessig ⟨2030, 3, 3⟩ ⟨2030, 3, 1⟩ 720 .muendlich true false = some true ∧
      antragZulaessig ⟨2030, 3, 3⟩ ⟨2030, 3, 1⟩ 721 .muendlich true false = some false ∧
      antragZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 1⟩ 0 .telefonisch true true = some false ∧
      antragZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 1⟩ 0 .muendlich false true = some false ∧
      antragZulaessig ⟨2022, 3, 6⟩ ⟨2022, 2, 1⟩ 0 .schriftlich true false = none := by
  decide +kernel

/-- Briefwahl: bis 6:30 Uhr bei der Gemeinde oder bis zum Wahlschluss beim eigenen Sprengel; 6:31 bei der Gemeinde ist zu spät. -/
theorem lwo_briefwahl_frist_grenze :
    rechtzeitigEingelangt ⟨2030, 3, 3⟩ ⟨2030, 3, 3⟩ 390 .gemeinde 720 = some true ∧
      rechtzeitigEingelangt ⟨2030, 3, 3⟩ ⟨2030, 3, 3⟩ 391 .gemeinde 720 = some false ∧
      rechtzeitigEingelangt ⟨2030, 3, 3⟩ ⟨2030, 3, 2⟩ 1439 .gemeinde 720 = some true ∧
      rechtzeitigEingelangt ⟨2030, 3, 3⟩ ⟨2030, 3, 3⟩ 720 .eigenerSprengel 720 = some true ∧
      rechtzeitigEingelangt ⟨2030, 3, 3⟩ ⟨2030, 3, 3⟩ 721 .eigenerSprengel 720 = some false ∧
      rechtzeitigEingelangt ⟨2030, 3, 3⟩ ⟨2030, 3, 2⟩ 600 .eigenerSprengel 720 = none ∧
      rechtzeitigEingelangt ⟨2030, 3, 3⟩ ⟨2030, 3, 1⟩ 0 .andere 720 = some false := by
  decide +kernel

/-- Die Briefwahl ist ab der Neufassung nichtig (`ja`) genau dann, wenn einer der Mängel feststeht oder die Beschädigung bejaht wird. -/
theorem lwo_briefwahl_nichtig_gdw (t : Datum) (ht : Datum.lt t inkraft2022 = false) (w : Wahlkarte) (r : Bool) :
    nichtig t w r = some .ja ↔ w.erklaerungVomWahlberechtigten = false ∨ r = false ∨ w.wahlkuverts ≠ 1 ∨ w.richtigesKuvert = false ∨
      w.stimmzettelOhneKuvert = true ∨ w.beschaedigt = .ja := by
  unfold nichtig abInkraft2022
  rw [ht]
  simp only [Bool.false_eq_true, ↓reduceIte, Option.some.injEq]
  split
  · rename_i h
    simp at h
    simp
    rcases h with h | h | h | h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
  · rename_i h
    simp at h
    obtain ⟨h1, h2, h3, h4, h5⟩ := h
    simp [h1, h2, h3, h4, h5]

example : nichtig ⟨2030, 3, 3⟩ { musterKarte with wahlkuverts := 0 } true = some .ja :=
  (lwo_briefwahl_nichtig_gdw _ (by decide) _ _).2 (Or.inr (Or.inr (Or.inl (by decide))))

/-- Ein feststehender Mangel wirkt auch bei offener Beschädigung; ohne Mangel bleibt die Frage offen. -/
theorem lwo_briefwahl_beschaedigung_offen :
    nichtig ⟨2030, 3, 3⟩ { musterKarte with beschaedigt := .offen } true = some .offen ∧
      nichtig ⟨2030, 3, 3⟩ { musterKarte with wahlkuverts := 2, beschaedigt := .offen } true = some .ja ∧
      nichtig ⟨2030, 3, 3⟩ musterKarte true = some .nein ∧ nichtig ⟨2030, 3, 3⟩ musterKarte false = some .ja ∧
      nichtig ⟨2022, 3, 6⟩ musterKarte true = none := by
  decide +kernel

/-- Wahlkarte nur für Verhinderte, die Briefwahl wollen; wer es nicht will, hat keinen Anspruch. -/
theorem lwo_wahlkarte_anspruch :
    anspruchWahlkarte .ja true = .ja ∧ anspruchWahlkarte .ja false = .nein ∧ anspruchWahlkarte .offen true = .offen ∧
      begleitpersonZulaessig .ja true = .ja ∧ begleitpersonZulaessig .ja false = .nein ∧
      begleitpersonZulaessig .offen true = .offen ∧ duplikatZulaessig true = false := by
  decide

/-- Ausgewiesen (folgt unmittelbar aus der Definition): Ob die alte Karte abhanden gekommen ist, ändert nichts. -/
theorem lwo_duplikat_nie : duplikatZulaessig true = duplikatZulaessig false := rfl

/-- Übernahme durch Bevollmächtigte (zehn fremde), Strafrahmen (360 Euro), Auskunft (bis 29. Tag, 1. April 2030). -/
theorem lwo_wahlkarte_uebernahme_und_auskunft :
    bevollmaechtigteUebernahmeZulaessig ⟨2030, 3, 3⟩ true 10 = some true ∧
      bevollmaechtigteUebernahmeZulaessig ⟨2030, 3, 3⟩ true 11 = some false ∧
      bevollmaechtigteUebernahmeZulaessig ⟨2030, 3, 3⟩ false 1 = some false ∧
      behindertAngabeStrafeZulaessig 36000 7 = true ∧ behindertAngabeStrafeZulaessig 36001 0 = false ∧
      auskunftPflichtig ⟨2030, 3, 3⟩ ⟨2030, 4, 1⟩ true true = some true ∧
      auskunftPflichtig ⟨2030, 3, 3⟩ ⟨2030, 4, 2⟩ true true = some false ∧
      auskunftPflichtig ⟨2030, 3, 3⟩ ⟨2030, 4, 1⟩ false true = some false ∧
      festsetzungBis ⟨2030, 3, 3⟩ = ⟨2030, 2, 26⟩ := by
  decide +kernel

end AustrianLawLean.NOeLWO.Stimmabgabe
