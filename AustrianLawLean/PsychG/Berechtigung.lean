import AustrianLawLean.Grundlagen.Wertung

/-!
# Bezeichnung „Psychologin“ oder „Psychologe“ und Strafe (§ 4 Abs 1 bis 4, § 5 Psychologengesetz 2013)

Fassung: RIS, geltende Fassung am 13. Dezember 2026. Bundesgesetz über die Führung der Bezeichnung
„Psychologin“ oder „Psychologe“ und über die Ausübung der Gesundheitspsychologie und der Klinischen
Psychologie (Psychologengesetz 2013 – PlG 2013), BGBl. I Nr. 182/2013, zuletzt geändert durch BGBl. I
Nr. 50/2025.
Dokumentnummern: § 4 `NOR40155190`, § 5 `NOR40155191`.

Zitate (am 20. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 4 Abs 1 Psychologengesetz 2013:** „Zur Führung der Bezeichnung „Psychologin“ oder „Psychologe“
  ist berechtigt, wer an einer anerkannten inländischen postsekundären Bildungseinrichtung […] das
  Studium der Psychologie mit einem Gesamtausmaß von mindestens 300 ECTS Anrechnungspunkten
  erfolgreich absolviert hat.“
* **§ 4 Abs 2 und 3 (Auszug):** Berechtigt sind außerdem, wer in Österreich die Studienrichtung Psychologie mit dem
  akademischen Grad Magister der Philosophie oder Magister der Naturwissenschaften oder das Studium der Psychologie als
  erstes Fach nach der philosophischen Rigorosenordnung StGBl. Nr. 165/1945 mit dem Doktorat der Philosophie abgeschlossen
  hat, und wer einen in
  Österreich nostrifizierten Abschluss eines Studiums der Psychologie nach Abs 1 nachweist (Abs 3: ein Studium
  „gemäß Abs. 1“, das außerhalb der in Abs 1 genannten Vertragsparteien erfolgreich absolviert wurde).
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

Abgefragt am 20. Dezember 2026 mit der Normbezeichnung des RIS: `ris.py judikatur "PsychologenG 2013 §4"` bei Vwgh und bei
Justiz, `"PsychologenG 2013 §5"` bei Vwgh, jeweils 0 Treffer; die Volltextsuche `--suchworte "Psychologengesetz 2013"` bei Vwgh
fand nur zwei Rechtssätze zu anderen Bestimmungen (§§ 13, 16, 21, 22). Keine Entscheidung zu § 4 oder § 5 ist damit gefunden.
Der Wortlaut trägt die Modellierung allein.

## Befunde

* **Schwelle 300 ECTS, beide Nachbarwerte (`grenze_300_ects`):** Nach § 4 Abs 1 berechtigt das Studium nur bei mindestens
  300 ECTS-Anrechnungspunkten, und nur bei anerkannter Bildungseinrichtung und erfolgreichem Abschluss; die beiden
  Bedingungen sind Eingaben. Bei 299 Punkten reicht Abs 1 nicht, bei 300 ist die Zahl erfüllt, jeweils ohne Abs 2 und 3.
* **Abs 2 kommt ohne 300 ECTS aus (`abs2_ohne_ects`):** Wer die Studienrichtung Psychologie in Österreich mit dem
  Abschluss nach Abs 2 beendet hat (Magister der Philosophie oder der Naturwissenschaften; Psychologie als erstes Fach
  mit dem Doktorat der Philosophie nach der Rigorosenordnung StGBl. Nr. 165/1945), ist berechtigt, auch mit 0 ECTS im
  Modell; Abs 2 nennt keine ECTS.
* **Abs 3 „gemäß Abs. 1“ ist eine offene Lesart (`abs3_unter_300_haengt_an_lesart`, `abs3_ab_300_ects`):** Ob der
  nostrifizierte Abschluss eines Studiums „gemäß Abs. 1“ auch die 300 ECTS des Abs 1 verlangt, sagt der Text nicht ausdrücklich
  (der Verweis spricht eher dafür); Rechtsprechung dazu ist nicht gefunden. Das Modell führt die Lesart als Wertung
  zu „gemäß Abs. 1“ (Voreinstellung offen): Mit 300 ECTS oder mehr berechtigt der nostrifizierte Abschluss nach beiden
  Lesarten; darunter ist die Berechtigung nach Abs 3 genau die Verneinung der Lesart, also offen, solange sie offen ist.
* **Täuschung ist eine Wertung, ihre Reichweite eine offene Lesart (`taeuschend_ja_verstoss_plg`, `taeuschend_offen_offen_plg`,
  `berechtigte_taeuschung_haengt_an_lesart_plg`):** § 4 Abs 4 untersagt Bezeichnungen, die „geeignet“ sind, die Führung
  vorzutäuschen. Das Modell führt das als Wertung (Voreinstellung offen); führt die Person eine andere Bezeichnung, ergibt „ja“ bei einer
  nicht berechtigten Person den Verstoß (der Satz entfaltet die Definition, ausgewiesen). Abs 4 nennt („Jede Bezeichnung“) keinen
  Personenkreis. „Jede“ spricht für die weite Lesart, dass auch berechtigte Personen erfasst sind; der Text sagt es nicht ausdrücklich, und
  Rechtsprechung dazu ist nicht gefunden. Das Modell behandelt die Frage wie beim PThG (§ 8 Abs 7) als Wertung zur Reichweite
  (Voreinstellung offen): Bei berechtigten Personen hängt der Verstoß an dieser Lesart. In der Sache wird die Täuschung bei einer
  berechtigten Person selten „ja“ sein (sie täuscht nichts vor, was sie hat).
* **Monotonie (`verstoss_monoton_plg`):** Entscheidet man die Täuschungswertung, die Lesart zur Reichweite von Abs 4 oder die Lesart zu Abs 3,
  verfeinert sich das Ergebnis.
* **Der Titel ist ein Nachweis, kein Tätigkeitsrecht (Lesart):** Die Norm regelt die Führung der
  Bezeichnung, nicht die Ausübung. Das Modell führt deshalb nur den Titel; eine Tätigkeit wird nicht
  geprüft. Ob die Gesundheitspsychologie oder die Klinische Psychologie ausgeübt werden darf, richtet
  sich nach §§ 6 ff (nicht modelliert).

## Nicht modelliert

* Die Voraussetzungen der Wege nach Abs 2 (Magister oder Doktorat) und Abs 3 (Nostrifizierung) werden nicht geprüft; sie
  sind Tatsachen (die Abschlüsse nach Abs 2 und nach Abs 3), die der Aufrufer feststellt. Ebenso, wann eine Bildungseinrichtung
  „anerkannt“ ist und wann das Studium „erfolgreich absolviert“ ist (Abs 1).
* Die Bezeichnungen der Gesundheitspsychologie und der Klinischen Psychologie (§§ 20 und 29) stehen in
  `PsychG.Berufsliste`; Ausbildung, Berufspflichten und die Strafen des § 47 in `PsychG.Ausbildung`,
  `PsychG.Berufspflichten` und `PsychG.Strafen`.
* Die Subsidiarität des § 5 („sofern die Tat nicht den Tatbestand einer … strafbaren Handlung erfüllt“)
  ist nicht modelliert; die Obergrenze gilt nur für die Verwaltungsübertretung.
* Mindeststrafe: der Wortlaut sieht keine vor; das Modell nimmt keine an.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 4 Abs 1 bis 4, § 5 Psychologengesetz 2013 | `grenze_300_ects`, `abs1_braucht_anerkennung_und_erfolg`, `abs3_unter_300_haengt_an_lesart`, `abs3_ab_300_ects`, `berechtigte_taeuschung_haengt_an_lesart_plg`, `verstoss_monoton_plg`

open AustrianLawLean.Grundlagen.Wertung

namespace AustrianLawLean.PsychG.Berechtigung

/-- Sachverhalt. Tatsachen sind Pflichtfelder, die Wertungen haben die Voreinstellung offen.

* ECTS: Gesamtausmaß des Psychologiestudiums in ECTS-Anrechnungspunkten (Abs 1; beim Weg nach Abs 3 das nostrifizierte Studium).
* Anerkannte Einrichtung: das Studium wurde an einer anerkannten Bildungseinrichtung absolviert (Abs 1; inländisch, EU, EWR, Schweiz).
* Erfolgreich absolviert: das Studium wurde erfolgreich absolviert (Abs 1).
* Abschluss nach Abs 2: in Österreich (Magister der Philosophie oder der Naturwissenschaften in der Studienrichtung Psychologie, Psychologie als erstes Fach mit dem Doktorat der Philosophie nach der Rigorosenordnung StGBl. Nr. 165/1945).
* Abschluss nach Abs 3: in Österreich nostrifizierter Abschluss eines Studiums der Psychologie, außerhalb von EU, EWR und Schweiz erfolgreich absolviert (Tatsache, ohne die Frage der 300 ECTS).
* Lesart zu Abs 3: Wertung, ob „gemäß Abs. 1“ in Abs 3 auch das Ausmaß von mindestens 300 ECTS verlangt (ja) oder nicht (nein).
* Führt die Bezeichnung: führt die Bezeichnung „Psychologin“ oder „Psychologe“.
* Führt andere Bezeichnung: führt eine andere Bezeichnung, die mit „Psychologin“ oder „Psychologe“ in Verbindung gebracht werden kann (Abs 4).
* Täuschend: Wertung, ob diese andere Bezeichnung geeignet ist, die Führung nach Abs 1 bis 3 vorzutäuschen (Abs 4).
* Reichweite von Abs 4: Wertung der Lesart, ob Abs 4 auch berechtigte Personen trifft (ja) oder nur nicht berechtigte (nein). -/
structure Fall where
  ects : Nat
  anerkannteEinrichtung : Bool
  erfolgreichAbsolviert : Bool
  abschlussAbs2 : Bool
  abschlussAbs3 : Bool
  fuehrtPsychologin : Bool
  fuehrtAndereBezeichnung : Bool
  abs3VerlangtEcts : Wertung := .offen
  taeuschend : Wertung := .offen
  abs4AuchBerechtigte : Wertung := .offen

/-- § 4 Abs 1: mindestens 300 ECTS an einer anerkannten Einrichtung, erfolgreich absolviert. -/
def berechtigtAbs1 (f : Fall) : Bool :=
  decide (300 ≤ f.ects) && f.anerkannteEinrichtung && f.erfolgreichAbsolviert

/-- § 4 Abs 3: nostrifizierter Abschluss; mit mindestens 300 ECTS nach beiden Lesarten, darunter nur, wenn „gemäß Abs. 1“ die
300 ECTS nicht verlangt (Wertung zu Abs 3). -/
def berechtigtAbs3 (f : Fall) : Wertung :=
  Wertung.und (Wertung.ofBool f.abschlussAbs3)
    (Wertung.oder (Wertung.ofBool (decide (300 ≤ f.ects))) (Wertung.nicht f.abs3VerlangtEcts))

/-- Berechtigung nach § 4 Abs 1 bis 3 („ja“, „nein“ oder „offen“, solange die Lesart zu Abs 3 offen ist und es auf sie ankommt). -/
def berechtigt (f : Fall) : Wertung :=
  Wertung.oder (Wertung.ofBool (berechtigtAbs1 f || f.abschlussAbs2)) (berechtigtAbs3 f)

/-- § 5: Geldstrafe bis zu 15 000 Euro (Obergrenze; keine Mindeststrafe im Wortlaut, kein höherer Rahmen im Text). -/
def hoechststrafePlG : Nat := 15000

/-- Der Betrag liegt im Strafrahmen (höchstens die Obergrenze). Die Funktion sagt nichts darüber, ob ein Verstoß
vorliegt: sie prüft nur den Rahmen einer Geldstrafe, falls eine verhängt wird. -/
def imStrafrahmenPlG (betrag : Nat) : Bool :=
  decide (betrag ≤ hoechststrafePlG)

/-- Obergrenze beidseitig: 15 000 ja, 15 001 nein. Reine Auswertung der Konstante, ausgewiesen (kein Befund über das Gesetz). -/
theorem strafrahmen_grenze_plg : imStrafrahmenPlG 15000 = true ∧ imStrafrahmenPlG 15001 = false := by
  decide

/-- Verstoß nach § 5 in Verbindung mit § 4: unbefugtes Führen der Bezeichnung (Abs 1 bis 3) oder eine täuschende andere Bezeichnung
(Abs 4; für berechtigte Personen nur nach der Lesart zur Reichweite). „Ja“ und „nein“ stehen fest, „offen“ solange die Wertungen offen sind
und das Führen nicht ohnehin einen Verstoß ergibt. Der Vorbehalt des § 5 für gerichtlich strafbare Handlungen ist nicht modelliert. -/
def verstoss (f : Fall) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool f.fuehrtPsychologin) (Wertung.nicht (berechtigt f)))
    (Wertung.und (Wertung.ofBool f.fuehrtAndereBezeichnung)
      (Wertung.und f.taeuschend (Wertung.oder (Wertung.nicht (berechtigt f)) f.abs4AuchBerechtigte)))

