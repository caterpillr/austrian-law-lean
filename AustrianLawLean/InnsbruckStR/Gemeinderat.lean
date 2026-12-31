import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Innsbrucker Stadtrecht 1975 (Tirol): Gemeinderat, Stadtsenat, Beschlussfähigkeit und Abstimmung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Innsbrucker Stadtrecht 1975, Gesetz, Gesetzesnummer `20000196`, Fassung vom 31. Dezember 2026, CC BY 4.0.
Fassung: Gesetzesnummer `20000196`, § 10 (`LTI40050661`), § 11 (`LTI40032702`), § 22 (`LTI40050669`).

Zitate (wörtlich, aus dem Volltext):

* **§ 10 Abs 1:** „Die Zahl der Mitglieder des Gemeinderates beträgt 40.“
* **§ 10 Abs 2 lit a:** „… bei Anwesenheit von mindestens zwei Dritteln seiner Mitglieder mit einer Mehrheit von zwei Dritteln der
  anwesenden Mitglieder seine Auflösung beschließt (Selbstauflösung) …“
* **§ 11 Satz 1:** „Der Stadtsenat besteht aus dem Bürgermeister, dem ersten und dem zweiten Bürgermeister-Stellvertreter sowie
  mindestens vier und höchstens sechs weiteren Mitgliedern (Stadträte).“
* **§ 11 lit a:** „… des fünften weiteren Mitgliedes des Stadtsenates, so hat der Gemeinderat die Anzahl der weiteren Mitglieder
  entweder mit fünf oder mit sechs festzusetzen;“
* **§ 11 lit b:** „… des sechsten weiteren Mitgliedes des Stadtsenates, so beträgt die Anzahl der weiteren Mitglieder sechs.“
* **§ 22 Abs 1:** „Der Gemeinderat ist, soweit gesetzlich nichts anderes bestimmt ist, beschlussfähig, wenn mehr als die Hälfte
  seiner Mitglieder anwesend ist.“
* **§ 22 Abs 2:** „Zu einem gültigen Beschluss des Gemeinderates ist, soweit gesetzlich nichts anderes bestimmt ist, die Mehrheit der
  Stimmen der anwesenden Mitglieder erforderlich. … Bei der Abstimmung zählen sie als nicht anwesend. Bei Stimmengleichheit gilt ein
  Antrag als abgelehnt.“

## Geltungsbeginn

Modelliert sind die heute geltenden Fassungen: § 10 und § 22 seit 4. Mai 2024, § 11 seit 16. Mai 2012. Die früheren Fassungen (§ 10 ab
1. Februar 2022, § 22 ab 23. November 2021, § 11 ab 1998) sind nicht gelesen. Nur die Funktion `beschlussfaehig` gibt für einen Stichtag
vor dem Beginn der Fassung `none`. Die übrigen rechnen den Wortlaut der heutigen Fassung und sind für frühere Stichtage nicht zu verwenden.

## Rechtsprechung

Normabfragen `Innsbrucker Stadtrecht 1975` § 10, § 11 und § 22 (Vwgh, Lvwg, Vfgh, Justiz) ohne Treffer; Titel-Suche ohne Treffer.
Eine Normabfrage auf § 20 (Vfgh V55/2014) nennt § 20 nur in der Normenliste einer Verordnung; sie betrifft nicht den Inhalt der
Vorschrift und wird hier nicht verwendet.

## Spannungen

Keine.

## Befunde

* Der Gemeinderat ist beschlussfähig, wenn mehr als die Hälfte der 40 Mitglieder anwesend ist, also ab 21 Anwesenden (`beschlussfaehigW`).
* Eine Selbstauflösung auf der Tagesordnung braucht mindestens 27 Anwesende und zwei Drittel aller Anwesenden als Zustimmung
  (`selbstaufloesungW`). Mit 26 Anwesenden ist sie ausgeschlossen, auch wenn alle zustimmen; ein Zustimmender von 40 Anwesenden genügt nicht.
* Ist die Beschlussfähigkeit nicht gegeben, wird der Punkt bei der ersten Behandlung vertagt; bei der zweiten Behandlung gilt er als
  erledigt (`beschlussW`, `vertagt_ohne_quorum`, `erledigt_ohne_quorum_zweite`).
