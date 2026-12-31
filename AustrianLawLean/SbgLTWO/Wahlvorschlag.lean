import AustrianLawLean.SbgLTWO.Wahlkarte

/-!
# Salzburger Landtagswahlordnung 1998: Wahlvorschläge (§§ 38 bis 45a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht am 31. Dezember 2026 (Gesetzesnummer `10001107`), CC BY 4.0, und die ab 1. Jänner 2027 geltende
Fassung nach LGBl. Nr. 142/2026. Dokumentnummern: § 38 `LSB40026606`, § 40 `LSB40006900`, § 41 `LSB40026607`, § 42 `LSB40026608`, § 43
`LSB40026609`, § 44 `LSB40026610`, § 45 `LSB40026611`, § 45a `LSB40026626`.

Zitate (wörtlich, Fassung bis 2026):
* **§ 38 Abs 1 Satz 1:** „Wahlwerbende Parteien haben ihre Wahlvorschläge für das erste Ermittlungsverfahren (Bezirkswahlvorschlag) spätestens am 53. Tag vor dem Wahltag bis 13:00 Uhr bei der Landeswahlbehörde vorzulegen.“
* **§ 38 Abs 7 Satz 3:** „Wird der Kostenbeitrag nicht erlegt, gilt der Wahlvorschlag als nicht eingebracht.“
* **§ 42 Satz 2:** „Die Ergänzungsvorschläge, die nur der Unterschrift des zustellungsbevollmächtigten Vertreters der Partei bedürfen, müssen jedoch spätestens am 44. Tag vor dem Wahltag bei der Landeswahlbehörde einlangen.“
* **§ 44 Abs 1 Satz 2:** „Nach der Veröffentlichung an Wahlvorschlägen festgestellte Mängel berühren die Gültigkeit dieser Wahlvorschläge nicht.“

## Befunde

* **Unterstützungserklärungen nach Bezirk, ab 2027 nach Wahlkreis** (`mindestUnterstuetzerAlt`, `mindestUnterstuetzerNeu`).
  Für St. Johann im Pongau und Tamsweg (bisher 100 und 80) sind ab 2027 im gemeinsamen Wahlkreis Lungau/Pongau 120
  Unterstützungen nötig (`lungau_pongau_2027`).

## Geltungsbeginn

Dokumentnummern dazu: § 113 `LSB40027532`.

Modelliert ist die ab 1. Dezember 2022 geltende Fassung (LGBl. Nr. 98/2022, § 113 Abs 5: „treten mit dem auf die Kundmachung
dieses Gesetzes folgenden Monatsersten in Kraft“) und die ab 1. Jänner 2027 geltende (§ 113 Abs 7, LGBl. Nr. 142/2026, ohne
Übergangsbestimmung). Die Entscheidungen über Unterschriften, Einbringung und Zurückziehen liefern für frühere Wahltage keine Antwort (`abGeltungsbeginn`); die kleinen Hilfsregeln ohne Datum gelten nur für diesen Zeitraum. Fristen aus dem Frühjahr 2020 liegen vor diesem Zeitraum.

## Annahmen (Lesarten)

(1) „Am 53. Tag vor dem Wahltag bis 13:00 Uhr“ erfasst das Einlangen um 13:00 Uhr selbst. (2) Fristen „am n. Tag vor dem
Wahltag“ sind der Wahltag minus n Kalendertage; § 110 Abs 1 verschiebt nichts. (3) Die Fassung richtet sich nach dem Tag
der Einbringung. (4) Ob die Wahl im Wahlkreis stattfindet, der einen Bezirk ersetzt, ist Sache des § 1 Abs 2 in der Fassung
2027; die Mandatszahl je Wahlkreis (§ 2) ist Eingabe.

## Rechtsprechung

Eine Suche im RIS nach dem Titel des Gesetzes (VwGH, Landesverwaltungsgerichte, VfGH; 31. 12. 2026) fand keinen Rechtssatz zu
diesen Bestimmungen.

