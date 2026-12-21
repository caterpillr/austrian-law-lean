import AustrianLawLean.GemeindeOrdnung.Beschluss

/-!
# Tiroler Gemeindeordnung 2001: Einberufung, Beschlussfähigkeit und Abstimmung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gemeindeordnung 2001, Tiroler, Gesetzesnummer 20000101, Fassung vom 21. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LTI…`):

* **§ 34 Abs 1** (`LTI40033543`): „Er hat den Gemeinderat innerhalb einer Woche zu einer Sitzung einzuberufen, wenn dies
  wenigstens ein Drittel der Mitglieder unter Angabe der Tagesordnung verlangt. Der Beginn einer solchen Sitzung ist auf einen
  Tag innerhalb von zwei Wochen nach dem Einlangen des Verlangens beim Gemeindeamt festzulegen.“
* **§ 34 Abs 2** (`LTI40033543`): „Die Einladung ist rechtzeitig, wenn sie spätestens fünf Werktage vor dem Beginn der Sitzung
  beim Mitglied des Gemeinderates eingelangt ist.“
* **§ 44** (`LTI40017009`): „Der Gemeinderat ist beschlussfähig, wenn mehr als die Hälfte seiner Mitglieder anwesend ist.“
* **§ 45 Abs 2** (`LTI40017010`): „Zu einem gültigen Beschluss des Gemeinderates ist, soweit gesetzlich nichts anderes bestimmt
  ist, die Mehrheit der Stimmen der anwesenden Mitglieder des Gemeinderates erforderlich. Stimmenthaltung gilt als Ablehnung.
  Bei Stimmengleichheit gilt ein Antrag als abgelehnt.“

## Rechtsprechung

Abgefragt am 21. Dezember 2026 über die RIS-Webseite: Normen „GdO Tir 2001 §34“ und „TGO 2001 §34“ (VwGH): je 0 Treffer; Suchworte „Tiroler Gemeindeordnung Einberufung Gemeinderat Werktage“: 0 Treffer; Index „Gemeindeordnung Tirol“ mit „Gemeinderat Sitzung“: zwei Treffer, davon VwGH 21. 5. 2015, Ra 2014/06/0024 (Beschlussunfähigkeit des Gemeindevorstandes wegen Befangenheit nach § 48 Abs 6; der Gemeindevorstand, nicht der Gemeinderat, daher für §§ 34, 44, 45 nicht einschlägig), und VwGH 19. 2. 1993, 89/17/0222 (Gemeindewahl). Länderübergreifend (VfGH) fand sich nichts zu Einberufung oder Beschlussfähigkeit, das diese Bestimmung betrifft (Treffer: Wahlanfechtungen und Halteverbotsverordnung Innsbruck).
Norm „GdO Tir 2001 §34“ und „§44“ (RIS-Schreibweise, VwGH, 21. Dezember 2026): je 0 Treffer; „§45“: ein Treffer, VwGH 22. 6. 2004, 2003/06/0184 (ECLI:AT:VWGH:2004:2003060184.X01, gelesen): ein Bescheid ohne rechtmäßig zustande gekommenen Kollegialbeschluss gilt als von einem unzuständigen Organ erlassen (Stammrechtssatz zum Gemeindevorstand; Übertragung auf Beschlüsse des Gemeinderats Analogie, nicht modelliert). Keine Entscheidung zu den Fünf-Werktage-Regeln gefunden; wie „fünf Werktage“ zu zählen ist, bleibt Lesart (siehe `## Lesarten`).

## Befunde

* **Fünf Werktage reichen (`rechtzeitig_fuenf_werktage`, Zahlenbeispiel).** Nach § 34 Abs 2 Satz 3 ist die Einladung rechtzeitig, „wenn“
  sie spätestens fünf Werktage vor dem Beginn der Sitzung eingelangt ist. Lesart: Das Modell liest das als hinreichende Bedingung
  (fünf Werktage reichen sicher). Ob eine Einladung mit vier Werktagen unrechtzeitig ist, sagt der Text nicht ausdrücklich;
  `rechtzeitigFestgestellt` ist dort `false` und heißt nur „nicht festgestellt“, nicht „unrechtzeitig“. Die Zahl der Werktage
  ist eine Eingabe; wie man Werktage zählt, sagt die Gemeindeordnung nicht.
* **Mehr als die Hälfte reicht zur Beschlussfähigkeit, genau die Hälfte nicht (`beschlussfaehig_haelfte_reicht_nicht`).** Anders
  als in Kärnten, der Steiermark, dem Burgenland und Niederösterreich verlangt Tirol nicht zwei Drittel.
* **Stimmengleichheit ist abgelehnt (`beschluss_gleichstand_abgelehnt`).** Enthaltung zählt als Nein.

## Nicht modelliert

* § 34 Abs 1 Satz 1 (vierteljährliche Mindestsitzung), § 34 Abs 1 Satz 2 (Einberufung „innerhalb einer Woche“ nach dem
  Verlangen) und Satz 3 (Beginn der Sitzung „innerhalb von zwei Wochen“): die Fristen sind nicht gerechnet, das Modell prüft
  nur das Drittel (`verlangenReicht`).
* § 34 Abs 2 Satz 1, 2 und 4 (schriftliche Einladung, Inhalt, Form der Zustellung, Telegrafie und automationsunterstützte
  Übermittlung) und § 34 Abs 3 (Befangenheit und Verhinderung).
