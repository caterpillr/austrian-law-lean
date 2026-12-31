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
* Eine Selbstauflösung auf der Tagesordnung braucht mindestens 27 Anwesende und zwei Drittel der Anwesenden als Zustimmung
  (`selbstaufloesungW`). Mit 26 Anwesenden ist sie ausgeschlossen. Kommt es darauf an, ob angezeigte Enthaltungen mitzählen: offen.
* Ist die Beschlussfähigkeit nicht gegeben, wird der Punkt bei der ersten Behandlung vertagt; bei der zweiten Behandlung gilt er als
  erledigt (`beschlussW`, `vertagt_ohne_quorum`, `erledigt_ohne_quorum_zweite`).
* Gleichstand ist Ablehnung. Angezeigte Enthaltungen zählen bei der Abstimmung nicht als anwesend (`beschlussW`).
* Der Stadtsenat hat 7 bis 9 Mitglieder, wenn kein Anspruch auf die fünfte oder sechste weitere Stelle besteht (`stadtsenat_bereich`).
  Mit Anspruch auf die fünfte Stelle sind es 8 oder 9, mit Anspruch auf die sechste genau 9.

## Annahmen

* Der Bürgermeister gehört zu den 40 Mitgliedern des Gemeinderates. Die Zahl der Anwesenden (`anwesend`) zählt ihn mit.
* Anwesende, die weder stimmen noch eine Enthaltung angezeigt haben: Ob die Mehrheit der abgegebenen Stimmen genügt oder die
  Mehrheit der Anwesenden nötig ist, bleibt `offen`.
* Zwei-Drittel-Mehrheiten (§ 10 Abs 2 lit a und § 20a Abs 5 im Schwestermodul): Ob angezeigte Enthaltungen aus dem Nenner fallen,
  wird nicht entschieden; verschiedene Ergebnisse sind `offen`.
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
* Volksbefragung (§ 43 Abs 2) und andere abweichende Erfordernisse („soweit gesetzlich nichts anderes bestimmt ist“).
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

/-- Zwei Lesarten: Stimmen sie überein, gilt das Ergebnis, sonst `offen`. -/
def beide (x y : Wertung) : Wertung := if x = y then x else .offen

/-- Ausgang der einfachen Mehrheit nach § 22 Abs 2. `enthalten` sind die vor der Abstimmung angezeigten Enthaltungen; sie zählen
als nicht anwesend. Stimmt die Mehrheit der übrigen Anwesenden zu, ist der Antrag angenommen; sind es nicht mehr Ja- als
Nein-Stimmen, ist er abgelehnt. Mehr Ja als Nein, aber nicht die Mehrheit der übrigen Anwesenden (Anwesende ohne Stimme und ohne
Anzeige): `offen`, weil „Mehrheit der Stimmen der anwesenden Mitglieder“ beide Lesarten zulässt. Unmögliche Eingaben: `offen`.
    @key p22/abs2 -/
def abstimmungW (anwesend enthalten ja nein : Nat) : Ergebnis :=
  if anwesend < enthalten + ja + nein then .offen
  else if ja ≤ nein then .abgelehnt
  else if anwesend - enthalten < 2 * ja then .angenommen
  else .offen

/-- Ausgang eines Tagesordnungspunktes: angenommen, abgelehnt, vertagt (erste Behandlung ohne Beschlussfähigkeit, § 22 Abs 1 Satz 2),
erledigt (zweite Behandlung ohne Beschlussfähigkeit, § 22 Abs 1 Satz 3) oder offen. -/
inductive Ausgang where
  | angenommen
  | abgelehnt
  | vertagt
  | erledigt
  | offen
  deriving DecidableEq, Repr

/-- Ausgang eines Beschlusses im Regelfall des § 22. `zweite` sagt, ob es die zweite Behandlung desselben Punktes ist. Ohne
Beschlussfähigkeit wird vertagt oder, bei der zweiten Behandlung, erledigt. Sind erst ohne die Enthaltenden zu wenige anwesend,
`offen` (der Text sagt nicht, ob sie auch für die Beschlussfähigkeit wegfallen). Unmögliche Eingaben: `offen`.
    @key p22/abs1 @key p22/abs2 -/
