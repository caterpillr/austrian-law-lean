import AustrianLawLean.Grundlagen.Sammlungsrecht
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
  Bewilligungen überschreitet, […] begeht eine Verwaltungsübertretung und ist, sofern keine gerichtlich strafbare Handlung vorliegt, vom Magistrat
  mit einer Geldstrafe bis zu 2 100 Euro zu bestrafen. Neben der Geldstrafe kann der Verfall des Erlöses der unbefugten Sammlung
  ausgesprochen werden.“

## Stichtag

Jede Funktion bekommt den Tag des Sachverhalts (bei Fristen den Tag der Handlung) und antwortet vor dem Geltungsbeginn der gebrauchten
Fassungen nicht (`none`): Verbot, Erteilung, Ankündigung, Abrechnung und Strafe seit 16. 4. 2014 (§§ 1, 6, 7, 8), das Ansuchen
nach § 2 Abs 1 seit 30. 7. 1999 (`WrSG.Sammlung.geltungsbeginn`, RIS-Metadaten). Die Antragsfrist wird erst für Sammlungen
mit Beginn ab 2001 gerechnet (`abGeltungFrist`).

## Querverweis

§ 2 Abs 3 des Wiener Landes-Sicherheitsgesetzes (`WLSG.Strafrahmen`) nimmt das Betteln aus, wenn die Tat nach § 8 dieses Gesetzes zu
bestrafen ist.

## Rechtsprechung

Suche im RIS am 23. Dezember 2026: Suchwort ‚Sammlungsgesetz‘ in den Entscheidungstexten (Justiz, VfGH, VwGH, Landesverwaltungsgerichte) und
Norm ‚SammlungsG‘ (VfGH, VwGH, Landesverwaltungsgerichte; auch mit dem Zusatz jedes Landes). Weitere Treffer betreffen das niederösterreichische
und das oberösterreichische Gesetz, darunter VwGH 28. 11. 1967, 1411/66 (Kompetenz beim Aufruf zum Warenkauf); VfGH 4. 10. 1967, G 5, 6/67,
ist mit diesen Abfragen kein Treffer und wird nur im Rechtssatz zu 1411/66 zitiert.

* **Verwaltungsgericht Wien 28. 1. 2015, VGW-001/003/25424/2014** (ECLI:AT:LVWGWI:2015:VGW.001.003.25424.2014, Gericht erster Instanz): Wer auf der Straße
  Passanten für einen Verein um Spenden anspricht, veranstaltet eine öffentliche Sammlung; ohne Bewilligung ist das nach § 2 Abs 1 und § 8 Abs 1 Z 1
  strafbar. Verantwortlich war der Obmann (§ 9 Abs 1 VStG), die Geldstrafe betrug 560 Euro. Dass Karten verkauft worden seien, nahm das Gericht nicht als
  erwiesen an (Beispiel nach `wr_ohne_bewilligung_nein`).
* **VwGH 13. 2. 1991, 90/01/0217** (ECLI:AT:VWGH:1991:1990010217.X01, zu § 2 Abs 4 NÖ Sammlungsgesetz 1974): Eine ‚Beitrittserklärung als Förderer‘, die
  sich nach ihrem Text in einer jährlichen Zahlung bis auf Widerruf erschöpft, während die Statuten keine Mitgliedschaft nur als Förderer
  kennen, zielt nicht auf einen Beitritt; die Werbung dafür war eine bewilligungspflichtige Sammlung. Zum ähnlichen
  Tatbestand des § 8 Abs 1 Z 5 dieses Gesetzes, der hier nicht modelliert ist.

## Befunde

* `wr_ohne_bewilligung_nein`: Eine öffentliche Sammlung ohne Bewilligung und ohne Ausnahme nach § 7 ist verboten (§ 2 Abs 1, § 8 Abs 1 Z 1).
* `wr_abrechnung_vor_bewilligung_rechtswidrig`: Bei den Formen des § 3 Abs 1 Z 1, 2 und 4 darf die Bewilligung vor Kenntnisnahme der
  Abrechnung nicht erteilt werden (§ 6 Abs 3). Eine trotzdem vorhandene Bewilligung ist ein Widerspruch zu § 6 Abs 3; was daraus für
  ihre Wirksamkeit folgt, sagt der Text nicht. Das gilt nicht für Z 3 (Sammelbücher bei bekannten Wohltätern) und Z 5 (Sammelbüchsen).
  Lesart: gemeint ist die Abrechnung einer früheren Sammlung desselben Veranstalters; der Text sagt das nicht ausdrücklich.
