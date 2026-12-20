import AustrianLawLean.Grundlagen.Wertung

/-!
# Berufsbezeichnung „Psychotherapeut“ und Titelstrafe (§ 8 Abs 1, 4, 6, 7; § 55 Abs 4 und 5 PThG 2024)

Fassung: RIS, geltende Fassung am 13. Dezember 2026. Bundesgesetz über die Ausübung der
Psychotherapie (Psychotherapiegesetz 2024 – PThG 2024), BGBl. I Nr. 49/2024, zuletzt geändert durch BGBl. I Nr. 50/2025 (die Fassung von § 8 und § 55 hat sich laut RIS-Kopf dadurch
nicht geändert).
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

* **Die Ausnahme des Abs 4 trägt drei Voraussetzungen (`ausnahme_nur_berufsangehoerige`, `inlandsbezug_offen`):**
  Frei ist nur, wer „Berufsangehörige“ ist, in eine der drei Fallgruppen fällt (Berufstätigkeit beendet, Berechtigung ruht,
  Beruf im Ausland) und den Hinweis führt, und nur „sofern kein Bezug zu einer inländischen Berufsausübung gegeben
  ist“. Lesart zur Fallgruppe Z 3 (Beruf im Ausland): Das Modell führt `berechtigt` als Tatsache; bei ruhender Berechtigung ist
  sie `false` zu setzen, bei einer im Inland weiter berechtigten Person mit Auslandstätigkeit sagt der Text nicht, ob der
  Hinweis nötig ist (Eingabe `berechtigt = true` ergibt dann „kein Verstoß“, eine Lesart). Wer nie Berufsangehörige war, entgeht dem Verstoß auch mit Hinweis nicht (ohne Täuschung, `taeuschend = .nein`). Der Inlandsbezug ist eine Wertung
  (Voreinstellung `.offen`); steht der Rest fest, ist das Ergebnis offen, solange der Bezug offen ist.
* **Feststehend schlägt offen (`kein_titel_ohne_fuehrung`):** Wer die Bezeichnung nicht führt, verstößt nicht gegen
  Abs 6 – gleich, wie die Wertungen ausgehen.
* **Täuschung ist eine Wertung (`taeuschend_ja_verstoss`, `taeuschend_offen_offen`):** § 8 Abs 7 verbietet Bezeichnungen,
  die „geeignet sind“, die Berechtigung vorzutäuschen. Das Modell führt die Eignung als `Wertung`; führt die Person eine andere Bezeichnung (`fuehrtAndereBezeichnung`), ergibt `ja` den Verstoß, auch bei
  berechtigter Person (Lesart: Abs 7 gilt unabhängig von der Berechtigung; der Wortlaut nennt keine Ausnahme) (der Satz entfaltet die Definition, ausgewiesen), `offen` lässt ihn offen.
* **Monotonie (`verstoss_monoton`):** Entscheidet man Inlandsbezug oder Täuschung, verfeinert sich das Ergebnis.
* **Strafrahmen (`strafrahmen_grenzen`, ausgewiesen: Auswertung der Konstanten):** 249 Euro liegen unter, 250 und 5 000 im, 5 001 über dem Rahmen. Die Untergrenze
  gilt nach § 55 Abs 5 nur „bei Verhängung einer Geldstrafe“; die Funktion prüft nur den Rahmen, nicht einen Verstoß.

## Nicht modelliert

* Die Berechtigung zur selbständigen Ausübung (§§ 10 bis 17 PThG 2024) und die Berufsliste (§§ 23 ff).
* Zusatzbezeichnungen nach Ausrichtung oder Weiterbildung (§ 8 Abs 2 und 3, auch der Vorbehalt für Berechtigte in Abs 6) und die Bezeichnung für
  Fachausbildung unter Lehrsupervision (§ 8 Abs 8).
* Ausbildungsbezeichnungen aus dem EWR (§ 8 Abs 5), Übergangsrecht (§§ 59 bis 63).
* Die übrigen Tatbestände des § 55 (unbefugte Ausübung, Heranziehung, Meldepflicht des § 17 Abs 5,
  Pflichten nach §§ 40 bis 50) und der Strafschärfung nach Abs 3.
* Versuch und Zuweisung der Geldstrafe: nicht modelliert.
* Die erste Hälfte des § 8 Abs 7 (‚andere verwechselbare Berufs- und Zusatzbezeichnungen‘): nur die Täuschung über
  die Berechtigung ist erfasst.