## Nicht modelliert

Parteibezeichnungen bei Verwechslungsgefahr (§ 39), Reihung und Veröffentlichung (§ 44 Abs 2 bis 6), die Form der Zurückziehung einer
Unterstützungserklärung nach Anlage 5, Inhalt der Parteiliste (§ 38 Abs 4 Z 3 und 4), die Folgen erst nach der Veröffentlichung festgestellter Mängel (§ 44 Abs 1 Satz 2).
-/

/-! ## Stellen ohne Modell

@nicht-modelliert p38/abs1/satz2: Vermerk von Tag und Uhrzeit durch die Behörde
@nicht-modelliert p38/abs2a: Inhalt und Bestätigung der Unterstützungserklärung; die gültigen Erklärungen sind Eingabe
@nicht-modelliert p38/abs3: Ausfertigung der Bestätigung durch die Gemeinde
@nicht-modelliert p38/abs4/satz1: Einleitung der Inhaltsangaben
@nicht-modelliert p38/abs4/z3/satz1: Inhalt der Parteiliste
@nicht-modelliert p38/abs4/z4: Angaben zum zustellungsbevollmächtigten Vertreter
@nicht-modelliert p38/abs6/satz1-2: Weiterleitung an die Bezirkswahlbehörden
@nicht-modelliert p38/abs7/satz2: Nachweis der Einzahlung; eine eigene Folge nennt das Gesetz nicht
@nicht-modelliert p41/abs1: Prüfung durch die Landeswahlbehörde und elektronische Erfassung
@nicht-modelliert p41/abs3/satz3: Verständigung des Vertreters
@nicht-modelliert p44/abs1/satz2: später festgestellte Mängel berühren die Gültigkeit nicht; `eingebracht` gilt vor der Veröffentlichung
@nicht-modelliert p44/abs2-3: Reihenfolge der Parteien auf dem Stimmzettel
@nicht-modelliert p44/abs4-6: Listennummern, Veröffentlichung und Druckbild
@nicht-modelliert p45a/abs3/satz4: Änderung der Parteibezeichnung nach § 39
@nicht-modelliert p45a/abs4/satz2: Art der Veröffentlichung
-/

-- Modultabelle: §§ 38, 40 bis 45, 45a Salzburger Landtagswahlordnung 1998 (Wahlvorschläge, bis 2026 und ab 2027) | `ohne_beitrag_nie_eingebracht`, `lungau_pongau_2027`, `frist_vor_ende`

namespace AustrianLawLean.SbgLTWO.Vorschlag

open AustrianLawLean.Grundlagen
open AustrianLawLean.SbgLTWO.Verzeichnis
open AustrianLawLean.SbgLTWO.Wahlkarte

/-! ## Unterstützungen -/

/-- Die politischen Bezirke (je ein Stimmbezirk). -/
inductive Bezirk where
  | salzburgStadt
  | salzburgUmgebung
  | hallein
  | stJohann
  | tamsweg
  | zellAmSee
  deriving DecidableEq, Repr

/-- § 38 Abs 2 bis 2026: Mindestzahl der Unterstützer je Bezirk. -/
def mindestUnterstuetzerAlt : Bezirk → Nat
  | .salzburgStadt => 120
  | .salzburgUmgebung => 120
  | .stJohann => 100
  | .zellAmSee => 100
  | .hallein => 80
  | .tamsweg => 80

/-- Die Wahlkreise ab 2027 (§ 1 Abs 2). -/
inductive Wahlkreis where
  | salzburgStadt
  | tennengau
  | flachgau
  | lungauPongau
  | pinzgau
  deriving DecidableEq, Repr

