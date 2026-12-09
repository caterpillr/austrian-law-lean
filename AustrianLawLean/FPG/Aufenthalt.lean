import AustrianLawLean.AVG.Fristen

/-!
# Rechtmäßiger Aufenthalt und EWR-Bürger ohne Anmeldung (§ 31, § 15a FPG, §§ 51, 53, 55 NAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Fremdenpolizeigesetz 2005 (FPG) § 31 (`NOR40278231`) und § 15a (`NOR40141263`);
Niederlassungs- und Aufenthaltsgesetz (NAG) § 51 (`NOR40205364`), § 53 (`NOR40149045`), § 55 (`NOR40198416`). Abfragen mit `--datum 2030-01-01`
liefern dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die geltende Fassung des FPG stammt aus dem
Asyl- und Migrationspakt-Anpassungsgesetz (BGBl. I Nr. 39/2026, in Kraft seit 12. Juni 2026); für den Stichtag gibt es nur diese Fassung.

Zitate:
* **§ 31 Abs 1 FPG** (Einleitung, Z 1 bis 4 gekürzt, Z 5 bis 10 weggelassen): „Fremde halten sich rechtmäßig im Bundesgebiet auf, 1. wenn sie rechtmäßig eingereist sind und
  während des Aufenthalts im Bundesgebiet die Befristungen oder Bedingungen des Einreisetitels oder des visumfreien Aufenthaltes oder die durch zwischenstaatliche
  Vereinbarungen, Bundesgesetz oder Verordnung bestimmte Aufenthaltsdauer nicht überschritten haben; 2. wenn sie auf Grund einer Aufenthaltsberechtigung oder einer
  Dokumentation des Aufenthaltsrechtes nach dem Niederlassungs- und Aufenthaltsgesetz zur Niederlassung oder zum Aufenthalt […] berechtigt sind; 3. wenn sie Inhaber eines von
  einem Vertragsstaat ausgestellten Aufenthaltstitels sind bis zu drei Monaten (Artikel 21 SDÜ gilt) , sofern sie während ihres Aufenthalts im Bundesgebiet keiner unerlaubten
  Erwerbstätigkeit nachgehen ; 4. solange ihnen ein Aufenthaltsrecht nach dem AsylG 2005, der Status- oder der Verfahrensverordnung zukommt; […] 11. soweit sich dies aus anderen
  bundesgesetzlichen Vorschriften ergibt.“
* **§ 31 Abs 1a FPG:** „Liegt kein Fall des Abs. 1 vor, halten sich Fremde nicht rechtmäßig im Bundesgebiet auf; dies insbesondere, wenn sie 1. auf Grund einer zwischenstaatlichen
  Vereinbarung oder internationaler Gepflogenheiten rückgenommen werden mussten, 2. […] eingereist sind, 3. geduldet sind (§ 46a) oder 4. eine Frist für die freiwillige Ausreise gemäß § 55
  erhalten haben.“
* **§ 15a FPG:** „EWR-Bürger und Schweizer Bürger genießen Visumfreiheit und haben das Recht auf Aufenthalt für einen Zeitraum von drei Monaten. Darüber hinaus besteht ein
  Aufenthaltsrecht nach Maßgabe des 4. Hauptstückes des 2. Teiles des Niederlassungs- und Aufenthaltsgesetzes.“
* **§ 51 Abs 1 NAG:** „Auf Grund der Freizügigkeitsrichtlinie sind EWR-Bürger zum Aufenthalt für mehr als drei Monate berechtigt, wenn sie 1. in Österreich Arbeitnehmer oder Selbständige sind;
  2. für sich und ihre Familienangehörigen über ausreichende Existenzmittel und einen umfassenden Krankenversicherungsschutz verfügen, so dass sie während ihres Aufenthalts weder
  Sozialhilfeleistungen noch die Ausgleichszulage in Anspruch nehmen müssen, oder 3. als Hauptzweck ihres Aufenthalts eine Ausbildung […] absolvieren und die Voraussetzungen der Z 2 erfüllen.“
* **§ 53 Abs 1 NAG:** „EWR-Bürger, denen das unionsrechtliche Aufenthaltsrecht zukommt (§§ 51 und 52), haben, wenn sie sich länger als drei Monate im Bundesgebiet aufhalten, dies binnen
  vier Monaten ab Einreise der Behörde anzuzeigen. Bei Vorliegen der Voraussetzungen (§§ 51 oder 52) ist von der Behörde auf Antrag eine Anmeldebescheinigung auszustellen.“
