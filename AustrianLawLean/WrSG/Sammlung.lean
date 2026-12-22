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

Suche im RIS am 23. Dezember 2026: Suchwort ‚Sammlungsgesetz‘ in den Entscheidungstexten (Justiz, VfGH, VwGH, Landesverwaltungsgerichte) und
Norm ‚SammlungsG‘ (VfGH, VwGH, Landesverwaltungsgerichte; auch mit dem Zusatz jedes Landes). Weitere Treffer betreffen das niederösterreichische
und das oberösterreichische Gesetz, darunter VfGH 4. 10. 1967, G 5, 6/67, und VwGH 28. 11. 1967, 1411/66 (Kompetenz beim Aufruf zum Warenkauf).

* **Verwaltungsgericht Wien 28. 1. 2015, VGW-001/003/25424/2014** (ECLI:AT:LVWGWI:2015:VGW.001.003.25424.2014, Gericht erster Instanz): Wer auf der Straße
  Passanten für einen Verein um Spenden anspricht, veranstaltet eine öffentliche Sammlung; ohne Bewilligung ist das nach § 2 Abs 1 und § 8 Abs 1 Z 1
  strafbar. Verantwortlich war der Obmann (§ 9 Abs 1 VStG), die Geldstrafe betrug 560 Euro. Dass Karten verkauft worden seien, nahm das Gericht nicht als
  erwiesen an (Beispiel nach `ohne_bewilligung_nein`).
* **VwGH 13. 2. 1991, 90/01/0217** (ECLI:AT:VWGH:1991:1990010217.X01, zu § 2 Abs 4 NÖ Sammlungsgesetz 1974): Eine ‚Beitrittserklärung als Förderer‘, die
  sich nach ihrem Text in einer jährlichen Zahlung bis auf Widerruf erschöpft, während die Statuten keine Mitgliedschaft nur als Förderer
  kennen, zielt nicht auf einen Beitritt; die Werbung dafür war eine bewilligungspflichtige Sammlung. Zum ähnlichen
  Tatbestand des § 8 Abs 1 Z 5 dieses Gesetzes, der hier nicht modelliert ist.

## Befunde

* `ohne_bewilligung_nein`: Eine öffentliche Sammlung ohne Bewilligung und ohne Ausnahme nach § 7 ist verboten (§ 2 Abs 1, § 8 Abs 1 Z 1).
* `abrechnung_vor_bewilligung_rechtswidrig`: Bei den Formen des § 3 Abs 1 Z 1, 2 und 4 darf die Bewilligung vor Kenntnisnahme der
  Abrechnung nicht erteilt werden (§ 6 Abs 3). Eine trotzdem vorhandene Bewilligung ist ein Widerspruch zu § 6 Abs 3; was daraus für
  ihre Wirksamkeit folgt, sagt der Text nicht. Das gilt nicht für Z 3 (Sammelbücher bei bekannten Wohltätern) und Z 5 (Sammelbüchsen).
* `bewilligung_offen_bei_wertung`: Fehlt das Bedürfnis oder die Gewähr, darf nicht bewilligt werden (§ 2 Abs 2, „darf nur …
  wenn“); `ja` heißt nur, dass nichts entgegensteht. Bei einem Versagungsgrund nach Abs 3 ist zu versagen oder mit Bedingungen zu
  erteilen; welches von beiden, bleibt offen. Die Fristen „zwei Monate vor“ (§ 2 Abs 1) und „drei Monate nach“ (§ 6 Abs 1) sind
  nicht gerechnet.
* `ankuendigung_vor_bewilligung_verboten`: Vor Erteilung der Bewilligung darf eine bewilligungspflichtige Sammlung nicht öffentlich
  angekündigt werden (§ 2 Abs 4).

## Nicht modelliert

* § 1 Abs 2 letzter Halbsatz (Vorbehalt bundesgesetzlich zu regelnder Angelegenheiten, etwa der Gewerbeordnung): nicht geprüft;
  er steckt in der Tatsache `oeffentlich`.