/-- § 1 Abs 2 (2027): Welcher Stimmbezirk gehört zu welchem Wahlkreis? -/
def wahlkreis : Bezirk → Wahlkreis
  | .salzburgStadt => .salzburgStadt
  | .hallein => .tennengau
  | .salzburgUmgebung => .flachgau
  | .stJohann => .lungauPongau
  | .tamsweg => .lungauPongau
  | .zellAmSee => .pinzgau

/-- § 38 Abs 2 ab 2027: Mindestzahl je Wahlkreis. -/
def mindestUnterstuetzerNeu : Wahlkreis → Nat
  | .salzburgStadt => 120
  | .flachgau => 120
  | .lungauPongau => 120
  | .pinzgau => 100
  | .tennengau => 80

/-- Mindestzahl für den Vorschlag im Bezirk `b` (ab 2027: im Wahlkreis des Bezirks), am Tag der Einbringung.

@key p38/abs2 -/
def mindestUnterstuetzer (tag : Datum) (b : Bezirk) : Nat :=
  if neu tag then mindestUnterstuetzerNeu (wahlkreis b) else mindestUnterstuetzerAlt b

/-- Für Pongau und Lungau steigt die Zahl 2027 auf 120; in den übrigen Bezirken bleibt sie. -/
theorem lungau_pongau_2027 :
    mindestUnterstuetzer ⟨2027, 2, 1⟩ .stJohann = 120 ∧ mindestUnterstuetzer ⟨2026, 2, 1⟩ .stJohann = 100 ∧
    mindestUnterstuetzer ⟨2027, 2, 1⟩ .tamsweg = 120 ∧ mindestUnterstuetzer ⟨2026, 2, 1⟩ .tamsweg = 80 ∧
    (∀ b, b ≠ .stJohann → b ≠ .tamsweg →
      mindestUnterstuetzerNeu (wahlkreis b) = mindestUnterstuetzerAlt b) := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, ?_⟩
  intro b h1 h2
  cases b <;> first | rfl | contradiction

/-- § 38 Abs 2: drei Mitglieder des Landtages oder genug Unterstützer.

@key p38/abs2 -/
def genuegendUnterschriften (tag : Datum) (b : Bezirk) (landtagsmitglieder unterstuetzer : Nat) : Option Bool :=
  if !abGeltungsbeginn tag then none
  else some (decide (3 ≤ landtagsmitglieder) || decide (mindestUnterstuetzer tag b ≤ unterstuetzer))

example : genuegendUnterschriften ⟨2027, 2, 1⟩ .hallein 3 0 = some true := by decide +kernel
example : genuegendUnterschriften ⟨2022, 11, 30⟩ .hallein 3 0 = none := by decide +kernel
example : genuegendUnterschriften ⟨2027, 2, 1⟩ .hallein 2 79 = some false ∧
    genuegendUnterschriften ⟨2027, 2, 1⟩ .hallein 2 80 = some true := by decide +kernel

/-! ## Bezeichnung, Länge der Liste, Beitrag -/

/-- § 38 Abs 4 Z 2: Erfüllt die Bezeichnung die Formerfordernisse (aus Worten, höchstens 70 Buchstaben, nur Binde-, Gedanken-, Schrägstriche,
Beistriche und Punkte als Zeichen)? Ob sie auch unterscheidend ist (§ 38 Abs 4 Z 2, § 39), ist nicht geprüft.

@key p38/abs4/z2/satz1, p38/abs4/z2/lita, p38/abs4/z2/litb -/
def bezeichnungFormErfuellt (buchstaben : Nat) (nurWorte nurErlaubteZeichen : Bool) : Bool :=
  nurWorte && decide (buchstaben ≤ 70) && nurErlaubteZeichen

/-- § 38 Abs 4 Z 2 Schlussteil: Erfüllt die Kurzbezeichnung die Formerfordernisse (höchstens fünf Großbuchstaben)? Ob sie unterscheidet, ist nicht geprüft.

