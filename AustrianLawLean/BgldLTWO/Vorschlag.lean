import AustrianLawLean.Wahlen.Stichzeit

/-!
# Burgenländische Landtagswahlordnung 1995: Kreis- und Landeswahlvorschläge (§§ 35, 37 bis 41, 81 LTWO)

Fassung: RIS, Fassung vom 28. Dezember 2026, CC BY 4.0. Landtagswahlordnung 1995 (Gesetzesnummer `10000427`). Dokumentnummern:
§ 35 `LBG40026895`, § 37 `LBG40005293`, § 38 `LBG40024384`, § 39 `LBG40009976`, § 40 `LBG40024385`, § 41 `LBG40008299`,
§ 81 `LBG40026907`, § 88 `LBG40024405`.

Zitate:
* **§ 35 Abs 1 LTWO:** „Wahlwerbende Parteien haben ihren Wahlvorschlag für das erste Ermittlungsverfahren (Kreiswahlvorschlag)
  spätestens am 37. Tag vor dem Wahltag bis 13 Uhr der Kreiswahlbehörde vorzulegen.“
* **§ 35 Abs 2 LTWO:** „Der Kreiswahlvorschlag muß von wenigstens einem Mitglied des Landtages oder von fünfmal soviel Personen als im
  Wahlkreis Mandate zu vergeben sind (§ 3) unterstützt sein“
* **§ 35 Abs 6 Z 2 LTWO:** „die Wahlkreisliste, das ist ein Verzeichnis von höchstens doppelt so vielen Bewerbern, wie im Wahlkreis
  Abgeordnete zu wählen sind“
* **§ 35 Abs 9 LTWO:** „Ist dies der Fall, hat der Landeswahlleiter diesen Bewerber aufzufordern, spätestens am 29. Tag vor dem Wahltag zu
  erklären, für welchen Kreiswahlvorschlag er sich entscheidet.“
* **§ 37 Abs 1 LTWO:** „Wenn ein Kreiswahlvorschlag keinen zustellungsbevollmächtigten Vertreter anführt, so gilt der jeweils an erster
  Stelle des Kreiswahlvorschlages stehende Bewerber als zustellungsbevollmächtigter Vertreter der Partei.“
* **§ 38 Abs 2 LTWO:** „… daß er durch einen wesentlichen Irrtum oder durch arglistige Täuschung oder Drohung zur Unterstützung des
  Wahlvorschlages bestimmt worden ist, und die Zurückziehung der Unterstützungserklärung spätestens am 34. Tag vor dem Wahltag bis
  16 Uhr erfolgt ist.“
* **§ 38 Abs 3 LTWO:** „Weist ein Kreiswahlvorschlag nicht die erforderliche Zahl von Unterschriften (§ 35 Abs. 2) auf oder entspricht er
  nicht den in § 35 Abs. 6 geforderten Voraussetzungen, so ist er spätestens am 31. Tag vor dem Wahltag von der Kreiswahlbehörde
  zurückzuweisen.“
* **§ 39 LTWO:** „Die Ergänzungsvorschläge, die nur der Unterschrift des zustellungsbevollmächtigten Vertreters der Partei bedürfen, sowie
  die Erklärungen müssen jedoch spätestens am 30. Tag vor dem Wahltag bis 13 Uhr bei der Kreiswahlbehörde einlangen.“
* **§ 40 Abs 1 LTWO:** „Am 27. Tag vor dem Wahltag hat die Kreiswahlbehörde die Wahlvorschläge abzuschließen; falls eine Wahlkreisliste
  mehr als doppelt soviele Bewerber enthält, wie im Wahlkreis Abgeordnete zu wählen sind, sind die überzähligen Bewerber zu streichen“
* **§ 41 Abs 1 LTWO:** „Diese Erklärung muß jedoch spätestens am 27. Tag vor dem Wahltag bis 16 Uhr bei der Kreiswahlbehörde einlangen und
  von dem Mitglied des Landtages oder von mehr als der Hälfte der Wahlberechtigten, die seinerzeit den Wahlvorschlag unterstützt
  haben, gefertigt sein.“
* **§ 81 Abs 1 LTWO:** „Parteien, welche gemäß § 35 in einem Wahlkreis kandidieren, steht es frei, spätestens am 32. Tag vor dem Wahltag
  bis 13 Uhr bei der Landeswahlbehörde einen Landeswahlvorschlag einzubringen“
* **§ 81 Abs 2 Z 2 LTWO:** „Die Landesliste darf höchstens 36 Bewerber (Landeskandidaten) beinhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

