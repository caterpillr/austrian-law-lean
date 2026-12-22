import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Heimgesetz (K-HG): Anwendungsbereich und Kleinheime (§ 1 Abs 1 und 2, § 16 Abs 2a K-HG)

Fassung: RIS, Landesrecht Kärnten, Gesamte Rechtsvorschrift für Kärntner Heimgesetz – K-HG, Fassung vom 21. Dezember 2026
(CC BY 4.0). Gesetzesnummer `10000206`, StF LGBl Nr 7/1996. Dokumentnummern: § 1 `LKT40019528`, § 16 `LKT40019531`, § 22 `LKT12003949`, Anlage 1 `LKT40019530`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 1 Abs 1 lit a K-HG:** „für Einrichtungen, die volljährigen Personen, die vorübergehend, dauernd oder während eines Teiles des Tages der Betreuung und Hilfe bedürfen, eine Wohnmöglichkeit sowie die entsprechenden Hilfs- und Betreuungsleistungen, während des gesamten Zeitraumes der Aufnahme anbieten (zB Heime), wie insbesondere Wohnheime für alte Menschen oder sonstige Wohnheime;“
* **§ 1 Abs 1 lit b K-HG:** „für Einrichtungen zu Wohnzwecken für Menschen mit Behinderung sowie für Pflegeheime und Pflegestationen und zwar unabhängig vom Alter ihrer Bewohner …“
* **§ 1 Abs 2 lit a K-HG:** „auf Krankenanstalten nach der Krankenanstaltenordnung 1999, in ihrer jeweils geltenden Fassung;“
* **§ 1 Abs 2 lit b K-HG:** „wenn Hilfsbedürftige durch Angehörige im Sinne des § 36a des Allgemeinen Verwaltungsverfahrensgesetzes 1991 gepflegt werden.“
* **§ 16 Abs 2a K-HG (Satz 1):** „Die Bewilligung zum Betrieb von Einrichtungen zur Unterbringung von nicht mehr als neun Personen, die nicht überwiegend der Betreuung und Hilfe bedürfen und nicht Angehörige im Sinne des § 36a des Allgemeinen Verwaltungsverfahrensgesetzes 1991 des Bewilligungswerbers sind, zu Wohnzwecken ist zu erteilen, wenn …“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Abs 1 und 2 sprechen von Einrichtungen; ob eine konkrete Einrichtung unter lit a oder lit b fällt, ist eine Wertung und
    Eingabe (`wohnenMitBetreuung`, `pflegeOderBehinderteWohnen`). Das Modell ordnet sie nicht selbst zu.
(2) § 1 Abs 2 lit b schließt die Anwendung aus, „wenn“ Hilfsbedürftige durch Angehörige gepflegt werden. Das ist eine
    hinreichende Bedingung für die Ausnahme; ob die Pflege durch Angehörige im Einzelfall vorliegt, ist Eingabe.
(3) § 16 Abs 2a stellt die Kleinheime nach ihrer Zahl und den beiden Merkmalen ‚nicht überwiegend der Betreuung und Hilfe bedürfend‘
    und ‚nicht Angehörige des Bewilligungswerbers‘. Bei wie vielen der Personen eines davon fehlt, stellt der Anwender fest und gibt es
    als Zahl ein (`none`: nicht festgestellt).
(4) Der Nebensatz kann die Personen beschreiben, die gezählt werden (dann zählen Angehörige und überwiegend Betreuungsbedürftige
    nicht mit), oder eine Eigenschaft aller Untergebrachten verlangen. Der Text entscheidet das nicht: Wo beide Lesarten
    auseinandergehen, ist die Antwort offen (`kleinheim_zaehlung_offen`).
(5) Die Gruppen des § 1 Abs 1 lit a und b sind als abschließend gelesen: Fällt eine Einrichtung unter keine, gilt das Gesetz nicht.

(6) Das Übergangsrecht (§ 22 Abs 2 und 3 K-HG; Anlage 1, insbesondere Einrichtungen nach dem früheren § 18a, die als bewilligt
    gelten oder befristet weiterbetrieben werden durften) ändert den Anwendungsbereich im Modell nicht und wird nicht gerechnet.

## Rechtsprechung

Abgefragt im RIS (Stichwort ‚Heimgesetz‘, Landesverwaltungsgerichte und VwGH, Stand 21. Dezember 2026). Einschlägig: LVwG Kärnten, KLVwG-2363/14/2018 vom 4. Februar 2019, ECLI:AT:LVWGKA:2019:KLVwG.2363.14.2018. Die Entscheidung zitiert § 16 Abs 2a K-HG in einer älteren Fassung (‚nicht mehr als sechs Personen‘); die geltende Fassung nennt neun Personen. Das Modell folgt der geltenden Fassung. Die Entscheidung ist Quelle, kein Rechtssatz. Der VwGH-Rechtssatz 2003/10/0258 aus 2004 wird nicht herangezogen: Er betrifft die Schließung einer Einrichtung nach dem damaligen § 19 Abs 4, die nicht modelliert ist.