/-- § 4 Abs 1: 299 ECTS berechtigen nicht, 300 ECTS berechtigen (beide Nachbarwerte; mit anerkannter Einrichtung und
erfolgreichem Abschluss, ohne Abs 2 und 3). -/
theorem grenze_300_ects :
    berechtigt { ects := 299, anerkannteEinrichtung := true, erfolgreichAbsolviert := true, abschlussAbs2 := false,
                 abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := false } = .nein ∧
    berechtigt { ects := 300, anerkannteEinrichtung := true, erfolgreichAbsolviert := true, abschlussAbs2 := false,
                 abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := false } = .ja := by
  decide

/-- Abs 1 verlangt auch Anerkennung und Erfolg: ohne sie berechtigen selbst 300 ECTS nicht (ohne Abs 2 und 3). -/
theorem abs1_braucht_anerkennung_und_erfolg (f : Fall) (h2 : f.abschlussAbs2 = false) (h3 : f.abschlussAbs3 = false)
    (h : f.anerkannteEinrichtung = false ∨ f.erfolgreichAbsolviert = false) : berechtigt f = .nein := by
  unfold berechtigt berechtigtAbs1 berechtigtAbs3
  rw [h2, h3]
  rcases h with h | h <;> rw [h] <;> simp <;> rfl