* Die Pflicht des Abs 1 (Berechtigte „haben … die Berufsbezeichnung … zu führen“) und Abs 8: nicht modelliert.
* Wer „Berufsangehörige“ ist (Eintragung in die Berufsliste, §§ 22 ff): Tatsache `berufsangehoerig`, nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 8 Abs 1, 4, 6, 7, § 55 Abs 4 und 5 PThG 2024 | `ausnahme_nur_berufsangehoerige`, `inlandsbezug_offen`, `verstoss_monoton`

open AustrianLawLean.Grundlagen.Wertung

namespace AustrianLawLean.PsychThG.Berechtigung

/-- Sachverhalt. Tatsachen sind Pflichtfelder, Wertungen haben die Voreinstellung `.offen`.

* `berechtigt`: (bei ruhender Berechtigung nach Abs 4 Z 2 ist die Eingabe `false`) zur selbständigen Ausübung der Psychotherapie berechtigt (§ 8 Abs 1 PThG 2024 verweist
  auf die Berechtigung nach diesem Bundesgesetz; die Voraussetzungen sind nicht modelliert).
* `fuehrtBezeichnung`: führt die Berufsbezeichnung „Psychotherapeut“ (§ 8 Abs 1).
* `berufsangehoerig`: „Berufsangehörige“ im Sinn des Abs 4 (Tatsache, nicht geprüft).
* `fallgruppeAbs4`: eine der Fallgruppen Z 1 bis 3 des Abs 4 liegt vor (Berufstätigkeit beendet, Berechtigung ruht
  wegen zeitweiligen Verzichts, Beruf im Ausland).
* `hinweisNichtausuebung`: die Bezeichnung wird mit einem Hinweis auf die Nichtausübung geführt (Abs 4).
* `inlandsbezug`: Wertung, ob ein Bezug zu einer inländischen Berufsausübung gegeben ist (Abs 4: „sofern kein Bezug … gegeben ist“).
* `fuehrtAndereBezeichnung`: führt eine andere (zusätzliche oder abweichende) Bezeichnung, die auf Psychotherapie hindeutet (§ 8 Abs 7).
* `taeuschend`: Wertung, ob diese andere Bezeichnung geeignet ist, die Berechtigung vorzutäuschen (§ 8 Abs 7). -/
structure Person where
  berechtigt : Bool
  fuehrtBezeichnung : Bool
  berufsangehoerig : Bool
  fallgruppeAbs4 : Bool
  hinweisNichtausuebung : Bool
  fuehrtAndereBezeichnung : Bool
  inlandsbezug : Wertung := .offen
  taeuschend : Wertung := .offen

/-- Die Ausnahme des § 8 Abs 4: Berufsangehörige einer Fallgruppe mit Hinweis, sofern kein Inlandsbezug besteht. -/
def ausnahmeAbs4 (p : Person) : Wertung :=
  Wertung.und (Wertung.ofBool (p.berufsangehoerig && p.fallgruppeAbs4 && p.hinweisNichtausuebung))
    (Wertung.nicht p.inlandsbezug)

/-- § 8 Abs 6 in Verbindung mit Abs 1 und Abs 4: die Bezeichnung ist den Berechtigten vorbehalten, außer bei der
Ausnahme des Abs 4. Wer die Bezeichnung nicht führt, verstößt nicht (feststehend vor offen; `kein_titel_ohne_fuehrung`); für Berechtigte zeigen es die Beispiele. -/
def titelVerstoss (p : Person) : Wertung :=
  Wertung.und (Wertung.ofBool (p.fuehrtBezeichnung && !p.berechtigt)) (Wertung.nicht (ausnahmeAbs4 p))

/-- § 8 Abs 7: Bezeichnungen, die geeignet sind, die Berechtigung vorzutäuschen, sind untersagt. -/
def taeuschungVerstoss (p : Person) : Wertung :=
  Wertung.und (Wertung.ofBool p.fuehrtAndereBezeichnung) p.taeuschend

/-- Verstoß gegen das Bezeichnungsrecht (§ 55 Abs 4 Z 1 in Verbindung mit § 8): `ja` steht fest, `nein` ebenso, `offen`
solange die Wertungen offen sind. -/
def verstoss (p : Person) : Wertung :=
  Wertung.oder (titelVerstoss p) (taeuschungVerstoss p)

