import AustrianLawLean.NOeLWO.Termine
import AustrianLawLean.NOeLWO.Ermittlung
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Landwirtschaftskammer-Wahlordnung 2018: Wahlvorschläge (§§ 28 bis 36 NÖ LWO 2018)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 31. Dezember 2026 (Gesamtfassung), CC BY 4.0.
NÖ Landwirtschaftskammer-Wahlordnung 2018 (Gesetzesnummer `20001219`): § 28 `LNO40063087`, § 29 `LNO40037522`, § 31 `LNO40063090`, § 32 `LNO40063091`,
§ 33 `LNO40063092`, § 34 `LNO40063093`, § 35 `LNO40063094`, § 36 `LNO40037529`, § 8 `LNO40041203`.

Zitate (wörtlich):
* **§ 8 Abs 4:** „Der Landeswahlleiter oder die Landeswahlleiterin kann auch eine Überschreitung der in den §§ 9, 10, 12, 32, 37, 45 und 79 festgesetzten Termine für zulässig erklären“
* **§ 28 Abs 1:** „spätestens am siebenundzwanzigsten Tag vor dem Wahltag bis 13 Uhr vorzulegen“
* **§ 28 Abs 2:** „muss von mindestens so vielen aktiv Wahlberechtigten des Wirkungsbereichs der betreffenden Bezirksbauernkammer unterschrieben sein, damit die halbe Wahlzahl der letzten Wahl erreicht ist. Es sind jedoch nicht mehr als 40 Unterschriften erforderlich.“ Und: „muss von wenigstens 40 aktiv Wahlberechtigten unterschrieben sein.“ Und: „Keiner Unterstützungserklärung bedürfen Wahlvorschläge von Wahlparteien, die in der Vollversammlung vertreten sind.“
* **§ 28 Abs 2 (Zurückziehung):** „es sei denn, dass der Bezirks- bzw. Landeswahlbehörde glaubhaft gemacht wird, dass ein Unterzeichner oder eine Unterzeichnerin des Wahlvorschlages durch einen wesentlichen Irrtum oder durch arglistige Täuschung oder Drohung zur Leistung der Unterschrift bestimmt worden ist und die Zurückziehung der Unterschrift spätestens am dreiundzwanzigsten Tag vor dem Wahltag erfolgt ist“
* **§ 28 Abs 3 Z 2:** „ein Verzeichnis von höchstens doppelt so vielen Bewerbern oder Bewerberinnen als Mitglieder“
* **§ 31 Abs 2:** „Ein Wahlvorschlag gilt als nicht eingebracht, wenn er“ … „verspätet vorgelegt wurde“, „keine Bewerber oder Bewerberinnen“, „keine einzige Zustimmung zur Aufnahme in den Wahlvorschlag enthält“, „nicht die erforderliche Zahl von Unterschriften aufweist“
* **§ 31 Abs 3:** „zur Behebung der Mängel innerhalb einer Frist von drei Tagen zurückzustellen“
* **§ 32 Abs 1:** „müssen spätestens am dreiundzwanzigsten Tag vor dem Wahltag bei der Wahlbehörde einlangen“
* **§ 32 Abs 2:** „Wenn alle Bewerber oder Bewerberinnen verzichten, ist die Ergänzung der Parteiliste unzulässig.“
* **§ 33:** „binnen acht Tagen, spätestens jedoch am dreiundzwanzigsten Tag vor dem Wahltag zu erklären“
* **§ 34 Abs 1:** „Frühestens am neunzehnten, spätestens am achtzehnten Tag vor dem Wahltag hat die Wahlbehörde die Wahlvorschläge abzuschließen“
* **§ 35 Abs 1:** „spätestens am dreiundzwanzigsten Tag vor dem Wahltag bei der Wahlbehörde einlangen und von mindestens der Hälfte der Wahlberechtigten unterfertigt sein, die seinerzeit den Wahlvorschlag unterzeichnet haben“

## Geltungsbeginn