/-- Abs 2 braucht keine 300 ECTS: Wer den Abschluss nach Abs 2 hat, ist
berechtigt, gleich wie viele ECTS eingetragen sind. Entfaltet die Definition, ausgewiesen. -/
theorem abs2_ohne_ects (f : Fall) (h : f.abschlussAbs2 = true) : berechtigt f = .ja := by
  unfold berechtigt
  rw [h, Bool.or_true]
  cases berechtigtAbs3 f <;> rfl

/-- § 4 Abs 3 unter 300 ECTS (ohne Abs 2): Die Berechtigung ist genau die Verneinung der Lesart zu Abs 3; bei offener
Lesart offen, bei der strengeren Lesart („ja“) nicht berechtigt, bei der weiteren („nein“) berechtigt. -/
theorem abs3_unter_300_haengt_an_lesart (f : Fall) (h3 : f.abschlussAbs3 = true) (h2 : f.abschlussAbs2 = false)
    (he : f.ects < 300) : berechtigt f = Wertung.nicht f.abs3VerlangtEcts := by
  have hd : decide (300 ≤ f.ects) = false := by simp; omega
  unfold berechtigt berechtigtAbs1 berechtigtAbs3
  rw [h3, h2, hd]
  cases f.abs3VerlangtEcts <;> simp <;> rfl