* Gleichstand ist Ablehnung. Enthaltende zählen nicht als anwesend und damit weder für noch gegen den Antrag (`beschlussW`).
* Der Stadtsenat hat 7 bis 9 Mitglieder, wenn kein Anspruch auf die fünfte oder sechste weitere Stelle besteht (`stadtsenat_bereich`).
  Mit Anspruch auf die fünfte Stelle sind es 8 oder 9, mit Anspruch auf die sechste genau 9.

## Annahmen

* Der Bürgermeister gehört zu den 40 Mitgliedern des Gemeinderates. Die Zahl der Anwesenden (`anwesend`) zählt ihn mit.
* Einfache Mehrheit (§ 22 Abs 2): Die Stimmenden sind die Ja- und Nein-Stimmen. Enthaltende zählen nach dem letzten Satz des Absatzes als
  nicht anwesend. Anwesende, die weder zustimmen noch ablehnen, werden hier als Enthaltende gelesen (Lesart; der Text sagt es nicht
  ausdrücklich). Angenommen ist ein Antrag mit mehr Ja- als Nein-Stimmen.
* Zwei-Drittel-Mehrheiten (§ 10 Abs 2 lit a und § 20a Abs 5 im Schwestermodul) rechnen mit allen Anwesenden als Nenner, nicht mit den
  Stimmenden (Lesart; der Text nennt die „anwesenden Mitglieder“ ohne ausdrückliche Ausnahme).
* Der Anspruch nach § 11 (Stellen nach den §§ 77 bis 81 der Innsbrucker Wahlordnung 2011) ist eine Tatsache aus der Wahl und wird als
  Eingabe übergeben. Das Modell rechnet die Wahl selbst nicht nach.
* Ob es die zweite Behandlung desselben Punktes ist (§ 22 Abs 1 Satz 2 und 3), ist eine Tatsache und wird als Eingabe übergeben.

## Nicht modelliert

* @nicht-modelliert 20000196/p10/abs2/satz1: Wahlgründe nach der Innsbrucker Wahlordnung 2011 (Wahlrecht, nicht gerechnet).
* @nicht-modelliert 20000196/p10/abs2/litb: Auflösung durch die Aufsichtsbehörde (§ 47 Abs 4, § 48 Abs 3, § 82 Abs 1): Aufsichtsverfahren.
* @nicht-modelliert 20000196/p10/abs3: Fortführung der Geschäfte nach § 82 Abs 2 bis 5 (Aufsicht).
* @nicht-modelliert 20000196/p11: Beschluss des Gemeinderates über die Zahl der weiteren Mitglieder selbst (Beschluss, kein Schwellenwert).
  Der letzte Satz des § 11 (Erstreckung auf den Unterlegenen der engeren Wahl) wird nur als Eingabe `Anspruch` erfasst.
* @nicht-modelliert 20000196/p22/abs1: Vertagen auf die nächste Sitzung und Behandlung dort: als Ausgang `vertagt` erfasst; was danach
  geschieht, ist nicht gerechnet.
* @nicht-modelliert 20000196/p22/abs3: Art der Abstimmung (mündlich, namentlich, Stimmzettel, elektronisch) und Wahlen mit Stimmzetteln.
* Befangenheit (§ 23) und die Frage, ob Befangene zur Beschlussfähigkeit zählen: nicht gelesen, nicht gerechnet.
* Zwei-Drittel-Erfordernisse anderer Vorschriften des Stadtrechts (etwa §§ 17 Abs 2, 27 Abs 2, 35a Abs 4, 89): nicht gelesen, nicht gerechnet.
-/

-- Modultabelle: §§ 10, 11 und 22 Innsbrucker Stadtrecht 1975 | `beschlussfaehigW`, `vertagt_ohne_quorum`, `stadtsenat_bereich`

namespace AustrianLawLean.InnsbruckStR.Gemeinderat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen (seit)

/-- Geltungsbeginn der Fassung von § 10 und § 22 (seit 4. Mai 2024). -/
def beginnNeu : Datum := ⟨2024, 5, 4⟩

/-- Geltungsbeginn der Fassung von § 11 und § 20a (seit 16. Mai 2012). -/
def beginn2012 : Datum := ⟨2012, 5, 16⟩

/-- Zahl der Mitglieder des Gemeinderates.
    @key p10/abs1 -/
def mitglieder : Nat := 40