@key p38/abs4/z2/s1 -/
def kurzbezeichnungFormErfuellt (zeichen : Nat) (nurGrossbuchstaben : Bool) : Bool :=
  nurGrossbuchstaben && decide (zeichen ≤ 5)

example : bezeichnungFormErfuellt 70 true true = true ∧ bezeichnungFormErfuellt 71 true true = false ∧
    bezeichnungFormErfuellt 10 true false = false ∧ kurzbezeichnungFormErfuellt 5 true = true ∧
    kurzbezeichnungFormErfuellt 6 true = false ∧ kurzbezeichnungFormErfuellt 3 false = false := by decide

/-- § 38 Abs 4 Z 3: Höchstzahl der Bewerber bei `mandate` zu wählenden Abgeordneten: doppelt so viele, mindestens zehn.

@key p38/abs4/z3/satz2 -/
def hoechstzahlBewerber (mandate : Nat) : Nat := max 10 (2 * mandate)

/-- § 44 Abs 1: Überzählige Bewerber werden gestrichen.

@key p44/abs1/satz1 -/
def gestrichenWegenUeberzahl (mandate bewerber : Nat) : Nat := bewerber - hoechstzahlBewerber mandate

example : hoechstzahlBewerber 2 = 10 ∧ hoechstzahlBewerber 5 = 10 ∧ hoechstzahlBewerber 11 = 22 ∧
    gestrichenWegenUeberzahl 2 12 = 2 ∧ gestrichenWegenUeberzahl 11 22 = 0 := by decide

/-- § 38 Abs 7: Beitrag je Bezirkswahlvorschlag in Cent.

@key p38/abs7/satz1 -/
def beitragCent : Nat := 10000

/-! ## Einbringung und Prüfung -/

/-- § 38 Abs 1 und § 45a Abs 1: letzter Tag für die Einbringung.

@key p38/abs1/satz1 -/
def einbringungBis (wahltag : Datum) : Datum := tageVor wahltag 53

/-- Rechtzeitig: vor dem letzten Tag, oder an ihm bis 13:00 Uhr (Minute 780). `none` bei einer Uhrzeit ab 24:00 (Minute 1440). -/
def rechtzeitig (wahltag tag : Datum) (minute : Nat) : Option Bool :=
  if 24 * 60 ≤ minute then none
  else some (Datum.lt tag (einbringungBis wahltag) || (decide (tag = einbringungBis wahltag) && decide (minute ≤ 13 * 60)))

/-- Am letzten Tag nach 13:00 Uhr und an jedem späteren Tag (gleich zu welcher Uhrzeit) ist es zu spät. -/
theorem frist_vor_ende (wahltag tag : Datum) (minute : Nat) (h : Datum.lt tag (einbringungBis wahltag) = false)
    (hm : tag = einbringungBis wahltag → 13 * 60 < minute) (h24 : minute < 24 * 60) :
    rechtzeitig wahltag tag minute = some false := by
  unfold rechtzeitig
  rw [ite_eq_right (by omega), h]
  simp
  intro he
  have := hm he
  omega

/-- Die Tatsachen zu einem Bezirkswahlvorschlag. -/
structure Vorschlag where
  /-- Tag der Einbringung. -/
  tag : Datum
  /-- Uhrzeit des Einlangens in Minuten seit Mitternacht. -/
  minute : Nat
  /-- Bezirk (ab 2027: ein Bezirk des Wahlkreises). -/
  bezirk : Bezirk
  /-- Der Wahlbezirk bzw. Wahlkreis ist bezeichnet. -/
  bezirkBezeichnet : Bool
  /-- Unterschriften von Mitgliedern des Landtages. -/
  landtagsmitglieder : Nat
  /-- Gültige Unterstützungserklärungen samt Daten. -/
  unterstuetzer : Nat
  /-- Beitrag erlegt. Der Nachweis ist mit der Übermittlung zu führen (§ 38 Abs 7 Satz 2); eine Folge allein für den
  fehlenden Nachweis nennt das Gesetz nicht. -/
  beitragErlegt : Bool