/-- § 4 Abs 3 ab 300 ECTS: Der nostrifizierte Abschluss berechtigt nach beiden Lesarten. -/
theorem abs3_ab_300_ects (f : Fall) (h3 : f.abschlussAbs3 = true) (he : 300 ≤ f.ects) : berechtigt f = .ja := by
  have hd : decide (300 ≤ f.ects) = true := by simp; omega
  unfold berechtigt berechtigtAbs3
  rw [h3, hd]
  cases (berechtigtAbs1 f || f.abschlussAbs2) <;> cases f.abs3VerlangtEcts <;> rfl

/-- Beispiel: nostrifizierter Abschluss mit 299 ECTS, ohne Abs 1 und 2, führt den Titel: Verstoß offen, solange die Lesart offen
ist; nach der strengeren Lesart Verstoß, nach der weiteren keiner. -/
example :
    verstoss { ects := 299, anerkannteEinrichtung := false, erfolgreichAbsolviert := true, abschlussAbs2 := false,
               abschlussAbs3 := true, fuehrtPsychologin := true, fuehrtAndereBezeichnung := false } = .offen ∧
    verstoss { ects := 299, anerkannteEinrichtung := false, erfolgreichAbsolviert := true, abschlussAbs2 := false,
               abschlussAbs3 := true, fuehrtPsychologin := true, fuehrtAndereBezeichnung := false,
               abs3VerlangtEcts := .ja } = .ja ∧
    verstoss { ects := 299, anerkannteEinrichtung := false, erfolgreichAbsolviert := true, abschlussAbs2 := false,
               abschlussAbs3 := true, fuehrtPsychologin := true, fuehrtAndereBezeichnung := false,
               abs3VerlangtEcts := .nein } = .nein := by
  decide