* `wr_bewilligung_offen_bei_wertung`: Fehlt das Bedürfnis oder die Gewähr, darf nicht bewilligt werden (§ 2 Abs 2, „darf nur
  erteilt werden, wenn“); liegt beides vor und kein Versagungsgrund, heißt der Ausgang `voraussetzungenErfuellt`, nicht
  `zuErteilen`. Bei einem Versagungsgrund nach Abs 3 ist zu versagen oder mit Bedingungen zu erteilen; welches von beiden, bleibt
  offen.
* `wr_antrag_zwei_monate` und `wr_rechnung_drei_monate`: Um die Bewilligung ist spätestens zwei Monate vor dem Sammlungszeitpunkt
  anzusuchen (zurückberechnet. Ist der rechnerische Tag ein Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist das Ansuchen bis zum
  letzten Werktag davor sicher rechtzeitig; danach bis einschließlich des rechnerischen Tages ist es offen. Werktag heißt hier: keiner dieser Tage.
  Lesart zu § 33 Abs 2 AVG, Issue #1312), die Rechnung spätestens drei Monate nach Abschluss zu legen (§ 33 Abs 2 AVG oder Art 5 EuFrÜb: nur
  übereinstimmende Ergebnisse). Für ein verspätetes Ansuchen ordnet der Text keine Rechtsfolge an.
* `wr_ankuendigung_vor_bewilligung_verboten`: Vor Erteilung der Bewilligung darf eine bewilligungspflichtige Sammlung nicht
  öffentlich angekündigt werden (§ 2 Abs 4).

## Nicht modelliert

Ein Teil der folgenden Punkte (Ausnahmen im Einzelnen, Aufsicht, Strafen, Übergang) ist in `WrSG.Pflichten` ergänzt; was dort
fehlt, steht in dessen Kopf.

* § 1 Abs 2 letzter Halbsatz (Vorbehalt bundesgesetzlich zu regelnder Angelegenheiten, etwa der Gewerbeordnung): nicht geprüft;
  er steckt in der Tatsache `oeffentlich`. Nach § 1 Abs 3 sind Versand, Zeitungen und elektronische Kommunikationsmöglichkeiten
  kein öffentliches Sammeln, auch mit Überweisungsträger.
* § 3 Abs 2 (Höchstzahl je Kalenderjahr durch Verordnung der Landesregierung): nicht modelliert.
* § 4 (Form, Entlohnung, Aufteilungsplan, Zustimmung des Magistrats) und § 5 (Legitimationen, Sammelbüchsen, Muster): nicht modelliert.
* § 6 Abs 2 und 4 (Einsicht, Zurückweisung bei früheren Verstößen): nicht modelliert.
* § 8 Abs 1 Z 2 bis 6, die Subsidiarität gegenüber gerichtlich strafbaren Handlungen, der Verfall (Abs 1 und 3) und Abs 2 (Irreführung):
  nicht modelliert, nur die Strafhöhe ist eingesetzt.
* § 9 (Eigener Wirkungsbereich der Gemeinde) und § 10 (Inkrafttreten; Außerkrafttreten des Sammlungsgesetzes 1934 für Wien): nicht modelliert. Übergangsbestimmungen für
  ältere Sammlungen enthält die geltende Fassung nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2, 6, 7, 8 WrSG | `wr_abrechnung_vor_bewilligung_rechtswidrig`, `wr_bewilligung_offen_bei_wertung`, `wr_rechnung_drei_monate`


namespace AustrianLawLean.WrSG.Sammlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Sammlungsrecht