Die §§ 28 und 31 bis 35 sind in der Fassung seit dem 8. November 2022 modelliert. `vorlageBis`, `vorlageRechtzeitig`, `unterschriftZurueckziehbar`, `behebungBis`,
`ergaenzungZulaessig`, `entscheidungsErklaerungBis`, `abschlussImFenster` und `zurueckgezogen` geben für einen Wahltag davor `none`;
die übrigen (Unterschriftenzahl, Listenlänge, Aufnahme, Nichteinbringung) nehmen keinen Wahltag und rechnen nach dieser Fassung.

Fristen, die im Frühjahr 2020 liefen (COVID-19), werden nicht beurteilt: Die oben genannten Funktionen mit Wahltag geben für diese Wahlen
`none`.

Frühere Fassungen (24. Oktober 2019 bis 7. November 2022, im RIS gelesen am 31. Dezember 2026: §§ 28 `LNO40037521`, 31 bis 35 `LNO40037524`
bis `LNO40037528`): Vorlage bis zum 20. statt 27. Tag, Zurückziehung einer Unterschrift, Ergänzung und Zurücknahme bis zum 16. statt 23. Tag,
Abschluss am 13. oder 12. statt 19. oder 18. Tag. Unterschriftenzahl, Listenlänge, Zustimmung und die vier Gründe des § 31 Abs 2 waren
gleich.

## Befunde

* **Das Unterschriftenminimum im Bezirk (`lwo_unterschriften_bezirk`, `lwo_unterschriften_hoechstens_vierzig`):** Es richtet sich
  nach der halben Wahlzahl der letzten Wahl, aufgerundet, und ist nie höher als 40.
* **Zwei Arten von Mängeln (`lwo_nicht_eingebracht_vor_behebung`):** Verspätung, keine Bewerber, keine einzige Zustimmung, zu wenige
  Unterschriften (§ 31 Abs 2) und eine verwechselbare Namensliste ohne Ersatz (§ 29 Abs 3) lassen den Vorschlag als nicht eingebracht
  gelten. Andere Mängel sind zur Behebung binnen drei Tagen zurückzustellen; nicht wählbare Bewerber und solche ohne schriftliche
  Erklärung werden dagegen ohne Mängelbehebung gestrichen (§ 31 Abs 3 und 4).
* **Liste höchstens doppelt so lang wie die Mitgliederzahl (`lwo_liste_grenze`).**

## Annahmen (Lesarten)

(1) „bis 13 Uhr“ umfasst 13:00 Uhr selbst, keine Minute danach. (2) „damit die halbe Wahlzahl … erreicht ist“: die kleinste
ganze Zahl von Unterschriften, die mindestens die halbe Wahlzahl ist. (3) „eine genügende Zahl“ wählbarer Bewerber in § 36:
mindestens so viele, wie Sitze zu vergeben sind. (4) „mindestens der Hälfte“: `2 · Zahl ≥ Zahl der Unterzeichner`.

## Nicht modelliert

§ 28 Abs 3 Z 1 und 3 sowie Abs 5 und 6 (Inhalt und Form), § 29 (unterscheidende Parteibezeichnung), § 30 (zustellungsbevollmächtigte
Vertretung), § 31 Abs 1 und 4 (Prüfung, Streichung nicht Wählbarer), § 34 Abs 2 bis 6 (Reihenfolge und Veröffentlichung), § 36 Abs 2
ist wie Abs 1 (nur ein Landeswahlvorschlag, gleiche Funktion). Wählbarkeit und Wahlberechtigung sind Eingaben.