/-- Täuschung (ja) durch eine nicht berechtigte Person ergibt den Verstoß (§ 4 Abs 4 „Jede Bezeichnung“; entfaltet die Definition, ausgewiesen). -/
theorem taeuschend_ja_verstoss_plg (f : Fall) (he : f.fuehrtAndereBezeichnung = true) (hb : berechtigt f = .nein)
    (h : f.taeuschend = .ja) : verstoss f = .ja := by
  unfold verstoss
  rw [he, hb, h]
  cases f.fuehrtPsychologin <;> cases f.abs4AuchBerechtigte <;> rfl

/-- Lesart zur Reichweite von § 4 Abs 4: Führt eine berechtigte Person eine andere Bezeichnung, die als täuschend gewertet ist, so ist
der Verstoß genau die Lesart (offen, solange sie offen ist; „ja“ nach der weiten, „nein“ nach der engen Lesart). Dasselbe Muster wie beim PThG. -/
theorem berechtigte_taeuschung_haengt_an_lesart_plg (f : Fall) (hb : berechtigt f = .ja)
    (he : f.fuehrtAndereBezeichnung = true) (h : f.taeuschend = .ja) : verstoss f = f.abs4AuchBerechtigte := by
  unfold verstoss
  rw [he, hb, h]
  cases f.fuehrtPsychologin <;> cases f.abs4AuchBerechtigte <;> rfl

