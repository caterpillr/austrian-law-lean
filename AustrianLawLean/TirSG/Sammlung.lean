import AustrianLawLean.Grundlagen.Sammlungsrecht
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Sammlungsgesetz 1977: Bewilligungspflicht, Voraussetzungen, Verbote und Strafen (§§ 1 bis 4, 6, 10 TirSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Fassung vom 22. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Sammlungsgesetz 1977, LGBl. Nr. 40/1977, zuletzt geändert durch LGBl. Nr. 26/2017 (Gesetzesnummer `20000164`).
Dokumentnummern je Bestimmung in Klammern: § 1 (`LTI40004789`), § 2 (`LTI40004790`), § 3 (`LTI40004791`), § 4 (`LTI40004792`),
§ 6 (`LTI40004794`), § 10 (`LTI40039684`).

Zitate (wörtlich, mit […] gekürzt):
* **§ 1 Abs 1** (`LTI40004789`): „Eine Sammlung im Sinne dieses Gesetzes ist jede an einem öffentlichen Ort oder von Haus zu Haus an
  eine Mehrzahl von Personen gerichtete Aufforderung zur Erbringung unentgeltlicher und freiwilliger Geld- oder anderer
  Sachleistungen für gemeinnützige oder mildtätige Zwecke.“
* **§ 2 Abs 1 und 2** (`LTI40004790`): „Eine Sammlung darf, soweit in diesem Gesetz nicht anderes bestimmt ist, nur mit behördlicher
  Bewilligung (Sammlungsbewilligung) veranstaltet werden. (2) Verboten sind: a) die öffentliche Ankündigung einer
  bewilligungspflichtigen Sammlung vor dem Eintritt der Rechtskraft der Sammlungsbewilligung; b) die Veranstaltung einer Sammlung in
  der Weise, daß beim Vertrieb von Waren auf einen damit verbundenen gemeinnützigen oder mildtätigen Zweck hingewiesen wird, es sei
  denn, der gesamte nach Abzug der Kosten der Durchführung der Sammlung verbleibende Erlös wird diesem Zweck zugeführt.“
* **§ 3** (`LTI40004791`): „Einer Sammlungsbewilligung bedürfen nicht: a) Sammlungen, die vom Bund, vom Land oder von einer Gemeinde
  veranstaltet werden; […] h) Sammlungen, die von den Angehörigen eines Betriebes, einer Anstalt oder einer öffentlichen Dienststelle
  untereinander veranstaltet werden; i) Sammlungen, die von den Bewohnern eines Hauses in Angelegenheiten dieser Personen untereinander
  veranstaltet werden.“ (Buchstaben b bis g: Schule, Kirche, Sammelbüchsen bei Kapellen, schriftliche Aufrufe, Vereine, geschlossene
  Veranstaltungen.)
* **§ 4 Abs 1** (`LTI40004792`): „Ansuchen um Erteilung einer Sammlungsbewilligung müssen spätestens zwei Monate vor dem beabsichtigten
  Beginn der Sammlung bei der zuständigen Behörde eingelangt sein.“
* **§ 4 Abs 2** (`LTI40004792`): „Eine Sammlungsbewilligung ist zu erteilen, wenn a) das Sammlungsergebnis für gemeinnützige oder
  mildtätige Zwecke bestimmt ist, an deren Erfüllung ein hinreichendes öffentliches Interesse besteht; b) die ordnungsgemäße
  Durchführung der Sammlung und die bestimmungsgemäße Verwendung des Sammlungsergebnisses gewährleistet ist; c) Rücksichten auf das
  Ansehen des Landes, den Fremdenverkehr oder die Leistungsfähigkeit der Bevölkerung nicht entgegenstehen und d) die Entlohnung […]
  in einem angemessenen Verhältnis zum voraussichtlichen Sammlungsergebnis steht.“
* **§ 4 Abs 4** (`LTI40004792`): „Eine Sammlungsbewilligung ist zu versagen, wenn eine der Voraussetzungen nach Abs. 2 nicht vorliegt.“
* **§ 6** (`LTI40004794`): „Das Aufsuchen von Dienststellen und Anstalten des Bundes, des Landes, der Gemeinden, anderer Körperschaften
  öffentlichen Rechtes und von Schulen zur Durchführung von Sammlungen ist verboten.“
