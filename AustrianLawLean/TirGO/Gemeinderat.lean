import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.Grundlagen.Wertung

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
* **§ 34 Abs 3** (`LTI40033543`), letzter Satz, zur Einberufung eines Ersatzmitgliedes: „Hiebei kann von den Erfordernissen nach
  Abs. 2 erster und dritter Satz insoweit abgegangen werden, als es zur rechtzeitigen Verständigung des Ersatzmitgliedes
  erforderlich ist.“
* **§ 44** (`LTI40017009`): „Der Gemeinderat ist beschlussfähig, wenn mehr als die Hälfte seiner Mitglieder anwesend ist.“
* **§ 45 Abs 2** (`LTI40017010`): „Zu einem gültigen Beschluss des Gemeinderates ist, soweit gesetzlich nichts anderes bestimmt
  ist, die Mehrheit der Stimmen der anwesenden Mitglieder des Gemeinderates erforderlich. Stimmenthaltung gilt als Ablehnung.
  Bei Stimmengleichheit gilt ein Antrag als abgelehnt.“

## Rechtsprechung

Abgefragt am 21. Dezember 2026 über die RIS-Webseite: Normen ‚GdO Tir 2001 §34‘ und ‚TGO 2001 §34‘ (VwGH): je 0 Treffer; Suchworte ‚Tiroler Gemeindeordnung Einberufung Gemeinderat Werktage‘: 0 Treffer; Index ‚Gemeindeordnung Tirol‘ mit ‚Gemeinderat Sitzung‘: zwei Treffer, davon VwGH 21. 5. 2015, Ra 2014/06/0024 (Beschlussunfähigkeit des Gemeindevorstandes wegen Befangenheit nach § 48 Abs 6; der Gemeindevorstand, nicht der Gemeinderat, daher für §§ 34, 44, 45 nicht einschlägig), und VwGH 19. 2. 1993, 89/17/0222 (Gemeindewahl). Länderübergreifend (VfGH) fand sich nichts zu Einberufung oder Beschlussfähigkeit, das diese Bestimmung betrifft (Treffer: Wahlanfechtungen und Halteverbotsverordnung Innsbruck).
Norm ‚GdO Tir 2001 §34‘ und ‚§44‘ (RIS-Schreibweise, VwGH, 21. Dezember 2026): je 0 Treffer; ‚§45‘: ein Treffer, VwGH 22. 6. 2004, 2003/06/0184 (ECLI:AT:VWGH:2004:2003060184.X01, gelesen): ein Bescheid ohne rechtmäßig zustande gekommenen Kollegialbeschluss gilt als von einem unzuständigen Organ erlassen (Stammrechtssatz zum Gemeindevorstand; Übertragung auf Beschlüsse des Gemeinderats Analogie, nicht modelliert). Keine Entscheidung zu den Fünf-Werktage-Regeln gefunden; wie ‚fünf Werktage‘ zu zählen ist, bleibt offen.

## Befunde

* **Fünf Werktage reichen (`rechtzeitig_ab_fuenf_werktagen`).** Darunter hängt das Ergebnis an der Lesart (`rechtzeitig_unter_fuenf_werktagen`):
  Liest man den dritten Satz als Erfordernis, ist die Einladung nicht rechtzeitig; liest man das „wenn“ nur als hinreichend,
  bleibt es offen. Ohne Wahl der Lesart ist es offen.
* **Mehr als die Hälfte reicht zur Beschlussfähigkeit, genau die Hälfte nicht (`beschlussfaehig_haelfte_reicht_nicht`).** Anders
  als in Kärnten, der Steiermark, dem Burgenland und Niederösterreich verlangt Tirol nicht zwei Drittel.
* **Stimmengleichheit ist abgelehnt (`tir_beschluss_gleichstand_abgelehnt`).** Enthaltung zählt als Nein.

## Nicht modelliert

* § 34 Abs 1 Satz 1 (vierteljährliche Mindestsitzung), § 34 Abs 1 Satz 2 (Einberufung „innerhalb einer Woche“ nach dem
  Verlangen) und Satz 3 (Beginn der Sitzung „innerhalb von zwei Wochen“): die Fristen sind nicht gerechnet, das Modell prüft
  nur das Drittel (`TirGO.Gemeinderat.verlangenReicht`).
