import AustrianLawLean.AktG.Glaeubiger226
import AustrianLawLean.SpaltG.Vorbereitung

/-!
# Spaltung: Schutz der Gläubiger (§ 15 SpaltG)

Fassung: RIS, Bundesgesetz über die Spaltung von Kapitalgesellschaften (Gesetzesnummer `10003416`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 15 (`NOR40248523`), § 19 (`NOR40248524`).

* **Für alte Schulden haften alle.** Die Gesellschaft, die eine Schuld nach dem Plan übernimmt, haftet voll. Die anderen haften mit, aber nur bis zum Wert ihres eigenen Vermögens nach Abzug der Schulden.
* **Wer schon gezahlt hat,** haftet um diesen Betrag weniger.
* **Sicherheit** kann verlangen, wer sich in sechs Monaten meldet und zeigt, dass seine Forderung durch die Spaltung gefährdet ist.
* **Klagt er sie in dieser Zeit ein,** haften alle unbeschränkt, bis er die Sicherheit bekommt oder den Prozess verliert.

Zum Vergleich mit früher dient § 15 (`NOR40130172`), in Geltung von August 2011 bis November 2022: Damals liefen die sechs Monate ab der Veröffentlichung der Eintragung.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 1 bis 19 SpaltG (Justiz, VwGH, VfGH), gelesen als Rechtssätze.

* **OGH RS0118145 und RS0118144** (5 Ob 182/03f): Erfasst sind alle Forderungen, deren Ursache vor dem Tag der Eintragung liegt, auch aus laufenden Verträgen. Dort endet die Mithaftung nach fünf Jahren (`mithaftungLaufend`).
* **OGH RS0130864** (1 Ob 93/16g, zu einer Spaltung zur Aufnahme): Anleihen kann die Gesellschaft bei der Spaltung nicht einfach auszahlen; sie muss gleichwertige Rechte geben (`abgelten`).
* **OLG Linz RL0000066** (6 R 208/06k, 20. Dezember 2006): Ist die Gesellschaft, der die Schuld zugeordnet ist, in Konkurs, übt »der Masseverwalter die den Gläubigern aus § 15 Abs 1 SpaltG zustehenden Rechte« aus. Das steht nicht im Gesetz, das Gericht leitet es aus einer Analogie ab. Wie viel die anderen schulden (`haftung`), ändert sich nicht.
* **OLG Wien RW0000352** (4 R 108/06s, 5. Juli 2006): Hat die übertragende Gesellschaft im Vertrag ein Schiedsgericht vereinbart, kann sie sich auch darauf berufen, wenn sie nur nach § 15 mithaftet.
* **VwGH 2005/13/0135** (4. Juni 2008): Die Haftung nach § 15 Abs 1 ist »im Rechtsweg und nicht mit Haftungsbescheid geltend zu machen«. Auch das Finanzamt muss also klagen.

**Materialien** (1252 BlgNR XXIV. GP, Erläuterungen zu BGBl. I Nr. 53/2011): Seit 2011 muss der Gläubiger klagen, damit alle unbeschränkt haften. Das soll ihn ‚von einem vorschnellen (und letztlich unberechtigten) Verlangen auf Sicherheitsleistung‘ abhalten.

## Befunde

* **Ein Brief genügt nicht** (`spaltg_unbeschraenkt`): Die Meldung wahrt das Recht auf Sicherheit. Unbeschränkt haften alle erst, wenn der Gläubiger klagt, und nur, wenn er es in den sechs Monaten tut.
* **Eine Gesellschaft ohne Vermögen haftet für fremde Schulden nicht** (`spaltg_haftung_ohne_vermoegen`): Übersteigen ihre Schulden das zugeteilte Vermögen, ist die Grenze null.

## Spannungen

### Der OGH begrenzt die Haftung für laufende Verträge auf fünf Jahre
**Art:** Analogie

**Wortlaut:** § 15 Abs 1 SpaltG begrenzt die Mithaftung nur im Betrag, „bis zur Höhe des ihnen jeweils zugeordneten Nettoaktivvermögens“ (`NOR40248523`). Eine zeitliche Grenze nennt er nicht.

**Rechtsprechung:** OGH RS0118145 (5 Ob 182/03f), 26. August 2003: Die Haftung ist »nicht nur betraglich, sondern auch wie beim Ausscheiden eines Personengesellschafters zeitlich zu begrenzen«, mit einer Frist von fünf Jahren. Hat der Gläubiger vorgeleistet, gilt die Grenze nicht.

**Modell:** `mithaftungLaufend` fragt nach der Sicht. Den Unterschied zeigt `spaltg_laufender_vertrag`.

### Wertpapiere darf die Gesellschaft nicht einfach auszahlen
**Art:** Unionsrecht

**Wortlaut:** § 15 Abs 5 SpaltG lässt der Gesellschaft bei Schuldverschreibungen und Genussrechten die Wahl, gleichwertige Rechte zu gewähren „oder die Änderung der Rechte oder das Recht selbst angemessen abzugelten“ (`NOR40248523`).

**Rechtsprechung:** OGH RS0130864 (1 Ob 93/16g), 21. Juni 2016: Bei Wertpapieren im Sinn der Spaltungsrichtlinie besteht »jedenfalls ein Kündigungsrecht des Emittenten nicht«; »die Gewährung gleichwertiger Rechte hat Vorrang«.

**Modell:** `abgelten` fragt nach der Sicht. Den Unterschied zeigt `spaltg_anleihe`.

## Auslegung

* **§ 15 Abs 1 Satz 1:** Das Gesetz sagt bis zur Eintragung, der OGH vor dem Tag der Eintragung. Für eine Schuld, die an diesem Tag selbst entsteht, ist das Ergebnis `offen`.
* **§ 15 Abs 1 Satz 2:** Zahlungen für Schulden anderer Gesellschaften verringern die Grenze.
* **§ 15 Abs 1 Satz 3:** Ist Sicherheit geleistet, haften die anderen nicht mehr. Die Gesellschaft, der die Schuld zugeordnet ist, schuldet sie weiter.
* **§ 15 Abs 3, Klage ohne Anspruch:** Die Haftung beginnt mit der Klage und endet, wenn sie rechtskräftig abgewiesen wird. Bis dahin haften alle also auch dann unbeschränkt, wenn am Ende kein Anspruch auf Sicherheit besteht. Die Erläuterungen wollten das so: Sie nennen den ‚Zeitpunkt der Erhebung einer entsprechenden Klage‘ und nicht erst die Zuerkennung.
* **§ 15 Abs 2 und 3 im Frühjahr 2020:** Für Klagen zählte die Zeit vom 22. März bis 30. April 2020 nicht mit (§ 2 1. COVID-19-JuBG). Ob das auch die Meldung verlängert und ob eine Klage dann noch in der Frist des Abs 2 liegt, ist beides ungeklärt. Es kommt beide Male dasselbe heraus: `offen`.
* **§ 15 Abs 3:** An dem Tag, an dem Sicherheit geleistet oder die Klage rechtskräftig abgewiesen wird, endet die unbeschränkte Haftung.

## Zeitlicher Bereich

`sicherheit` und `unbeschraenkt` rechnen für Eintragungen ab 1. August 2011; davor kein Ergebnis. Wurden die Unterlagen schon vorher bereitgestellt oder übersendet, gilt noch altes Recht (§ 19 Abs 5): kein Ergebnis; ohne Angabe des Tages ist es `offen`. Für Eintragungen bis 30. November 2022 braucht es den Tag der Veröffentlichung. Die übrigen Funktionen haben kein Datum.

## Nicht modelliert

* @nicht-modelliert p15/abs2/satz2: Hinweis auf das Recht in der Veröffentlichung der Eintragung.
* Rückgriff der Gesellschaften untereinander, wie hoch die Sicherheit sein muss, wie das Vermögen zu bewerten ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 SpaltG, OGH RS0118145, RS0118144, RS0130864 (Mithaftung aller beteiligten Gesellschaften für alte Schulden bis zu ihrem Nettoaktivvermögen, fünf Jahre bei laufenden Verträgen, Sicherheitsleistung in sechs Monaten, unbeschränkte Haftung ab der Klage, Anleihen und Genussrechte) | `spaltg_alte_schuld`, `spaltg_mithaftung`, `spaltg_haftung_ohne_vermoegen`, `spaltg_laufender_vertrag`, `spaltg_sicherheit`, `spaltg_sicherheit_uebergang`, `spaltg_unbeschraenkt`, `spaltg_unbeschraenkt_uebergang`, `spaltg_fristen_2020`, `spaltg_frist_gemeinsam`, `spaltg_anleihe`

namespace AustrianLawLean.SpaltG.Glaeubiger

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.SpaltG.Vorbereitung (nachNeuemRecht ab2011)

/-! ## Mithaftung (§ 15 Abs 1) -/

/-- **§ 15 Abs 1 Satz 1, OGH RS0118145:** Ist es eine alte Schuld, für die alle haften? Es zählt, wann ihre Ursache entstanden ist, auch wenn der Schaden oder die Rückzahlung später kommt.
    * @key p15/abs1/satz1 -/
def alteSchuld (eintragung ursache : KalenderTag) : Wertung :=
  if Datum.lt ursache.1 eintragung.1 then .ja else if ursache.1 = eintragung.1 then .offen else .nein

/-- Eine beteiligte Gesellschaft (Beträge in Cent). -/
structure Gesellschaft where
  /-- Ihr ist diese Schuld nach dem Spaltungsplan zugeordnet. -/
  zugeordnet : Bool
  /-- Wert des Vermögens, das ihr zugeordnet ist. -/
  vermoegen : Nat
  /-- Wert der Schulden, die ihr zugeordnet sind. -/
  schulden : Nat
  /-- Was sie schon für andere beteiligte Gesellschaften gezahlt hat. -/
  fuerAndereGezahlt : Nat
  deriving DecidableEq, Repr

/-- **§ 15 Abs 1 und 3:** Mit welchem Betrag haftet die Gesellschaft für eine alte Schuld von `forderung` Cent? `sicherheitGeleistet`: Der Gläubiger hat dafür Sicherheit bekommen. `unbeschraenktNachAbs3`: Er hat die Sicherheit rechtzeitig eingeklagt (`unbeschraenkt`).
    * @key p15/abs1/satz1
    * @key p15/abs1/satz2
    * @key p15/abs1/satz3
    * @key p15/abs3 -/
def haftung (g : Gesellschaft) (forderung : Nat) (sicherheitGeleistet unbeschraenktNachAbs3 : Bool) : Nat :=
  if g.zugeordnet then forderung
  else if sicherheitGeleistet then 0
  else if unbeschraenktNachAbs3 then forderung
  else min forderung (g.vermoegen - g.schulden - g.fuerAndereGezahlt)

/-- Nach welcher Quelle gerechnet wird. -/
inductive Sicht where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 15 Abs 1, OGH RS0118145 und RS0118144:** Haftet eine andere Gesellschaft bei einem laufenden Vertrag, etwa einer Miete, noch für eine Zahlung, die am Tag `faelligAm` entsteht und fällig wird? Nach der Rechtsprechung nur fünf Jahre ab der Eintragung, außer der Gläubiger hat schon vorgeleistet.
    * @key p15/abs1/satz1 -/
def mithaftungLaufend (s : Sicht) (eintragung faelligAm : KalenderTag) (vorgeleistet : Bool) : Ausgang :=
  if s = .wortlaut || vorgeleistet || Datum.le faelligAm.1 (eintragung.1.plusJahre 5) then .besteht else .ausgeschlossen

/-! ## Sicherheit (§ 15 Abs 2 bis 4) -/

/-- **§ 15 Abs 2 Satz 1, § 2 1. COVID-19-JuBG:** Hat sich der Gläubiger am Tag `tag` rechtzeitig gemeldet, sei es mit einem Brief oder mit einer Klage? Sechs Monate ab der Eintragung, bei Eintragungen bis 30. November 2022 ab ihrer Veröffentlichung. Reicht es nur, wenn die Tage vom 22. März bis 30. April 2020 nicht mitzählen, ist das Ergebnis `offen`. Fehlt der Tag der Veröffentlichung oder liegt `tag` vor dem Beginn: kein Ergebnis.
    * @key p15/abs2/satz1 -/
def gemeldet (k : Fristkalender) (eintragung : KalenderTag) (veroeffentlichung : Option KalenderTag) (tag : KalenderTag) : Option Wertung :=
  (if Datum.lt eintragung.1 ⟨2022, 12, 1⟩ then veroeffentlichung else some eintragung).bind fun beginn =>
    if tag.1.toTag < beginn.1.toTag then none
    else some (match (GmbHG.Verschmelzung96.meldefristEnde96 k beginn).rechtzeitig tag.1.toTag, (Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht k beginn.1 (fun d => d.plusMonate 6)).rechtzeitig tag.1.toTag with
      | .nein, .nein => .nein
      | .nein, _ => .offen
      | ohneHemmung, _ => ohneHemmung)

/-- Sicherheit wie nach § 226 AktG. Hängt sie nur an den nicht gezählten Tagen im Frühjahr 2020 (`gemeldet`), ist das Ergebnis `offen`. -/
def sicherheitMitHemmung (k : Fristkalender) (eintragung : KalenderTag) (veroeffentlichung : Option KalenderTag) (meldung : KalenderTag) (deckungsmasse : Bool) (gefaehrdet zahlungVerlangbar : Wertung) : Option Ausgang :=
  (AktG.Glaeubiger226.sicherheit226 k eintragung veroeffentlichung meldung deckungsmasse gefaehrdet zahlungVerlangbar).bind fun a =>
    (gemeldet k eintragung veroeffentlichung meldung).map fun g =>
      if g = .offen && !deckungsmasse && Wertung.und gefaehrdet (Wertung.nicht zahlungVerlangbar) != .nein then .offen else a

/-- **§ 15 Abs 2 Satz 1 und Abs 4:** Kann der Gläubiger Sicherheit verlangen? Meldung in sechs Monaten, Gefährdung glaubhaft gemacht, und er kann noch keine Zahlung verlangen. `deckungsmasse`: Er ist schon durch ein behördlich überwachtes Sondervermögen geschützt. `bereitgestellt`: siehe `Vorbereitung.nachNeuemRecht`. Eintragung vor August 2011: kein Ergebnis.
    * @key p15/abs2/satz1
    * @key p15/abs4 -/
def sicherheit (k : Fristkalender) (bereitgestellt : Option KalenderTag) (eintragung : KalenderTag) (veroeffentlichung : Option KalenderTag) (meldung : KalenderTag) (deckungsmasse : Bool) (gefaehrdet zahlungVerlangbar : Wertung) : Option Ausgang :=
  if Datum.lt eintragung.1 ab2011 then none
  else nachNeuemRecht bereitgestellt .offen (sicherheitMitHemmung k eintragung veroeffentlichung meldung deckungsmasse gefaehrdet zahlungVerlangbar)

/-- **§ 15 Abs 3:** Haften am Tag `tag` alle beteiligten Gesellschaften unbeschränkt, weil der Gläubiger am Tag `klage` auf Sicherheit geklagt hat? Es zählt dieselbe Frist wie für `sicherheit` (`gemeldet`). `erledigt`: Tag, an dem er die Sicherheit bekommen oder den Prozess darum rechtskräftig verloren hat. Bis dahin haften alle, auch wenn noch nicht feststeht, ob er zu Recht klagt.
    Eintragung vor August 2011, unbekannter Tag der Veröffentlichung, Klage davor oder Erledigung vor der Klage: kein Ergebnis.
    * @key p15/abs3 -/
def unbeschraenkt (k : Fristkalender) (bereitgestellt : Option KalenderTag) (eintragung : KalenderTag) (veroeffentlichung : Option KalenderTag) (klage : KalenderTag) (erledigt : Option KalenderTag) (tag : KalenderTag) : Option Wertung :=
  if Datum.lt eintragung.1 ab2011 || erledigt.any (fun e => Datum.lt e.1 klage.1) then none
  else nachNeuemRecht bereitgestellt .offen ((gemeldet k eintragung veroeffentlichung klage).map fun g =>
    if Datum.lt tag.1 klage.1 || erledigt.any (fun e => Datum.le e.1 tag.1) then .nein else g)

/-! ## Anleihen und Genussrechte (§ 15 Abs 5) -/

/-- **§ 15 Abs 5, OGH RS0130864:** Darf die Gesellschaft die Inhaber auszahlen, statt ihnen gleichwertige Rechte zu geben? `wertpapier`: Es ist ein Wertpapier im Sinn der Spaltungsrichtlinie.
    * @key p15/abs5 -/
def abgelten (s : Sicht) (wertpapier : Bool) : Ausgang := if s = .rechtsprechung && wertpapier then .ausgeschlossen else .besteht

/-! ## Beispiele und Sätze -/

/-- **§ 15 Abs 1 Satz 1:** Entscheidend ist der Tag vor der Eintragung. -/
theorem spaltg_alte_schuld : alteSchuld (kt 2026 3 2) (kt 2026 3 1) = .ja ∧ alteSchuld (kt 2026 3 2) (kt 2026 3 2) = .offen ∧ alteSchuld (kt 2026 3 2) (kt 2026 3 3) = .nein := by
  decide

/-- **§ 15 Abs 1:** Sie bekommen 50.000 Euro. Die Schuld ist der neuen Gesellschaft zugeordnet. Die alte hat 100.000 Euro Vermögen und 70.000 Euro Schulden: Sie haftet mit 30.000 Euro. Hat sie schon 10.000 Euro für andere gezahlt, sind es 20.000 Euro. Haben Sie Sicherheit, haftet sie nicht mehr. -/
theorem spaltg_mithaftung :
    haftung ⟨true, 0, 0, 0⟩ 5000000 false false = 5000000 ∧ haftung ⟨false, 10000000, 7000000, 0⟩ 5000000 false false = 3000000 ∧ haftung ⟨false, 10000000, 7000000, 1000000⟩ 5000000 false false = 2000000 ∧
    haftung ⟨false, 10000000, 1000000, 0⟩ 5000000 false false = 5000000 ∧ haftung ⟨false, 10000000, 7000000, 0⟩ 5000000 true false = 0 ∧ haftung ⟨true, 0, 0, 0⟩ 5000000 true false = 5000000 ∧ haftung ⟨false, 0, 0, 0⟩ 5000000 false true = 5000000 := by
  decide

/-- **§ 15 Abs 1 Satz 1:** Sind der anderen Gesellschaft mindestens so viele Schulden wie Vermögen zugeordnet, haftet sie für fremde Schulden mit nichts, solange der Gläubiger nicht auf Sicherheit klagt. -/
theorem spaltg_haftung_ohne_vermoegen (v s z f : Nat) (sicher : Bool) (h : v ≤ s) : haftung ⟨false, v, s, z⟩ f sicher false = 0 := by
  cases sicher <;> simp [haftung]
  omega

/-- **§ 15 Abs 1, OGH RS0118145:** Eingetragen am 2. März 2026. Für die Miete vom 1. März 2031 haften noch alle, für die vom 1. April 2031 nach der Rechtsprechung nicht mehr, nach dem Wortlaut schon. -/
theorem spaltg_laufender_vertrag :
    mithaftungLaufend .rechtsprechung (kt 2026 3 2) (kt 2031 3 1) false = .besteht ∧ mithaftungLaufend .rechtsprechung (kt 2026 3 2) (kt 2031 3 2) false = .besteht ∧ mithaftungLaufend .rechtsprechung (kt 2026 3 2) (kt 2031 3 3) false = .ausgeschlossen ∧
    mithaftungLaufend .rechtsprechung (kt 2026 3 2) (kt 2031 4 1) false = .ausgeschlossen ∧ mithaftungLaufend .wortlaut (kt 2026 3 2) (kt 2031 4 1) false = .besteht ∧ mithaftungLaufend .rechtsprechung (kt 2026 3 2) (kt 2031 4 1) true = .besteht := by
  decide +kernel

/-- **§ 15 Abs 2 und 4:** Eingetragen am 2. März 2026: Die Meldung geht bis Mittwoch, 2. September 2026. Ohne Gefährdung gibt es keine Sicherheit, und wer schon Zahlung verlangen kann, soll das tun. -/
theorem spaltg_sicherheit :
    let s := sicherheit (argKalender .offen) (some (kt 2026 1 2)) (kt 2026 3 2) none
    s (kt 2026 9 2) false .ja .nein = some .besteht ∧ s (kt 2026 9 3) false .ja .nein = some .ausgeschlossen ∧ s (kt 2026 9 2) false .nein .nein = some .ausgeschlossen ∧
    s (kt 2026 9 2) false .ja .ja = some .ausgeschlossen ∧ s (kt 2026 9 2) true .ja .nein = some .ausgeschlossen := by
  decide +kernel

/-- **§ 15 Abs 2, § 19 Abs 5 und 8:** Bis 30. November 2022 zählte die Veröffentlichung; ohne ihren Tag gibt es kein Ergebnis. Wurden die Unterlagen vor August 2011 bereitgestellt, gilt altes Recht. Fehlt dieser Tag, ist das Ergebnis `offen`. -/
theorem spaltg_sicherheit_uebergang :
    let s := fun bereitgestellt eintragung veroeffentlichung meldung => sicherheit (argKalender .offen) bereitgestellt eintragung veroeffentlichung meldung false .ja .nein
    s (some (kt 2022 10 3)) (kt 2022 11 30) none (kt 2023 1 10) = none ∧ s (some (kt 2022 10 3)) (kt 2022 11 30) (some (kt 2022 12 5)) (kt 2023 6 5) = some .besteht ∧ s (some (kt 2022 10 3)) (kt 2022 12 1) none (kt 2023 6 1) = some .besteht ∧
    s (some (kt 2011 7 29)) (kt 2011 10 3) (some (kt 2011 10 5)) (kt 2011 11 2) = none ∧ s (some (kt 2011 8 1)) (kt 2011 10 3) (some (kt 2011 10 5)) (kt 2011 11 2) = some .besteht ∧ s none (kt 2011 10 3) (some (kt 2011 10 5)) (kt 2011 11 2) = some .offen ∧
    s none (kt 2011 7 31) (some (kt 2011 8 3)) (kt 2011 9 1) = none := by
  decide +kernel

/-- **§ 15 Abs 3:** Eingetragen am 2. März 2026, geklagt am 1. Juli: Ab diesem Tag haften alle voll, bis die Sicherheit am 1. Dezember geleistet wird. Wer erst nach dem 2. September klagt, erreicht das nicht. -/
theorem spaltg_unbeschraenkt :
    let u := unbeschraenkt (argKalender .offen) (some (kt 2026 1 2)) (kt 2026 3 2) none
    u (kt 2026 7 1) none (kt 2026 6 30) = some .nein ∧ u (kt 2026 7 1) none (kt 2026 7 1) = some .ja ∧ u (kt 2026 7 1) (some (kt 2026 12 1)) (kt 2026 11 30) = some .ja ∧ u (kt 2026 7 1) (some (kt 2026 12 1)) (kt 2026 12 1) = some .nein ∧
    u (kt 2026 9 2) none (kt 2026 9 10) = some .ja ∧ u (kt 2026 9 3) none (kt 2026 9 10) = some .nein ∧ u (kt 2026 3 1) none (kt 2026 3 10) = none ∧ u (kt 2026 3 2) none (kt 2026 3 10) = some .ja ∧
    u (kt 2026 7 1) (some (kt 2026 6 30)) (kt 2026 7 1) = none ∧ u (kt 2026 7 1) (some (kt 2026 7 1)) (kt 2026 7 1) = some .nein := by
  decide +kernel

/-- **§ 15 Abs 3, § 19 Abs 5:** Auch hier entscheidet, wann die Unterlagen bereitgestellt wurden. -/
theorem spaltg_unbeschraenkt_uebergang :
    let u := fun bereitgestellt eintragung veroeffentlichung klage => unbeschraenkt (argKalender .offen) bereitgestellt eintragung veroeffentlichung klage none klage
    u (some (kt 2011 7 29)) (kt 2011 10 3) (some (kt 2011 10 5)) (kt 2011 11 2) = none ∧ u (some (kt 2011 8 1)) (kt 2011 10 3) (some (kt 2011 10 5)) (kt 2011 11 2) = some .ja ∧ u none (kt 2011 10 3) (some (kt 2011 10 5)) (kt 2011 11 2) = some .offen ∧
    u none (kt 2011 7 31) (some (kt 2011 8 3)) (kt 2011 9 1) = none := by
  decide +kernel

/-- **§ 15 Abs 2 und 3 im Frühjahr 2020:** Veröffentlicht am 3. Jänner 2020: Bis 3. Juli genügen Meldung und Klage sicher. In den 40 Tagen danach ist beides `offen`, am 13. August beides zu spät. -/
theorem spaltg_fristen_2020 :
    let s := fun meldung gefaehrdet => sicherheit (argKalender .offen) (some (kt 2019 11 4)) (kt 2020 1 2) (some (kt 2020 1 3)) meldung false gefaehrdet .nein
    let u := fun klage => unbeschraenkt (argKalender .offen) (some (kt 2019 11 4)) (kt 2020 1 2) (some (kt 2020 1 3)) klage none klage
    s (kt 2020 7 3) .ja = some .besteht ∧ u (kt 2020 7 3) = some .ja ∧ s (kt 2020 8 10) .ja = some .offen ∧ u (kt 2020 8 10) = some .offen ∧ s (kt 2020 8 13) .ja = some .ausgeschlossen ∧ u (kt 2020 8 13) = some .nein ∧
    s (kt 2020 8 10) .nein = some .ausgeschlossen ∧ s (kt 2020 8 10) .offen = some .offen := by
  decide +kernel

/-- Hilfssatz: Ist die Frist ab `beginn` ohne die Hemmung von 2020 gewahrt, gibt die Rechnung nach § 226 AktG Sicherheit. -/
theorem spaltg_frist_kern (k : Fristkalender) (beginn klage : KalenderTag)
    (h : (if klage.1.toTag < beginn.1.toTag then none
      else some (match (GmbHG.Verschmelzung96.meldefristEnde96 k beginn).rechtzeitig klage.1.toTag, (Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht k beginn.1 (fun d => d.plusMonate 6)).rechtzeitig klage.1.toTag with
        | .nein, .nein => Wertung.nein
        | .nein, _ => .offen
        | ohneHemmung, _ => ohneHemmung)) = some .ja) :
    GmbHG.Verschmelzung96.sicherheitKern96 k beginn klage false .ja .nein = some .besteht := by
  unfold GmbHG.Verschmelzung96.sicherheitKern96
  split at h
  · contradiction
  · rename_i h1
    have hr : (GmbHG.Verschmelzung96.meldefristEnde96 k beginn).rechtzeitig klage.1.toTag = .ja := by
      revert h
      cases (GmbHG.Verschmelzung96.meldefristEnde96 k beginn).rechtzeitig klage.1.toTag <;>
        cases (Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht k beginn.1 (fun d => d.plusMonate 6)).rechtzeitig klage.1.toTag <;> simp
    simp only [h1, hr]
    decide

/-- **§ 15 Abs 2 und 3, kein Widerspruch:** Haften am Tag der Klage alle unbeschränkt, dann ist auch die Frist für die Sicherheit gewahrt: Wer an diesem Tag eine Gefährdung glaubhaft macht und noch nicht Zahlung verlangen kann, bekommt sie. -/
theorem spaltg_frist_gemeinsam (k : Fristkalender) (b : Option KalenderTag) (e : KalenderTag) (v : Option KalenderTag) (klage : KalenderTag) (h : unbeschraenkt k b e v klage none klage = some .ja) :
    sicherheit k b e v klage false .ja .nein = some .besteht := by
  have hd : ∀ d : Datum, Datum.lt d ab2011 = false → Datum.lt d AktG.Glaeubiger226.fassung226alt = false := by
    intro d hd
    cases hf : Datum.lt d AktG.Glaeubiger226.fassung226alt with
    | false => rfl
    | true =>
      exfalso
      have : Datum.lt d ab2011 = true := by
        have a1 : ab2011 = ⟨2011, 8, 1⟩ := rfl
        have a2 : AktG.Glaeubiger226.fassung226alt = ⟨2010, 8, 1⟩ := rfl
        rw [a1]; rw [a2] at hf
        simp [Datum.lt] at hf ⊢
        omega
      simp [this] at hd
  unfold unbeschraenkt at h
  unfold sicherheit
  cases h1 : Datum.lt e.1 ab2011 <;> simp [h1] at h ⊢
  have h2 := hd _ h1
  cases b with
  | none => simp [nachNeuemRecht] at h
  | some t =>
    simp only [nachNeuemRecht] at h ⊢
    cases h3 : Datum.lt t.1 ab2011 <;> simp [h3] at h ⊢
    have hg : gemeldet k e v klage = some .ja := by
      have : Datum.lt klage.1 klage.1 = false := by simp [Datum.lt]
      simpa [this] using h
    simp only [sicherheitMitHemmung, hg, AktG.Glaeubiger226.sicherheit226, h2]
    simp only [gemeldet] at hg
    have kern : GmbHG.Verschmelzung96.sicherheit96 k e v klage false .ja .nein = some .besteht := by
      unfold GmbHG.Verschmelzung96.sicherheit96
      cases hz : Datum.lt e.1 ⟨2022, 12, 1⟩ <;> simp only [hz] at hg ⊢
      · exact spaltg_frist_kern k e klage hg
      · cases v with
        | none => simp at hg
        | some w => exact spaltg_frist_kern k w klage hg
    simp [kern]

/-- **§ 15 Abs 5, OGH RS0130864:** Nach dem Wortlaut könnte die Gesellschaft Anleihen auszahlen, nach der Rechtsprechung darf sie es nicht. -/
theorem spaltg_anleihe : abgelten .wortlaut true = .besteht ∧ abgelten .rechtsprechung true = .ausgeschlossen ∧ abgelten .rechtsprechung false = .besteht := by
  decide

end AustrianLawLean.SpaltG.Glaeubiger