/-- Warum ein Vorschlag nicht als eingebracht gilt. -/
inductive Mangel where
  | verspaetet
  | ohneBezirk
  | zuWenigUnterschriften
  | ohneBeitrag
  deriving DecidableEq, Repr

/-- §§ 38 und 41 Abs 3: die Mängel, derentwegen der Vorschlag nicht als eingebracht gilt.

@key p38/abs4/z1, p38/abs6/satz3, p38/abs7/satz3, p41/abs3/satz1 -/
def maengel (wahltag : Datum) (v : Vorschlag) : List Mangel :=
  (if rechtzeitig wahltag v.tag v.minute = some false then [.verspaetet] else []) ++
  (if v.bezirkBezeichnet then [] else [.ohneBezirk]) ++
  (if genuegendUnterschriften v.tag v.bezirk v.landtagsmitglieder v.unterstuetzer = some false then [.zuWenigUnterschriften] else []) ++
  (if v.beitragErlegt then [] else [.ohneBeitrag])

/-- Eingebracht ist der Vorschlag, wenn keiner dieser Mängel besteht. Gilt für die Prüfung vor der Veröffentlichung; § 44 Abs 1
Satz 2 (später festgestellte Mängel) ist nicht modelliert. `none` auch bei unmöglicher Uhrzeit. -/
def eingebracht (wahltag : Datum) (v : Vorschlag) : Option Bool :=
  if abGeltungsbeginn wahltag && abGeltungsbeginn v.tag && (rechtzeitig wahltag v.tag v.minute).isSome then some (maengel wahltag v).isEmpty
  else none

/-- Ohne Beitrag ist kein Vorschlag eingebracht, wie viele Unterschriften er auch hat. Vorausgesetzt ist die Prüfung vor der
Veröffentlichung: Danach festgestellte Mängel berühren die Gültigkeit nicht (§ 44 Abs 1 Satz 2). -/
theorem ohne_beitrag_nie_eingebracht (wahltag : Datum) (v : Vorschlag) (h : v.beitragErlegt = false) :
    eingebracht wahltag v ≠ some true := by
  unfold eingebracht
  split <;> simp [maengel, h]

/-- Muster: Wahltag 11. April 2027, Einbringung am 17. Februar um 12:00 Uhr mit 120 Unterstützern. -/
def musterVorschlag : Vorschlag :=
  { tag := ⟨2027, 2, 17⟩, minute := 720, bezirk := .salzburgStadt, bezirkBezeichnet := true, landtagsmitglieder := 0,
    unterstuetzer := 120, beitragErlegt := true }

example : einbringungBis ⟨2027, 4, 11⟩ = ⟨2027, 2, 17⟩ := by decide +kernel
example : eingebracht ⟨2027, 4, 11⟩ musterVorschlag = some true := by decide +kernel
example : rechtzeitig ⟨2027, 4, 11⟩ ⟨2027, 2, 17⟩ 780 = some true ∧ rechtzeitig ⟨2027, 4, 11⟩ ⟨2027, 2, 17⟩ 781 = some false ∧
    rechtzeitig ⟨2027, 4, 11⟩ ⟨2027, 2, 16⟩ 1439 = some true ∧ rechtzeitig ⟨2027, 4, 11⟩ ⟨2027, 2, 16⟩ 1440 = none := by decide +kernel
example : eingebracht ⟨2027, 4, 11⟩ { musterVorschlag with minute := 1440 } = none := by decide +kernel
example : maengel ⟨2027, 4, 11⟩ { musterVorschlag with unterstuetzer := 119, beitragErlegt := false } =
    [.zuWenigUnterschriften, .ohneBeitrag] := by decide +kernel
example : maengel ⟨2027, 4, 11⟩ { musterVorschlag with tag := ⟨2027, 2, 18⟩, bezirkBezeichnet := false } =
    [.verspaetet, .ohneBezirk] := by decide +kernel