* Die Zählung der Werktage: die Gemeindeordnung definiert „Werktag“ nicht; ob Samstage oder Feiertage zählen, ist offen.
  Das Modell nimmt die Zahl als Eingabe und entscheidet die Zählweise nicht.
* § 35 Abs 2 (Aufnahme von Verhandlungsgegenständen, die nicht auf der Tagesordnung stehen) und § 35 Abs 3 (Dringlichkeit mit
  zwei Dritteln): nicht modelliert.
* § 45 Abs 3 bis 5 (Gegenprobe, namentliche und geheime Abstimmung).

-/

-- Modultabelle: §§ 34 Abs 1 und 2, 44, 45 Abs 2 TirGO (Tirol) | `rechtzeitig_fuenf_werktage`, `beschlussfaehig_haelfte_reicht_nicht`, `TirGO.Gemeinderat.beschluss_gleichstand_abgelehnt`

namespace AustrianLawLean.TirGO.Gemeinderat

open AustrianLawLean.GemeindeOrdnung.Beschluss

/-- § 34 Abs 2 Satz 3: die Einladung ist rechtzeitig, wenn sie spätestens fünf Werktage vor der Sitzung eingelangt ist.
Lesart: ‚wenn‘ als hinreichende Bedingung; `true` heißt ‚steht als rechtzeitig fest‘, `false` heißt nur ‚nicht festgestellt‘,
nicht ‚unrechtzeitig‘ (Befund). Die Zahl der Werktage ist eine Eingabe; die Zählweise ist offen (Dateikopf). -/
def rechtzeitigFestgestellt (werktage : Nat) : Bool := 5 ≤ werktage

/-- § 44: beschlussfähig, wenn mehr als die Hälfte der Mitglieder anwesend ist. -/
def beschlussfaehig (anwesend mitglieder : Nat) : Bool := mehrAlsHaelfteDerMitglieder anwesend mitglieder

/-- § 34 Abs 1 Satz 2: ein Drittel der Mitglieder verlangt die Einberufung. -/
def verlangenReicht (verlangende mitglieder : Nat) : Bool := mindestensEinTeil 3 verlangende mitglieder

/-- § 45 Abs 2: die Mehrheit der Stimmen der anwesenden Mitglieder; Enthaltung gilt als Nein; bei Gleichstand ist der
Antrag abgelehnt. -/
def beschluss (ja anwesend : Nat) : Ergebnis := einfacheMehrheit ja anwesend

/-! ## Einberufung -/

/-- Beispiel: fünf Werktage stehen als rechtzeitig fest; bei vier steht es nicht fest. -/
example : rechtzeitigFestgestellt 5 = true ∧ rechtzeitigFestgestellt 4 = false := by decide

/-- Grenze: fünf Werktage stehen als rechtzeitig fest, bei vier Werktagen steht das nicht fest (ob die Einladung dann
unrechtzeitig ist, sagt der Text nicht; Lesart im Befund). -/
theorem rechtzeitig_fuenf_werktage : rechtzeitigFestgestellt 5 = true ∧ rechtzeitigFestgestellt 4 = false := by
  decide

/-! ## Beschlussfähigkeit -/

/-- Beispiel: zehn Mitglieder, sechs Anwesende sind beschlussfähig (mehr als die Hälfte); fünf nicht. -/
example : beschlussfaehig 6 10 = true ∧ beschlussfaehig 5 10 = false := by decide

/-- Beschlussfähig genau dann, wenn mehr als die Hälfte der Mitglieder anwesend ist (`mitglieder < 2 * anwesend`), für alle Zahlen.
Ausgewiesen: Der Satz entfaltet nur die Definition `beschlussfaehig`. -/
theorem beschlussfaehig_mehr_als_haelfte (a m : Nat) : beschlussfaehig a m = true ↔ m < 2 * a := by
  simp [beschlussfaehig, mehrAlsHaelfteDerMitglieder]

/-- Mehr als die Hälfte heißt bei geradem Mitgliederstand `2 * n`: genau die Hälfte (`n` Anwesende) reicht nicht. -/
theorem beschlussfaehig_haelfte_reicht_nicht (n : Nat) : beschlussfaehig n (2 * n) = false := by
  unfold beschlussfaehig mehrAlsHaelfteDerMitglieder
  simp only [decide_eq_false_iff_not]
  omega

/-! ## Beschluss -/

/-- Beispiel: sechs von zehn Anwesenden stimmen zu, das reicht; fünf von zehn nicht. -/
example : beschluss 6 10 = .angenommen ∧ beschluss 5 10 = .abgelehnt := by decide

/-- Gleichstand ist nie angenommen (§ 45 Abs 2 Satz 3). -/
theorem beschluss_gleichstand_abgelehnt (n : Nat) : beschluss n (2 * n) = .abgelehnt := by
  unfold beschluss
  exact einfacheMehrheit_gleichstand n

/-- Grenze des Verlangens (1/3 der Mitglieder): bei 9 Mitgliedern reichen 3, 2 nicht. -/
example : verlangenReicht 3 9 = true ∧ verlangenReicht 2 9 = false := by decide

end AustrianLawLean.TirGO.Gemeinderat