@nicht-modelliert p28/abs1/satz2: Vermerk von Datum und Uhrzeit
@nicht-modelliert p28/abs2/satz4: Angaben der Unterzeichnenden
@nicht-modelliert p28/abs3/satz1: Einleitungssatz
@nicht-modelliert p28/abs3/z1: Inhalt des Wahlvorschlags
@nicht-modelliert p28/abs3/z3: Inhalt des Wahlvorschlags
@nicht-modelliert p28/abs4/satz2: Anschluss der Zustimmungserklärung, keine genannte Rechtsfolge
@nicht-modelliert p28/abs4/satz5: sinngemäße Anwendung auf die Unterzeichnenden
@nicht-modelliert p33/t1/satz2: Streichung auf den übrigen Wahlvorschlägen
@nicht-modelliert p33/t1/satz3: Verbleib auf dem zuerst eingelangten Vorschlag ohne Erklärung
@nicht-modelliert p28/abs5: Form als Urkunde
@nicht-modelliert p28/abs6: Weiterleitung zwischen Behörden
@nicht-modelliert p29/abs1: unterscheidende Parteibezeichnung, Wertung der Behörde
@nicht-modelliert p29/abs2: Benennung von Namenslisten
@nicht-modelliert p29/abs4: Vorrang der früher eingebrachten Bezeichnung
@nicht-modelliert p31/abs1: Prüfungsauftrag
@nicht-modelliert p31/abs3/satz2: Vorgehen der Behörde nach ungenützter Frist
@nicht-modelliert p31/abs4: Streichung nicht wählbarer Bewerber; Wählbarkeit bestimmt ein anderes Gesetz

@nicht-modelliert p34/abs2: Reihung der Parteien in der Veröffentlichung
@nicht-modelliert p34/abs3: Reihung der übrigen Parteien, Los
@nicht-modelliert p34/abs4: Listennummern
@nicht-modelliert p34/abs5: Form und Inhalt der Veröffentlichung
@nicht-modelliert p34/abs6: Gestaltung des Drucks
@nicht-modelliert p36/abs1/satz2: Verweis auf Niederschrift und Verlautbarung
@nicht-modelliert p36/abs2/satz2: Erklärung der Gewählten durch die Behörde

@nicht-modelliert p8/abs1: Einrichtung der Landeswahlbehörde
@nicht-modelliert p8/abs2: Zusammensetzung
@nicht-modelliert p8/abs3: Aufsichtsrecht

## Rechtsprechung

Im RIS (Website) gesucht am 31. Dezember 2026: Die Normsuche ‚LWKWO NÖ 2018‘ bei VfGH, VwGH und LVwG ergab keinen Treffer. Die Suche nach
Wörtern fand VfGH 23. 9. 2025, WI2/2025 (Wahlanfechtung mangels bestimmten Begehrens zurückgewiesen, keine Aussage zu den modellierten
Regeln) und LVwG NÖ 16. 1. 2015, LVwG-W-11/001-2015 (zur früheren Wahlordnung LGBl. 6050). WI-4/70 und WI-9/70 (1970) sind nicht gelesen.
Suchanfragen: `reviews/2026-12-31-noe-lwo-wahlrecht-wahlkarte.md`.
-/

-- Modultabelle: §§ 28 bis 36 NÖ LWO 2018: Einreichung, Unterschriften, Mängel, Zurückziehung | `lwo_unterschriften_hoechstens_vierzig`, `lwo_vorschlag_einreichfrist_grenze`, `lwo_nicht_eingebracht_vor_behebung`

namespace AustrianLawLean.NOeLWO.Vorschlag

open AustrianLawLean.Grundlagen AustrianLawLean.NOeLWO
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Ebene des Wahlvorschlags. -/
inductive Ebene where
  | bezirk
  | land
  deriving DecidableEq, Repr

/-- Letzter Tag der Vorlage (§ 28 Abs 1: 27. Tag vor dem Wahltag). -/
def vorlageBis (wahltag : Datum) : Option Datum := abInkraft2022 wahltag (vorWahltag wahltag 27)

/-- Ist der Vorschlag rechtzeitig (§ 28 Abs 1: bis 13 Uhr)? `minute` zählt ab Mitternacht.
    @key p28/abs1/satz1 -/
def vorlageRechtzeitig (wahltag tag : Datum) (minute : Nat) : Option Bool :=
  abInkraft2022 wahltag (Datum.lt tag (vorWahltag wahltag 27) || (tag == vorWahltag wahltag 27 && minute ≤ 780))

/-- Aufgerundete halbe Wahlzahl `w = z / n` der letzten Wahl (Lesart 2). -/
def halbeWahlzahl (w : AustrianLawLean.NOeLWO.Ermittlung.Bruch) : Nat := (w.1 + 2 * w.2 - 1) / (2 * w.2)