* **§ 10 Abs 1** (`LTI40039684`): „Wer a) eine Sammlung ohne die erforderliche Sammlungsbewilligung veranstaltet, […] begeht eine
  Verwaltungsübertretung und ist hiefür von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 730,- Euro zu bestrafen.“
  § 10 Abs 3: „Der Versuch ist strafbar.“

* **§ 11** (`LTI40004799`): „Auf Sammlungen, die im Zeitpunkt des Inkrafttretens dieses Gesetzes bereits bewilligt sind, finden nur
  die Bestimmungen der §§ 6, 7 und 9 Anwendung.“

## Stichtag

Jede Funktion bekommt den Tag des Sachverhalts (bei Fristen den Tag des Eingangs) und antwortet vor dem Geltungsbeginn der gebrauchten
Fassungen nicht (`none`): §§ 1 bis 4 und 6 seit 1. 10. 1977 (§ 12), die Strafe nach § 10 seit 31. 3. 2017 (`TirSG.Sammlung.geltungsbeginn`,
RIS-Metadaten). Die Antragsfrist wird erst für Sammlungen mit Beginn ab 2001 gerechnet (`abGeltungFrist`).

## Rechtsprechung

Suche im RIS am 23. Dezember 2026: Suchwort ‚Sammlungsgesetz‘ in den Entscheidungstexten (Justiz, VfGH, VwGH, Landesverwaltungsgerichte) und
Norm ‚SammlungsG‘ (VfGH, VwGH, Landesverwaltungsgerichte; auch mit dem Zusatz jedes Landes). Zu diesem Gesetz ist keine Entscheidung verzeichnet. Weitere Treffer betreffen das niederösterreichische
und das oberösterreichische Gesetz, darunter VwGH 28. 11. 1967, 1411/66 (Kompetenz beim Aufruf zum Warenkauf); VfGH 4. 10. 1967, G 5, 6/67,
ist mit diesen Abfragen kein Treffer und wird nur im Rechtssatz zu 1411/66 zitiert.

Zu einer gleichlautenden Bestimmung eines anderen Landes:
* **VfGH 1. 3. 1982, K II-4/79** (ECLI:AT:VFGH:1982:KII4.1979, VfSlg. 9337, zum Entwurf eines Kärntner Sammlungsgesetzes): Spendensammlungen für
  gemeinnützige und wohltätige Zwecke zu regeln, ist Landessache, soweit nicht besondere Kompetenzen des Bundes bestehen; das Verbot, sie mit
  einer erwerbswirtschaftlichen Tätigkeit zu verbinden, fiel als Bekämpfung des unlauteren Wettbewerbs in die Zuständigkeit des Bundes. Das
  im Entwurf vorgesehene Verbot des Warenhinweises ohne vollen Erlös entspricht weitgehend § 2 Abs 2 lit b dieses Gesetzes; das
  Aufsuchen von Bestellungen, das der Entwurf daneben nennt, nennt Tirol nicht. Über das Tiroler Gesetz hat der
  VfGH dort nicht entschieden. Seit
  Art IV der Bundes-Verfassungsgesetz-Novelle 1988, BGBl. Nr. 685/1988, sind verwaltungsbehördliche Beschränkungen gewinnorientierter Tätigkeit in
  Verbindung mit solchen Sammlungen Landessache. Das Modell bildet den geltenden Text ab.

## Befunde

* `tir_ankuendigung_verboten_vor_rechtskraft`: Die Ankündigung vor Rechtskraft ist verboten (§ 2 Abs 2 lit a); das trifft die
  Handlung, nicht die später bewilligte Sammlung.
* `tir_warenhinweis_nur_mit_vollem_erloes`: Ein Hinweis beim Warenverkauf auf einen gemeinnützigen Zweck ist nur zulässig, wenn der
  gesamte Erlös nach Abzug der Kosten dem Zweck zufließt (§ 2 Abs 2 lit b); ohne Hinweis greift das Verbot nicht.