`giltAb` ist der 3. September 2024 (§§ 35 und 81 in der Fassung LGBl. Nr. 53/2024, § 96 Abs 8). Wahltage davor sind nicht erfasst
(`offen`); frühere Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in den Rechtssätzen des RIS: VfGH und VwGH zu § 35, VfGH auch zu § 38: kein Treffer. Das sagt nur, dass diese Abfragen
nichts ergaben, nicht, dass es keine Entscheidung gibt.

## Befunde

* **Beim Wahltag 19. Jänner 2025 ist der 29. Tag davor ein Samstag (`erklaerungstag_samstag`):** Die Erklärung nach § 35 Abs 9 ist bis zum
  29. Tag vor dem Wahltag abzugeben; ob § 88 Abs 1 auf den folgenden Montag verschiebt, ist offen.
* **Unterstützung durch ein Landtagsmitglied ersetzt die Unterschriftenzahl (`mitglied_ersetzt`).**

## Annahmen (Lesarten)

(1) Zurückgerechnete Fristen: siehe `Wahlen.Stichzeit`. (2) Die Zahl der Mandate des Wahlkreises ist Eingabe (§ 3, siehe
`BgldLTWO.Mandate`). (3) „nicht mehr als fünf Buchstaben, die ein Wort ergeben können“: nur die Zahl der Buchstaben ist geprüft, ob sie ein
Wort ergeben können, nicht. (4) Fehlende Unterschrift eines Vertreters bei seinem Wechsel: entscheidend ist mehr als die Hälfte der Bewerber (§ 37 Abs 2).
(5) Bei zu langer Liste ordnet § 38 Abs 3 die Zurückweisung an, wenn die Voraussetzungen des § 35 Abs 6 fehlen, § 40 Abs 1 die Streichung
der Überzähligen; das Modell rechnet die Überlänge nach § 40 Abs 1, sie gehört nicht zu `angabenVollstaendig`. Ebenso heilt § 37 Abs 1
einen fehlenden Vertreter.

## Nicht modelliert

Das Muster der Unterstützungserklärung (Anlage 3), die Angaben je Bewerber, die Parteibezeichnung (§ 36), die
Strafregisterauskunft (§ 38 Abs 1), die Reihenfolge auf dem Stimmzettel (§ 40 Abs 2 und 3), die
Streichung von Bewerbern (§ 38 Abs 3 Satz 2), die Berechtigung zum Landeswahlvorschlag und seine Unterschrift (§ 81 Abs 1, hier nur die
Frist), § 81 Abs 3 und 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35, 37 bis 41, 81 LTWO Burgenland: Fristen, Unterstützungen, Listenlängen, Zurückziehung | `unterstuetzt_mono`, `erklaerungstag_samstag`

namespace AustrianLawLean.BgldLTWO.Vorschlag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Wahlen.Stichzeit

/-- Beginn der verwendeten Fassungen (LGBl. Nr. 53/2024). -/
def giltAb : Datum := ⟨2024, 9, 3⟩

/-- Offen für Wahltage vor `giltAb`. -/
def abGiltAb (wahltag : Datum) (w : Wertung) : Wertung := if Datum.lt wahltag giltAb then .offen else w

/-- Die Fristen der Wahlvorschläge. -/
inductive Frist where
  /-- § 35 Abs 1: Kreiswahlvorschlag, 37. Tag, 13 Uhr. -/
  | kreisvorschlag
  /-- § 38 Abs 2: Zurückziehen einer Unterstützung, 34. Tag, 16 Uhr. -/
  | unterstuetzungZurueck
  /-- § 38 Abs 4: Erklärung bei zwei Vorschlägen im selben Wahlkreis, 34. Tag. -/
  | erklaerungSelberKreis
  /-- § 81 Abs 1: Landeswahlvorschlag, 32. Tag, 13 Uhr. -/
  | landesvorschlag
  /-- § 39: Ergänzung oder fehlende Erklärung, 30. Tag, 13 Uhr. -/
  | ergaenzung
  /-- § 35 Abs 9: Erklärung bei mehreren Kreiswahlvorschlägen, 29. Tag. -/
  | erklaerungMehrereKreise
  /-- § 41 Abs 1 und 2: Zurückziehung des Vorschlags oder Verzicht aller Wahlwerber, 27. Tag, 16 Uhr. -/
  | zurueckziehung
  deriving DecidableEq, Repr

/-- Tage vor dem Wahltag je Frist. -/
def Frist.tage : Frist → Nat
  | .kreisvorschlag => 37
  | .unterstuetzungZurueck => 34
  | .erklaerungSelberKreis => 34
  | .landesvorschlag => 32
  | .ergaenzung => 30
  | .erklaerungMehrereKreise => 29
  | .zurueckziehung => 27