/-- Wofür nach dem Geltungsbeginn gefragt wird. -/
inductive Gegenstand where
  | verbot
  | antrag
  | abrechnung
  | strafe
  deriving DecidableEq

/-- Geltungsbeginn der gebrauchten Fassungen (RIS-Metadaten): Verbot, Erteilung und Ankündigung (§§ 1, 2, 6, 7, 8), Abrechnung
    (§ 6) und Strafe (§ 8) 16. 4. 2014; das Ansuchen (§ 2 Abs 1) 30. 7. 1999. -/
def geltungsbeginn : Gegenstand → Datum
  | .verbot => ⟨2014, 4, 16⟩
  | .antrag => ⟨1999, 7, 30⟩
  | .abrechnung => ⟨2014, 4, 16⟩
  | .strafe => ⟨2014, 4, 16⟩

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
  /-- öffentliches Sammeln nach § 1 Abs 1 und 2 (nicht Versand, Zeitungen und elektronische Kommunikation nach § 1 Abs 3) -/
  oeffentlich : Bool
  /-- Ausnahme nach § 7 (Religion, Notstand, Teilnehmer, Betrieb, Hausbewohner, Vereinsmitglieder) -/
  ausgenommen : Bool
  /-- Bewilligung des Magistrats liegt vor -/
  bewilligt : Bool
  /-- Form nach § 3 Abs 1 -/
  form : Form
  /-- es gibt eine frühere Sammlung desselben Veranstalters, deren Abrechnung der Magistrat noch nicht zur Kenntnis genommen hat
      (§ 6 Abs 3, Lesart). Ohne frühere Sammlung `false`. -/
  abrechnungAusstehend : Bool

/-- § 6 Abs 3: Bei den Formen Z 1, 2 und 4 darf die Bewilligung vor Kenntnisnahme der Abrechnung nicht erteilt werden. -/
def abrechnungVerlangt (f : Form) : Bool :=
  match f with
  | .strasse => true
  | .haus => true
  | .gastOderMesse => true
  | .bekannteWohltaeter => false
  | .sammelbuechse => false

/-- Die Regel ohne Datum: `ja`, wenn das Gesetz nicht entgegensteht; `nein`, wenn eine öffentliche Sammlung ohne Bewilligung
    durchgeführt wird. § 6 Abs 3 betrifft die Erteilung, nicht die Wirksamkeit einer erteilten Bewilligung. -/
def verbotRegel (s : Sammlung) : Wertung :=
  if !s.oeffentlich || s.ausgenommen then .ja
  else if !s.bewilligt then .nein
  else .ja

/-- Verbotsfreiheit am Tag `tag`; vor dem Geltungsbeginn keine Antwort. -/
def verbotFrei (tag : Datum) (s : Sammlung) : Option Wertung :=
  abGeltung (geltungsbeginn .verbot) tag (verbotRegel s)

/-- § 6 Abs 3: Eine Bewilligung der Formen Z 1, 2 und 4 hätte vor Kenntnisnahme der Abrechnung nicht erteilt werden dürfen. Ob sie
    deshalb unwirksam ist, regelt der Text nicht; das Modell meldet nur den Widerspruch zu § 6 Abs 3. -/
def rechtswidrigRegel (s : Sammlung) : Bool :=
  s.bewilligt && abrechnungVerlangt s.form && s.abrechnungAusstehend

/-- Widerspruch zu § 6 Abs 3 für eine am Tag `tag` erteilte Bewilligung. -/
def bewilligungRechtswidrig (tag : Datum) (s : Sammlung) : Option Bool :=
  abGeltung (geltungsbeginn .abrechnung) tag (rechtswidrigRegel s)

/-- Befund `wr_ohne_bewilligung_nein`: eine öffentliche, nicht ausgenommene Sammlung ohne Bewilligung ist verboten. -/
theorem wr_ohne_bewilligung_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false) (h3 : s.bewilligt = false) :
    verbotRegel s = .nein := by
  simp [verbotRegel, h1, h2, h3]

