import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Sammlungsgesetz: Bewilligung, Abrechnung als Bedingung, Ausnahmen und Strafen (§§ 1 bis 3, 6 bis 8 WrSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Fassung vom 22. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Wiener Sammlungsgesetz, LGBl. Nr. 16/1946, zuletzt geändert durch LGBl. Nr. 13/2014 (Gesetzesnummer `20000159`).
Dokumentnummern je Bestimmung in Klammern: § 1 (`LWI40009752`), § 2 (`LWI40003079`), § 3 (`LWI40003080`), § 4 (`LWI40003081`),
§ 5 (`LWI40003082`), § 6 (`LWI40009757`), § 7 (`LWI40009758`), § 8 (`LWI40009759`), § 9 (`LWI40003086`).

Zitate (wörtlich, mit […] gekürzt):
* **§ 1 Abs 1** (`LWI40009752`): „Als öffentliches Sammeln (öffentliche Sammlung) gilt jede Aufforderung von Person zu Person zur
  Leistung von Spenden für einen Zweck, der nicht in der Person des Sammlers gelegen ist.“
* **§ 1 Abs 2** (`LWI40009752`): „Als öffentliches Sammeln gilt auch die Aufstellung von Sammelbüchsen auf oder an öffentlichen Straßen
  und Plätzen oder in allgemein zugänglichen Räumen […], sofern die Tätigkeit nicht unter eine bundesgesetzlich zu regelnde
  Angelegenheit, insbesondere die Gewerbeordnung 1994 […] fällt.“
* **§ 1 Abs 3** (`LWI40009752`): „Die Versendung von Sammelaufrufen im Wege der Post oder durch Zustelldienste […] sowie die
  Veröffentlichung von Sammelaufrufen in Zeitungen (Zeitschriften) oder mittels elektronischer Kommunikationsmöglichkeiten gelten nicht
  als öffentliches Sammeln.“
* **§ 2 Abs 1 und 2** (`LWI40003079`): „Die Veranstaltung einer öffentlichen Sammlung ist nur mit Bewilligung des Wiener Magistrates
  gestattet. Um die Bewilligung ist spätestens zwei Monate vor dem für die Sammlung bestimmten Zeitpunkt anzusuchen. (2) Die Bewilligung
  darf nur erteilt werden, wenn für die Durchführung der Sammlung ein hinreichendes öffentliches Bedürfnis besteht und wenn der
  Veranstalter genügend Gewähr für die ordnungsmäßige Durchführung der Sammlung sowie für die zweckentsprechende und einwandfreie
  Verwendung des Sammlungsertrages bietet.“
* **§ 2 Abs 3** (`LWI40003079`): „Die Bewilligung ist jedenfalls dann zu versagen oder nur unter einschränkenden Bedingungen zu erteilen,
  wenn öffentliche Interessen oder Rücksichten auf den Fremdenverkehr oder auf das Ansehen der Stadt Wien gegen die beabsichtigte
  Sammlung überhaupt oder gegen Art und Umfang der geplanten Durchführung sprechen.“
* **§ 2 Abs 4** (`LWI40003079`): „Vor Erteilung der Bewilligung darf eine Sammlung nicht öffentlich angekündigt werden.“
* **§ 6 Abs 1 und 3** (`LWI40009757`): „Spätestens drei Monate nach Abschluss der Sammlung ist dem Magistrat über ihr Ergebnis und die
  Verwendung des Erträgnisses Rechnung zu legen. […] (3) Vor Kenntnisnahme der Abrechnung darf eine Bewilligung zur Abhaltung einer
  Sammlung nach § 3 Abs. 1 Z 1, 2 oder 4 nicht erteilt werden.“
* **§ 7** (`LWI40009758`): „Einer Bewilligung bedürfen nicht: 1. Sammlungen in den der Religionsausübung gewidmeten Räumen […] 2. Sammlungen,
  die in außerordentlichen Notständen vom Bürgermeister angeordnet werden; 3. […] 4. herkömmliche Sammlungen durch Angehörige eines
  Betriebes bei den dort Beschäftigten; 5. herkömmliche Sammlungen unter den Parteien eines Wohnhauses […] 6. die Werbung von nach den
  Vereinsstatuten mit Rechten und Pflichten ausgestatteten Vereinsmitgliedern.“
* **§ 8 Abs 1** (`LWI40009759`): „Wer 1. eine öffentliche Sammlung ohne behördliche Bewilligung veranstaltet, […] 4. erhaltene
  Bewilligungen überschreitet, […] begeht eine Verwaltungsübertretung und ist […] vom Magistrat mit einer Geldstrafe bis zu 2 100 Euro zu
  bestrafen.“

## Rechtsprechung

Im RIS ist zu „Wiener Sammlungsgesetz“ kein Treffer in Rechtssätzen oder Entscheidungstexten der Gerichte Vwgh, Lvwg und Vfgh
verzeichnet (Abfrage am 22. Dezember 2026).

## Befunde

* `ohne_bewilligung_nein`: Eine öffentliche Sammlung ohne Bewilligung und ohne Ausnahme nach § 7 ist verboten (§ 2 Abs 1, § 8 Abs 1 Z 1).
* `abrechnung_vor_bewilligung_rechtswidrig`: Bei den Formen des § 3 Abs 1 Z 1, 2 und 4 darf die Bewilligung vor Kenntnisnahme der
  Abrechnung nicht erteilt werden (§ 6 Abs 3). Eine trotzdem vorhandene Bewilligung ist ein Widerspruch zu § 6 Abs 3; was daraus für
  ihre Wirksamkeit folgt, sagt der Text nicht. Das gilt nicht für Z 3 (Sammelbücher bei bekannten Wohltätern) und Z 5 (Sammelbüchsen).
* `zwei_monate_nicht_gerechnet`: Die Antragsfrist „spätestens zwei Monate vor“ (§ 2 Abs 1) und die Abrechnungsfrist „drei Monate
  nach“ (§ 6 Abs 1) sind im Modell nicht gerechnet; die Eingaben sind Tatsachen.
* `bewilligung_offen_bei_wertung`: Ob die Bewilligung erteilt werden darf (§ 2 Abs 2 und 3), ist eine Wertung; ohne Entscheidung bleibt
  sie offen.
* `ankuendigung_vor_bewilligung_verboten`: Vor Erteilung der Bewilligung darf keine öffentliche Ankündigung erfolgen (§ 2 Abs 4).

## Nicht modelliert

* § 1 Abs 2 zur Gewerbeordnung: die Abgrenzung zur bundesgesetzlichen Materie ist als Tatsache `gewerberechtlich` eingesetzt, nicht
  geprüft.
* § 3 Abs 2 (Höchstzahl je Kalenderjahr durch Verordnung der Landesregierung): nicht modelliert.
* § 4 (Form, Entlohnung, Aufteilungsplan, Zustimmung des Magistrats) und § 5 (Legitimationen, Sammelbüchsen, Muster): nicht modelliert.
* § 6 Abs 2 und 4 (Einsicht, Zurückweisung bei früheren Verstößen): nicht modelliert.
* § 8 Abs 1 Z 2 bis 6 und Abs 2 (Teilnahme, Versuch durch unwahre Angaben, Vereinsbeitrittsaufforderung als Sammlung, Irreführung):
  nicht modelliert, nur die Strafhöhe ist eingesetzt.
* § 9 (Eigener Wirkungsbereich der Gemeinde) und § 10 (Außerkrafttreten des Sammlungsgesetzes 1934 für Wien): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2, 6, 7, 8 WrSG | `abrechnung_vor_bewilligung_rechtswidrig`, `bewilligung_offen_bei_wertung`, `ohne_bewilligung_nein`


namespace AustrianLawLean.WrSG.Sammlung

open AustrianLawLean.Grundlagen.Wertung

/-- Formen nach § 3 Abs 1. -/
inductive Form where
  | strasse
  | haus
  | bekannteWohltaeter
  | gastOderMesse
  | sammelbuechse
  deriving DecidableEq

/-- Tatsachen über eine Sammlung. Pflichtfelder, ohne Voreinstellung. -/
structure Sammlung where
  /-- öffentliches Sammeln nach § 1 Abs 1 und 2 (nicht Versand und Presse nach § 1 Abs 3) -/
  oeffentlich : Bool
  /-- Ausnahme nach § 7 (Religion, Notstand, Teilnehmer, Betrieb, Hausbewohner, Vereinsmitglieder) -/
  ausgenommen : Bool
  /-- Bewilligung des Magistrats liegt vor -/
  bewilligt : Bool
  /-- Form nach § 3 Abs 1 -/
  form : Form
  /-- Abrechnung einer früheren Sammlung liegt vor (Kenntnisnahme durch den Magistrat, § 6 Abs 3) -/
  abrechnungVorhanden : Bool

/-- § 6 Abs 3: Bei den Formen Z 1, 2 und 4 darf die Bewilligung vor Kenntnisnahme der Abrechnung nicht erteilt werden. -/
def abrechnungVerlangt (f : Form) : Bool :=
  match f with
  | .strasse => true
  | .haus => true
  | .gastOderMesse => true
  | .bekannteWohltaeter => false
  | .sammelbuechse => false

/-- Verbotsfreiheit nach § 2 Abs 1, § 7 und § 8: `ja`, wenn das Gesetz nicht entgegensteht; `nein`, wenn eine öffentliche Sammlung
    ohne Bewilligung durchgeführt wird. § 6 Abs 3 betrifft die Erteilung, nicht die Wirksamkeit einer erteilten Bewilligung. -/
def verbotFrei (s : Sammlung) : Wertung :=
  if !s.oeffentlich || s.ausgenommen then .ja
  else if !s.bewilligt then .nein
  else .ja

/-- § 6 Abs 3: Eine Bewilligung der Formen Z 1, 2 und 4 hätte vor Kenntnisnahme der Abrechnung nicht erteilt werden dürfen. Ob sie
    deshalb unwirksam ist, regelt der Text nicht; das Modell meldet nur den Widerspruch zu § 6 Abs 3. -/
def bewilligungRechtswidrig (s : Sammlung) : Bool :=
  s.bewilligt && abrechnungVerlangt s.form && !s.abrechnungVorhanden

/-- Befund `ohne_bewilligung_nein`: eine öffentliche, nicht ausgenommene Sammlung ohne Bewilligung ist verboten. -/
theorem ohne_bewilligung_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false) (h3 : s.bewilligt = false) :
    verbotFrei s = .nein := by
  simp [verbotFrei, h1, h2, h3]