* § 34 Abs 2 Satz 1, 2 und 4 (schriftliche Einladung, Inhalt, Form der Zustellung, Telegrafie und automationsunterstützte
  Übermittlung) und § 34 Abs 3 (Befangenheit und Verhinderung).
* Die Zählung der Werktage: die Gemeindeordnung definiert „Werktag“ nicht; ob Samstage oder Feiertage zählen, ist offen.
  Das Modell nimmt die Zahl als Eingabe und entscheidet die Zählweise nicht.
* § 35 Abs 2 (Aufnahme von Verhandlungsgegenständen, die nicht auf der Tagesordnung stehen) und § 35 Abs 3 (Dringlichkeit mit
  zwei Dritteln): nicht modelliert.
* § 45 Abs 3 bis 5 (Gegenprobe, namentliche und geheime Abstimmung).
* „soweit gesetzlich nichts anderes bestimmt ist“ (§ 45 Abs 2): abweichende Mehrheiten sind nicht gerechnet; `TirGO.Gemeinderat.beschluss` ist nur
  der Regelfall.

## Lesarten

* „Die Einladung ist rechtzeitig, wenn sie spätestens fünf Werktage …“ (§ 34 Abs 2): Für die hinreichende Bedingung spricht das
  Wort „wenn“ ohne „nur“. Dafür, dass es auch eine notwendige Bedingung ist, spricht, dass § 34 Abs 3 die Sätze eins und drei des
  Abs 2 „Erfordernisse“ nennt, von denen abgegangen werden kann. Das Modell führt die Frage als Eingabe notwendig.
* Das Modell betrifft die Einladung eines Mitgliedes. Die Abweichung für Ersatzmitglieder nach § 34 Abs 3 ist nicht gerechnet.

-/

-- Modultabelle: §§ 34 Abs 1 und 2, 44, 45 Abs 2 TirGO (Tirol) | `rechtzeitig_ab_fuenf_werktagen`, `rechtzeitig_unter_fuenf_werktagen`, `beschlussfaehig_haelfte_reicht_nicht`, `tir_beschluss_gleichstand_abgelehnt`

namespace AustrianLawLean.TirGO.Gemeinderat

open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.Grundlagen.Wertung

/-- § 34 Abs 2 Satz 3: die Einladung ist rechtzeitig, wenn sie spätestens fünf Werktage vor der Sitzung eingelangt ist. notwendig
ist die Lesart, ob dieser Satz zugleich ein Erfordernis ist (so § 34 Abs 3): nur dann ist eine spätere Einladung nicht
rechtzeitig, sonst bleibt es offen. Die Zahl der Werktage ist eine Eingabe; die Zählweise ist offen (Dateikopf). -/
def rechtzeitig (werktage : Nat) (notwendig : Wertung) : Wertung :=
  if 5 ≤ werktage then .ja else match notwendig with
    | .ja => .nein
    | .nein => .offen
    | .offen => .offen

/-- § 44: beschlussfähig, wenn mehr als die Hälfte der Mitglieder anwesend ist. -/
def beschlussfaehig (anwesend mitglieder : Nat) : Wertung :=
  pruefeZahl anwesend mitglieder (mehrAlsHaelfteDerMitglieder anwesend mitglieder)

/-- § 34 Abs 1 Satz 2: ein Drittel der Mitglieder verlangt die Einberufung. -/
def verlangenReicht (verlangende mitglieder : Nat) : Wertung :=
  pruefeZahl verlangende mitglieder (mindestensEinTeil 3 verlangende mitglieder)

/-- § 45 Abs 2: die Mehrheit der Stimmen der anwesenden Mitglieder; Enthaltung gilt als Nein; bei Gleichstand ist der
Antrag abgelehnt. -/
def beschluss (ja anwesend : Nat) : Ergebnis := einfacheMehrheit ja anwesend

/-! ## Einberufung -/

/-- Beispiel: fünf Werktage reichen in jeder Lesart; vier Werktage je nach Lesart. -/
example : rechtzeitig 5 .ja = .ja ∧ rechtzeitig 4 .ja = .nein ∧ rechtzeitig 4 .offen = .offen := by decide