/-! ## Bewerberinnen und Bewerber -/

/-- Was mit einer Person auf der Parteiliste geschieht. -/
inductive Listenfolge where
  | bleibt
  | gestrichen
  deriving DecidableEq, Repr

/-- § 38 Abs 5, § 41 Abs 3 Satz 2: Wer nicht wählbar ist oder dessen Zustimmungserklärung fehlt, wird gestrichen.

@key p38/abs5, p41/abs3/satz2 -/
def pruefung (waehlbar zustimmungImOriginal : Bool) : Listenfolge :=
  if waehlbar && zustimmungImOriginal then .bleibt else .gestrichen

example : pruefung true true = .bleibt ∧ pruefung false true = .gestrichen ∧ pruefung true false = .gestrichen := by
  decide

/-- § 40 Abs 1: Ohne zustellungsbevollmächtigten Vertreter gilt die erste Person der Liste.

@key p40/t1/satz1 -/
def vertreter (genannt : Option Nat) (liste : List Nat) : Option Nat := genannt.or liste.head?

example : vertreter none [4, 2] = some 4 ∧ vertreter (some 9) [4, 2] = some 9 ∧ vertreter none [] = none := by decide

/-- § 40 Satz 2 bis 4: Ist die Erklärung, mit der die Partei den zustellungsbevollmächtigten Vertreter ersetzt, genügend unterschrieben? Die
Unterschrift des letzten Vertreters reicht; stimmt er nicht zu, braucht es mindestens die Hälfte der Bewerber des Vorschlags.
`none` bei unmöglichen Zahlen.

@key p40/t1/satz2-4 -/
def vertreterwechselZulaessig (letzterStimmtZu : Bool) (unterschrieben bewerber : Nat) : Option Bool :=
  if bewerber = 0 ∨ bewerber < unterschrieben then none else some (letzterStimmtZu || decide (bewerber ≤ 2 * unterschrieben))

example : vertreterwechselZulaessig true 0 9 = some true ∧ vertreterwechselZulaessig false 5 9 = some true ∧
    vertreterwechselZulaessig false 4 9 = some false ∧ vertreterwechselZulaessig false 4 8 = some true ∧
    vertreterwechselZulaessig true 10 9 = none ∧ vertreterwechselZulaessig true 0 0 = none := by decide

/-- § 42: Ergänzungsvorschläge bis zum 44. Tag vor dem Wahltag. Die Landeswahlbehörde kann eine Überschreitung für zulässig
erklären (§ 11 Abs 6); das ist hier nicht berücksichtigt.

@key p42/t1/satz2 -/
def ergaenzungBis (wahltag : Datum) : Datum := tageVor wahltag 44

/-- § 42 Satz 3: Die neu genannte Person erhält den Rang der ersetzten.

@key p42/t1/satz1, p42/t1/satz3 -/
def ergaenzen (liste : List Nat) (ersetzt neuePerson : Nat) : List Nat :=
  liste.map fun p => if p = ersetzt then neuePerson else p

example : ergaenzen [1, 2, 3] 2 7 = [1, 7, 3] ∧ ergaenzen [1, 2, 3] 4 7 = [1, 2, 3] := by decide

/-- § 44 Abs 1 und § 45a Abs 4: letzter Tag, an dem die Landeswahlbehörde die Wahlvorschläge abschließt und überzählige Bewerber streicht.

@key p44/abs1/satz1, p45a/abs4/satz1 -/
def abschlussBis (wahltag : Datum) : Datum := tageVor wahltag 41

example : abschlussBis ⟨2027, 4, 11⟩ = ⟨2027, 3, 1⟩ := by decide +kernel

/-- § 43: Wer auf mehreren Vorschlägen desselben Wahlbezirks steht, erklärt sich binnen acht Tagen ab der Aufforderung,
spätestens aber am 48. Tag vor dem Wahltag.