/-- Erforderliche Unterschriften (§ 28 Abs 2): 0 für Wahlparteien, die in der Vollversammlung vertreten sind; im Bezirk die halbe Wahlzahl
    der letzten Wahl, höchstens 40; im Land 40.
    @key p28/abs2/satz1
    @key p28/abs2/satz2
    @key p28/abs2/satz3
    @key p28/abs2/satz6 -/
def unterschriftenErforderlich (ebene : Ebene) (inVollversammlung : Bool) (letzteWahlzahl : AustrianLawLean.NOeLWO.Ermittlung.Bruch) : Nat :=
  if inVollversammlung then 0
  else match ebene with
    | .land => 40
    | .bezirk => min (halbeWahlzahl letzteWahlzahl) 40

/-- Kann eine Unterschrift noch zurückgezogen werden (§ 28 Abs 2 Satz 5)? Nur bei glaubhaft gemachtem Irrtum, Täuschung oder
    Drohung und bis zum 23. Tag vor dem Wahltag.
    @key p28/abs2/satz5 -/
def unterschriftZurueckziehbar (wahltag einlangen : Datum) (glaubhaft : Wertung) : Option Wertung :=
  abInkraft2022 wahltag (if rechtzeitig (vorWahltag wahltag 23) einlangen then glaubhaft else .nein)

/-- Höchstzahl der Bewerber auf der Liste (§ 28 Abs 3 Z 2).
    @key p28/abs3/z2 -/
def listeHoechstens (mitglieder : Nat) : Nat := 2 * mitglieder

/-- Ist der Bewerber aufnehmbar (§ 28 Abs 4): schriftliche Zustimmung und Eintragung in dem Wählerverzeichnis, das die Ebene verlangt?
    `imVerlangtenVerzeichnis` ist beim Landeswahlvorschlag die Eintragung in einem Wählerverzeichnis einer Gemeinde, beim
    Bezirkswahlvorschlag die Eintragung in einem solchen im Wirkungsbereich der betreffenden Bezirksbauernkammer.
    @key p28/abs4/satz1
    @key p28/abs4/satz3
    @key p28/abs4/satz4 -/
def bewerberAufnehmbar (zustimmungSchriftlich imVerlangtenVerzeichnis : Bool) : Bool :=
  zustimmungSchriftlich && imVerlangtenVerzeichnis

/-- Die Mängel, bei denen der Vorschlag als nicht eingebracht gilt (§ 31 Abs 2). -/
structure Vorschlag where
  /-- Verspätet vorgelegt (`vorlageRechtzeitig`). -/
  verspaetet : Bool
  /-- Zahl der Bewerber. -/
  bewerber : Nat
  /-- Zahl der Zustimmungen. -/
  zustimmungen : Nat
  /-- Gültige Unterschriften. -/
  unterschriften : Nat
  /-- Namensliste, deren Listenführer mit einem anderen verwechselbar ist, und kein anderer wurde benannt (§ 29 Abs 3). -/
  namenslisteOhneErsatz : Bool

/-- Gilt der Vorschlag als nicht eingebracht (§ 31 Abs 2 und § 29 Abs 3)?
    @key p31/abs2
    @key p29/abs3 -/
def nichtEingebracht (v : Vorschlag) (erforderlich : Nat) : Bool :=
  v.verspaetet || v.bewerber == 0 || v.zustimmungen == 0 || v.unterschriften < erforderlich ||
    v.namenslisteOhneErsatz

/-- Frist zur Mängelbehebung (§ 31 Abs 3: drei Tage ab Zurückstellung).
    @key p31/abs3/satz1 -/
def behebungBis (wahltag zurueckgestellt : Datum) : Option Datum := abInkraft2022 wahltag (nachTag zurueckgestellt 3)

