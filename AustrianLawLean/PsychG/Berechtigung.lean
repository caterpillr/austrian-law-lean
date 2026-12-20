import AustrianLawLean.Grundlagen.Wertung

/-!
# Bezeichnung „Psychologin“ oder „Psychologe“ und Strafe (§ 4 Abs 1 bis 4, § 5 Psychologengesetz 2013)

Fassung: RIS, geltende Fassung am 13. Dezember 2026. Bundesgesetz über die Führung der Bezeichnung
„Psychologin“ oder „Psychologe“ und über die Ausübung der Gesundheitspsychologie und der Klinischen
Psychologie (Psychologengesetz 2013 – PlG 2013), BGBl. I Nr. 182/2013, zuletzt geändert durch BGBl. I
Nr. 50/2025 (Fassung der Gesamtfassung am 13. Dezember 2026; das Inkrafttreten des Gesetzes ist nicht das Fassungsdatum).
Dokumentnummern: § 4 `NOR40155190`, § 5 `NOR40155191`.

Zitate:
* **§ 4 Abs 1 Psychologengesetz 2013:** „Zur Führung der Bezeichnung „Psychologin“ oder „Psychologe“
  ist berechtigt, wer an einer anerkannten inländischen postsekundären Bildungseinrichtung […] das
  Studium der Psychologie mit einem Gesamtausmaß von mindestens 300 ECTS Anrechnungspunkten
  erfolgreich absolviert hat.“
* **§ 4 Abs 2 und 3 (Auszug):** Berechtigt sind außerdem, wer in Österreich die Studienrichtung Psychologie mit dem
  akademischen Grad Magister der Philosophie oder Magister der Naturwissenschaften oder das Studium der Psychologie als
  erstes Fach nach der philosophischen Rigorosenordnung StGBl. Nr. 165/1945 mit dem Doktorat der Philosophie abgeschlossen
  hat, und wer einen in
  Österreich nostrifizierten Abschluss eines Studiums der Psychologie nach Abs 1 nachweist (Abs 3: ein Studium
  ‚gemäß Abs. 1‘, das außerhalb der in Abs 1 genannten Vertragsparteien erfolgreich absolviert wurde).
* **§ 4 Abs 4 Psychologengesetz 2013:** „Jede Bezeichnung, die geeignet ist, die Führung der
  Bezeichnung gemäß Abs. 1 bis 3 vorzutäuschen, ist untersagt.“
* **§ 5 Psychologengesetz 2013 (Strafbestimmung):** „Wer die in diesem Bundesgesetz geschützte
  Bezeichnung entgegen den Bestimmungen des § 4 Abs. 1 bis 3 unbefugt führt oder der Bestimmung des
  § 4 Abs. 4 zuwiderhandelt, begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der
  Gerichte fallenden strafbaren Handlung erfüllt, eine Verwaltungsübertretung und ist mit Geldstrafe
  bis zu 15 000 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Ausbildung selbst