def beschlussW (zweite : Bool) (anwesend enthalten ja nein : Nat) : Ausgang :=
  if anwesend < enthalten + ja + nein then .offen
  else match beschlussfaehigW anwesend with
    | .nein => if zweite then .erledigt else .vertagt
    | .offen => .offen
    | .ja =>
      if beschlussfaehigW (anwesend - enthalten) ≠ .ja then .offen
      else match abstimmungW anwesend enthalten ja nein with
        | .angenommen => .angenommen
        | .abgelehnt => .abgelehnt
        | .offen => .offen

/-- Selbstauflösung nach § 10 Abs 2 lit a, nur wenn sie auf der Tagesordnung steht (§ 20a Abs 5 Satz 2): mindestens zwei Drittel der
Mitglieder sind anwesend, und zwei Drittel der anwesenden Mitglieder stimmen zu. Ob angezeigte Enthaltungen (§ 22 Abs 2) dabei
mitzählen, ist offen: Gehen beide Rechnungen verschieden aus, `offen`.
    @key p10/abs2/lita -/
def selbstaufloesungW (aufTagesordnung : Bool) (anwesend enthalten ja nein : Nat) : Wertung :=
  if !aufTagesordnung then .nein
  else if anwesend < enthalten + ja + nein then .offen
  else Wertung.und
    (beide (pruefeZahl anwesend mitglieder (mindestensZweiDrittel anwesend mitglieder))
      (pruefeZahl (anwesend - enthalten) mitglieder (mindestensZweiDrittel (anwesend - enthalten) mitglieder)))
    (beide (pruefeZahl ja anwesend (mindestensZweiDrittel ja anwesend))
      (pruefeZahl ja (anwesend - enthalten) (mindestensZweiDrittel ja (anwesend - enthalten))))

/-- Ohne Beschlussfähigkeit wird der Punkt bei der ersten Behandlung vertagt. -/
theorem vertagt_ohne_quorum (a e j n : Nat) (hm : e + j + n ≤ a) (h : beschlussfaehigW a = .nein) :
    beschlussW false a e j n = .vertagt := by
  simp [beschlussW, Nat.not_lt.mpr hm, h]

/-- Ohne Beschlussfähigkeit wird der Punkt bei der zweiten Behandlung erledigt. -/
theorem erledigt_ohne_quorum_zweite (a e j n : Nat) (hm : e + j + n ≤ a) (h : beschlussfaehigW a = .nein) :
    beschlussW true a e j n = .erledigt := by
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

/-- Beispiel: Angezeigte Enthaltungen zählen nicht als anwesend. Bei 30 Anwesenden mit 5 Enthaltungen sind 13 gegen 12 eine
Annahme; 12 gegen 12 mit 6 Enthaltungen ist abgelehnt. 10 gegen 9 bei 11 Schweigenden ist offen, ebenso, wenn ohne die 11
Enthaltenden nur 19 anwesend sind. -/
example : beschlussW false 30 5 13 12 = .angenommen ∧ beschlussW false 30 6 12 12 = .abgelehnt ∧
    beschlussW false 30 0 10 9 = .offen ∧ beschlussW false 30 11 10 9 = .offen := by
  decide +kernel

/-- Beispiel: Ohne Beschlussfähigkeit (20 Anwesende) wird vertagt, bei der zweiten Behandlung erledigt. -/
example : beschlussW false 20 0 10 0 = .vertagt ∧ beschlussW true 20 0 10 0 = .erledigt := by
  decide +kernel

/-- Beispiel: Die Selbstauflösung auf der Tagesordnung braucht 27 Anwesende und zwei Drittel der Anwesenden. Bei 40 Anwesenden mit
6 Enthaltungen sind 24 Ja nur ohne die Enthaltenden zwei Drittel: offen. -/
example : selbstaufloesungW true 27 0 18 9 = .ja ∧ selbstaufloesungW true 26 0 17 9 = .nein ∧
    selbstaufloesungW true 40 0 1 0 = .nein ∧ selbstaufloesungW false 27 0 18 9 = .nein ∧
    selbstaufloesungW true 40 6 24 10 = .offen := by
  decide +kernel

/-- Beispiel: Beim Anspruch auf die fünfte Stelle sind vier weitere Mitglieder unzulässig, fünf und sechs zulässig; beim Anspruch auf die
sechste Stelle nur sechs. -/
example : weitereStadtraeteW .fuenfterWeiterer 4 = .nein ∧ weitereStadtraeteW .fuenfterWeiterer 5 = .ja ∧
    weitereStadtraeteW .sechsterWeiterer 5 = .nein := by
  decide +kernel

end AustrianLawLean.InnsbruckStR.Gemeinderat