* `tir_aufsuchen_nein`: Das Aufsuchen von Dienststellen, Anstalten und Schulen zur Durchführung ist verboten (§ 6), mit
  Bewilligung und auch bei einer nach § 3 ausgenommenen Sammlung: § 3 befreit nur von der Bewilligung, § 6 und § 10 Abs 1 lit e
  schränken nicht auf bewilligungspflichtige Sammlungen ein (anders § 2 Abs 2 lit a). Wer nur untereinander sammelt (§ 3 lit b
  und h), sucht die Stelle nicht auf.
* `tir_antrag_zwei_monate`: Das Ansuchen muss spätestens zwei Monate vor Beginn eingelangt sein; fällt dieser Tag auf einen
  Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist zwischen ihm und dem letzten nicht freien Tag davor offen
  (§ 33 Abs 2 AVG spiegelbildlich als Lesart, Issue #1312).
* `tir_verspaetet_nie_zu_erteilen`: Ein Ansuchen, das nicht rechtzeitig eingelangt ist, führt nicht zu `zuErteilen`. Der Text ordnet
  dafür keine Rechtsfolge an (§ 4 Abs 1 enthält keine Versagung), deshalb ist der Ausgang offen, außer bei feststehender Versagung
  nach § 4 Abs 4. Schweigen des Textes ist kein „nein“.
* `tir_erteilung_eine_verneinung_versagen`: Nach § 4 Abs 4 ist die Bewilligung bei einer nicht vorliegenden Voraussetzung zu versagen.

## Nicht modelliert

Ein Teil der folgenden Punkte (Ausnahmen im Einzelnen, Aufsicht, Strafen, Übergang) ist in `TirSG.Pflichten` ergänzt; was dort
fehlt, steht in dessen Kopf.

* § 3 lit a bis i im Einzelnen: als Tatsache `ausgenommen` zusammengefasst.
* Aufruf im Internet mit Kontonummer: § 3 lit e nimmt Versand, Plakat, Presse, Film, Fernsehen und Rundfunk aus, nennt aber weder
  Internet noch E-Mail. Ob ein solcher Aufruf bewilligungspflichtig ist, ist offen (`Grundlagen.Sammlungsrecht.netzaufrufBewilligungsfrei`);
  wer die Tatsachen `oeffentlich` und `ausgenommen` setzt, entscheidet diese Auslegungsfrage selbst.
* § 2 Abs 2 lit a und b: eigene Funktionen für die Handlungen, nicht Teil von `verbotFrei`.
* § 4 Abs 3 und 5 (Auflagen, Festsetzungen im Bescheid): nicht modelliert.
* § 5 (Behörden und Verständigungen) und § 7 bis § 9 (Überwachung, Widerruf, Gemeinde, Bundespolizei): nicht modelliert.
* § 10 Abs 1 lit b bis g als Strafen, Abs 2 (unwahre Angaben, Irreführung), Abs 3 (Versuch), Abs 4 (Verfall) und Abs 5 (Verwendung der Geldstrafen): nicht modelliert.
* § 11 (beim Inkrafttreten 1977 schon bewilligte Sammlungen): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 4, 6, 10 TirSG | `tir_aufsuchen_nein`, `tir_antrag_zwei_monate`, `tir_verspaetet_nie_zu_erteilen`


namespace AustrianLawLean.TirSG.Sammlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Sammlungsrecht

/-- Wofür nach dem Geltungsbeginn gefragt wird. -/
inductive Gegenstand where
  | verbot
  | antrag
  | strafe
  deriving DecidableEq

/-- Geltungsbeginn der gebrauchten Fassungen (RIS-Metadaten): §§ 1 bis 4 und 6 seit 1. 10. 1977, § 10 seit 31. 3. 2017. -/
def geltungsbeginn : Gegenstand → Datum
  | .verbot => ⟨1977, 10, 1⟩
  | .antrag => ⟨1977, 10, 1⟩
  | .strafe => ⟨2017, 3, 31⟩

/-- Tatsachen über eine Sammlung. Pflichtfelder, ohne Voreinstellung. -/
structure Sammlung where
  /-- Sammlung nach § 1 Abs 1: Aufforderung an eine Mehrzahl von Personen an einem öffentlichen Ort oder von Haus zu Haus zu
      unentgeltlichen, freiwilligen Leistungen für gemeinnützige oder mildtätige Zwecke. Ob ein Aufruf im Internet mit Kontonummer
      darunter fällt, ist offen (Kopf). -/
  oeffentlich : Bool
  /-- Ausnahme nach § 3 (Bund, Land, Gemeinde, Schule, Kirche, Opferstöcke, schriftliche Aufrufe, Vereine, geschlossene
      Veranstaltungen, Betriebe, Hausbewohner) -/
  ausgenommen : Bool
  /-- Sammlungsbewilligung liegt in Rechtskraft vor -/
  bewilligt : Bool
  /-- zur Durchführung wird eine Dienststelle, Anstalt oder Schule aufgesucht (§ 6). Aufsuchen heißt hineingehen, um dort zu
      sammeln; wer als Angehöriger der Dienststelle, des Betriebs oder der Schule nur untereinander oder innerhalb sammelt (§ 3 lit b
      und h), sucht sie nicht auf. Ob das Betreten in anderen Fällen ein Aufsuchen ist, entscheidet, wer die Tatsache setzt. -/
  dienststelle : Bool
  /-- öffentlich angekündigt, bevor die Bewilligung in Rechtskraft erwachsen ist (§ 2 Abs 2 lit a) -/
  vorRechtskraftAngekuendigt : Bool

/-- Die Regel ohne Datum (`ja`: § 2 Abs 1, § 3 und § 6 stehen nicht entgegen, `nein`: verboten). § 6 gilt auch bei Bewilligung und
    bei Ausnahme nach § 3. Was nach § 1 keine Sammlung ist, erfasst auch § 6 nicht. -/
def verbotRegel (s : Sammlung) : Wertung :=
  if !s.oeffentlich then .ja
  else if s.dienststelle then .nein
  else if s.ausgenommen || s.bewilligt then .ja
  else .nein

/-- Verbotsfreiheit am Tag `tag`; vor dem Geltungsbeginn keine Antwort. -/
def verbotFrei (tag : Datum) (s : Sammlung) : Option Wertung :=
  abGeltung (geltungsbeginn .verbot) tag (verbotRegel s)

/-- § 2 Abs 2 lit a: die öffentliche Ankündigung einer bewilligungspflichtigen Sammlung vor Rechtskraft ist ein eigenes Verbot
    der Handlung „Ankündigung“. Es macht die spätere Sammlung nicht unzulässig. -/
def ankuendigungRegel (s : Sammlung) : Bool :=
  s.oeffentlich && !s.ausgenommen && s.vorRechtskraftAngekuendigt

/-- War die Ankündigung am Tag `tag` verboten? -/
def ankuendigungVerboten (tag : Datum) (s : Sammlung) : Option Bool :=
  abGeltung (geltungsbeginn .verbot) tag (ankuendigungRegel s)

/-- Befund `tir_ankuendigung_verboten_vor_rechtskraft`: die Ankündigung einer nicht ausgenommenen Sammlung vor Rechtskraft ist
    verboten; die spätere, bewilligte Sammlung außerhalb einer Dienststelle steht dem Gesetz nicht entgegen. -/
theorem tir_ankuendigung_verboten_vor_rechtskraft (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.bewilligt = true) (h4 : s.vorRechtskraftAngekuendigt = true) (h5 : s.dienststelle = false) :
    ankuendigungRegel s = true ∧ verbotRegel s = .ja := by
  simp [ankuendigungRegel, verbotRegel, h1, h2, h3, h4, h5]

/-- Befund `tir_aufsuchen_nein`: Das Aufsuchen von Dienststellen, Anstalten oder Schulen zur Durchführung ist verboten, auch mit
    Bewilligung und auch bei einer nach § 3 ausgenommenen Sammlung. -/
theorem tir_aufsuchen_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.dienststelle = true) : verbotRegel s = .nein := by
  simp [verbotRegel, h1, h2]