* **§ 55 Abs 1 NAG:** „EWR-Bürgern und ihren Angehörigen kommt das Aufenthaltsrecht gemäß §§ 51, 52, 53 und 54 zu, solange die dort genannten Voraussetzungen erfüllt sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FPG 2005 §31" --gericht Vwgh --text` (die ersten zehn Rechtssätze).
* **VwGH Ra 2022/17/0092 (ECLI:AT:VWGH:2025:RA2022170092.L01, Stammrechtssatz):** „Üben sie ungeachtet dessen eine Erwerbstätigkeit aus, führt dies wegen Nichterfüllung der Voraussetzungen
  nach § 31 Abs. 1 Z 3 FrPolG 2005 zur Unrechtmäßigkeit ihres Aufenthalts […]“. Das Modell trägt das als `schengenTitel` mit `unerlaubteErwerbstaetigkeit` ein.
* **VwGH Ra 2022/21/0173 (ECLI:AT:VWGH:2024:RA2022210173.L01):** „Eine gegen den Fremden bestehende rechtskräftige Rückkehrentscheidung wird nicht schon aufgrund seiner Duldung nach § 46a FrPolG 2005
  unwirksam, weil sie gemäß § 31 Abs. 1a Z 3 FrPolG 2005 keinen rechtmäßigen Aufenthalt vermittelt.“ Das Modell: Die Duldung allein ergibt keinen rechtmäßigen Aufenthalt (`geduldet_allein_nicht_rechtmaessig`).
* **VwGH Ra 2020/22/0256 (ECLI:AT:VWGH:2021:RA2020220256.L01, Stammrechtssatz):** „Eine Anmeldebescheinigung iSd. § 53 NAG 2005 hat nur deklarativen Charakter.“ Das Modell überträgt das als Analogie auf `nagBerechtigt`: Maßgeblich ist, dass das Aufenthaltsrecht nach dem NAG besteht, nicht dass eine Bescheinigung vorliegt; der Rechtssatz sagt das für § 31 FPG nicht ausdrücklich (Lesart).

## Modellannahmen (Lesart)

* **Abs 1 ist eine Aufzählung (Veroderung), Abs 1a der Rest.** `rechtmaessig` ist wahr genau dann, wenn einer der Fälle des Abs 1 vorliegt; die Ziffern 5 bis 10 und die Verweisung in Z 11 fasst das Modell in `sonstigerTatbestand` zusammen. Abs 4
  (Kinder in den ersten sechs Lebensmonaten) ist nicht modelliert.
* **Abs 1a ist keine eigene Rechtsfolge.** Dass Duldung oder Frist für die freiwillige Ausreise für sich keinen rechtmäßigen Aufenthalt begründen, folgt schon aus „Liegt kein Fall des Abs. 1 vor“; das Modell prüft Abs 1a deshalb nur als Probe (`Lage.geduldet`, `Lage.ausreisefristErhalten`
  sind Parameter, die das Ergebnis nicht ändern, sofern Abs 1 nicht erfüllt ist).
* **„Bis zu drei Monaten“ (Abs 1 Z 3, § 15a FPG).** Die Frist rechnet das Modell mit `Grundlagen.Datum.plusMonate` (Tagesgleichheit, Klemmregel am Monatsende) ab dem Einreisetag und nimmt den so berechneten Tag noch als rechtmäßig (`bisZuDreiMonaten`).
  Dass für diese materielle Zeitspanne § 32 AVG gilt, ist eine Anwendung der Fristregel, nicht ihr Wortlaut; eine Verschiebung auf einen Werktag nach § 33 Abs 2 AVG (Frist, die „ein Verfahren“ betrifft) nimmt das Modell nicht vor.
* **Die Anzeige nach § 53 Abs 1 NAG begründet das Aufenthaltsrecht nicht.** § 51 Abs 1 NAG knüpft das Aufenthaltsrecht an Arbeitnehmer- oder Selbständigeneigenschaft, Existenzmittel und Krankenversicherung oder Ausbildung, und § 55 Abs 1 NAG lässt es bestehen, „solange die dort genannten
  Voraussetzungen erfüllt sind“; die Anmeldebescheinigung ist ein Nachweis, ausgestellt „auf Antrag“. Das Modell liest die Anzeige deshalb als Pflicht ohne Einfluss auf das Bestehen des Rechts (Lesart; die Sanktion ist nicht modelliert).
* Die Viermonatsfrist des § 53 Abs 1 NAG rechnet das Modell wie die Dreimonatsfrist mit `plusMonate` ab Einreise (`anzeigeFristEnde`); Verschiebung nach § 33 AVG nicht.