* § 3 Abs 2 (Höchstzahl je Kalenderjahr durch Verordnung der Landesregierung): nicht modelliert.
* § 4 (Form, Entlohnung, Aufteilungsplan, Zustimmung des Magistrats) und § 5 (Legitimationen, Sammelbüchsen, Muster): nicht modelliert.
* § 2 Abs 1 Satz 2 (Antrag zwei Monate vorher) und § 6 Abs 1 (Abrechnung binnen drei Monaten): nicht gerechnet.
* § 6 Abs 2 und 4 (Einsicht, Zurückweisung bei früheren Verstößen): nicht modelliert.
* § 8 Abs 1 Z 2 bis 6 und Abs 2 (Teilnahme, Versuch durch unwahre Angaben, Vereinsbeitrittsaufforderung als Sammlung, Irreführung):
  nicht modelliert, nur die Strafhöhe ist eingesetzt.
* § 9 (Eigener Wirkungsbereich der Gemeinde) und § 10 (Inkrafttreten; Außerkrafttreten des Sammlungsgesetzes 1934 für Wien): nicht modelliert. Übergangsbestimmungen für
  ältere Sammlungen enthält die geltende Fassung nicht.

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
  /-- es gibt eine frühere Sammlung, deren Abrechnung der Magistrat noch nicht zur Kenntnis genommen hat (§ 6 Abs 3, Lesart:
      gemeint ist die Abrechnung einer früheren Sammlung). Ohne frühere Sammlung `false`. -/
  abrechnungAusstehend : Bool

/-- § 6 Abs 3: Bei den Formen Z 1, 2 und 4 darf die Bewilligung vor Kenntnisnahme der Abrechnung nicht erteilt werden. -/
def abrechnungVerlangt (f : Form) : Bool :=
  match f with
  | .strasse => true
  | .haus => true
  | .gastOderMesse => true
  | .bekannteWohltaeter => false
  | .sammelbuechse => false

/-- Verbotsfreiheit nach § 2 Abs 1, § 7 und § 8 Abs 1 Z 1: `ja`, wenn das Gesetz nicht entgegensteht; `nein`, wenn eine öffentliche Sammlung
    ohne Bewilligung durchgeführt wird. § 6 Abs 3 betrifft die Erteilung, nicht die Wirksamkeit einer erteilten Bewilligung. -/
def verbotFrei (s : Sammlung) : Wertung :=
  if !s.oeffentlich || s.ausgenommen then .ja
  else if !s.bewilligt then .nein
  else .ja

/-- § 6 Abs 3: Eine Bewilligung der Formen Z 1, 2 und 4 hätte vor Kenntnisnahme der Abrechnung nicht erteilt werden dürfen. Ob sie
    deshalb unwirksam ist, regelt der Text nicht; das Modell meldet nur den Widerspruch zu § 6 Abs 3. -/
def bewilligungRechtswidrig (s : Sammlung) : Bool :=
  s.bewilligt && abrechnungVerlangt s.form && s.abrechnungAusstehend

/-- Befund `ohne_bewilligung_nein`: eine öffentliche, nicht ausgenommene Sammlung ohne Bewilligung ist verboten. -/
theorem ohne_bewilligung_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false) (h3 : s.bewilligt = false) :
    verbotFrei s = .nein := by
  simp [verbotFrei, h1, h2, h3]

/-- Nachgerechnet: Verwaltungsgericht Wien 28. 1. 2015, VGW-001/003/25424/2014: Straßensammlung eines Vereins ohne Bewilligung; die
    verhängten 560 Euro liegen im Strafrahmen des § 8 Abs 1. -/
example : verbotFrei ⟨true, false, false, .strasse, false⟩ = .nein ∧ 56000 ≤ 210000 := by decide

/-- Befund `abrechnung_vor_bewilligung_rechtswidrig`: Bei den Formen Z 1, 2 und 4 widerspricht eine Bewilligung bei ausstehender
    Abrechnung dem § 6 Abs 3. -/
theorem abrechnung_vor_bewilligung_rechtswidrig (s : Sammlung) (hb : s.bewilligt = true) (hf : abrechnungVerlangt s.form = true)
    (ha : s.abrechnungAusstehend = true) : bewilligungRechtswidrig s = true := by
  simp [bewilligungRechtswidrig, hb, hf, ha]