/-- Minute des Tages, bis zu der die Frist läuft; ohne Uhrzeit im Text der ganze Tag (1440). -/
def Frist.bisMinute : Frist → Nat
  | .kreisvorschlag => 780
  | .unterstuetzungZurueck => 960
  | .erklaerungSelberKreis => 1440
  | .landesvorschlag => 780
  | .ergaenzung => 780
  | .erklaerungMehrereKreise => 1440
  | .zurueckziehung => 960

/-- Ist der Eingang zur Frist `f` rechtzeitig (nach beiden Lesarten `ja`, nach keiner `nein`, sonst `offen`)? -/
def rechtzeitig (f : Frist) (wahltag : Datum) (eingang : Eingang) : Wertung :=
  abGiltAb wahltag (rueck (Datum.toTag wahltag) f.tage f.bisMinute eingang)

/-- § 35 Abs 2: unterstützt durch wenigstens ein Landtagsmitglied oder fünfmal so viele Wahlberechtigte wie Mandate im Wahlkreis.
    Jede Unterstützung zählt nur beim zuerst eingelangten Vorschlag (§ 38 Abs 1); die Zahlen sind die gültigen. `none` ohne Mandat im
    Wahlkreis. -/
def unterstuetzt (mandateKreis mitgliederLandtag wahlberechtigte : Nat) : Option Bool :=
  if mandateKreis = 0 then none
  else some (decide (1 ≤ mitgliederLandtag) || decide (5 * mandateKreis ≤ wahlberechtigte))

/-- § 35 Abs 3 bis 5: Darf die Gemeinde die Unterstützungserklärung bestätigen? Die Person ist am Stichtag in der Landes-Wählerevidenz und
    wahlberechtigt, erscheint persönlich, weist sich mit einem Lichtbildausweis aus, die Erklärung enthält Name, Geburtsdatum, Wohnadresse
    und Partei, die Unterschrift wird vor der Behörde geleistet, und für die Person wurde noch keine Bestätigung ausgestellt. -/
def unterstuetzungsBestaetigung (wahlberechtigtAmStichtag persoenlich lichtbildausweis angabenVollstaendig vorBehoerdeUnterschrieben
    schonBestaetigt : Bool) : Bool :=
  wahlberechtigtAmStichtag && persoenlich && lichtbildausweis && angabenVollstaendig && vorBehoerdeUnterschrieben && !schonBestaetigt

/-- § 35 Abs 6 Z 2: Die Wahlkreisliste hat höchstens doppelt so viele Bewerber wie Mandate. -/
def listeZulaessig (mandateKreis bewerber : Nat) : Bool := decide (bewerber ≤ 2 * mandateKreis)

/-- § 40 Abs 1: überzählige Bewerber werden gestrichen. -/
def listeNachStreichung (mandateKreis bewerber : Nat) : Nat := min bewerber (2 * mandateKreis)

/-- § 35 Abs 6 Z 1 und § 81 Abs 2 Z 1: Kurzbezeichnung aus nicht mehr als fünf Buchstaben. -/
def kurzbezeichnungLaengeZulaessig (buchstaben : Nat) : Bool := decide (buchstaben ≤ 5)

/-- § 81 Abs 2 Z 2: höchstens 36 Landeskandidaten. -/
def landeslisteZulaessig (bewerber : Nat) : Bool := decide (bewerber ≤ 36)

/-- § 37 Abs 1: ohne genannten Vertreter gilt der erste Bewerber. -/
def vertreter (genannt ersterBewerber : Nat) (benannt : Bool) : Nat := if benannt then genannt else ersterBewerber

/-- § 37 Abs 2: Die Partei ersetzt den Vertreter; es braucht die Unterschrift des letzten Vertreters oder, wenn er nicht zustimmt, die von
    mehr als der Hälfte der genannten Bewerber. -/
def vertreterwechselWirksam (letzterUnterschrieben : Bool) (unterschriftenBewerber bewerber : Nat) : Option Bool :=
  if bewerber < unterschriftenBewerber then none
  else some (letzterUnterschrieben || decide (bewerber < 2 * unterschriftenBewerber))

/-- § 38 Abs 3 Satz 1: Der Vorschlag ist nach § 38 Abs 3 zurückzuweisen, wenn die Unterstützung fehlt oder die Voraussetzungen des § 35 Abs 6 fehlen. `angabenVollstaendig` meint
    weder die Überlänge der Liste (§ 40 Abs 1) noch den Vertreter (§ 37 Abs 1), Lesart 5. `false` heißt nicht, dass der Vorschlag zuzulassen
    ist: Verspätung (§ 35 Abs 1) und „nicht eingebracht“ (§ 36 Abs 2) sind nicht erfasst. -/