@key p43/t1/satz1 -/
def erklaerungBis (wahltag aufforderung : Datum) : Datum :=
  if Datum.le (tageNach aufforderung 8) (tageVor wahltag 48) then tageNach aufforderung 8 else tageVor wahltag 48

/-- § 43 Sätze 2 und 3: auf welchem Vorschlag die Person bleibt. `eingegangen` sind die Vorschläge mit ihrem Namen in der
Reihenfolge des Einlangens; `gewaehlt` die rechtzeitige Erklärung. `none`, wenn die Liste leer ist oder die Erklärung einen Vorschlag nennt, auf
dem die Person nicht steht.

@key p43/t1/satz2-3 -/
def bleibtAuf (gewaehlt : Option Nat) (eingegangen : List Nat) : Option Nat :=
  match gewaehlt with
  | some g => if g ∈ eingegangen then some g else none
  | none => eingegangen.head?

example : bleibtAuf none [3, 8] = some 3 ∧ bleibtAuf (some 8) [3, 8] = some 8 ∧ bleibtAuf (some 5) [3, 8] = none ∧
    bleibtAuf none [] = none := by decide
example : erklaerungBis ⟨2027, 4, 11⟩ ⟨2027, 2, 1⟩ = ⟨2027, 2, 9⟩ ∧ erklaerungBis ⟨2027, 4, 11⟩ ⟨2027, 2, 20⟩ = ⟨2027, 2, 22⟩ ∧
    ergaenzungBis ⟨2027, 4, 11⟩ = ⟨2027, 2, 26⟩ := by decide +kernel

/-! ## Zurückziehen und Landeswahlvorschlag -/

/-- § 41 Abs 2: Zurückziehen einer Unterstützung nach dem Einlangen nur bei Irrtum, List oder Drohung (glaubhaft) und bis
zum 48. Tag vor dem Wahltag.

@key p41/abs2 -/
def unterstuetzungZurueck (irrtumListDrohung : Bool) (wahltag tag : Datum) : Option Bool :=
  if !abGeltungsbeginn wahltag then none else some (irrtumListDrohung && Datum.le tag (tageVor wahltag 48))

/-- § 45 Abs 1: Die Partei zieht den Vorschlag bis zum 44. Tag vor dem Wahltag zurück, unterschrieben von den drei
Mitgliedern des Landtages, die ihn unterschrieben haben, oder von der Hälfte der Unterstützenden. `gefertigt` sind die Unterstützenden, die
zurückziehen, `unterschrieben` die, die den Vorschlag unterstützt haben. `none` bei mehr Fertigenden als Unterstützenden.

@key p45/abs1 -/
def zurueckziehen (wahltag tag : Datum) (dreiMitglieder : Bool) (gefertigt unterschrieben : Nat) : Option Bool :=
  if !abGeltungsbeginn wahltag || unterschrieben < gefertigt then none
  else some (Datum.le tag (tageVor wahltag 44) && (dreiMitglieder || (decide (0 < gefertigt) && decide (unterschrieben ≤ 2 * gefertigt))))

/-- § 45 Abs 2: Verzichten alle Bewerber bis zum 48. Tag vor dem Wahltag, gilt der Vorschlag als zurückgezogen. `none` ohne Bewerber oder mit mehr Verzichtenden als Bewerbern.

@key p45/abs2 -/
def verzichtAllerWirkt (wahltag tag : Datum) (verzichtet bewerber : Nat) : Option Bool :=
  if !abGeltungsbeginn wahltag || bewerber = 0 || bewerber < verzichtet then none
  else some (Datum.le tag (tageVor wahltag 48) && decide (verzichtet = bewerber))

example : unterstuetzungZurueck true ⟨2027, 4, 11⟩ ⟨2027, 2, 22⟩ = some true ∧
    unterstuetzungZurueck true ⟨2027, 4, 11⟩ ⟨2027, 2, 23⟩ = some false ∧
    unterstuetzungZurueck false ⟨2027, 4, 11⟩ ⟨2027, 2, 1⟩ = some false := by decide +kernel