example : bewilligungRechtswidrig ⟨true, false, true, .strasse, true⟩ = true ∧
    bewilligungRechtswidrig ⟨true, false, true, .strasse, false⟩ = false ∧
    bewilligungRechtswidrig ⟨true, false, true, .bekannteWohltaeter, true⟩ = false ∧
    verbotFrei ⟨true, false, false, .strasse, false⟩ = .nein ∧ verbotFrei ⟨true, false, true, .strasse, false⟩ = .ja := by
  decide

/-- Ausgewiesen: Die Abrechnungsbedingung trifft nur die Formen Z 1, 2 und 4. -/
theorem abrechnung_nur_drei_formen : abrechnungVerlangt .strasse = true ∧ abrechnungVerlangt .haus = true ∧
    abrechnungVerlangt .gastOderMesse = true ∧ abrechnungVerlangt .bekannteWohltaeter = false ∧
    abrechnungVerlangt .sammelbuechse = false := by
  decide

/-- § 2 Abs 2 und 3 und § 6 Abs 3: Bei den Formen Z 1, 2 und 4 darf bei ausstehender Abrechnung nicht erteilt werden. Sonst
    „darf nur erteilt werden, wenn“ Bedürfnis und Gewähr vorliegen. Liegt ein Versagungsgrund nach § 2 Abs 3 vor (oder ist das
    offen), ist zu versagen oder unter Bedingungen zu erteilen: Ergebnis `offen`, außer Abs 2 schließt schon aus. `ja` heißt nur,
    dass aus diesen Bestimmungen nichts entgegensteht; die Zurückweisung nach § 6 Abs 4 ist nicht eingerechnet. -/
def erteilungErgebnis (f : Form) (ausstehend : Bool) (bedarf gewaehr versagungsgrund : Wertung) : Wertung :=
  if abrechnungVerlangt f && ausstehend then .nein
  else Wertung.und (Wertung.und bedarf gewaehr) (if versagungsgrund = .nein then .ja else .offen)

/-- Befund `abrechnung_sperrt_erteilung`: bei ausstehender Abrechnung wird in den Formen Z 1, 2 und 4 nicht erteilt. -/
theorem abrechnung_sperrt_erteilung (f : Form) (hf : abrechnungVerlangt f = true) (b g v : Wertung) :
    erteilungErgebnis f true b g v = .nein := by
  simp [erteilungErgebnis, hf]

example : erteilungErgebnis .strasse true .ja .ja .nein = .nein := abrechnung_sperrt_erteilung _ rfl _ _ _

/-- Befund `bewilligung_offen_bei_wertung`: ohne Entscheidung bleibt die Erteilung offen; ein Versagungsgrund allein gibt nicht
    `nein`, weil unter Bedingungen erteilt werden kann; fehlendes Bedürfnis oder fehlende Gewähr gibt `nein`. -/
theorem bewilligung_offen_bei_wertung : erteilungErgebnis .strasse false .offen .offen .offen = .offen ∧
    erteilungErgebnis .strasse false .ja .ja .ja = .offen ∧ erteilungErgebnis .strasse false .ja .ja .nein = .ja ∧
    erteilungErgebnis .strasse false .nein .ja .ja = .nein ∧ erteilungErgebnis .strasse false .ja .nein .nein = .nein := by
  decide

/-- § 2 Abs 4: Vor Erteilung der Bewilligung darf eine Sammlung nicht öffentlich angekündigt werden. -/
def ankuendigungZulaessig (s : Sammlung) (angekuendigt : Bool) : Bool :=
  !angekuendigt || !s.oeffentlich || s.ausgenommen || s.bewilligt

/-- Befund `ankuendigung_vor_bewilligung_verboten`. -/
theorem ankuendigung_vor_bewilligung_verboten (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.bewilligt = false) : ankuendigungZulaessig s true = false := by
  simp [ankuendigungZulaessig, h1, h2, h3]

example : ankuendigungZulaessig ⟨true, false, false, .haus, true⟩ true = false ∧
    ankuendigungZulaessig ⟨true, true, false, .haus, true⟩ true = true := by
  decide

/-- § 8 Abs 1: Geldstrafe bis zu 2 100 Euro, in ganzen Cent (Stand RIS 22. Dezember 2026). -/
def geldstrafeMaxCent : Nat := 210000

theorem geldstrafe_cent : geldstrafeMaxCent = 210000 := rfl

end AustrianLawLean.WrSG.Sammlung