/-- Befund `abrechnung_vor_bewilligung_rechtswidrig`: Eine Bewilligung ohne vorherige Abrechnung ist bei Straßen-, Häuser- und
    Gastsammlungen ein Widerspruch zu § 6 Abs 3; bei Sammelbüchern bei bekannten Wohltätern nicht. -/
theorem abrechnung_vor_bewilligung_rechtswidrig : bewilligungRechtswidrig ⟨true, false, true, .strasse, false⟩ = true ∧
    bewilligungRechtswidrig ⟨true, false, true, .bekannteWohltaeter, false⟩ = false := by
  decide

/-- Befund: Die Abrechnungsbedingung trifft nur die Formen Z 1, 2 und 4. -/
theorem abrechnung_nur_drei_formen : abrechnungVerlangt .strasse = true ∧ abrechnungVerlangt .haus = true ∧
    abrechnungVerlangt .gastOderMesse = true ∧ abrechnungVerlangt .bekannteWohltaeter = false ∧
    abrechnungVerlangt .sammelbuechse = false := by
  decide

/-- Befund: Mit Abrechnung und Bewilligung ist die Sammlung verbotsfrei und ohne Widerspruch zu § 6 Abs 3. -/
theorem mit_abrechnung_frei : verbotFrei ⟨true, false, true, .gastOderMesse, true⟩ = .ja := by
  decide

/-- § 2 Abs 2 und 3: Erteilung nur bei hinreichendem Bedürfnis und Gewähr; Versagungsgründe des Abs 3 als eigene Wertung. -/
def erteilungErgebnis (bedarf gewaehr versagungsgrund : Wertung) : Wertung :=
  Wertung.und (Wertung.und bedarf gewaehr) (Wertung.nicht versagungsgrund)

/-- Befund `bewilligung_offen_bei_wertung`: ohne Entscheidung bleibt die Erteilung offen; ein Versagungsgrund entscheidet `nein`. -/
theorem bewilligung_offen_bei_wertung : erteilungErgebnis .offen .offen .offen = .offen ∧
    erteilungErgebnis .ja .ja .ja = .nein ∧ erteilungErgebnis .ja .ja .nein = .ja := by
  decide

/-- § 8 Abs 1: Geldstrafe bis zu 2 100 Euro, in ganzen Cent (Stand RIS 22. Dezember 2026). -/
def geldstrafeMaxCent : Nat := 210000

theorem geldstrafe_cent : geldstrafeMaxCent = 210000 := rfl

end AustrianLawLean.WrSG.Sammlung