/-- Nachgerechnet: Verwaltungsgericht Wien 28. 1. 2015, VGW-001/003/25424/2014: Straßensammlung eines Vereins ohne Bewilligung. -/
example : verbotFrei ⟨2014, 6, 1⟩ ⟨true, false, false, .strasse, false⟩ = some .nein ∧
    verbotFrei ⟨2014, 4, 15⟩ ⟨true, false, false, .strasse, false⟩ = none := by
  decide

/-- Befund `wr_abrechnung_vor_bewilligung_rechtswidrig`: Bei den Formen Z 1, 2 und 4 widerspricht eine Bewilligung bei ausstehender
    Abrechnung dem § 6 Abs 3. -/
theorem wr_abrechnung_vor_bewilligung_rechtswidrig (s : Sammlung) (hb : s.bewilligt = true) (hf : abrechnungVerlangt s.form = true)
    (ha : s.abrechnungAusstehend = true) : rechtswidrigRegel s = true := by
  simp [rechtswidrigRegel, hb, hf, ha]

example : bewilligungRechtswidrig ⟨2014, 4, 16⟩ ⟨true, false, true, .strasse, true⟩ = some true ∧
    bewilligungRechtswidrig ⟨2014, 4, 15⟩ ⟨true, false, true, .strasse, true⟩ = none ∧
    rechtswidrigRegel ⟨true, false, true, .strasse, false⟩ = false ∧
    rechtswidrigRegel ⟨true, false, true, .bekannteWohltaeter, true⟩ = false ∧
    verbotRegel ⟨true, false, false, .strasse, false⟩ = .nein ∧ verbotRegel ⟨true, false, true, .strasse, false⟩ = .ja := by
  decide

/-- Ausgewiesen: Die Abrechnungsbedingung trifft nur die Formen Z 1, 2 und 4. -/
theorem wr_abrechnung_nur_drei_formen : abrechnungVerlangt .strasse = true ∧ abrechnungVerlangt .haus = true ∧
    abrechnungVerlangt .gastOderMesse = true ∧ abrechnungVerlangt .bekannteWohltaeter = false ∧
    abrechnungVerlangt .sammelbuechse = false := by
  decide

/-- § 2 Abs 2 und 3 und § 6 Abs 3: Bei den Formen Z 1, 2 und 4 darf bei ausstehender Abrechnung nicht erteilt werden. Sonst
    „darf nur erteilt werden, wenn“ Bedürfnis und Gewähr vorliegen. Liegt ein Versagungsgrund nach § 2 Abs 3 vor (oder ist das
    offen), ist zu versagen oder unter Bedingungen zu erteilen: Ausgang `offen`, außer Abs 2 schließt schon aus. Die
    Zurückweisung nach § 6 Abs 4 ist nicht eingerechnet. -/
def erteilungRegel (f : Form) (ausstehend : Bool) (bedarf gewaehr versagungsgrund : Wertung) : Erteilungsausgang :=
  Erteilungsausgang.aus .voraussetzungenErfuellt
    (if abrechnungVerlangt f && ausstehend then .nein
     else Wertung.und (Wertung.und bedarf gewaehr) (if versagungsgrund = .nein then .ja else .offen))

/-- Der Erteilungsausgang am Tag `tag`. -/
def erteilungErgebnis (tag : Datum) (f : Form) (ausstehend : Bool) (bedarf gewaehr versagungsgrund : Wertung) :
    Option Erteilungsausgang :=
  abGeltung (geltungsbeginn .verbot) tag (erteilungRegel f ausstehend bedarf gewaehr versagungsgrund)

/-- Befund `wr_abrechnung_sperrt_erteilung`: bei ausstehender Abrechnung wird in den Formen Z 1, 2 und 4 nicht erteilt. -/
theorem wr_abrechnung_sperrt_erteilung (f : Form) (hf : abrechnungVerlangt f = true) (b g v : Wertung) :
    erteilungRegel f true b g v = .zuVersagen := by
  simp [erteilungRegel, hf, Erteilungsausgang.aus]

/-- Befund `wr_bewilligung_offen_bei_wertung`: ohne Entscheidung bleibt die Erteilung offen; ein Versagungsgrund allein führt
    nicht zur Versagung, weil unter Bedingungen erteilt werden kann; fehlendes Bedürfnis oder fehlende Gewähr tut es. -/