/-- Ergänzungsvorschlag (§ 32): nur bei einem Anlass (Verzicht, Tod, Verlust der Wählbarkeit, Streichung), nicht, wenn alle Bewerber
    verzichten, mit Unterschrift der zustellungsbevollmächtigten Vertretung und bis zum 23. Tag vor dem Wahltag. Hat der Landeswahlleiter
    eine Überschreitung für zulässig erklärt (§ 8 Abs 4), bleibt offen, ob sie andere Termine beeinträchtigt, solange noch nicht
    abzuschließen war (18. Tag vor dem Wahltag); danach nein (§ 34 Abs 1).
    @key p32/abs1
    @key p32/abs2
    @key p8/abs4 -/
def ergaenzungZulaessig (wahltag einlangen : Datum) (anlass alleVerzichten unterschrieben ueberschreitungZugelassen : Bool) :
    Option Wertung :=
  abInkraft2022 wahltag
    (if !(anlass && !alleVerzichten && unterschrieben) then .nein
     else if rechtzeitig (vorWahltag wahltag 23) einlangen then .ja
     else if ueberschreitungZugelassen && rechtzeitig (vorWahltag wahltag 18) einlangen then .offen
     else .nein)

/-- Letzter Tag der Erklärung bei mehrfacher Bewerbung (§ 33: acht Tage ab Aufforderung, spätestens am 23. Tag vor dem Wahltag). Ergeht die
    Aufforderung erst nach diesem Tag, gibt es kein Ende (`none`).
    @key p33/t1/satz1 -/
def entscheidungsErklaerungBis (wahltag aufforderung : Datum) : Option Datum :=
  if Datum.lt (vorWahltag wahltag 23) aufforderung then none
  else abInkraft2022 wahltag
    (let acht := nachTag aufforderung 8
     let grenze := vorWahltag wahltag 23
     if Datum.lt acht grenze then acht else grenze)

/-- Darf am Tag `tag` abgeschlossen werden (§ 34 Abs 1: frühestens am 19., spätestens am 18. Tag vor dem Wahltag)?
    Nur das Zeitfenster; das Streichen überzähliger Bewerber und die Veröffentlichung im selben Satz bildet das Modell nicht ab.
    @key p34/abs1 -/
def abschlussImFenster (wahltag tag : Datum) : Option Bool :=
  abInkraft2022 wahltag (Datum.le (vorWahltag wahltag 19) tag && Datum.le tag (vorWahltag wahltag 18))

/-- Zurückziehung des Vorschlags (§ 35 Abs 1): schriftlich, bis zum 23. Tag vor dem Wahltag, unterfertigt von mindestens der Hälfte der
    ursprünglichen Unterzeichner; nach Abs 2 gilt er auch als zurückgezogen, wenn alle Bewerber schriftlich verzichtet haben. Für
    Vorschläge ohne Unterzeichner (vertretene Parteien, § 28 Abs 2) sagt der Text nicht, wer unterfertigt: `offen`.
    `unterfertigt` zählt nur ursprüngliche Unterzeichner; mehr Unterfertigte als Unterzeichner ist eine unmögliche Eingabe (`none`).
    @key p35/abs1
    @key p35/abs2 -/
def zurueckgezogen (wahltag einlangen : Datum) (schriftlich alleBewerberVerzichtet : Bool) (unterzeichner unterfertigt : Nat) :
    Option Wertung :=
  if 0 < unterzeichner ∧ unterzeichner < unterfertigt then none
  else abInkraft2022 wahltag
    (if !(rechtzeitig (vorWahltag wahltag 23) einlangen && schriftlich) then .nein
     else if alleBewerberVerzichtet then .ja
     else if unterzeichner = 0 then .offen
     else if unterzeichner ≤ 2 * unterfertigt then .ja
     else .nein)

/-- § 36: Gibt es nur einen Vorschlag mit genügend wählbaren Bewerbern (Lesart 3), entfällt das weitere Wahlverfahren.
    @key p36/abs1/satz1
    @key p36/abs2/satz1 -/
def verfahrenEntfaellt (zahlDerVorschlaege waehlbareBewerber sitze : Nat) : Bool :=
  zahlDerVorschlaege == 1 && decide (sitze ≤ waehlbareBewerber)

