/-!
# Berufsbezeichnung „Psychotherapeut“ und Titelstrafe (§ 8 Abs 1, 4, 6, 7; § 55 Abs 4 und 5 PThG 2024)

Fassung: RIS, geltende Fassung am 13. Dezember 2026. Bundesgesetz über die Ausübung der
Psychotherapie (Psychotherapiegesetz 2024 – PThG 2024), BGBl. I Nr. 49/2024, in Kraft seit 1. Jänner 2025.
Dokumentnummern: § 8 `NOR40261779`, § 55 `NOR40261826`.

Zitate:
* **§ 8 Abs 1 PThG 2024:** „Personen, die nach den Bestimmungen dieses Bundesgesetzes zur selbständigen
  Ausübung der Psychotherapie berechtigt sind, haben bei Ausübung des Berufes die Berufsbezeichnung
  1. „Psychotherapeutin“ (weiblich) bzw. 2. „Psychotherapeut“ (männlich) bzw. 3. „Psychotherapeut:in“
  (divers, inter, offen, keine Angabe) zu führen.“
* **§ 8 Abs 4 PThG 2024 (Auszug):** „Berufsangehörige, 1. die die Berufstätigkeit beendet haben oder
  2. deren Berufsberechtigung aufgrund eines zeitweiligen Verzichts der bzw. des Berufsangehörigen ruht
  oder 3. die ihren Beruf im Ausland ausüben, dürfen ihre Berufsbezeichnung samt Zusatzbezeichnung […]
  sofern kein Bezug zu einer inländischen Berufsausübung gegeben ist, weiterhin mit einem Hinweis auf
  die Nichtausübung des Berufes führen.“
* **§ 8 Abs 6 PThG 2024:** „Die Führung von Berufs-, Zusatz-, Methoden- und Weiterbildungsbezeichnungen
  gemäß Abs. 1 bis 5 ist den dort genannten Personen vorbehalten.“
* **§ 8 Abs 7 PThG 2024 (Auszug):** „[…] Bezeichnungen, die geeignet sind, die Berechtigung zur
  selbständigen Ausübung der Psychotherapie oder von Teilen der Psychotherapie vorzutäuschen, sind
  untersagt.“
* **§ 55 Abs 4 PThG 2024 (Auszug):** „Wer den 1. in § 8 enthaltenen Bestimmungen des Bezeichnungsrechts,
  […] zuwiderhandelt, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 5 000 Euro
  zu bestrafen.“
* **§ 55 Abs 5 PThG 2024:** „Für eine Verwaltungsübertretung gemäß Abs. 1 bis 4 gilt abweichend von
  §§ 10 und 13 Verwaltungsstrafgesetz 1991 (VStG), BGBl. Nr. 52/1991, bei Verhängung einer Geldstrafe
  eine Mindeststrafhöhe von 250 Euro.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Berechtigung zur