/-- Ab fünf Werktagen ist die Einladung rechtzeitig, in jeder Lesart. -/
theorem rechtzeitig_ab_fuenf_werktagen (werktage : Nat) (h : 5 ≤ werktage) (notwendig : Wertung) :
    rechtzeitig werktage notwendig = .ja := by
  simp [rechtzeitig, h]

/-- Unter fünf Werktagen trennen sich die Lesarten: nein, wenn der Satz ein Erfordernis ist, sonst offen. -/
theorem rechtzeitig_unter_fuenf_werktagen (werktage : Nat) (h : werktage < 5) :
    rechtzeitig werktage .ja = .nein ∧ rechtzeitig werktage .nein = .offen ∧ rechtzeitig werktage .offen = .offen := by
  have h' : ¬ 5 ≤ werktage := by omega
  simp [rechtzeitig, h']

/-- Wer die Lesart entscheidet, verfeinert das Ergebnis. -/
theorem tir_rechtzeitig_monoton (werktage : Nat) :
    AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton (rechtzeitig werktage) := by
  intro w w' h
  simp only [AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  unfold rechtzeitig
  by_cases c : 5 ≤ werktage <;> cases w <;> cases w' <;> simp_all

/-! ## Beschlussfähigkeit -/

/-- Beispiel: zehn Mitglieder, sechs Anwesende sind beschlussfähig (mehr als die Hälfte); fünf nicht. -/
example : beschlussfaehig 6 10 = .ja ∧ beschlussfaehig 5 10 = .nein := by decide

/-- Unmögliche Zahlen bleiben offen: null Mitglieder, mehr Anwesende als Mitglieder. -/
example : beschlussfaehig 0 0 = .offen ∧ beschlussfaehig 11 10 = .offen ∧ verlangenReicht 0 0 = .offen ∧
    verlangenReicht 11 10 = .offen := by decide

/-- Beschlussfähig genau dann, wenn mehr als die Hälfte der Mitglieder anwesend ist und nicht mehr, als es Mitglieder gibt.
Ausgewiesen: Der Satz entfaltet nur die Definition `beschlussfaehig`. -/
theorem beschlussfaehig_mehr_als_haelfte (a m : Nat) : beschlussfaehig a m = .ja ↔ m < 2 * a ∧ a ≤ m := by
  unfold beschlussfaehig
  rw [pruefeZahl_ja]
  simp only [mehrAlsHaelfteDerMitglieder, decide_eq_true_eq]
  omega

/-- Mehr als die Hälfte heißt bei geradem Mitgliederstand `2 * n`: genau die Hälfte (`n` Anwesende) reicht nicht. -/
theorem beschlussfaehig_haelfte_reicht_nicht (n : Nat) (hn : 0 < n) : beschlussfaehig n (2 * n) = .nein := by
  have h : ¬ (2 * n = 0 ∨ 2 * n < n) := by omega
  have hh : mehrAlsHaelfteDerMitglieder n (2 * n) = false := by
    simp only [mehrAlsHaelfteDerMitglieder, decide_eq_false_iff_not]
    omega
  simp [beschlussfaehig, pruefeZahl, h, hh, Wertung.ofBool]

/-! ## Beschluss -/

/-- Beispiel: sechs von zehn Anwesenden stimmen zu, das reicht; fünf von zehn nicht. -/
example : beschluss 6 10 = .angenommen ∧ beschluss 5 10 = .abgelehnt := by decide

/-- Gleichstand ist nie angenommen (§ 45 Abs 2 Satz 3). -/
theorem tir_beschluss_gleichstand_abgelehnt (n : Nat) : beschluss n (2 * n) = .abgelehnt := by
  unfold beschluss
  exact einfacheMehrheit_gleichstand n

/-- Grenze des Verlangens (1/3 der Mitglieder): bei 9 Mitgliedern reichen 3, 2 nicht. -/
example : verlangenReicht 3 9 = .ja ∧ verlangenReicht 2 9 = .nein ∧ verlangenReicht 3 10 = .nein := by decide

end AustrianLawLean.TirGO.Gemeinderat