/-- Das Unterschriftenminimum ist nie höher als 40. -/
theorem lwo_unterschriften_hoechstens_vierzig (e : Ebene) (v : Bool) (w : AustrianLawLean.NOeLWO.Ermittlung.Bruch) :
    unterschriftenErforderlich e v w ≤ 40 := by
  unfold unterschriftenErforderlich
  split
  · omega
  · cases e
    · exact Nat.min_le_right _ _
    · exact Nat.le_refl _

example : unterschriftenErforderlich .bezirk false (1000, 3) ≤ 40 := lwo_unterschriften_hoechstens_vierzig _ _ _

/-- Beispiel: Die letzte Wahlzahl 50 (als Bruch 100/2) verlangt 25 Unterschriften; 51 verlangt 26 (aufgerundet); bei 100 sind es 40
    statt 50; in der Vollversammlung vertretene Parteien brauchen keine. -/
theorem lwo_unterschriften_bezirk :
    unterschriftenErforderlich .bezirk false (100, 2) = 25 ∧ unterschriftenErforderlich .bezirk false (51, 1) = 26 ∧
      unterschriftenErforderlich .bezirk false (100, 1) = 40 ∧ unterschriftenErforderlich .land false (1, 1) = 40 ∧
      unterschriftenErforderlich .bezirk true (100, 1) = 0 := by
  decide

/-- Grenze der Vorlage: Wahltag 3. März 2030, 27 Tage davor ist der 4. Februar; 13:00 Uhr ja, 13:01 Uhr und der 5. Februar nein. -/
theorem lwo_vorschlag_einreichfrist_grenze :
    vorlageRechtzeitig ⟨2030, 3, 3⟩ ⟨2030, 2, 4⟩ 780 = some true ∧
      vorlageRechtzeitig ⟨2030, 3, 3⟩ ⟨2030, 2, 4⟩ 781 = some false ∧
      vorlageRechtzeitig ⟨2030, 3, 3⟩ ⟨2030, 2, 3⟩ 1439 = some true ∧
      vorlageRechtzeitig ⟨2030, 3, 3⟩ ⟨2030, 2, 5⟩ 0 = some false ∧
      vorlageRechtzeitig ⟨2022, 3, 6⟩ ⟨2022, 2, 1⟩ 0 = none := by
  decide +kernel

/-- Ein rechtzeitiger Vorschlag mit Bewerbern, Zustimmung und genügend Unterschriften gilt als eingebracht; jeder der fünf Gründe
    (§ 31 Abs 2, § 29 Abs 3) allein nimmt ihn heraus. -/
theorem lwo_nicht_eingebracht_vor_behebung :
    nichtEingebracht ⟨false, 3, 1, 40, false⟩ 40 = false ∧ nichtEingebracht ⟨true, 3, 1, 40, false⟩ 40 = true ∧
      nichtEingebracht ⟨false, 0, 1, 40, false⟩ 40 = true ∧ nichtEingebracht ⟨false, 3, 0, 40, false⟩ 40 = true ∧
      nichtEingebracht ⟨false, 3, 1, 39, false⟩ 40 = true ∧ nichtEingebracht ⟨false, 3, 1, 40, true⟩ 40 = true := by
  decide

/-- Die Liste darf doppelt so viele Bewerber wie Sitze haben; bei 15 Sitzen 30. -/
theorem lwo_liste_grenze : listeHoechstens 15 = 30 ∧ listeHoechstens 36 = 72 := by
  decide

/-- Unterschrift zurückziehen: nur bis zum 23. Tag (8. Februar 2030) und nur mit glaubhaft gemachtem Grund. -/
theorem lwo_unterschrift_zurueckziehen :
    unterschriftZurueckziehbar ⟨2030, 3, 3⟩ ⟨2030, 2, 8⟩ .ja = some .ja ∧
      unterschriftZurueckziehbar ⟨2030, 3, 3⟩ ⟨2030, 2, 9⟩ .ja = some .nein ∧
      unterschriftZurueckziehbar ⟨2030, 3, 3⟩ ⟨2030, 2, 8⟩ .nein = some .nein := by
  decide +kernel