example : zurueckziehen ⟨2027, 4, 11⟩ ⟨2027, 2, 26⟩ false 60 120 = some true ∧
    zurueckziehen ⟨2027, 4, 11⟩ ⟨2027, 2, 26⟩ false 59 120 = some false ∧
    zurueckziehen ⟨2027, 4, 11⟩ ⟨2027, 2, 27⟩ true 0 120 = some false ∧
    zurueckziehen ⟨2027, 4, 11⟩ ⟨2027, 2, 26⟩ false 0 0 = some false ∧
    zurueckziehen ⟨2027, 4, 11⟩ ⟨2027, 2, 26⟩ true 121 120 = none := by decide +kernel
example : verzichtAllerWirkt ⟨2027, 4, 11⟩ ⟨2027, 2, 22⟩ 0 0 = none ∧ verzichtAllerWirkt ⟨2027, 4, 11⟩ ⟨2027, 2, 22⟩ 11 10 = none ∧
    verzichtAllerWirkt ⟨2027, 4, 11⟩ ⟨2027, 2, 22⟩ 1 1 = some true := by decide +kernel
example : verzichtAllerWirkt ⟨2027, 4, 11⟩ ⟨2027, 2, 22⟩ 10 10 = some true ∧
    verzichtAllerWirkt ⟨2027, 4, 11⟩ ⟨2027, 2, 22⟩ 9 10 = some false := by decide +kernel

/-- § 45a Abs 1 und 3: Der Landeswahlvorschlag gilt nur, wenn er rechtzeitig eingebracht ist, ein zustellungsbevollmächtigter
Vertreter eines Bezirksvorschlags mit derselben Parteibezeichnung unterschrieben hat, die Angaben des Abs 2 enthält
(`angabenVollstaendig`) und nur Personen aus eingebrachten Bezirksvorschlägen nennt.

@key p45a/abs1, p45a/abs2, p45a/abs3/satz1-3 -/
def landesvorschlag (wahltag tag : Datum) (minute : Nat) (vertreterUnterschrieb angabenVollstaendig : Bool) (liste inBezirken : List Nat) :
    Option Bool :=
  if !abGeltungsbeginn wahltag then none
  else (rechtzeitig wahltag tag minute).map fun r => r && vertreterUnterschrieb && angabenVollstaendig && liste.all (fun p => inBezirken.contains p)

example : landesvorschlag ⟨2027, 4, 11⟩ ⟨2027, 2, 17⟩ 700 true true [1, 2] [2, 1, 3] = some true ∧
    landesvorschlag ⟨2027, 4, 11⟩ ⟨2027, 2, 17⟩ 700 true true [1, 4] [2, 1, 3] = some false ∧
    landesvorschlag ⟨2027, 4, 11⟩ ⟨2027, 2, 17⟩ 700 false true [1] [1] = some false ∧
    landesvorschlag ⟨2027, 4, 11⟩ ⟨2027, 2, 17⟩ 700 true false [1] [1] = some false := by decide +kernel

/-- Grenzfälle: alle Bewerber unterschreiben, ein einzelner Fertigender, der 47. Tag, vor dem Geltungsbeginn. -/
example : vertreterwechselZulaessig false 9 9 = some true ∧ zurueckziehen ⟨2027, 4, 11⟩ ⟨2027, 2, 26⟩ false 1 2 = some true ∧
    verzichtAllerWirkt ⟨2027, 4, 11⟩ ⟨2027, 2, 23⟩ 10 10 = some false ∧
    landesvorschlag ⟨2021, 4, 11⟩ ⟨2021, 2, 17⟩ 700 true true [1] [1] = none := by decide +kernel

end AustrianLawLean.SbgLTWO.Vorschlag