example : verbotRegel ⟨true, true, true, true, false⟩ = .nein ∧ verbotRegel ⟨true, true, false, false, false⟩ = .ja ∧
    verbotRegel ⟨false, false, false, true, false⟩ = .ja := by
  decide

/-- Befund `tir_ohne_bewilligung_nein`: Ohne Bewilligung, ohne Ausnahme und außerhalb einer Dienststelle ist die Sammlung nicht
    zulässig. -/
theorem tir_ohne_bewilligung_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.dienststelle = false) (h5 : s.bewilligt = false) : verbotRegel s = .nein := by
  simp [verbotRegel, h1, h2, h3, h5]

/-- § 2 Abs 2 lit b: beim Vertrieb von Waren auf einen gemeinnützigen oder mildtätigen Zweck hinzuweisen, ist verboten, es sei
    denn, der gesamte nach Abzug der Kosten verbleibende Erlös wird diesem Zweck zugeführt. -/
def warenhinweisRegel (hinweis gesamterErloes : Bool) : Bool := !hinweis || gesamterErloes

/-- Ist der Hinweis am Tag `tag` zulässig? -/
def warenhinweisZulaessig (tag : Datum) (hinweis gesamterErloes : Bool) : Option Bool :=
  abGeltung (geltungsbeginn .verbot) tag (warenhinweisRegel hinweis gesamterErloes)