selbständigen Ausübung (§§ 10 bis 17 PThG 2024 und folgende) ist nicht modelliert und geht als Tatsache
(`berechtigt`) in das Modell ein.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "PThG 2024 §8"` bei Vwgh und bei Justiz, jeweils
0 Treffer. Keine Entscheidung ist damit belegt. Der Wortlaut trägt die Modellierung allein.

## Befunde

* **Titelschutz ohne Berechtigung (`verstoss_ohne_berechtigung`):** Wer die Bezeichnung
  „Psychotherapeut“ führt, ohne berechtigt zu sein, verstößt gegen § 8 Abs 6 und ist nach § 55 Abs 4
  Z 1 zu bestrafen. Die Ausnahme des § 8 Abs 4 (Hinweis auf Nichtausübung) ist als eigene Tatsache
  eingetragen, nicht als Vermutung; ihre Voraussetzung „kein Bezug zu einer inländischen
  Berufsausübung“ bestätigt der Aufrufer.
* **Täuschende Bezeichnungen sind unabhängig von der Berechtigung verboten (`taeuschend_immer_verboten`):**
  Nach § 8 Abs 7 sind Bezeichnungen, die eine Berechtigung vortäuschen, auch dann untersagt, wenn die
  Person berechtigt ist.
* **Strafe mit Untergrenze (`strafe_zulaessig`):** Nach § 55 Abs 5 beträgt die Geldstrafe mindestens
  250 Euro und höchstens 5 000 Euro. Das Modell prüft beide Grenzen (249 nicht, 250 ja, 5 000 ja, 5 001 nicht).
  Die Untergrenze gilt, weil § 55 Abs 5 von §§ 10 und 13 VStG ausdrücklich abweicht.

## Nicht modelliert

* Die Berechtigung zur selbständigen Ausübung (§§ 10 bis 17 PThG 2024) und die Berufsliste (§§ 23 ff).
* Zusatzbezeichnungen nach Ausrichtung oder Weiterbildung (§ 8 Abs 2 und 3) und die Bezeichnung für
  Fachausbildung unter Lehrsupervision (§ 8 Abs 8).
* Ausbildungsbezeichnungen aus dem EWR (§ 8 Abs 5), Übergangsrecht (§§ 59 bis 63).
* Die übrigen Tatbestände des § 55 (unbefugte Ausübung, Heranziehung, Meldepflicht des § 17 Abs 5,
  Pflichten nach §§ 40 bis 50) und der Strafschärfung nach Abs 3.
* Versuch und Zuweisung der Geldstrafe: nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PsychThG.Berechtigung

/-- Sachverhalt. Alle Felder sind Tatsachen ohne Voreinstellung.

* `berechtigt`: zur selbständigen Ausübung der Psychotherapie berechtigt (§ 8 Abs 1 PThG 2024 verweist
  auf die Berechtigung nach diesem Bundesgesetz; die Voraussetzungen sind nicht modelliert).
* `fuehrtBezeichnung`: führt die Berufsbezeichnung „Psychotherapeut“ (§ 8 Abs 1).
* `hinweisNichtausuebung`: Ausnahme nach § 8 Abs 4 (Berufsende, Ruhen oder Ausübung im Ausland, mit
  Hinweis auf die Nichtausübung). Die Voraussetzung „sofern kein Bezug zu einer inländischen
  Berufsausübung gegeben ist“ ist eine Tatsache, die der Aufrufer bestätigt; das Modell prüft sie nicht.
* `taeuschend`: führt eine Bezeichnung, die eine Berechtigung vortäuscht (§ 8 Abs 7). -/
structure Person where
  berechtigt : Bool
  fuehrtBezeichnung : Bool
  hinweisNichtausuebung : Bool
  taeuschend : Bool

/-- § 8 Abs 6 in Verbindung mit Abs 1 und Abs 4: die Bezeichnung ist den Berechtigten vorbehalten,
außer bei der Ausnahme des Abs 4 mit Hinweis. -/
def titelVerstoss (p : Person) : Bool :=
  p.fuehrtBezeichnung && !p.berechtigt && !p.hinweisNichtausuebung

/-- § 8 Abs 7: täuschende Bezeichnungen sind untersagt. -/
def taeuschungVerstoss (p : Person) : Bool :=
  p.taeuschend

/-- Verstoß gegen das Bezeichnungsrecht (§ 55 Abs 4 Z 1 in Verbindung mit § 8). -/
def verstoss (p : Person) : Bool :=
  titelVerstoss p || taeuschungVerstoss p

/-- § 55 Abs 4 und 5: Geldstrafe zwischen 250 und 5 000 Euro. -/
def strafeZulaessig (betrag : Nat) : Bool :=
  decide (250 ≤ betrag) && decide (betrag ≤ 5000)

/-- Ohne die Ausnahme des Abs 4 und ohne täuschende Bezeichnung (`hinweisNichtausuebung = false`,
`taeuschend = false`) ist der Verstoß genau das Führen ohne Berechtigung. Ohne diese beiden Annahmen gilt
der Satz nicht. -/
theorem verstoss_ohne_berechtigung (p : Person) (h : p.hinweisNichtausuebung = false)
    (ht : p.taeuschend = false) :
    verstoss p = true ↔ p.fuehrtBezeichnung = true ∧ p.berechtigt = false := by
  cases p with
  | mk b f hi t =>
    simp only at h ht
    subst h
    subst ht
    cases b <;> cases f <;> decide

/-- Täuschung ist verboten, auch wenn die Person berechtigt ist (§ 8 Abs 7; Ausrollen der Definition, ausgewiesen). -/
theorem taeuschend_immer_verboten (p : Person) (h : p.taeuschend = true) :
    verstoss p = true := by
  unfold verstoss taeuschungVerstoss
  simp [h]

/-- Grenzen der Geldstrafe beidseitig: 249 nicht, 250 ja, 5 000 ja, 5 001 nicht. -/
theorem strafe_grenzen :
    strafeZulaessig 249 = false ∧ strafeZulaessig 250 = true ∧
    strafeZulaessig 5000 = true ∧ strafeZulaessig 5001 = false := by
  decide

/-- Beispiel: Psychotherapeutin ohne Berechtigung führt den Titel, Verstoß. -/
example : verstoss { berechtigt := false, fuehrtBezeichnung := true, hinweisNichtausuebung := false, taeuschend := false } = true := by
  decide

/-- Beispiel: Ausnahme nach § 8 Abs 4 mit Hinweis, kein Verstoß. -/
example : verstoss { berechtigt := false, fuehrtBezeichnung := true, hinweisNichtausuebung := true, taeuschend := false } = false := by
  decide

/-- Beispiel: berechtigte Person ohne täuschende Bezeichnung, kein Verstoß. -/
example : verstoss { berechtigt := true, fuehrtBezeichnung := true, hinweisNichtausuebung := false, taeuschend := false } = false := by
  decide

end AustrianLawLean.PsychThG.Berechtigung