theorem wr_bewilligung_offen_bei_wertung : erteilungRegel .strasse false .offen .offen .offen = .offen ∧
    erteilungRegel .strasse false .ja .ja .ja = .offen ∧ erteilungRegel .strasse false .ja .ja .nein = .voraussetzungenErfuellt ∧
    erteilungRegel .strasse false .nein .ja .ja = .zuVersagen ∧ erteilungRegel .strasse false .ja .nein .nein = .zuVersagen := by
  decide

example : erteilungErgebnis ⟨2014, 4, 16⟩ .strasse false .ja .ja .nein = some .voraussetzungenErfuellt ∧
    erteilungErgebnis ⟨2014, 4, 15⟩ .strasse false .ja .ja .nein = none := by
  decide

/-- § 2 Abs 1 Satz 2: Ansuchen „spätestens zwei Monate vor dem für die Sammlung bestimmten Zeitpunkt“ (zurückberechnet, Lesarten
    in `Grundlagen.Sammlungsrecht.monatsfristRueckwaerts`). -/
def antragRechtzeitig (beginn ansuchen : Datum) : Option Wertung :=
  abGeltungFrist (geltungsbeginn .antrag) beginn ansuchen ((monatsfristRueckwaerts beginn 2).rechtzeitig ansuchen.toTag)

/-- Befund `wr_antrag_zwei_monate`: Sammlung am 15. 6. 2027: 15. 4. rechtzeitig, 16. 4. nicht. Sammlung am 29. 4. 2027: Sonntag,
    28. 2.: Freitag, 26. 2., sicher, Samstag und Sonntag offen, Montag zu spät. Sammlung am 29. 7. 2027
    (rechnerisch Samstag, 29. 5.): an diesem Tag offen. Sammlung am 28. 2. 2027 (Monatsletzter): 28. 12. sicher, 29. bis 31.
    Dezember offen. -/
theorem wr_antrag_zwei_monate :
    antragRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 4, 15⟩ = some .ja ∧ antragRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 4, 16⟩ = some .nein ∧
    antragRechtzeitig ⟨2027, 7, 29⟩ ⟨2027, 5, 28⟩ = some .ja ∧ antragRechtzeitig ⟨2027, 7, 29⟩ ⟨2027, 5, 29⟩ = some .offen ∧
    antragRechtzeitig ⟨2027, 7, 29⟩ ⟨2027, 5, 30⟩ = some .nein ∧
    antragRechtzeitig ⟨2027, 4, 29⟩ ⟨2027, 2, 26⟩ = some .ja ∧
    antragRechtzeitig ⟨2027, 4, 29⟩ ⟨2027, 2, 27⟩ = some .offen ∧ antragRechtzeitig ⟨2027, 4, 29⟩ ⟨2027, 2, 28⟩ = some .offen ∧
    antragRechtzeitig ⟨2027, 4, 29⟩ ⟨2027, 3, 1⟩ = some .nein ∧ antragRechtzeitig ⟨2027, 2, 28⟩ ⟨2026, 12, 28⟩ = some .ja ∧
    antragRechtzeitig ⟨2027, 2, 28⟩ ⟨2026, 12, 29⟩ = some .offen ∧ antragRechtzeitig ⟨2027, 2, 28⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    antragRechtzeitig ⟨1999, 12, 1⟩ ⟨1999, 7, 29⟩ = none := by
  decide

/-- § 6 Abs 1: Rechnung „spätestens drei Monate nach Abschluss der Sammlung“. Offen ist, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt:
    nur übereinstimmende Ergebnisse sind `ja` oder `nein`. -/
def rechnungRechtzeitig (abschluss rechnung : Datum) : Option Wertung :=
  abGeltung (geltungsbeginn .abrechnung) rechnung (rechtzeitigAvgOderArt5 (abschluss.plusMonate 3) rechnung)