/-- Befund `tir_warenhinweis_nur_mit_vollem_erloes`. -/
theorem tir_warenhinweis_nur_mit_vollem_erloes : warenhinweisRegel true false = false ∧ warenhinweisRegel true true = true ∧
    warenhinweisRegel false false = true := by
  decide

/-- § 4 Abs 2: die vier Voraussetzungen der Erteilung. Die Zweckbestimmung (lit a, Teil ‚gemeinnützig oder mildtätig‘) ist eine
    Tatsache; das hinreichende öffentliche Interesse, die Gewährleistung, die Rücksichten und die Angemessenheit sind Wertungen. -/
structure Erteilung where
  /-- lit a, Zweckbestimmung: gemeinnützig oder mildtätig -/
  zweck : Bool
  /-- lit a, hinreichendes öffentliches Interesse (Wertung) -/
  interesse : Wertung := .offen
  /-- lit b, ordnungsgemäße Durchführung und Verwendung (Wertung) -/
  gewaehrleistung : Wertung := .offen
  /-- lit c, Rücksichten auf Ansehen, Fremdenverkehr, Leistungsfähigkeit (Wertung) -/
  ruecksichten : Wertung := .offen
  /-- lit d: ist eine Entlohnung vorgesehen? (Tatsache) -/
  entlohnungVorgesehen : Bool
  /-- lit d: die vorgesehene Entlohnung steht in angemessenem Verhältnis (Wertung) -/
  entlohnung : Wertung := .offen

/-- § 4 Abs 2 und Abs 4: „ist zu erteilen, wenn“ alle Voraussetzungen vorliegen, „ist zu versagen, wenn“ eine nicht vorliegt. -/
def Erteilung.regel (e : Erteilung) : Erteilungsausgang :=
  Erteilungsausgang.aus .zuErteilen
    (if !e.zweck then .nein
     else Wertung.und e.interesse (Wertung.und e.gewaehrleistung
       (Wertung.und e.ruecksichten (if e.entlohnungVorgesehen then e.entlohnung else .ja))))

/-- Der Erteilungsausgang am Tag `tag` (ohne die Frist des Abs 1, siehe `antragsErgebnis`). -/
def Erteilung.ergebnis (tag : Datum) (e : Erteilung) : Option Erteilungsausgang :=
  abGeltung (geltungsbeginn .antrag) tag e.regel

/-- Befund `tir_erteilung_eine_verneinung_versagen`: Fehlt die Zweckbestimmung oder ist eine Voraussetzung verneint, ist zu
    versagen (§ 4 Abs 4). -/