/-- Anspruch auf eine Stelle des Stadtsenates nach der Innsbrucker Wahlordnung 2011 (§§ 77 bis 81; Eingabe aus der Wahl). -/
inductive Anspruch where
  /-- Kein Anspruch auf die fünfte oder sechste weitere Stelle. -/
  | keiner
  /-- Die Wählergruppe hat erst Anspruch auf die fünfte weitere Stelle (§ 11 lit a). -/
  | fuenfterWeiterer
  /-- Die Wählergruppe hat erst Anspruch auf die sechste weitere Stelle (§ 11 lit b). -/
  | sechsterWeiterer
  deriving DecidableEq, Repr

/-- Zulässige Zahl der weiteren Mitglieder des Stadtsenates (Stadträte) nach § 11 Satz 1 mit lit a und lit b: ohne Anspruch vier bis
sechs, mit Anspruch auf die fünfte Stelle fünf oder sechs, mit Anspruch auf die sechste Stelle sechs.
    @key p11 -/
def weitereStadtraeteW (anspruch : Anspruch) (n : Nat) : Wertung :=
  match anspruch with
  | .keiner => Wertung.ofBool (decide (4 ≤ n) && decide (n ≤ 6))
  | .fuenfterWeiterer => Wertung.ofBool (decide (5 ≤ n) && decide (n ≤ 6))
  | .sechsterWeiterer => Wertung.ofBool (decide (n = 6))

/-- Größe des Stadtsenates: der Bürgermeister, der erste und der zweite Bürgermeister-Stellvertreter und die weiteren Mitglieder
(§ 11 Satz 1). Die Zahl ist eine Summe. -/
def stadtsenatGroesse (weitere : Nat) : Nat := 3 + weitere

/-- Beschlussfähigkeit nach § 22 Abs 1: mehr als die Hälfte der Mitglieder ist anwesend. Mehr Anwesende als Mitglieder sind eine
unmögliche Eingabe: `offen`.
    @key p22/abs1 -/
def beschlussfaehigW (anwesend : Nat) : Wertung :=
  pruefeZahl anwesend mitglieder (mehrAlsHaelfteDerMitglieder anwesend mitglieder)

/-- Beschlussfähigkeit mit Geltungsbeginn; davor `none`. -/
def beschlussfaehig (stichtag : Datum) (anwesend : Nat) : Option Wertung :=
  seit beginnNeu stichtag (beschlussfaehigW anwesend)

/-- Ausgang der einfachen Mehrheit nach § 22 Abs 2: `ja` und `nein` sind die Stimmenden, weil Enthaltende als nicht anwesend
zählen (letzter Satz des Absatzes). Mehr Ja- als Nein-Stimmen nehmen den Antrag an, Gleichstand lehnt ab.
    @key p22/abs2 -/
def abstimmungW (ja nein : Nat) : Ergebnis :=
  einfacheMehrheit ja (ja + nein)

/-- Ausgang eines Tagesordnungspunktes: angenommen, abgelehnt, vertagt (erste Behandlung ohne Beschlussfähigkeit, § 22 Abs 1 Satz 2),
erledigt (zweite Behandlung ohne Beschlussfähigkeit, § 22 Abs 1 Satz 3) oder offen. -/
inductive Ausgang where
  | angenommen
  | abgelehnt
  | vertagt
  | erledigt
  | offen
  deriving DecidableEq, Repr

/-- Ausgang eines Beschlusses. `zweite` sagt, ob es die zweite Behandlung desselben Punktes ist. Ohne Beschlussfähigkeit wird vertagt
oder, bei der zweiten Behandlung, erledigt, auch wenn alle Stimmenden zustimmen. Mehr Stimmen als Anwesende sind eine unmögliche
Eingabe: `offen`.
    @key p22/abs1 @key p22/abs2 -/
def beschlussW (zweite : Bool) (anwesend ja nein : Nat) : Ausgang :=
  if anwesend < ja + nein then .offen
  else match beschlussfaehigW anwesend with
    | .nein => if zweite then .erledigt else .vertagt
    | .offen => .offen
    | .ja => match abstimmungW ja nein with
      | .angenommen => .angenommen
      | .abgelehnt => .abgelehnt
      | .offen => .offen