def zurueckzuweisen (unterstuetzung angabenVollstaendig : Bool) : Bool := !unterstuetzung || !angabenVollstaendig

/-- § 38 Abs 2: Die Zurückziehung einer Unterstützungserklärung nach Einlangen des Kreiswahlvorschlages wird nur bei glaubhaftem wesentlichem Irrtum, Täuschung oder Drohung
    und bis zum 34. Tag, 16 Uhr, zur Kenntnis genommen. Zur Zurückziehung vor dem Einlangen sagt die Stelle nichts (`offen`). -/
def unterstuetzungsRueckzugWirksam (nachEinlangen : Bool) (willensmangelGlaubhaft : Wertung) (wahltag : Datum) (eingang : Eingang) :
    Wertung :=
  if nachEinlangen then willensmangelGlaubhaft.und (rechtzeitig .unterstuetzungZurueck wahltag eingang) else .offen

/-- § 41 Abs 1: Die Zurückziehung trägt die Unterschrift des Landtagsmitglieds oder die von mehr als der Hälfte der Unterstützer. -/
def zurueckziehungGefertigt (mitgliedUnterschrieben : Bool) (unterschriften unterstuetzer : Nat) : Option Bool :=
  if unterstuetzer < unterschriften then none
  else some (mitgliedUnterschrieben || decide (unterstuetzer < 2 * unterschriften))

/-- § 41: Der Kreiswahlvorschlag ist zurückgezogen (Abs 1: Erklärung, Abs 2: Verzicht sämtlicher Wahlwerber). -/
def zurueckgezogen (wahltag : Datum) (eingang : Eingang) (gefertigt alleVerzichtet : Bool) : Wertung :=
  (ofBool (gefertigt || alleVerzichtet)).und (rechtzeitig .zurueckziehung wahltag eingang)

/-! ## Sätze -/

