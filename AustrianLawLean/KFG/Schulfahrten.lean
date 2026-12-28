import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StVO.Alkohol

/-!
# Fahrstunden: Vertrag, Pflichten des Fahrlehrers, Tafeln, Kontrolle (§ 114 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 114 (`NOR40277052`). Dazu die Stellen in §§ 120 bis 122a, die auf seine Pflichten verweisen.

* **Vertrag:** Die Fahrschule muss mit Ihnen einen schriftlichen Vertrag schließen. Darin stehen die Leistung und der Preis.
* **Alkohol:** Auch der Fahrlehrer darf höchstens 0,1 Promille haben.
* **Eingreifen:** Er darf Sie nicht in Situationen bringen, denen Sie nicht gewachsen sind, und muss rechtzeitig eingreifen. Im Auto sitzt er neben Ihnen.
* **Private Begleiter** bei Übungsfahrten haben dieselben Pflichten, nur die Sorge für den Gurt fehlt im Gesetz.
* **Kontrolle:** Die Behörde muss jede Fahrschule mindestens alle drei Jahre überprüfen.
* **Seit wann:** Die Fassung gilt seit 24. April 2026, inhaltlich gleich seit 1. Jänner 2024. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §114` 16 Treffer, OGH 1, VfGH 1, alle gelesen.

* **VwGH 0235/80, 6. 3. 1981** (`ECLI:AT:VWGH:1981:1980000235.X01`): Ein Fahrlehrer handelt fahrlässig, wenn er aus einem VW-Bus auf der Autobahn vier Fahrschüler auf Motorrädern hinter sich unterrichtet.
* **VwGH Ra 2017/11/0269, 25. 1. 2018** (`ECLI:AT:VWGH:2018:RA2017110269.L01`): Das Gericht darf eine Anordnung, Mängel zu beheben, nur bestätigen, wenn die Mängel dann noch bestehen.
* **OGH 2 Ob 61/85, 21. 1. 1986** (RS0065865): Auch ein Fahrschüler muss damit rechnen, dass ihn jemand überholt, wenn er die Spur wechselt.

## Zweifel

* **Vierteljahr:** Das Modell zählt Kalendervierteljahre. Das Gesetz sagt nur „in jedem Vierteljahr“.
* **Geeignete körperliche und geistige Verfassung:** Eingabe des Modells.
* **Motorrad ohne „Fahrschule“-Tafel am Fahrzeug:** Das Gesetz erlaubt die „vorgeschriebenen Aufschriften“ über der Kleidung. Das Modell nimmt beide Tafeln an, auch das „L“.

## Nicht modelliert

* @nicht-modelliert 10011384/p114/abs1/satz1: Die Fahrschule meldet der Behörde ihre Lehrer.
* @nicht-modelliert 10011384/p114/abs1/satz2: Hinweis des RIS auf den aufgehobenen Abs 1a.
* @nicht-modelliert 10011384/p114/abs2/satz2: Der Inhaber bekommt eine Kopie, wenn der Leiter den Vertrag schließt.
* @nicht-modelliert 10011384/p114/abs3/satz3: Name der Fahrschule auf dem Auto, siehe `KFG.Fahrschulbetrieb`.
* @nicht-modelliert 10011384/p114/abs4a/satz3: Schulfahrzeuge und Fahrtschreiber nach EU-Recht.
* @nicht-modelliert 10011384/p114/abs4a/satz4: Ein Fahrtschreiber für die Schulung ist trotzdem einzubauen.
* @nicht-modelliert 10011384/p114/abs4b/satz1: Die Fahrübungen finden am Übungsplatz der Fahrschule statt.
* @nicht-modelliert 10011384/p114/abs4b/satz2: Hinweis des RIS auf aufgehobene Absätze.
* @nicht-modelliert 10011384/p114/abs7/satz2: Wer der Behörde bei der Inspektion Auskunft gibt.
* @nicht-modelliert 10011384/p114/abs7/satz3: Kopien für die Behörde.
* @nicht-modelliert 10011384/p114/abs7/satz4: Aushänge in den Schulräumen.
* @nicht-modelliert 10011384/p114/abs7/satz5: Anordnungen, Mängel zu beheben.
* @nicht-modelliert 10011384/p114/abs7/satz6: Diese Anordnungen sind sofort zu befolgen.
* @nicht-modelliert 10011384/p114/abs7/satz8: Verordnung über Unterlagen für die Inspektion.
* @nicht-modelliert 10011384/p114/abs8: Die Behörde darf für die Inspektion ins Führerscheinregister sehen.
* Schadenersatz, wenn der Lehrer nicht für Gurt oder Helm sorgt. Das Gesetz schließt Ansprüche daraus aus (Abs 4 Z 6).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 114 KFG: Ausbildungsvertrag, Pflichten in der Fahrstunde (Fahrlehrer, private Begleiter, Ausbildner), Tafeln, Lenkzeiten, Kontrolle der Fahrschulen | `fahrstunde_alkohol_lehrer`, `fahrstunde_pflichten`, `fahrstunde_tafeln`, `fahrstunde_vertrag`

namespace AustrianLawLean.KFG.Schulfahrten

open Grundlagen.Wertung (Wertung)
open Grundlagen (Datum)
open StVO.Alkohol (Messung uebersteigt)

/-- § 114 Abs 2 Satz 1: Ist der Vertrag mit der Fahrschule vollständig? Schriftlich, mit dem Umfang der Leistung und dem Preis.
    * @key 10011384/p114/abs2/satz1 -/
def vertragVollstaendig (schriftlich umfang preis : Bool) : Bool := schriftlich && umfang && preis

/-! ### Pflichten in der Fahrstunde -/

/-- Wer neben dem Lernenden sitzt. -/
inductive Rolle where
  | fahrlehrer
  /-- Privater Begleiter bei Übungsfahrten oder L17 (§ 122 Abs 6 Satz 2). -/
  | privaterBegleiter
  /-- Ausbildner eines Lehrlings zum Berufskraftfahrer (§ 122a Abs 6). -/
  | lehrlingsausbildner
  /-- Ausbildner einer Behörde (§ 120 Abs 3). -/
  | behoerdenausbildner
  /-- Heeresfahrlehrer (§ 121 Abs 3). -/
  | heeresfahrlehrer
  deriving DecidableEq, Repr

/-- Die Pflichten des § 114 Abs 4. -/
inductive Pflicht where
  /-- Z 1: fahrtauglich und höchstens 0,1 Promille. -/
  | nuechtern
  /-- Z 2: darauf achten, dass der Schüler die Verkehrsregeln einhält. -/
  | regelnBeachten
  /-- Z 3: den Schüler nicht überfordern. -/
  | nichtUeberfordern
  /-- Z 4: rechtzeitig eingreifen. -/
  | eingreifen
  /-- Z 5: im Auto daneben sitzen, beim Motorrad mitfahren oder begleiten. -/
  | dabeiSein
  /-- Z 6: dafür sorgen, dass der Schüler Gurt oder Helm trägt. -/
  | gurtUndHelm
  deriving DecidableEq, Repr

/-- § 114 Abs 4 mit §§ 120 Abs 3, 121 Abs 3, 122 Abs 6 Satz 2 und 122a Abs 6: Hat er diese Pflicht? Dem privaten Begleiter fehlt nur die Pflicht für Gurt und Helm.
    * @key 10011384/p114/abs4/z2
    * @key 10011384/p114/abs4/z3
    * @key 10011384/p114/abs4/z4
    * @key 10011384/p114/abs4/z6
    * @key 10011384/p120/abs3/satz2
    * @key 10011384/p121/abs3/satz2
    * @key 10011384/p122/abs6/satz2
    * @key 10011384/p122a/abs6/satz1 -/
def hatPflicht (r : Rolle) (p : Pflicht) : Bool := !(r == .privaterBegleiter && p == .gurtUndHelm)

/-- § 122a Abs 6 Satz 2: Genügt es, dass der Ausbildner nach seinen Möglichkeiten eingreift? Nur bei Lehrlingen und nur in Autos, die keine Schulfahrzeuge sind.
    * @key 10011384/p122a/abs6/satz2 -/
def eingreifenNurNachMoeglichkeit (r : Rolle) (schulfahrzeug : Bool) : Bool := r == .lehrlingsausbildner && !schulfahrzeug

/-- § 114 Abs 4 Z 1: Darf er die Fahrt durchführen? Er muss körperlich und geistig geeignet sein und höchstens 0,1 Promille haben.
    * @key 10011384/p114/abs4/satz1
    * @key 10011384/p114/abs4/z1 -/
def lehrerFahrbereit (verfassung : Wertung) (m : Messung) : Wertung := Wertung.und (Wertung.ofBool (!uebersteigt m .nullKommaEins)) verfassung

/-- Wo der Lehrer bei der Fahrt ist. -/
inductive Platz where
  | nebenDemSchueler
  | aufDemRuecksitz
  /-- Auf dem Motorrad des Schülers mitfahrend. -/
  | aufDemselbenMotorrad
  /-- Auf einem eigenen Motorrad. -/
  | aufEigenemMotorrad
  /-- In einem Auto hinter dem Schüler. -/
  | imAutoDahinter
  /-- Neben dem Übungsplatz oder anderswo. -/
  | nichtDabei
  deriving DecidableEq, Repr

/-- § 114 Abs 4 Z 5: Ist der Lehrer am richtigen Platz? Bei den Fahrübungen am Übungsplatz (§ 11 Abs 4 Z 2 FSG) ist die Regel nicht anzuwenden.
    * @key 10011384/p114/abs4/z5/satz1
    * @key 10011384/p114/abs4/z5/lita
    * @key 10011384/p114/abs4/z5/litb -/
def platzRichtig (motorrad uebungAmPlatz : Bool) (p : Platz) : Bool :=
  uebungAmPlatz || (if motorrad then p == .aufDemselbenMotorrad || p == .aufEigenemMotorrad else p == .nebenDemSchueler)

/-! ### Tafeln und Lenkzeiten -/

/-- Wo die Tafeln »L« und »Fahrschule« angebracht sind. -/
inductive Anbringung where
  | amFahrzeug
  /-- Über der Kleidung von Schüler und Lehrer. -/
  | aufDerKleidung
  | fehlt
  deriving DecidableEq, Repr

/-- § 114 Abs 3 Satz 1 und 2: Ist das Fahrschulfahrzeug richtig gekennzeichnet? Beide Tafeln, aus beiden Richtungen sichtbar. Auf der Kleidung geht es nur beim Motorrad.
    * @key 10011384/p114/abs3/satz1
    * @key 10011384/p114/abs3/satz2 -/
def tafelnRichtig (motorrad : Bool) (l fahrschule : Anbringung) (beideRichtungen : Bool) : Bool :=
  let passt (a : Anbringung) := a == .amFahrzeug || (motorrad && a == .aufDerKleidung)
  passt l && passt fahrschule && beideRichtungen

/-- Zweck einer Fahrt mit Lkw oder Bus. -/
inductive Zweck where
  | schulfahrt
  | pruefungsfahrt
  /-- Aus- und Weiterbildung von Berufskraftfahrern. -/
  | berufskraftfahrerausbildung
  /-- Das Schulfahrzeug zum Beginn der Schul- oder Prüfungsfahrt bringen oder zurück. -/
  | ueberstellung
  | andere
  deriving DecidableEq, Repr

/-- § 114 Abs 4a Satz 1 und 2: Nimmt dieser Absatz die Fahrt von den EU-Regeln für Lenk- und Ruhezeiten aus? Bei der Überstellung nur ohne gewerblichen Transport. Andere Ausnahmen der EU-Verordnung prüft das Modell nicht.
    * @key 10011384/p114/abs4a/satz1
    * @key 10011384/p114/abs4a/satz2 -/
def vonLenkzeitenAusgenommen (z : Zweck) (gewerblicherTransport : Bool) : Bool :=
  match z with
  | .schulfahrt | .pruefungsfahrt | .berufskraftfahrerausbildung => true
  | .ueberstellung => !gewerblicherTransport
  | .andere => false

/-! ### Angebot und Kontrolle -/

/-- In welchem Vierteljahr ein Tag liegt (1 bis 4). -/
def vierteljahr (d : Datum) : Nat := (d.monat + 2) / 3

/-- § 114 Abs 6a: Hat die Fahrschule in einem Kalenderjahr oft genug Schulungen für Übungsfahrten angeboten? In jedem Vierteljahr mindestens eine. Lesart des Modells: Gemeint sind die Kalendervierteljahre (Jänner bis März und so weiter), nicht je drei Monate ab dem letzten Termin.
    * @key 10011384/p114/abs6a -/
def schulungenReichen (jahr : Nat) (termine : List Datum) : Bool :=
  [1, 2, 3, 4].all (fun q => termine.any (fun t => t.jahr == jahr && vierteljahr t == q))

/-- § 114 Abs 7 vorletzter Satz: Bis wann muss die Behörde die Fahrschule wieder kontrollieren? Spätestens drei Jahre nach der letzten Inspektion. Kontrollieren darf sie jederzeit.
    * @key 10011384/p114/abs7/satz1
    * @key 10011384/p114/abs7/satz7 -/
def naechsteInspektionBis (letzte : Datum) : Datum := letzte.plusJahre 3

/-! ### Sätze -/

/-- **Vertrag:** schriftlich, mit Leistung und Preis. -/
theorem fahrstunde_vertrag :
    vertragVollstaendig true true true = true ∧ vertragVollstaendig false true true = false ∧ vertragVollstaendig true false true = false ∧ vertragVollstaendig true true false = false := by decide

/-- **Alkohol:** Auch der Fahrlehrer darf höchstens 0,1 Promille haben. -/
theorem fahrstunde_alkohol_lehrer :
    lehrerFahrbereit .ja (.blut 10) = .ja ∧ lehrerFahrbereit .ja (.blut 11) = .nein ∧ lehrerFahrbereit .ja (.atemluft 5) = .ja ∧ lehrerFahrbereit .ja (.atemluft 6) = .nein ∧ lehrerFahrbereit .nein (.blut 0) = .nein ∧ lehrerFahrbereit .offen (.blut 0) = .offen := by decide

/-- **Pflichten:** Fahrlehrer, Ausbildner und Heeresfahrlehrer haben alle sechs, private Begleiter alle außer Gurt und Helm. -/
theorem fahrstunde_pflichten :
    [Pflicht.nuechtern, .regelnBeachten, .nichtUeberfordern, .eingreifen, .dabeiSein].all (hatPflicht .privaterBegleiter) = true ∧ hatPflicht .privaterBegleiter .gurtUndHelm = false ∧
    [Rolle.fahrlehrer, .lehrlingsausbildner, .behoerdenausbildner, .heeresfahrlehrer].all (fun r => hatPflicht r .gurtUndHelm && hatPflicht r .eingreifen) = true ∧
    eingreifenNurNachMoeglichkeit .lehrlingsausbildner false = true ∧ eingreifenNurNachMoeglichkeit .lehrlingsausbildner true = false ∧ eingreifenNurNachMoeglichkeit .fahrlehrer false = false := by decide

/-- **Platz:** im Auto daneben, beim Motorrad auf demselben oder einem eigenen Motorrad. Im Auto hinterherzufahren genügt nicht. -/
theorem fahrstunde_platz :
    platzRichtig false false .nebenDemSchueler = true ∧ platzRichtig false false .aufDemRuecksitz = false ∧ platzRichtig false false .nichtDabei = false ∧ platzRichtig false true .nichtDabei = true ∧
    platzRichtig true false .aufEigenemMotorrad = true ∧ platzRichtig true false .aufDemselbenMotorrad = true ∧ platzRichtig true false .imAutoDahinter = false ∧ platzRichtig false false .aufEigenemMotorrad = false ∧ platzRichtig true false .nebenDemSchueler = false := by decide

/-- **Tafeln:** »L« und »Fahrschule«, von vorne und hinten sichtbar. Am Motorrad genügt die Weste. -/
theorem fahrstunde_tafeln :
    tafelnRichtig false .amFahrzeug .amFahrzeug true = true ∧ tafelnRichtig false .amFahrzeug .amFahrzeug false = false ∧ tafelnRichtig false .fehlt .amFahrzeug true = false ∧ tafelnRichtig false .amFahrzeug .fehlt true = false ∧
    tafelnRichtig true .aufDerKleidung .aufDerKleidung true = true ∧ tafelnRichtig false .aufDerKleidung .amFahrzeug true = false ∧ tafelnRichtig false .amFahrzeug .aufDerKleidung true = false := by decide

/-- **Lenkzeiten:** Für Schul- und Prüfungsfahrten gelten sie nicht, für die Überstellung nur ohne gewerblichen Transport nicht. -/
theorem fahrstunde_lenkzeiten :
    [Zweck.schulfahrt, .pruefungsfahrt, .berufskraftfahrerausbildung].all (fun z => vonLenkzeitenAusgenommen z true) = true ∧ vonLenkzeitenAusgenommen .ueberstellung false = true ∧ vonLenkzeitenAusgenommen .ueberstellung true = false ∧ vonLenkzeitenAusgenommen .andere false = false := by decide

/-- **Angebot und Kontrolle:** jedes Vierteljahr eine Schulung für Übungsfahrten, alle drei Jahre eine Inspektion. -/
theorem fahrschule_kontrolle :
    schulungenReichen 2027 [⟨2027, 3, 31⟩, ⟨2027, 4, 1⟩, ⟨2027, 9, 30⟩, ⟨2027, 10, 1⟩] = true ∧ schulungenReichen 2027 [⟨2027, 1, 10⟩, ⟨2027, 4, 1⟩, ⟨2027, 6, 30⟩, ⟨2027, 10, 1⟩] = false ∧
    schulungenReichen 2027 [⟨2027, 3, 31⟩, ⟨2027, 9, 30⟩, ⟨2027, 10, 1⟩] = false ∧ schulungenReichen 2027 [⟨2027, 3, 31⟩, ⟨2027, 4, 1⟩, ⟨2027, 9, 30⟩] = false ∧
    schulungenReichen 2027 [⟨2026, 3, 31⟩, ⟨2027, 4, 1⟩, ⟨2027, 9, 30⟩, ⟨2027, 12, 31⟩] = false ∧ naechsteInspektionBis ⟨2026, 9, 14⟩ = ⟨2029, 9, 14⟩ := by decide

end AustrianLawLean.KFG.Schulfahrten