/-- Die Erklärung bei doppelter Bewerbung endet acht Tage nach der Aufforderung, spätestens am 8. Februar 2030. -/
theorem lwo_erklaerung_grenze :
    entscheidungsErklaerungBis ⟨2030, 3, 3⟩ ⟨2030, 1, 20⟩ = some ⟨2030, 1, 28⟩ ∧
      entscheidungsErklaerungBis ⟨2030, 3, 3⟩ ⟨2030, 2, 5⟩ = some ⟨2030, 2, 8⟩ ∧
      entscheidungsErklaerungBis ⟨2030, 3, 3⟩ ⟨2030, 2, 10⟩ = none := by
  decide +kernel

/-- Abschluss nur am 19. oder 18. Tag vor dem Wahltag (12. und 13. Februar 2030). -/
theorem lwo_abschluss_fenster :
    abschlussImFenster ⟨2030, 3, 3⟩ ⟨2030, 2, 11⟩ = some false ∧ abschlussImFenster ⟨2030, 3, 3⟩ ⟨2030, 2, 12⟩ = some true ∧
      abschlussImFenster ⟨2030, 3, 3⟩ ⟨2030, 2, 13⟩ = some true ∧ abschlussImFenster ⟨2030, 3, 3⟩ ⟨2030, 2, 14⟩ = some false := by
  decide +kernel

/-- Zurückziehung: die Hälfte der Unterzeichner genügt (20 von 40, nicht 19), auch ein Verzicht aller Bewerber; zu spät oder nicht
    schriftlich nie; ohne Unterzeichner offen. -/
theorem lwo_zurueckziehen_grenze :
    zurueckgezogen ⟨2030, 3, 3⟩ ⟨2030, 2, 8⟩ true false 40 20 = some .ja ∧
      zurueckgezogen ⟨2030, 3, 3⟩ ⟨2030, 2, 8⟩ true false 40 19 = some .nein ∧
      zurueckgezogen ⟨2030, 3, 3⟩ ⟨2030, 2, 8⟩ true true 40 0 = some .ja ∧
      zurueckgezogen ⟨2030, 3, 3⟩ ⟨2030, 2, 9⟩ true true 40 40 = some .nein ∧
      zurueckgezogen ⟨2030, 3, 3⟩ ⟨2030, 2, 8⟩ false false 40 40 = some .nein ∧
      zurueckgezogen ⟨2030, 3, 3⟩ ⟨2030, 2, 8⟩ true false 0 0 = some .offen ∧
      zurueckgezogen ⟨2030, 3, 3⟩ ⟨2030, 2, 8⟩ true false 10 20 = none := by
  decide +kernel

/-- Ergänzung: bis zum 23. Tag (8. Februar 2030), nicht wenn alle Bewerber verzichten, nur mit Anlass und Unterschrift; später nur offen,
    wenn die Überschreitung zugelassen ist, und nach dem 18. Tag (13. Februar) nie. -/
theorem lwo_ergaenzung_grenze :
    ergaenzungZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 8⟩ true false true false = some .ja ∧
      ergaenzungZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 9⟩ true false true false = some .nein ∧
      ergaenzungZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 13⟩ true false true true = some .offen ∧
      ergaenzungZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 14⟩ true false true true = some .nein ∧
      ergaenzungZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 8⟩ true true true false = some .nein ∧
      ergaenzungZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 8⟩ false false true false = some .nein ∧
      ergaenzungZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 8⟩ true false false false = some .nein := by
  decide +kernel

/-- Behebung der Mängel: drei Tage nach der Zurückstellung. Verfahren entfällt nur bei genau einem Vorschlag mit genug Bewerbern. -/
theorem lwo_behebung_und_entfall :
    behebungBis ⟨2030, 3, 3⟩ ⟨2030, 2, 5⟩ = some ⟨2030, 2, 8⟩ ∧ verfahrenEntfaellt 1 15 15 = true ∧
      verfahrenEntfaellt 1 14 15 = false ∧ verfahrenEntfaellt 2 15 15 = false ∧
      bewerberAufnehmbar true true = true ∧ bewerberAufnehmbar true false = false ∧ bewerberAufnehmbar false true = false := by
  decide +kernel

end AustrianLawLean.NOeLWO.Vorschlag