## Befunde

* **Die Grenze der Kleinheime liegt bei neun zählenden Personen (`kleinheim_grenze`):** Mehr als neun Personen, die weder Angehörige noch überwiegend betreuungsbedürftig sind, fallen nie unter § 16 Abs 2a (`kleinheim_zehn_zaehlende_nie`). Wohnen dort auch Angehörige oder überwiegend Betreuungsbedürftige, hängt die Antwort an der Zählweise und ist offen (`kleinheim_zaehlung_offen`).
* **Die Ausnahmen entscheiden vor den Tatbestandsmerkmalen (`ktn_ausnahme_nein`, `ktn_angehoerige_nein`):** Ist eine Krankenanstalt oder die
  Pflege durch Angehörige festgestellt, gilt das Gesetz nicht, auch wenn das Pflegeheim-Merkmal ja ist.

## Nicht modelliert

§ 1 Abs 3 (Bundesgesetze bleiben unberührt), die Inhalte der Pflichten nach §§ 2 bis 15 K-HG, die Verpflichtungserklärung nach § 6 und die Stellung der Angehörigen nach § 36a AVG (als Eingabe geführt, nicht ausgelegt). Die Ausnahme nach § 1 Abs 2 lit a ist nur als Eingabe modelliert, nicht die Krankenanstaltenordnung selbst. Das Übergangsrecht (§ 22 Abs 2 und 3, Anlage 1) ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 1 und 2, § 16 Abs 2a K-HG (Landesrecht Kärnten) | `ktn_ausnahme_nein`, `ktn_angehoerige_nein`, `pflegeheim_erfasst`, `ktn_schweigen_beispiele`, `kleinheim_grenze`, `kleinheim_zehn_zaehlende_nie`, `kleinheim_zaehlung_offen`, `kleinheim_offen`

namespace AustrianLawLean.KtnHG.Anwendungsbereich

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-! ## Anwendungsbereich (§ 1 Abs 1 und 2) -/

/-- Die Tatsachen und Wertungen, die § 1 K-HG für eine Einrichtung nennt (Eingaben, keine Voreinstellung). -/
structure Einrichtung where
  /-- § 1 Abs 1 lit a: Wohnmöglichkeit mit den entsprechenden Hilfs- und Betreuungsleistungen für volljährige Personen während
      der gesamten Aufnahme (Wertung, Annahme 1). -/
  wohnenMitBetreuung : Wertung
  /-- § 1 Abs 1 lit b: Wohnzwecke für Menschen mit Behinderung, Pflegeheim oder Pflegestation (Wertung, Annahme 1). -/
  pflegeOderBehinderteWohnen : Wertung
  /-- § 1 Abs 1 lit b letzter Teil: Einrichtung zur Eingliederung von Menschen mit Behinderung, die den Bedürfnissen der Bewohner
      entsprechende Betreuungs- und Hilfeleistungen während der gesamten Aufnahme anbietet (Wertung, Annahme 1). -/
  eingliederung : Wertung
  /-- § 1 Abs 2 lit a: Krankenanstalt nach der Krankenanstaltenordnung 1999 (Wertung). -/
  krankenanstalt : Wertung
  /-- § 1 Abs 2 lit b: Hilfsbedürftige werden durch Angehörige im Sinne des § 36a AVG gepflegt (Wertung, Annahme 2). -/
  angehoerigenpflege : Wertung

/-- Das Gesetz gilt für eine Einrichtung, wenn sie unter lit a oder lit b fällt und keine der Ausnahmen des Abs 2 vorliegt.
    Kleene-Logik: ein `nein` entscheidet, sonst `offen`, wo der Text offen lässt. -/
def gilt (e : Einrichtung) : Wertung :=
  und (oder e.wohnenMitBetreuung (oder e.pflegeOderBehinderteWohnen e.eingliederung)) (und (nicht e.krankenanstalt) (nicht e.angehoerigenpflege))

/-- **Ausnahme entscheidet:** Ist eine Krankenanstalt festgestellt, gilt das Gesetz nicht, gleich was die übrigen Merkmale sagen. -/
theorem ktn_ausnahme_nein (e : Einrichtung) (h : e.krankenanstalt = .ja) : gilt e = .nein := by
  unfold gilt
  rw [h]
  cases e.wohnenMitBetreuung <;> cases e.pflegeOderBehinderteWohnen <;> cases e.eingliederung <;>
    cases e.angehoerigenpflege <;> rfl