theorem tir_erteilung_eine_verneinung_versagen (e : Erteilung)
    (h : e.zweck = false ∨ e.interesse = .nein ∨ e.gewaehrleistung = .nein ∨ e.ruecksichten = .nein ∨
      (e.entlohnungVorgesehen = true ∧ e.entlohnung = .nein)) : e.regel = .zuVersagen := by
  cases e with
  | mk z i g r v l =>
    cases z <;> cases i <;> cases g <;> cases r <;> cases v <;> cases l <;> simp_all [Erteilung.regel, Erteilungsausgang.aus, Wertung.und]

/-- Befund: ohne Entscheidung der Wertungen bleibt die Erteilung offen. -/
theorem tir_erteilung_ohne_entscheidung_offen : (Erteilung.mk true .offen .offen .offen true .offen).regel = .offen := by
  decide

/-- Befund `tir_ohne_entlohnung_zaehlt_lit_d_nicht`: Ist keine Entlohnung vorgesehen, hindert die offene oder verneinte Wertung zur
    Angemessenheit nicht (§ 4 Abs 2 lit d „falls eine solche vorgesehen ist“). -/
theorem tir_ohne_entlohnung_zaehlt_lit_d_nicht (w : Wertung) : (Erteilung.mk true .ja .ja .ja false w).regel = .zuErteilen := by
  cases w <;> decide

example : (Erteilung.mk true .ja .ja .ja false .offen).ergebnis ⟨1977, 10, 1⟩ = some .zuErteilen ∧
    (Erteilung.mk true .ja .ja .ja false .offen).ergebnis ⟨1977, 9, 30⟩ = none ∧
    (Erteilung.mk true .ja .nein .ja false .offen).regel = .zuVersagen := by
  decide

/-- § 4 Abs 1: Das Ansuchen muss spätestens zwei Monate vor dem beabsichtigten Beginn eingelangt sein (zurückberechnet,
    Lesarten in `Grundlagen.Sammlungsrecht.monatsfristRueckwaerts`). Antwort erst bei einem Beginn ab 2001 (`abGeltungFrist`). -/
def antragRechtzeitig (beginn eingang : Datum) : Option Wertung :=
  abGeltungFrist (geltungsbeginn .antrag) beginn eingang ((monatsfristRueckwaerts beginn 2).rechtzeitig eingang.toTag)

/-- Befund `tir_antrag_zwei_monate`: Beginn 15. 6. 2027: 15. 4. rechtzeitig, 16. 4. nicht. Beginn 29. 4. 2027: der rechnerische
    Tag ist Sonntag, 28. 2.: Freitag, 26. 2., sicher, Samstag und Sonntag offen, Montag zu spät. Sammlung am 29. 7. 2027 (rechnerisch Samstag, 29. 5.): an diesem Tag offen. -/
theorem tir_antrag_zwei_monate :
    antragRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 4, 15⟩ = some .ja ∧ antragRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 4, 16⟩ = some .nein ∧
    antragRechtzeitig ⟨2027, 7, 29⟩ ⟨2027, 5, 28⟩ = some .ja ∧ antragRechtzeitig ⟨2027, 7, 29⟩ ⟨2027, 5, 29⟩ = some .offen ∧
    antragRechtzeitig ⟨2027, 7, 29⟩ ⟨2027, 5, 30⟩ = some .nein ∧
    antragRechtzeitig ⟨2027, 4, 29⟩ ⟨2027, 2, 26⟩ = some .ja ∧
    antragRechtzeitig ⟨2027, 4, 29⟩ ⟨2027, 2, 27⟩ = some .offen ∧ antragRechtzeitig ⟨2027, 4, 29⟩ ⟨2027, 2, 28⟩ = some .offen ∧
    antragRechtzeitig ⟨2027, 4, 29⟩ ⟨2027, 3, 1⟩ = some .nein ∧ antragRechtzeitig ⟨1977, 12, 15⟩ ⟨1977, 9, 30⟩ = none := by
  decide

/-- § 4 Abs 1 und 2: rechtzeitig eingelangt, folgt der Ausgang den Voraussetzungen. Verspätet oder offen ist er nie `zuErteilen`:
    der Text ordnet für die Verspätung keine Versagung an, daher `offen`, außer bei feststehender Versagung nach Abs 4. -/