/-- § 55 Abs 4 und 5: der Betrag liegt im Strafrahmen von 250 bis 5 000 Euro (die Untergrenze gilt „bei Verhängung einer
Geldstrafe“). Die Funktion sagt nichts darüber, ob ein Verstoß vorliegt. -/
def imStrafrahmen (betrag : Nat) : Bool :=
  decide (250 ≤ betrag) && decide (betrag ≤ 5000)

/-- Wer nicht Berufsangehörige ist, kann sich nicht auf Abs 4 berufen: ohne Täuschung ist der Verstoß genau das Führen ohne
Berechtigung, auch mit Hinweis und gleich, wie der Inlandsbezug ausgeht. -/
theorem ausnahme_nur_berufsangehoerige (p : Person) (hb : p.berufsangehoerig = false)
    (ht : p.taeuschend = .nein) :
    verstoss p = Wertung.ofBool (p.fuehrtBezeichnung && !p.berechtigt) := by
  cases p with
  | mk b f ba fg hi an il t =>
    simp only at hb ht
    subst hb ht
    cases b <;> cases f <;> cases fg <;> cases hi <;> cases an <;> cases il <;> decide

/-- Der Inlandsbezug ist offen: Steht sonst alles fest (Berufsangehörige, Fallgruppe, Hinweis, keine Täuschung),
bleibt der Verstoß offen. -/
theorem inlandsbezug_offen (p : Person) (hf : p.fuehrtBezeichnung = true) (hb : p.berechtigt = false)
    (hba : p.berufsangehoerig = true) (hfg : p.fallgruppeAbs4 = true) (hh : p.hinweisNichtausuebung = true)
    (hi : p.inlandsbezug = .offen) (ht : p.taeuschend = .nein) :
    verstoss p = .offen := by
  cases p with
  | mk b f ba fg hi' an il t =>
    simp only at hf hb hba hfg hh hi ht
    subst hf hb hba hfg hh hi ht
    cases an <;> decide

/-- Besteht ein Inlandsbezug (`ja`), greift die Ausnahme nicht: Verstoß. -/
theorem inlandsbezug_ja_verstoss (p : Person) (hf : p.fuehrtBezeichnung = true) (hb : p.berechtigt = false)
    (hi : p.inlandsbezug = .ja) : titelVerstoss p = .ja := by
  cases p with
  | mk b f ba fg hi' an il t =>
    simp only at hf hb hi
    subst hf hb hi
    cases ba <;> cases fg <;> cases hi' <;> cases t <;> cases an <;> decide

/-- Feststehend schlägt offen: Wer die Bezeichnung nicht führt, verstößt nicht gegen Abs 6, gleich wie die Wertungen ausgehen. -/
theorem kein_titel_ohne_fuehrung (p : Person) (h : p.fuehrtBezeichnung = false) : titelVerstoss p = .nein := by
  cases p with
  | mk b f ba fg hi an il t =>
    simp only at h
    subst h
    cases b <;> cases ba <;> cases fg <;> cases hi <;> cases il <;> cases t <;> cases an <;> decide

/-- Täuschung (`ja`) ergibt den Verstoß, auch bei berechtigter Person (§ 8 Abs 7; entfaltet die Definition, ausgewiesen). -/
theorem taeuschend_ja_verstoss (p : Person) (he : p.fuehrtAndereBezeichnung = true) (h : p.taeuschend = .ja) : verstoss p = .ja := by
  unfold verstoss taeuschungVerstoss
  rw [he, h]
  cases titelVerstoss p <;> rfl

/-- Bei offener Täuschungswertung und feststehend ohne Titelverstoß bleibt der Verstoß offen (und wird nicht zu „nein“). -/
theorem taeuschend_offen_offen (p : Person) (he : p.fuehrtAndereBezeichnung = true) (h : p.taeuschend = .offen)
    (ht : titelVerstoss p = .nein) : verstoss p = .offen := by
  unfold verstoss taeuschungVerstoss
  rw [he, h, ht]
  rfl