## Befunde

* **Ein EWR-Bürger ohne Anmeldung ist nicht schon deshalb unrechtmäßig hier (`ohne_anmeldung_bleibt_rechtmaessig`):** Wer die Voraussetzungen des § 51 Abs 1 NAG erfüllt, hält sich rechtmäßig auf, auch wenn er die Anzeige nach § 53 Abs 1 NAG unterlassen oder verspätet erstattet hat.
* **Ohne Voraussetzungen nach drei Monaten kein Recht (`nach_drei_monaten_ohne_51_unrechtmaessig`):** Nach Ablauf der drei Monate trägt nur § 51 NAG (oder ein anderer Tatbestand des § 31 Abs 1 FPG).
* **Duldung und Ausreisefrist machen nicht rechtmäßig (`geduldet_allein_nicht_rechtmaessig`, `ausreisefrist_allein_nicht_rechtmaessig`):** Wer nur geduldet ist oder nur eine Frist für die freiwillige Ausreise erhalten hat, hält sich nicht rechtmäßig im Bundesgebiet auf.

## Nicht modelliert

* Die Ziffern 5 bis 10 des Abs 1 im Einzelnen (Saisoniers, ICT, Forscher, Studenten, Blaue Karte; `sonstigerTatbestand`), Abs 4, die Familienangehörigen (§ 52 NAG), das Fortbestehen nach § 51 Abs 2 NAG (Erhalt der Erwerbstätigeneigenschaft), die Gefährdung der öffentlichen Ordnung
  (§ 55 Abs 3 NAG), die Folgen der unterlassenen Anzeige (Verwaltungsstrafe), das Verfahren bei Nichtbestehen des Rechts und die Befassung des Bundesamts.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FPG.Aufenthalt

open AustrianLawLean.AVG.Fristen

/-- Die Fälle des § 31 Abs 1 FPG, die das Modell einzeln kennt, samt den beiden Beispielen des Abs 1a als Probe. -/
structure Lage where
  /-- Z 1: rechtmäßig eingereist und die Befristungen und Bedingungen des Einreisetitels oder des visumfreien Aufenthalts nicht überschritten. -/
  einreiseUndBefristungEingehalten : Bool
  /-- Z 2: auf Grund einer Aufenthaltsberechtigung oder Dokumentation nach dem NAG zur Niederlassung oder zum Aufenthalt berechtigt. -/
  nagBerechtigt : Bool
  /-- Z 3: Inhaber eines von einem Vertragsstaat ausgestellten Aufenthaltstitels. -/
  schengenTitel : Bool
  /-- Z 3: Der Aufenthalt dauert nicht länger als drei Monate. -/
  bisZuDreiMonaten : Bool
  /-- Z 3 Halbsatz 2 („sofern“): Der Fremde geht während seines Aufenthalts einer unerlaubten Erwerbstätigkeit nach. -/
  unerlaubteErwerbstaetigkeit : Bool
  /-- Z 4: Aufenthaltsrecht nach dem AsylG 2005, der Status- oder der Verfahrensverordnung. -/
  asylAufenthaltsrecht : Bool
  /-- Z 5 bis 10 und Z 11 (andere bundesgesetzliche Vorschriften), zusammengefasst. -/
  sonstigerTatbestand : Bool
  /-- Abs 1a Z 3: geduldet nach § 46a. -/
  geduldet : Bool
  /-- Abs 1a Z 4: Frist für die freiwillige Ausreise nach § 55 erhalten. -/
  ausreisefristErhalten : Bool
  deriving DecidableEq, Repr

/-- Ob einer der Fälle des Abs 1 vorliegt. Z 3 hat die zusätzliche Bedingung „bis zu drei Monaten“ und „keiner unerlaubten Erwerbstätigkeit“. -/
def rechtmaessig (l : Lage) : Bool :=
  l.einreiseUndBefristungEingehalten || l.nagBerechtigt
    || (l.schengenTitel && l.bisZuDreiMonaten && !l.unerlaubteErwerbstaetigkeit)
    || l.asylAufenthaltsrecht || l.sonstigerTatbestand

/-- Abs 1a: Liegt kein Fall des Abs 1 vor, ist der Aufenthalt nicht rechtmäßig. -/
def nichtRechtmaessig (l : Lage) : Bool := !rechtmaessig l