def antragsRegel (rechtzeitig : Wertung) (e : Erteilung) : Erteilungsausgang :=
  if rechtzeitig = .ja then e.regel
  else if e.regel = .zuVersagen then .zuVersagen
  else .offen

/-- Der Ausgang für ein Ansuchen, das am Tag `eingang` eingelangt ist, für eine Sammlung ab `beginn`. -/
def antragsErgebnis (beginn eingang : Datum) (e : Erteilung) : Option Erteilungsausgang :=
  (antragRechtzeitig beginn eingang).map (antragsRegel · e)

/-- Befund `tir_verspaetet_nie_zu_erteilen`: Ein nicht sicher rechtzeitiges Ansuchen führt nie zu `zuErteilen`. -/
theorem tir_verspaetet_nie_zu_erteilen (w : Wertung) (h : w ≠ .ja) (e : Erteilung) : antragsRegel w e ≠ .zuErteilen := by
  simp only [antragsRegel, h, ↓reduceIte]
  split <;> simp

example : antragsErgebnis ⟨2027, 6, 15⟩ ⟨2027, 4, 15⟩ (Erteilung.mk true .ja .ja .ja false .offen) = some .zuErteilen ∧
    antragsErgebnis ⟨2027, 6, 15⟩ ⟨2027, 4, 16⟩ (Erteilung.mk true .ja .ja .ja false .offen) = some .offen ∧
    antragsErgebnis ⟨2027, 6, 15⟩ ⟨2027, 4, 16⟩ (Erteilung.mk false .ja .ja .ja false .offen) = some .zuVersagen := by
  decide

/-- § 10 Abs 1: Geldstrafe bis zu 730 Euro, in ganzen Cent (Fassung LGBl. Nr. 26/2017). -/
def geldstrafeMaxCent (tag : Datum) : Option Nat := abGeltung (geltungsbeginn .strafe) tag 73000

/-- Beispiel: Haussammlung in Innsbruck ohne Bewilligung. -/
def beispielOhne : Sammlung := ⟨true, false, false, false, false⟩

/-- Beispiel: Bewilligte Sammlung, deren Ankündigung vor Rechtskraft erfolgte. -/
def beispielAngekuendigt : Sammlung := ⟨true, false, true, false, true⟩

example : verbotFrei ⟨1977, 10, 1⟩ beispielOhne = some .nein ∧ verbotFrei ⟨1977, 9, 30⟩ beispielOhne = none ∧
    ankuendigungVerboten ⟨2027, 5, 3⟩ beispielAngekuendigt = some true ∧ verbotRegel ⟨true, false, true, false, false⟩ = .ja ∧
    warenhinweisZulaessig ⟨2027, 5, 3⟩ true false = some false ∧ warenhinweisZulaessig ⟨1977, 9, 30⟩ true false = none ∧
    geldstrafeMaxCent ⟨2017, 3, 31⟩ = some 73000 ∧ geldstrafeMaxCent ⟨2017, 3, 30⟩ = none := by
  decide

/-- Ohne Ankündigung, bei nicht öffentlicher oder ausgenommener Sammlung greift das Verbot nicht; die Antragsfrist
    wird erst bei einem Beginn ab 2001 gerechnet. -/
theorem tir_grenzfaelle_ankuendigung_antrag :
    ankuendigungRegel ⟨false, false, false, false, true⟩ = false ∧
    ankuendigungRegel ⟨true, false, false, false, false⟩ = false ∧
    ankuendigungRegel ⟨true, true, false, false, true⟩ = false ∧
    antragRechtzeitig ⟨1977, 12, 15⟩ ⟨1977, 10, 1⟩ = none ∧
    antragRechtzeitig ⟨2001, 1, 15⟩ ⟨2000, 11, 15⟩ = some .ja ∧ antragRechtzeitig ⟨2001, 1, 15⟩ ⟨2000, 11, 16⟩ = some .nein := by
  decide

end AustrianLawLean.TirSG.Sammlung