/-- Befund `wr_rechnung_drei_monate`: Abschluss 24. 9. 2026: Ende Donnerstag, 24. 12.: nach § 33 Abs 2 AVG Montag, 28. 12., nach
    Art 5 nicht, also offen. Abschluss 30. 11. 2026: Ende Sonntag, 28. 2. 2027: Montag, 1. 3. rechtzeitig. Abschluss 26. 12. 2026:
    Ende Karfreitag, 26. 3. 2027: bis dahin sicher, am Dienstag, 30. 3. offen. -/
theorem wr_rechnung_drei_monate :
    rechnungRechtzeitig ⟨2026, 9, 24⟩ ⟨2026, 12, 24⟩ = some .ja ∧ rechnungRechtzeitig ⟨2026, 9, 24⟩ ⟨2026, 12, 28⟩ = some .offen ∧
    rechnungRechtzeitig ⟨2026, 9, 24⟩ ⟨2026, 12, 29⟩ = some .nein ∧
    rechnungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = some .ja ∧ rechnungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    rechnungRechtzeitig ⟨2026, 12, 26⟩ ⟨2027, 3, 26⟩ = some .ja ∧ rechnungRechtzeitig ⟨2026, 12, 26⟩ ⟨2027, 3, 30⟩ = some .offen := by
  decide

/-- § 2 Abs 4: Vor Erteilung der Bewilligung darf eine Sammlung nicht öffentlich angekündigt werden. -/
def ankuendigungRegel (s : Sammlung) (angekuendigt : Bool) : Bool :=
  !angekuendigt || !s.oeffentlich || s.ausgenommen || s.bewilligt

/-- Ist die Ankündigung am Tag `tag` zulässig? -/
def ankuendigungZulaessig (tag : Datum) (s : Sammlung) (angekuendigt : Bool) : Option Bool :=
  abGeltung (geltungsbeginn .verbot) tag (ankuendigungRegel s angekuendigt)

/-- Befund `wr_ankuendigung_vor_bewilligung_verboten`. -/
theorem wr_ankuendigung_vor_bewilligung_verboten (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.bewilligt = false) : ankuendigungRegel s true = false := by
  simp [ankuendigungRegel, h1, h2, h3]

example : ankuendigungZulaessig ⟨2014, 4, 16⟩ ⟨true, false, false, .haus, true⟩ true = some false ∧
    ankuendigungZulaessig ⟨2014, 4, 15⟩ ⟨true, false, false, .haus, true⟩ true = none ∧
    ankuendigungRegel ⟨true, true, false, .haus, true⟩ true = true := by
  decide

/-- § 8 Abs 1: Geldstrafe bis zu 2 100 Euro, in ganzen Cent, sofern keine gerichtlich strafbare Handlung vorliegt (diese
    Subsidiarität und der Verfall sind nicht modelliert). -/
def geldstrafeMaxCent (tag : Datum) : Option Nat := abGeltung (geltungsbeginn .strafe) tag 210000

example : geldstrafeMaxCent ⟨2014, 4, 16⟩ = some 210000 ∧ geldstrafeMaxCent ⟨2014, 4, 15⟩ = none := by decide

/-- Nicht öffentliche und ausgenommene Sammlungen sind frei, auch ihre Ankündigung; die Antragsfrist wird erst
    bei einem Beginn ab 2001 gerechnet. -/
theorem wr_grenzfaelle_frei_antrag :
    verbotRegel ⟨false, false, false, .strasse, false⟩ = .ja ∧ verbotRegel ⟨true, true, false, .strasse, false⟩ = .ja ∧
    ankuendigungRegel ⟨false, false, false, .haus, false⟩ true = true ∧
    ankuendigungRegel ⟨true, false, false, .haus, false⟩ false = true ∧
    antragRechtzeitig ⟨1999, 12, 1⟩ ⟨1999, 7, 30⟩ = none ∧
    antragRechtzeitig ⟨2001, 1, 15⟩ ⟨2000, 11, 15⟩ = some .ja ∧ antragRechtzeitig ⟨2001, 1, 15⟩ ⟨2000, 11, 16⟩ = some .nein := by
  decide

end AustrianLawLean.WrSG.Sammlung