/-- **Pflege durch Angehörige (lit b) entscheidet ebenso.** -/
theorem ktn_angehoerige_nein (e : Einrichtung) (h : e.angehoerigenpflege = .ja) : gilt e = .nein := by
  unfold gilt
  rw [h]
  cases e.wohnenMitBetreuung <;> cases e.pflegeOderBehinderteWohnen <;> cases e.eingliederung <;>
    cases e.krankenanstalt <;> rfl

/-- **Beispiele:** Ein Pflegeheim, ein Wohnheim mit Betreuung und eine Eingliederungseinrichtung fallen unter das Gesetz. -/
theorem pflegeheim_erfasst :
    gilt ⟨.nein, .ja, .nein, .nein, .nein⟩ = .ja ∧
      gilt ⟨.ja, .nein, .nein, .nein, .nein⟩ = .ja ∧
      gilt ⟨.nein, .nein, .ja, .nein, .nein⟩ = .ja := by
  decide

/-- **Offene Merkmale (Beispiele):** Offene Gruppenmerkmale geben offen, eine festgestellte Ausnahme entscheidet trotzdem. -/
theorem ktn_schweigen_beispiele :
    gilt ⟨.offen, .offen, .offen, .nein, .nein⟩ = .offen ∧
      gilt ⟨.offen, .offen, .offen, .ja, .nein⟩ = .nein := by
  decide

/-! ## Kleinheime (§ 16 Abs 2a) -/

/-- § 16 Abs 2a: Kleinheim, wenn die Einrichtung „zu Wohnzwecken“ dient und die Zahl der Personen neun nicht übersteigt, die nicht
    überwiegend der Betreuung und Hilfe bedürfen und nicht Angehörige des Bewilligungswerbers sind. `personen`: für wie viele Personen
    die Einrichtung zur Unterbringung bestimmt ist. `ausgenommene`: bei wie vielen davon eines der beiden Merkmale fehlt (`none`: nicht
    festgestellt). Zählen die Ausgenommenen nicht mit oder schließen sie das Kleinheim aus? Wo das einen Unterschied macht, ist die
    Antwort offen (Annahme 4). Mehr Ausgenommene als Personen ist keine mögliche Eingabe und gibt ebenfalls offen. -/
def kleinheim (personen : Nat) (ausgenommene : Option Nat) (zuWohnzwecken : Wertung) : Wertung :=
  und zuWohnzwecken
    (match ausgenommene with
      | none => .offen
      | some a =>
        if personen < a then .offen
        else if personen - a = 0 ∨ 9 < personen - a then .nein
        else if a = 0 then .ja
        else .offen)

/-- **Grenze:** Neun Personen können ein Kleinheim sein, zehn nicht (ohne Ausgenommene). -/
theorem kleinheim_grenze :
    kleinheim 9 (some 0) .ja = .ja ∧ kleinheim 10 (some 0) .ja = .nein := by
  decide

/-- **Mehr als neun zählende Personen nie:** Dann ist § 16 Abs 2a in beiden Lesarten nicht erfüllt. -/
theorem kleinheim_zehn_zaehlende_nie (p a : Nat) (w : Wertung) (h : a + 9 < p) : kleinheim p (some a) w = .nein := by
  have h1 : ¬ p < a := by omega
  have h2 : p - a = 0 ∨ 9 < p - a := by omega
  simp only [kleinheim, ite_eq_right h1, ite_eq_left h2]
  cases w <;> rfl

/-- **Die Zählweise entscheidet (Beispiele):** Mit einem Angehörigen oder Betreuungsbedürftigen unter zehn oder unter vier
    Personen ist die Antwort offen; bedürfen alle überwiegend der Betreuung, ist sie nein. -/
theorem kleinheim_zaehlung_offen :
    kleinheim 10 (some 1) .ja = .offen ∧ kleinheim 4 (some 1) .ja = .offen ∧ kleinheim 30 (some 30) .ja = .nein := by
  decide

/-- **Offen bleibt offen:** Ist nicht festgestellt, wie viele ausgenommen sind, bleibt das Kleinheim offen. -/
theorem kleinheim_offen : kleinheim 9 none .ja = .offen := by
  decide

example : kleinheim 9 (some 0) .nein = .nein ∧ kleinheim 9 (some 10) .ja = .offen := by
  decide

end AustrianLawLean.KtnHG.Anwendungsbereich