/-- Bei offener Täuschungswertung (andere Bezeichnung geführt) einer nicht berechtigten Person, die die Bezeichnung selbst nicht führt,
bleibt der Verstoß offen, nicht „nein“. Entfaltet die Definition, ausgewiesen. -/
theorem taeuschend_offen_offen_plg (f : Fall) (he : f.fuehrtAndereBezeichnung = true) (h : f.taeuschend = .offen)
    (hb : berechtigt f = .nein) (hf : f.fuehrtPsychologin = false) : verstoss f = .offen := by
  unfold verstoss
  rw [he, hb, h, hf]
  cases f.abs4AuchBerechtigte <;> rfl

/-- **Monotonie:** Entscheidet man die Täuschungswertung, die Lesart zur Reichweite von Abs 4 oder die Lesart zu Abs 3, verfeinert
sich das Ergebnis. -/
theorem verstoss_monoton_plg (f g : Fall) (h1 : f.ects = g.ects) (h2 : f.anerkannteEinrichtung = g.anerkannteEinrichtung)
    (h3 : f.erfolgreichAbsolviert = g.erfolgreichAbsolviert) (h4 : f.abschlussAbs2 = g.abschlussAbs2)
    (h5 : f.abschlussAbs3 = g.abschlussAbs3) (h6 : f.fuehrtPsychologin = g.fuehrtPsychologin)
    (h6' : f.fuehrtAndereBezeichnung = g.fuehrtAndereBezeichnung)
    (h7 : Wertung.Verfeinert f.taeuschend g.taeuschend)
    (h8 : Wertung.Verfeinert f.abs3VerlangtEcts g.abs3VerlangtEcts)
    (h9 : Wertung.Verfeinert f.abs4AuchBerechtigte g.abs4AuchBerechtigte) :
    Wertung.Verfeinert (verstoss f) (verstoss g) := by
  have hber : Wertung.Verfeinert (berechtigt f) (berechtigt g) := by
    unfold berechtigt berechtigtAbs1 berechtigtAbs3
    rw [h1, h2, h3, h4, h5]
    exact Wertung.oder_mono (Wertung.verfeinert_refl _)
      (Wertung.und_mono (Wertung.verfeinert_refl _)
        (Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.nicht_mono h8)))
  unfold verstoss
  rw [h6, h6']
  exact Wertung.oder_mono (Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.nicht_mono hber))
    (Wertung.und_mono (Wertung.verfeinert_refl _)
      (Wertung.und_mono h7 (Wertung.oder_mono (Wertung.nicht_mono hber) h9)))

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

/-- Beispiel: berechtigte Person mit täuschender Zusatzbezeichnung: Verstoß offen, solange die Lesart zur Reichweite von Abs 4 offen ist;
nach der weiten Lesart („Jede Bezeichnung“) Verstoß, nach der engen keiner. -/
example :
    verstoss { ects := 300, anerkannteEinrichtung := true, erfolgreichAbsolviert := true,
               abschlussAbs2 := false, abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := true,
               taeuschend := Wertung.ja } = Wertung.offen ∧
    verstoss { ects := 300, anerkannteEinrichtung := true, erfolgreichAbsolviert := true,
               abschlussAbs2 := false, abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := true,
               taeuschend := Wertung.ja, abs4AuchBerechtigte := Wertung.ja } = Wertung.ja ∧
    verstoss { ects := 300, anerkannteEinrichtung := true, erfolgreichAbsolviert := true,
               abschlussAbs2 := false, abschlussAbs3 := false, fuehrtPsychologin := true, fuehrtAndereBezeichnung := true,
               taeuschend := Wertung.ja, abs4AuchBerechtigte := Wertung.nein } = Wertung.nein := by
  decide

/-- Beispiel: nicht berechtigte Person mit täuschender Zusatzbezeichnung, ohne den Titel zu führen: Verstoß. -/
example : verstoss { ects := 0, anerkannteEinrichtung := false, erfolgreichAbsolviert := false,
                     abschlussAbs2 := false, abschlussAbs3 := false, fuehrtPsychologin := false, fuehrtAndereBezeichnung := true,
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