/-- **Satz (Unterstützung, § 35 Abs 2):** Ein Landtagsmitglied genügt; mehr Unterstützungen schaden nie. -/
theorem unterstuetzt_mono (m l l' w w' : Nat) (hl : l ≤ l') (hw : w ≤ w') (h : unterstuetzt m l w = some true) :
    unterstuetzt m l' w' = some true := by
  unfold unterstuetzt at h ⊢
  by_cases hm : m = 0
  · simp [hm] at h
  · simp only [hm, ite_false, Option.some.injEq, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
    omega

/-- **Satz (Landtagsmitglied, § 35 Abs 2):** Es genügt ohne weitere Unterschriften, gleich wie viele Mandate der Wahlkreis hat. -/
theorem mitglied_ersetzt (m : Nat) (h : 0 < m) : unterstuetzt m 1 0 = some true := by
  have h0 : m ≠ 0 := by omega
  simp [unterstuetzt, h0]

/-- **Satz (Streichung, § 40 Abs 1):** Nach der Streichung ist jede Liste zulässig, und zulässige Listen bleiben unverändert. -/
theorem streichung_zulaessig (m b : Nat) :
    listeZulaessig m (listeNachStreichung m b) = true ∧ (listeZulaessig m b = true → listeNachStreichung m b = b) := by
  unfold listeZulaessig listeNachStreichung
  refine ⟨decide_eq_true (Nat.min_le_right b (2 * m)), fun h => ?_⟩
  exact Nat.min_eq_left (of_decide_eq_true h)

/-- **Satz (Grenzen):** fünf Unterschriften je Mandat, doppelte Liste, fünf Buchstaben, 36 Landeskandidaten, mehr als die Hälfte. -/
theorem grenzen_bgld_ltwo :
    unterstuetzt 5 0 24 = some false ∧ unterstuetzt 5 0 25 = some true ∧ unterstuetzt 5 1 0 = some true ∧ unterstuetzt 0 0 0 = none ∧
    listeZulaessig 5 10 = true ∧ listeZulaessig 5 11 = false ∧
    kurzbezeichnungLaengeZulaessig 5 = true ∧ kurzbezeichnungLaengeZulaessig 6 = false ∧
    landeslisteZulaessig 36 = true ∧ landeslisteZulaessig 37 = false ∧
    zurueckziehungGefertigt false 12 25 = some false ∧ zurueckziehungGefertigt false 13 25 = some true ∧
    zurueckziehungGefertigt false 26 25 = none ∧ vertreterwechselWirksam false 5 10 = some false ∧
    vertreterwechselWirksam false 6 10 = some true ∧ vertreterwechselWirksam false 11 10 = none := by
  decide

/-- **Satz (Frist Kreiswahlvorschlag, Wahl am 19. Jänner 2025):** 13. Dezember 2024 um 13 Uhr rechtzeitig, eine Minute danach nicht. -/
theorem kreisvorschlag_grenze :
    rechtzeitig .kreisvorschlag ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 13⟩, 780⟩ = .ja ∧
    rechtzeitig .kreisvorschlag ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 13⟩, 781⟩ = .nein := by
  decide +kernel

/-- **Satz (§ 35 Abs 9 am Samstag):** Am 29. Tag vor dem 19. Jänner 2025 (Samstag, 21. Dezember 2024) ist man rechtzeitig, am Sonntag
    und am Montag, 23., hängt es an der Lesart, am 24. (Dienstag) ist man verspätet. -/
theorem erklaerungstag_samstag :
    rechtzeitig .erklaerungMehrereKreise ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 21⟩, 1440⟩ = .ja ∧
    rechtzeitig .erklaerungMehrereKreise ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 22⟩, 0⟩ = .offen ∧
    rechtzeitig .erklaerungMehrereKreise ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 23⟩, 600⟩ = .offen ∧
    rechtzeitig .erklaerungMehrereKreise ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 24⟩, 0⟩ = .nein := by
  decide +kernel

/-! ## Beispiele (Nicht-Leerheit) -/

example : rechtzeitig .kreisvorschlag ⟨2024, 9, 2⟩ ⟨0, 0⟩ = .offen := by decide +kernel
example : zurueckzuweisen true true = false ∧ zurueckzuweisen false true = true ∧ zurueckzuweisen true false = true := by decide
example : vertreter 3 1 true = 3 ∧ vertreter 3 1 false = 1 := by decide
example : listeNachStreichung 5 12 = 10 := by decide

/-- § 35 Abs 4: Wer das Formular nur unterschrieben abgibt, ohne persönlich zu erscheinen, unterstützt nicht. -/
example : unterstuetzungsBestaetigung true true true true true false = true ∧
    unterstuetzungsBestaetigung true false true true false false = false ∧
    unterstuetzungsBestaetigung true true true true true true = false := by decide

/-- Zurückziehung am 23. Dezember 2024 (Montag, 27. Tag vor dem 19. Jänner 2025) um 16 Uhr. -/
example :
    zurueckgezogen ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 23⟩, 960⟩ true false = .ja ∧
    zurueckgezogen ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 23⟩, 961⟩ true false = .nein ∧
    zurueckgezogen ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 23⟩, 960⟩ false false = .nein := by
  decide +kernel

example : unterstuetzungsRueckzugWirksam true .offen ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 16⟩, 960⟩ = .offen ∧
    unterstuetzungsRueckzugWirksam true .ja ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 16⟩, 960⟩ = .ja ∧
    unterstuetzungsRueckzugWirksam true .ja ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 16⟩, 961⟩ = .nein ∧
    unterstuetzungsRueckzugWirksam false .nein ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 16⟩, 960⟩ = .offen := by
  decide +kernel

/-- Wahl am 19. Jänner 2025: Landeswahlvorschlag bis Mittwoch, 18. Dezember, 13 Uhr (§ 81 Abs 1); Ergänzung bis Freitag, 20., 13 Uhr
    (§ 39); Erklärung nach § 38 Abs 4 bis Montag, 16. -/
example :
    rechtzeitig .landesvorschlag ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 18⟩, 780⟩ = .ja ∧
    rechtzeitig .landesvorschlag ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 18⟩, 781⟩ = .nein ∧
    rechtzeitig .ergaenzung ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 20⟩, 780⟩ = .ja ∧
    rechtzeitig .ergaenzung ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 20⟩, 781⟩ = .nein ∧
    rechtzeitig .erklaerungSelberKreis ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 16⟩, 1440⟩ = .ja ∧
    rechtzeitig .erklaerungSelberKreis ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 17⟩, 0⟩ = .nein := by
  decide +kernel

/-- So viele Unterschriften wie Personen sind möglich; genau die Hälfte reicht ohne das Mitglied nicht. -/
example : vertreterwechselWirksam false 3 3 = some true ∧
    zurueckziehungGefertigt false 3 3 = some true ∧
    zurueckziehungGefertigt false 2 4 = some false := by decide +kernel

end AustrianLawLean.BgldLTWO.Vorschlag