/-- Abs 1a Z 3: Wer nur geduldet ist (kein Fall des Abs 1), hält sich nicht rechtmäßig auf; die Duldung ändert nichts. -/
theorem geduldet_allein_nicht_rechtmaessig (l : Lage) (h : rechtmaessig l = false) :
    nichtRechtmaessig { l with geduldet := true } = true := by
  have e : rechtmaessig { l with geduldet := true } = rechtmaessig l := rfl
  unfold nichtRechtmaessig
  rw [e, h]
  rfl

/-- Abs 1a Z 4: Dasselbe für die Frist für die freiwillige Ausreise nach § 55 FPG. -/
theorem ausreisefrist_allein_nicht_rechtmaessig (l : Lage) (h : rechtmaessig l = false) :
    nichtRechtmaessig { l with ausreisefristErhalten := true } = true := by
  have e : rechtmaessig { l with ausreisefristErhalten := true } = rechtmaessig l := rfl
  unfold nichtRechtmaessig
  rw [e, h]
  rfl

/-- Duldung und Ausreisefrist ändern das Ergebnis nicht: Es entscheidet allein Abs 1. -/
theorem duldung_aendert_nichts (l : Lage) (g f : Bool) :
    rechtmaessig { l with geduldet := g, ausreisefristErhalten := f } = rechtmaessig l := rfl

/-- Abs 1 Z 3: Ein Schengen-Titel trägt den Aufenthalt bis zu drei Monaten, nur ohne unerlaubte Erwerbstätigkeit. -/
theorem schengen_ohne_erwerb_rechtmaessig (l : Lage) (h1 : l.schengenTitel = true) (h2 : l.bisZuDreiMonaten = true)
    (h3 : l.unerlaubteErwerbstaetigkeit = false) : rechtmaessig l = true := by
  simp [rechtmaessig, h1, h2, h3]

/-- Abs 1 Z 3 und Rechtsprechung (VwGH Ra 2022/17/0092): Unerlaubte Erwerbstätigkeit macht den Aufenthalt unrechtmäßig, soweit er nur auf Z 3 beruht. -/
theorem schengen_mit_erwerb_unrechtmaessig (l : Lage) (h0 : l.einreiseUndBefristungEingehalten = false) (hn : l.nagBerechtigt = false)
    (ha : l.asylAufenthaltsrecht = false) (hs : l.sonstigerTatbestand = false) (h3 : l.unerlaubteErwerbstaetigkeit = true) :
    rechtmaessig l = false := by
  simp [rechtmaessig, h0, hn, ha, hs, h3]

/-! ## EWR-Bürger: drei Monate und Anmeldung (§ 15a FPG, §§ 51, 53, 55 NAG) -/

/-- Das Ende der Dreimonatsfrist des § 15a FPG, gerechnet ab dem Einreisetag (Lesart, siehe Kopf): der letzte Tag des visumfreien Aufenthalts. -/
def dreiMonateEnde (einreise : Datum) : Datum := plusMonate einreise 3

/-- Abs 1 Z 3 und § 15a: Der Tag liegt innerhalb der drei Monate, wenn er nicht nach dem Ende der Dreimonatsfrist liegt. -/
def innerhalbDreiMonaten (einreise heute : Datum) : Bool := Grundlagen.Datum.le heute (dreiMonateEnde einreise)

/-- Das Ende der Viermonatsfrist des § 53 Abs 1 NAG, gerechnet ab dem Einreisetag (Lesart): der letzte Tag der Anzeige. -/
def anzeigeFristEnde (einreise : Datum) : Datum := plusMonate einreise 4

/-- Der Sachverhalt eines EWR-Bürgers. Die Anzeige geht nicht in `ewrRechtmaessig` ein. -/
structure EWR where
  /-- Einreisetag. -/
  einreise : Datum
  /-- Stichtag der Beurteilung. -/
  heute : Datum
  /-- § 51 Abs 1 Z 1 NAG: Arbeitnehmer oder Selbständiger in Österreich. -/
  erwerbstaetig : Bool
  /-- § 51 Abs 1 Z 2 NAG: ausreichende Existenzmittel und umfassender Krankenversicherungsschutz (auch für die Familienangehörigen). -/
  existenzmittelUndVersicherung : Bool
  /-- § 51 Abs 1 Z 3 NAG: Hauptzweck des Aufenthalts ist eine Ausbildung. -/
  ausbildungHauptzweck : Bool
  /-- § 53 Abs 1 NAG: Anzeige erstattet. -/
  angezeigt : Bool
  deriving DecidableEq, Repr

/-- § 51 Abs 1 NAG: Z 1, Z 2 oder Z 3 (die Ausbildung zusätzlich mit den Voraussetzungen der Z 2). -/
def unionsrechtlichBerechtigt (e : EWR) : Bool :=
  e.erwerbstaetig || e.existenzmittelUndVersicherung || (e.ausbildungHauptzweck && e.existenzmittelUndVersicherung)