/-- **Monotonie:** Gleichen sich zwei Sachverhalte in den Tatsachen und entscheidet der zweite Inlandsbezug und Täuschung
mindestens so weit wie der erste, so verfeinert sich das Ergebnis. -/
theorem verstoss_monoton (p q : Person) (h1 : p.berechtigt = q.berechtigt)
    (h2 : p.fuehrtBezeichnung = q.fuehrtBezeichnung) (h3 : p.berufsangehoerig = q.berufsangehoerig)
    (h4 : p.fallgruppeAbs4 = q.fallgruppeAbs4) (h5 : p.hinweisNichtausuebung = q.hinweisNichtausuebung)
    (h5' : p.fuehrtAndereBezeichnung = q.fuehrtAndereBezeichnung)
    (h6 : Wertung.Verfeinert p.inlandsbezug q.inlandsbezug) (h7 : Wertung.Verfeinert p.taeuschend q.taeuschend) :
    Wertung.Verfeinert (verstoss p) (verstoss q) := by
  unfold verstoss titelVerstoss ausnahmeAbs4 taeuschungVerstoss
  rw [h1, h2, h3, h4, h5, h5']
  exact Wertung.oder_mono
    (Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.nicht_mono (Wertung.und_mono (Wertung.verfeinert_refl _)
      (Wertung.nicht_mono h6))))
    (Wertung.und_mono (Wertung.verfeinert_refl _) h7)

/-- Grenzen der Geldstrafe beidseitig: 249 nicht, 250 ja, 5 000 ja, 5 001 nicht. Reine Auswertung der Konstanten, ausgewiesen (kein Befund über das Gesetz). -/
theorem strafrahmen_grenzen :
    imStrafrahmen 249 = false ∧ imStrafrahmen 250 = true ∧
    imStrafrahmen 5000 = true ∧ imStrafrahmen 5001 = false := by
  decide

/-- Beispiel: Psychotherapeutin ohne Berechtigung führt den Titel, keine Berufsangehörige: Verstoß. -/
example : verstoss { berechtigt := false, fuehrtBezeichnung := true, berufsangehoerig := false,
                     fallgruppeAbs4 := false, hinweisNichtausuebung := false, fuehrtAndereBezeichnung := false, inlandsbezug := Wertung.nein, taeuschend := Wertung.nein } = Wertung.ja := by
  decide

/-- Beispiel: Berufsangehörige im Ruhestand mit Hinweis ohne Inlandsbezug (Abs 4): kein Verstoß. -/
example : verstoss { berechtigt := false, fuehrtBezeichnung := true, berufsangehoerig := true,
                     fallgruppeAbs4 := true, hinweisNichtausuebung := true, fuehrtAndereBezeichnung := false, inlandsbezug := Wertung.nein, taeuschend := Wertung.nein } = Wertung.nein := by
  decide

/-- Beispiel: dieselbe Person, aber nie Berufsangehörige: Verstoß trotz Hinweis. -/
example : verstoss { berechtigt := false, fuehrtBezeichnung := true, berufsangehoerig := false,
                     fallgruppeAbs4 := true, hinweisNichtausuebung := true, fuehrtAndereBezeichnung := false, inlandsbezug := Wertung.nein, taeuschend := Wertung.nein } = Wertung.ja := by
  decide

/-- Beispiel: Berufsangehörige mit Hinweis, Inlandsbezug offen: Ergebnis offen. -/
example : verstoss { berechtigt := false, fuehrtBezeichnung := true, berufsangehoerig := true,
                     fallgruppeAbs4 := true, hinweisNichtausuebung := true, fuehrtAndereBezeichnung := false, taeuschend := Wertung.nein } = Wertung.offen := by
  decide

/-- Beispiel: berechtigte Person ohne täuschende Bezeichnung, kein Verstoß. -/
example : verstoss { berechtigt := true, fuehrtBezeichnung := true, berufsangehoerig := true,
                     fallgruppeAbs4 := false, hinweisNichtausuebung := false, fuehrtAndereBezeichnung := false, inlandsbezug := Wertung.nein, taeuschend := Wertung.nein } = Wertung.nein := by
  decide

/-- Beispiel: berechtigte Person mit täuschender Zusatzbezeichnung: Verstoß. -/
example : verstoss { berechtigt := true, fuehrtBezeichnung := true, berufsangehoerig := true,
                     fallgruppeAbs4 := false, hinweisNichtausuebung := false, fuehrtAndereBezeichnung := true, inlandsbezug := Wertung.nein, taeuschend := Wertung.ja } = Wertung.ja := by
  decide

/-- Beispiel: berechtigte Person, keine andere Bezeichnung, Täuschungswertung offen: kein Verstoß. -/
example : verstoss { berechtigt := true, fuehrtBezeichnung := true, berufsangehoerig := true,
                     fallgruppeAbs4 := false, hinweisNichtausuebung := false, fuehrtAndereBezeichnung := false,
                     inlandsbezug := Wertung.nein } = Wertung.nein := by
  decide

end AustrianLawLean.PsychThG.Berechtigung