(Gesundheitspsychologie und Klinische Psychologie, §§ 8 ff) ist nicht modelliert.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "PlG 2013 §4"` bei Vwgh und bei Justiz, jeweils
0 Treffer. Keine Entscheidung ist damit belegt. Der Wortlaut trägt die Modellierung allein.

## Befunde

* **Schwelle 300 ECTS, scharf (`grenze_300_ects`):** Nach § 4 Abs 1 berechtigt das Studium nur bei mindestens
  300 ECTS-Anrechnungspunkten, und nur bei anerkannter Bildungseinrichtung und erfolgreichem Abschluss; die beiden
  Bedingungen sind Eingaben. Bei 299 Punkten reicht Abs 1 nicht, bei 300 ist die Zahl erfüllt, jeweils ohne Abs 2 und 3.
* **Abs 2 kommt ohne 300 ECTS aus (`abs2_ohne_ects`):** Wer die Studienrichtung Psychologie in Österreich mit dem
  Abschluss nach Abs 2 beendet hat (Magister der Philosophie oder der Naturwissenschaften; Psychologie als erstes Fach
  mit dem Doktorat der Philosophie nach der Rigorosenordnung StGBl. Nr. 165/1945), ist berechtigt, auch mit 0 ECTS im
  Modell; Abs 2 nennt keine ECTS.
* **Abs 3 ‚gemäß Abs. 1‘ ist eine offene Lesart, die als Eingabe geführt wird (`abs3_ohne_ects`):** Ob der nostrifizierte
  Abschluss eines Studiums ‚gemäß Abs. 1‘ auch die 300 ECTS des Abs 1 verlangt, sagt der Text nicht ausdrücklich (der Verweis
  spricht eher dafür); Rechtsprechung dazu gibt es nicht. Das Modell entscheidet das nicht: Das Feld `ects` gilt nur für den
  Weg nach Abs 1, und die Eingabe `abschlussAbs3` setzt der Aufrufer nur, wenn der Abschluss nach seiner Lesart ‚gemäß Abs. 1‘
  ist (bei der strengeren Lesart also nur mit 300 ECTS). `abs3_ohne_ects` zeigt, dass das Feld `ects` dann nicht mehr
  gelesen wird.
* **Täuschung ist eine Wertung (`taeuschend_ja_verstoss`, `taeuschend_offen_offen`):** § 4 Abs 4 untersagt Bezeichnungen,
  die „geeignet“ sind, die Führung vorzutäuschen. Das Modell führt das als `Wertung` (Voreinstellung `.offen`);
  Führt die Person eine andere Bezeichnung (`fuehrtAndereBezeichnung`), ergibt `ja` den Verstoß auch bei berechtigter Person (Lesart: Abs 4 gilt unabhängig von der Berechtigung; der Wortlaut ‚jede Bezeichnung‘ nennt keine Ausnahme) (der Satz entfaltet die Definition, ausgewiesen).
* **Monotonie (`verstoss_monoton`):** Entscheidet man die Täuschungswertung, verfeinert sich das Ergebnis.
* **Der Titel ist ein Nachweis, kein Tätigkeitsrecht (Lesart):** Die Norm regelt die Führung der
  Bezeichnung, nicht die Ausübung. Das Modell führt deshalb nur den Titel; eine Tätigkeit wird nicht
  geprüft. Ob die Gesundheitspsychologie oder die Klinische Psychologie ausgeübt werden darf, richtet
  sich nach §§ 6 ff (nicht modelliert).

## Nicht modelliert

* Die Voraussetzungen der Wege nach Abs 2 (Magister oder Doktorat) und Abs 3 (Nostrifizierung) werden nicht geprüft; sie
  sind Tatsachen (`abschlussAbs2`, `abschlussAbs3`), die der Aufrufer feststellt. Ebenso, wann eine Bildungseinrichtung
  „anerkannt“ ist und wann das Studium „erfolgreich absolviert“ ist (Abs 1).
* Die Bezeichnungen der Gesundheitspsychologie und der Klinischen Psychologie (§ 20 und § 29, mit den
  Berufslisten der §§ 17 bis 19 und 26 bis 28): Das Modell kennt nur die Bezeichnung nach § 4 Abs 1 bis 3.
* Die Subsidiarität des § 5 („sofern die Tat nicht den Tatbestand einer … strafbaren Handlung erfüllt“)
  ist nicht modelliert; die Obergrenze gilt nur für die Verwaltungsübertretung.
* Mindeststrafe: der Wortlaut sieht keine vor; das Modell nimmt keine an.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 4 Abs 1 bis 4, § 5 Psychologengesetz 2013 | `grenze_300_ects`, `abs1_braucht_anerkennung_und_erfolg`, `abs2_ohne_ects`, `abs3_ohne_ects`, `verstoss_monoton`

open AustrianLawLean.Grundlagen.Wertung

namespace AustrianLawLean.PsychG.Berechtigung

/-- Sachverhalt. Tatsachen sind Pflichtfelder, die Wertung hat die Voreinstellung `.offen`.

* `ects`: Gesamtausmaß des Psychologiestudiums in ECTS-Anrechnungspunkten (Abs 1).
* `anerkannteEinrichtung`: das Studium wurde an einer anerkannten Bildungseinrichtung absolviert (Abs 1; inländisch, EU, EWR, Schweiz).
* `erfolgreichAbsolviert`: das Studium wurde erfolgreich absolviert (Abs 1).
* `abschlussAbs2`: Abschluss nach Abs 2 in Österreich (Magister der Philosophie oder der Naturwissenschaften in der Studienrichtung Psychologie, Psychologie als erstes Fach mit dem Doktorat der Philosophie nach der Rigorosenordnung StGBl. Nr. 165/1945).
* `abschlussAbs3`: in Österreich nostrifizierter Abschluss eines Studiums der Psychologie ‚gemäß Abs. 1‘, außerhalb von EU, EWR und Schweiz absolviert (Abs 3); ob ‚gemäß Abs. 1‘ auch 300 ECTS verlangt, entscheidet der Aufrufer mit dieser Eingabe (offene Lesart, `ects` gilt nur für Abs 1).
* `fuehrtPsychologin`: führt die Bezeichnung „Psychologin“ oder „Psychologe“.
* `fuehrtAndereBezeichnung`: führt eine andere Bezeichnung, die mit „Psychologin“ oder „Psychologe“ in Verbindung gebracht werden kann (Abs 4).
* `taeuschend`: Wertung, ob diese andere Bezeichnung geeignet ist, die Führung nach Abs 1 bis 3 vorzutäuschen (Abs 4). -/
structure Fall where
  ects : Nat
  anerkannteEinrichtung : Bool
  erfolgreichAbsolviert : Bool
  abschlussAbs2 : Bool
  abschlussAbs3 : Bool
  fuehrtPsychologin : Bool
  fuehrtAndereBezeichnung : Bool
  taeuschend : Wertung := .offen

/-- § 4 Abs 1: mindestens 300 ECTS an einer anerkannten Einrichtung, erfolgreich absolviert. -/
def berechtigtAbs1 (f : Fall) : Bool :=
  decide (300 ≤ f.ects) && f.anerkannteEinrichtung && f.erfolgreichAbsolviert

/-- Berechtigung nach § 4 Abs 1 bis 3. -/
def berechtigt (f : Fall) : Bool :=
  berechtigtAbs1 f || f.abschlussAbs2 || f.abschlussAbs3

/-- § 5: Geldstrafe bis zu 15 000 Euro (Obergrenze; keine Mindeststrafe im Wortlaut). -/
def hoechststrafeEuro : Nat := 15000

/-- Der Betrag liegt im Strafrahmen (höchstens `hoechststrafeEuro`). Die Funktion sagt nichts darüber, ob ein Verstoß
vorliegt: sie prüft nur den Rahmen einer Geldstrafe, falls eine verhängt wird. -/
def imStrafrahmen (betrag : Nat) : Bool :=
  decide (betrag ≤ hoechststrafeEuro)

/-- Obergrenze beidseitig: 15 000 ja, 15 001 nein. Reine Auswertung der Konstante `hoechststrafeEuro`, ausgewiesen (kein Befund über das Gesetz). -/
theorem strafrahmen_grenze : imStrafrahmen 15000 = true ∧ imStrafrahmen 15001 = false := by
  decide

/-- Verstoß gegen § 4 (`ja` heißt unbefugtes Führen oder Täuschung nach § 4; die Strafbarkeit nach § 5 steht unter dem Vorbehalt, dass keine gerichtlich strafbare Handlung vorliegt, nicht modelliert). Verstoß nach § 5 in Verbindung mit § 4 Abs 1 bis 3 (unbefugtes Führen) oder § 4 Abs 4: `ja` und `nein` stehen fest,
`offen` solange die Täuschungswertung offen ist und das Führen nicht ohnehin einen Verstoß ergibt. -/
def verstoss (f : Fall) : Wertung :=
  Wertung.oder (Wertung.ofBool (f.fuehrtPsychologin && !berechtigt f))
    (Wertung.und (Wertung.ofBool f.fuehrtAndereBezeichnung) f.taeuschend)

/-- § 4 Abs 1: 299 ECTS berechtigen nicht, 300 ECTS berechtigen (beide Nachbarwerte; mit anerkannter Einrichtung und
erfolgreichem Abschluss, ohne Abs 2 und 3). -/
theorem grenze_300_ects :
    berechtigt { ects := 299, anerkannteEinrichtung := true, erfolgreichAbsolviert := true, abschlussAbs2 := false,
                 abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := false } = false ∧
    berechtigt { ects := 300, anerkannteEinrichtung := true, erfolgreichAbsolviert := true, abschlussAbs2 := false,
                 abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := false } = true := by
  decide

/-- Abs 1 verlangt auch Anerkennung und Erfolg: ohne sie berechtigen selbst 300 ECTS nicht (ohne Abs 2 und 3). -/
theorem abs1_braucht_anerkennung_und_erfolg (f : Fall) (h2 : f.abschlussAbs2 = false) (h3 : f.abschlussAbs3 = false)
    (h : f.anerkannteEinrichtung = false ∨ f.erfolgreichAbsolviert = false) : berechtigt f = false := by
  unfold berechtigt berechtigtAbs1
  rw [h2, h3]
  rcases h with h | h <;> simp [h]

/-- Abs 2 braucht keine 300 ECTS: Wer den Abschluss nach Abs 2 hat, ist
berechtigt, gleich wie viele ECTS eingetragen sind. -/
theorem abs2_ohne_ects (f : Fall) (h : f.abschlussAbs2 = true) : berechtigt f = true := by
  unfold berechtigt
  simp [h]

/-- § 4 Abs 3: Ist die Eingabe `abschlussAbs3` gesetzt, wird `ects` nicht mehr gelesen; ob ‚gemäß Abs. 1‘ 300 ECTS verlangt,
liegt in dieser Eingabe (offene Lesart, siehe Befund). Der Satz entfaltet die Definition, ausgewiesen. -/
theorem abs3_ohne_ects (f : Fall) (h : f.abschlussAbs3 = true) : berechtigt f = true := by
  unfold berechtigt
  simp [h]

/-- Täuschung (`ja`) ergibt den Verstoß, auch bei berechtigter Person (§ 4 Abs 4; entfaltet die Definition, ausgewiesen). -/
theorem taeuschend_ja_verstoss (f : Fall) (he : f.fuehrtAndereBezeichnung = true) (h : f.taeuschend = .ja) : verstoss f = .ja := by
  unfold verstoss
  rw [he, h]
  cases f.fuehrtPsychologin && !berechtigt f <;> rfl

/-- Bei offener Täuschungswertung (andere Bezeichnung geführt) und feststehend ohne unbefugtes Führen bleibt der Verstoß offen, nicht „nein“. -/
theorem taeuschend_offen_offen (f : Fall) (he : f.fuehrtAndereBezeichnung = true) (h : f.taeuschend = .offen) (hb : (f.fuehrtPsychologin && !berechtigt f) = false) :
    verstoss f = .offen := by
  unfold verstoss
  rw [he, h, hb]
  rfl

/-- **Monotonie:** Entscheidet man die Täuschungswertung, verfeinert sich das Ergebnis. -/
theorem verstoss_monoton (f g : Fall) (h1 : f.ects = g.ects) (h2 : f.anerkannteEinrichtung = g.anerkannteEinrichtung)
    (h3 : f.erfolgreichAbsolviert = g.erfolgreichAbsolviert) (h4 : f.abschlussAbs2 = g.abschlussAbs2)
    (h5 : f.abschlussAbs3 = g.abschlussAbs3) (h6 : f.fuehrtPsychologin = g.fuehrtPsychologin)
    (h6' : f.fuehrtAndereBezeichnung = g.fuehrtAndereBezeichnung)
    (h7 : Wertung.Verfeinert f.taeuschend g.taeuschend) : Wertung.Verfeinert (verstoss f) (verstoss g) := by
  unfold verstoss berechtigt berechtigtAbs1
  rw [h1, h2, h3, h4, h5, h6, h6']
  exact Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.und_mono (Wertung.verfeinert_refl _) h7)

/-- Beispiel: 300 ECTS (Abs 1 erfüllt), führt den Titel, kein Verstoß. -/
example : verstoss { ects := 300, anerkannteEinrichtung := true, erfolgreichAbsolviert := true,
                     abschlussAbs2 := false, abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := false,
                     taeuschend := Wertung.nein } = Wertung.nein := by
  decide

/-- Beispiel: 299 ECTS, ohne Abs 2 und 3, führt den Titel: Verstoß. -/
example : verstoss { ects := 299, anerkannteEinrichtung := true, erfolgreichAbsolviert := true,
                     abschlussAbs2 := false, abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := false,
                     taeuschend := Wertung.nein } = Wertung.ja := by
  decide

/-- Beispiel: 299 ECTS, aber Magister nach Abs 2: kein Verstoß. -/
example : verstoss { ects := 299, anerkannteEinrichtung := true, erfolgreichAbsolviert := true,
                     abschlussAbs2 := true, abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := false,
                     taeuschend := Wertung.nein } = Wertung.nein := by
  decide

/-- Beispiel: berechtigt über Abs 2 mit 0 ECTS eingetragen, kein Verstoß. -/
example : verstoss { ects := 0, anerkannteEinrichtung := false, erfolgreichAbsolviert := false,
                     abschlussAbs2 := true, abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := false,
                     taeuschend := Wertung.nein } = Wertung.nein := by
  decide

/-- Beispiel: berechtigte Person mit täuschender Zusatzbezeichnung: Verstoß. -/
example : verstoss { ects := 300, anerkannteEinrichtung := true, erfolgreichAbsolviert := true,
                     abschlussAbs2 := false, abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := true,
                     taeuschend := Wertung.ja } = Wertung.ja := by
  decide

/-- Beispiel: 300 ECTS, aber Einrichtung nicht anerkannt, führt den Titel, Täuschung offen: Verstoß steht fest. -/
example : verstoss { ects := 300, anerkannteEinrichtung := false, erfolgreichAbsolviert := true,
                     abschlussAbs2 := false, abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := false } = Wertung.ja := by
  decide

/-- Beispiel: berechtigt, führt zusätzlich eine andere Bezeichnung, Täuschung offen: Ergebnis offen. -/
example : verstoss { ects := 300, anerkannteEinrichtung := true, erfolgreichAbsolviert := true,
                     abschlussAbs2 := false, abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := true } = Wertung.offen := by
  decide

/-- Beispiel: nicht berechtigt, führt den Titel nicht, kein Verstoß. -/
example : verstoss { ects := 0, anerkannteEinrichtung := false, erfolgreichAbsolviert := false,
                     abschlussAbs2 := false, abschlussAbs3 := false, fuehrtPsychologin := false, fuehrtAndereBezeichnung := false,
                     taeuschend := Wertung.nein } = Wertung.nein := by
  decide

/-- Beispiel: berechtigt, führt nur den Titel und keine andere Bezeichnung, Täuschungswertung offen: kein Verstoß (die
Wertung ist ohne andere Bezeichnung nicht gefragt). -/
example : verstoss { ects := 300, anerkannteEinrichtung := true, erfolgreichAbsolviert := true,
                     abschlussAbs2 := false, abschlussAbs3 := false, fuehrtPsychologin := true,
                     fuehrtAndereBezeichnung := false } = Wertung.nein := by
  decide

end AustrianLawLean.PsychG.Berechtigung