/-- Rechtmäßiger Aufenthalt eines EWR-Bürgers: innerhalb der drei Monate (§ 15a FPG) oder wegen des Aufenthaltsrechts nach § 51 NAG. Die Anzeige hat darauf keinen Einfluss. -/
def ewrRechtmaessig (e : EWR) : Bool := innerhalbDreiMonaten e.einreise e.heute || unionsrechtlichBerechtigt e

/-- § 53 Abs 1 NAG: Anzeigepflicht, wer sich länger als drei Monate aufhält und das Recht hat; ob die Frist von vier Monaten schon verstrichen ist, steht in `anzeigeVersaeumt`. -/
def anzeigepflichtig (e : EWR) : Bool := !innerhalbDreiMonaten e.einreise e.heute && unionsrechtlichBerechtigt e

/-- Die Frist zur Anzeige ist verstrichen, ohne dass angezeigt wurde. -/
def anzeigeVersaeumt (e : EWR) : Bool :=
  anzeigepflichtig e && !e.angezeigt && !Grundlagen.Datum.le e.heute (anzeigeFristEnde e.einreise)

/-- Befund: Die Anzeige (§ 53 Abs 1 NAG) ändert am rechtmäßigen Aufenthalt nichts; das Aufenthaltsrecht kommt aus § 51 NAG und besteht, „solange die dort genannten Voraussetzungen erfüllt sind“ (§ 55 Abs 1 NAG). -/
theorem ohne_anmeldung_bleibt_rechtmaessig (e : EWR) (h : unionsrechtlichBerechtigt e = true) :
    ewrRechtmaessig { e with angezeigt := false } = true := by
  unfold unionsrechtlichBerechtigt at h
  simp only [ewrRechtmaessig, unionsrechtlichBerechtigt]
  cases a : e.erwerbstaetig <;> cases b : e.existenzmittelUndVersicherung <;> cases c : e.ausbildungHauptzweck <;> simp_all

/-- Die Anzeige geht in `ewrRechtmaessig` nicht ein. -/
theorem anzeige_ohne_einfluss (e : EWR) (a : Bool) : ewrRechtmaessig { e with angezeigt := a } = ewrRechtmaessig e := rfl

/-- Nach drei Monaten ohne einen Tatbestand nach § 51 Abs 1 NAG ist der Aufenthalt des EWR-Bürgers nicht rechtmäßig. -/
theorem nach_drei_monaten_ohne_51_unrechtmaessig (e : EWR) (hz : innerhalbDreiMonaten e.einreise e.heute = false)
    (hu : unionsrechtlichBerechtigt e = false) : ewrRechtmaessig e = false := by
  simp [ewrRechtmaessig, hz, hu]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Einreise am 31. Dezember 2026: Die Dreimonatsfrist endet am 31. März 2027. -/
example : dreiMonateEnde ⟨2026, 12, 31⟩ = ⟨2027, 3, 31⟩ := by decide

/-- Die Klemmregel: Einreise am 30. November 2026, die Dreimonatsfrist endet am 28. Februar 2027. -/
example : dreiMonateEnde ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ := by decide

/-- Viermonatsfrist ab Einreise am 15. Jänner 2027. -/
example : anzeigeFristEnde ⟨2027, 1, 15⟩ = ⟨2027, 5, 15⟩ := by decide

/-- Ein EWR-Bürger ohne Mittel am Tag nach Ablauf der drei Monate: nicht rechtmäßig. -/
example : ewrRechtmaessig ⟨⟨2027, 1, 15⟩, ⟨2027, 4, 16⟩, false, false, false, false⟩ = false := by decide

/-- Mit Arbeit, ohne Anzeige, nach vier Monaten: weiter rechtmäßig, aber die Anzeige ist versäumt. -/
example : ewrRechtmaessig ⟨⟨2027, 1, 15⟩, ⟨2027, 6, 1⟩, true, false, false, false⟩ = true ∧
    anzeigeVersaeumt ⟨⟨2027, 1, 15⟩, ⟨2027, 6, 1⟩, true, false, false, false⟩ = true := by decide

/-- Beide Ergebnisse von `rechtmaessig` kommen vor. -/
example : rechtmaessig ⟨false, false, false, false, false, false, false, true, true⟩ = false ∧
    rechtmaessig ⟨true, false, false, false, false, false, false, false, false⟩ = true := by decide

end AustrianLawLean.FPG.Aufenthalt