/-- Selbstauflösung nach § 10 Abs 2 lit a, nur wenn sie auf der Tagesordnung steht (§ 20a Abs 5 Satz 2): mindestens zwei Drittel der
Mitglieder sind anwesend, und zwei Drittel aller Anwesenden stimmen zu (Lesart, siehe Dateikopf). Die Auflösung ist nur ein Auslöser für
eine Wahl; die Folgen regelt § 10 Abs 2 nicht hier.
    @key p10/abs2/lita -/
def selbstaufloesungW (aufTagesordnung : Bool) (anwesend ja nein : Nat) : Wertung :=
  if !aufTagesordnung then .nein
  else if anwesend < ja + nein then .offen
  else Wertung.und (pruefeZahl anwesend mitglieder (mindestensZweiDrittel anwesend mitglieder))
    (pruefeZahl ja anwesend (mindestensZweiDrittel ja anwesend))

/-- Ohne Beschlussfähigkeit wird der Punkt bei der ersten Behandlung vertagt. -/
theorem vertagt_ohne_quorum (a j n : Nat) (hm : j + n ≤ a) (h : beschlussfaehigW a = .nein) :
    beschlussW false a j n = .vertagt := by
  simp [beschlussW, Nat.not_lt.mpr hm, h]

/-- Ohne Beschlussfähigkeit wird der Punkt bei der zweiten Behandlung erledigt. -/
theorem erledigt_ohne_quorum_zweite (a j n : Nat) (hm : j + n ≤ a) (h : beschlussfaehigW a = .nein) :
    beschlussW true a j n = .erledigt := by
  simp [beschlussW, Nat.not_lt.mpr hm, h]

/-- **Satz:** Ist der Stadtsenat ohne Anspruch auf eine der beiden zusätzlichen Stellen zulässig (vier bis sechs weitere Mitglieder),
hat er insgesamt sieben bis neun Mitglieder. -/
theorem stadtsenat_bereich (n : Nat) (h : weitereStadtraeteW .keiner n = .ja) :
    7 ≤ stadtsenatGroesse n ∧ stadtsenatGroesse n ≤ 9 := by
  unfold weitereStadtraeteW stadtsenatGroesse at *
  by_cases h4 : 4 ≤ n <;> by_cases h6 : n ≤ 6 <;> simp_all [Wertung.ofBool] <;> omega

/-- Beispiel: 21 von 40 Mitgliedern sind beschlussfähig, 20 nicht, 41 Anwesende sind unmöglich. -/
example : beschlussfaehigW 21 = .ja ∧ beschlussfaehigW 20 = .nein ∧ beschlussfaehigW 41 = .offen := by
  decide +kernel

/-- Beispiel: Enthaltende zählen nicht als anwesend. Bei 30 Anwesenden stimmen 10 zu, 9 dagegen und 11 enthalten sich: angenommen.
Mit 10 zu 10 (10 Enthaltungen) ist es ein Gleichstand und abgelehnt. -/
example : beschlussW false 30 10 9 = .angenommen ∧ beschlussW false 30 10 10 = .abgelehnt := by
  decide +kernel

/-- Beispiel: Ohne Beschlussfähigkeit (20 Anwesende) wird vertagt, bei der zweiten Behandlung erledigt, auch wenn alle stimmen. -/
example : beschlussW false 20 10 0 = .vertagt ∧ beschlussW true 20 10 0 = .erledigt := by
  decide +kernel

/-- Beispiel: Die Selbstauflösung auf der Tagesordnung braucht 27 Anwesende und zwei Drittel aller Anwesenden; 26 genügen nicht, und
ein Zustimmender von 40 Anwesenden reicht nicht. Ohne Tagesordnungsstand ist sie unzulässig. -/
example : selbstaufloesungW true 27 18 9 = .ja ∧ selbstaufloesungW true 26 17 9 = .nein ∧
    selbstaufloesungW true 40 1 0 = .nein ∧ selbstaufloesungW false 27 18 9 = .nein := by
  decide +kernel

/-- Beispiel: Beim Anspruch auf die fünfte Stelle sind vier weitere Mitglieder unzulässig, fünf und sechs zulässig; beim Anspruch auf die
sechste Stelle nur sechs. -/
example : weitereStadtraeteW .fuenfterWeiterer 4 = .nein ∧ weitereStadtraeteW .fuenfterWeiterer 5 = .ja ∧
    weitereStadtraeteW .sechsterWeiterer 5 = .nein := by
  decide +kernel

end AustrianLawLean.InnsbruckStR.Gemeinderat
