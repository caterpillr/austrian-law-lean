import AustrianLawLean.VersStG.Steuersatz
import AustrianLawLean.Grundlagen.Datum

/-!
# Versicherungssteuer: Steuerschuldner, Erhebung und Erstattung (§§ 7, 8, 9 VersStG 1953, Fassungen bis 2027 und ab 2028)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 und die beschlossenen neuen Fassungen der §§ 7 bis 9; § 12 in der Fassung vom 1. Jänner 2027 (`NOR40282716`). Mit BGBl. I Nr. 129/2026 wurde das Inkrafttreten dieser Fassungen von 1. Jänner 2027 auf 1. Jänner 2028 verschoben. VersStG 1953 § 7 (`NOR40254578`; ab 1. Jänner 2028 `NOR40273613`), § 8 (`NOR40218888`; ab 1. Jänner 2028 `NOR40280864`),
§ 9 (`NOR40007753`; ab 1. Jänner 2028 `NOR40273615`). Gesetzesnummer 10003834. Die Fassungen ab 2028 sind durch BGBl. I Nr. 97/2025 beschlossen (§ 8 Abs 2 ab 2028 zusätzlich durch BGBl. I Nr. 88/2026, § 12 Abs 3 Z 37); ihr Inkrafttreten kann der Bundesminister für Finanzen
durch Verordnung bis 1. Jänner 2029 verschieben (§ 12 Abs 3 Z 36). Eine solche Verordnung ist im RIS (Stand 7. Dezember 2026) nicht zu finden: `ris.py gesetz` nennt zum VersStG nur die Verordnungen
die Verordnungen zur Befreiung von der motorbezogenen Versicherungssteuer für Menschen mit Behinderung (20010355) und zur VersSt-Informationspflichtenverordnung 2023 (20012470), und `ris.py gesetz "VersStG"` listet §§ 7 bis 9 in der Fassung bis 31. Dezember 2026
und die Fassungen ab 2028 (`NOR40273613`, `NOR40280864`, `NOR40273615`) (Abfrage vom 7. Dezember 2026, vor der Verschiebung).
Geld in Cent.

Zitate:
* **§ 7 Abs 1 VersStG** (beide Fassungen im Wesentlichen gleich): „Steuerschuldner ist der Versicherungsnehmer. Für die Steuer haftet der Versicherer. Er hat die Steuer für Rechnung des Versicherungsnehmers zu entrichten.“ Und: „Hat der Versicherer im Inland keinen Wohnsitz (Sitz), kann der Versicherungsnehmer unmittelbar in Anspruch genommen werden, wenn die Steuer vom Versicherer nicht dem Gesetz entsprechend entrichtet wurde.“
* **§ 7 Abs 2 VersStG, Fassung bis 2027:** „Hat der Versicherer in einem Mitgliedstaat der Europäischen Union oder einem Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum keinen Wohnsitz (Sitz), ist aber ein Bevollmächtigter zur Entgegennahme des Versicherungsentgeltes bestellt, so haftet auch dieser für die Steuer. In diesem Fall hat der Bevollmächtigte die Steuer für Rechnung des Versicherungsnehmers zu entrichten.“
* **§ 7 Abs 2 VersStG, Fassung ab 2028:** „Hat der Versicherer einen Bevollmächtigten zur Entgegennahme des Versicherungsentgeltes mit Wohnsitz (Sitz) im Inland bestellt und diesem die Steuerentrichtung übertragen, so haftet auch der Bevollmächtigte für die Steuer. Versicherer können einen Fiskalvertreter zur Erfüllung ihrer abgabenrechtlichen Pflichten beauftragen.“
* **§ 7 Abs 3 VersStG, Fassung bis 2027:** „Hat der Versicherer in einem Mitgliedstaat der Europäischen Union oder einem Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum weder seinen Wohnsitz (Sitz) noch einen Bevollmächtigten zur Entgegennahme des Versicherungsentgeltes, so hat der Versicherungsnehmer die Steuer zu entrichten. Der Versicherer kann die Steuer selbst berechnen und für Rechnung des Versicherungsnehmers entrichten, dies gilt auch für jene Fälle, in denen der Versicherer über eine Zweigniederlassung im Inland verfügt.“
* **§ 7 Abs 3 VersStG, Fassung ab 2028:** „Hat ein Versicherer keinen Sitz in einem Mitgliedstaat der Europäischen Union oder einem Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum und wurde kein Bevollmächtigter (Abs. 2) bestellt, hat der Versicherungsnehmer die Steuer selbst zu berechnen, zu entrichten und zu erklären (§ 8 Abs. 6). Davon abweichend kann der Versicherer die Steuer für den Versicherungsnehmer selbst berechnen und anmelden und für dessen Rechnung entrichten.“
* **§ 8 Abs 1 Satz 1 VersStG, Fassung bis 2027:** „Der Versicherer (§ 7 Abs. 1) oder der Bevollmächtigte (§ 7 Abs. 1 und 2) hat spätestens am 15. Tag (Fälligkeitstag) des auf einen Kalendermonat (Anmeldungszeitraum) zweitfolgenden Kalendermonates die Steuer für den Anmeldungszeitraum nach den Prämieneinnahmen selbst zu berechnen.“ Und Satz 3: „Weicht die zeitgerecht entrichtete Abgabe von der auf die tatsächlichen Einnahmen entfallenden Abgabe um nicht mehr als ein Prozent ab, so bleibt diese Differenz für die Verpflichtung zur Entrichtung eines Säumniszuschlages außer Betracht.“
* **§ 8 Abs 1 und 2 VersStG, Fassung ab 2028:** „Der zur Entrichtung der Steuer Verpflichtete (Versicherer, Bevollmächtigter, Fiskalvertreter) hat die Steuer spätestens bis zum 15. Tag (Fälligkeitstag) des auf einen Kalendermonat (Anmeldungszeitraum) zweitfolgenden Kalendermonates für den Anmeldungszeitraum nach den Prämieneinnahmen selbst zu berechnen und zu entrichten.“ Und: „Weichen die Berichtigungen der Steuer von der ursprünglich angemeldeten und entrichteten Steuer des jeweiligen Anmeldungszeitraumes um nicht mehr als fünf Prozent ab, ergeht kein Bescheid und ziehen die Berichtigungen keine Säumnisfolgen im Sinne des § 217 Bundesabgabenordnungen (BAO), BGBl. Nr. 194/1961, in der jeweils geltenden Fassung, nach sich.“
* **§ 8 Abs 1a VersStG, Fassung bis 2027** (Sondervorauszahlung): „hat spätestens am 15. Dezember (Fälligkeitstag) eines jeden Kalenderjahres eine Sondervorauszahlung in Höhe von einem Zwölftel der Summe der selbstberechneten und der Abgabenbehörde bekanntgegebenen zuzüglich der mit Haftungsbescheid geltend gemachten Steuerbeträge der letzten zwölf, dem Anmeldungszeitraum November unmittelbar vorangegangenen Anmeldungszeiträume selbst zu berechnen und zu entrichten.“
* **§ 8 Abs 3 VersStG, Fassung ab 2028:** „hat bis zum 15. Dezember (Fälligkeitstag) eines jeden Kalenderjahres eine Sondervorauszahlung in Höhe von einem Zwölftel der Summe der selbstberechneten und angemeldeten zuzüglich der mit Haftungsbescheid geltend gemachten Steuerbeträge der letzten zwölf, dem Anmeldungszeitraum November unmittelbar vorangegangenen, Anmeldungszeiträume selbst zu berechnen und zu entrichten.“
* **§ 8 Abs 3 VersStG, Fassung bis 2027** (Versicherungsnehmer): „so hat er spätestens am fünfzehnten Tag (Fälligkeitstag) des auf einen Kalendermonat folgenden Kalendermonates, in dem das Versicherungsentgelt entrichtet worden ist, eine Steuererklärung beim Finanzamt Österreich einzureichen, in welcher er die Steuer selbst zu berechnen hat;“
* **§ 8 Abs 6 VersStG, Fassung ab 2028** (Versicherungsnehmer): „spätestens bis zum 30. April (Fälligkeitstag) für das vorangegangene Kalenderjahr, in dem das Versicherungsentgelt entrichtet worden ist, eine elektronische Steuererklärung beim Finanzamt Österreich einzureichen, in welcher er die Steuer selbst zu berechnen hat.“
* **§ 9 Abs 1 VersStG** (beide Fassungen, Satz 1): „Wird das Versicherungsentgelt ganz oder zum Teil zurückgezahlt, weil die Versicherung vorzeitig aufhört oder das Versicherungsentgelt oder die Versicherungssumme herabgesetzt worden ist, so wird die Steuer auf Antrag insoweit erstattet, als sie bei Berücksichtigung dieser Umstände nicht zu erheben gewesen wäre.“
* **§ 9 Abs 2 VersStG:** „Die Steuer wird nicht erstattet: 1. bei Erstattung der Prämienreserve im Falle des § 176 des Gesetzes über den Versicherungsvertrag; 2. in sonstigen Fällen der Erstattung von Prämienreserve; 3. wenn die Prämienrückgewähr ausdrücklich versichert war.“
* **§ 9 Abs 3 VersStG:** „Ist bei der Zahlung eines Versicherungsentgeltes für eine Rentenversicherung der Versicherungsnehmer über 60 Jahre alt oder erwerbsunfähig oder nicht nur vorübergehend verhindert, seinen Lebensunterhalt durch eigenen Erwerb zu bestreiten, so wird die Steuer für dieses Versicherungsentgelt auf Antrag erstattet, wenn die versicherte Jahresrente den Betrag von 350 Euro nicht übersteigt. Die Erstattung ist ausgeschlossen, wenn der Versicherungsnehmer bei demselben Versicherer mehrere Rentenversicherungen abgeschlossen hat und der Gesamtbetrag der versicherten Jahresrenten 350 Euro übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** **KfzBStR 2021 Rz 1730** (BMF-Findok, Fassung 2 ab 19. 6. 2024, GZ 2024-0.450.492; Abschnitt D.5, Kapitelfassung ab 1. 7. 2021; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/kfzbstr-2021/rz-1730`; Quelle: Bundesministerium für Finanzen, Findok): „Steuerschuldner ist der Versicherungsnehmer, auch wenn er nicht Zulassungsbesitzer ist.“ Verhältnis zum modellierten Gesetz (§ 7 Abs 1 VersStG 1953, `NOR40254578`): **deckt** den Satz „Steuerschuldner ist der Versicherungsnehmer.“ und **ergänzt** ihn um den Fall, dass der Versicherungsnehmer nicht Zulassungsbesitzer ist; der zweite Satz der Randzahl (der Versicherungsnehmer hat dem Versicherer die für Bestand und Umfang der Abgabepflicht bedeutsamen Umstände darzulegen) steht nicht im Gesetzestext und ist nicht modelliert (**offen**). Zur Rechtsprechung, dass der Versicherer nur haftet, siehe unten (VwGH 2012/17/0151).

## Rechtsprechung

Abgefragt: `ris.py judikatur "VersStG 1953 §7"` (7 Treffer), `"§8"` (0), `"§9"` (3), jeweils Vwgh.
* **VwGH 2012/17/0151, 14. 11. 2013 (RS 1 bis 3, `ECLI:AT:VWGH:2013:2012170151.X01` bis `.X03`) zu § 7 Abs 1:** Der Versicherungsnehmer ist alleiniger Steuerschuldner, der Versicherer nur Haftender; die Haftung des Versicherungsnehmers ist nicht bloß subsidiär (sinngemäß wiedergegeben). Hat der Versicherer im Inland keinen Sitz, ist die unmittelbare Inanspruchnahme des Versicherungsnehmers der Regelfall, wenn die Steuer nicht dem Gesetz entsprechend entrichtet wurde. Das Modell: `schuldner` ist immer der Versicherungsnehmer (`schuldner_immer_vn`); die unmittelbare Inanspruchnahme des Versicherungsnehmers bei einem Versicherer ohne Sitz im Inland ist nicht abgebildet (`Lage.sitzImInland` bestimmt nur, ob bis 2027 ein Fiskalvertreter in Betracht kommt).
* **VwGH 91/17/0098, 27. 10. 1997 (RS 1, `ECLI:AT:VWGH:1997:1991170098.X01`) zu § 7:** Einen Antrag auf Stundung nach § 212 BAO kann nur der Abgabepflichtige selbst stellen; ein als Abgabepflichtiger nicht heranziehbarer Schuldner, für den ein Haftender die Abgaben abzuführen hat (nach § 7 Abs 1 zweiter Satz VersStG, wenn kein Fall des § 7 Abs 3 vorliegt), kann für sich keine Stundung oder Ratenzahlung erwirken (sinngemäß); nicht abgebildet.
* **VwGH 97/17/0311, 25. 1. 1999 (RS 1) zu § 1, § 3, § 5, § 9 Abs 1:** Die Steuerschuld entsteht mit der Zahlung; spätere Änderungen der Bemessungsgrundlage berühren sie nicht, ausgenommen die Erstattung nach § 9. Das Modell: `erstattung` ist der einzige Weg zur Minderung nach Zahlung.
* **VwGH 83/17/0162, 20. 1. 1984 (RS 1 und 2) zu § 3 Abs 2 und § 9 Abs 1:** Ein Gewinnanteil mindert das Entgelt auch, wenn er dem Versicherungsnehmer nur mittelbar zugutekommt; § 9 Abs 1 erfasst nicht nur die Rückerstattung unverdienter Prämien. Nicht abgebildet; die Frage, ob eine Rückzahlung unter § 9 Abs 1 fällt, ist Eingabe.

## Befunde

* **Steuerschuldner ist immer der Versicherungsnehmer, nie der Versicherer (`schuldner_immer_vn`):** Der Versicherer haftet und entrichtet die Steuer für Rechnung des Versicherungsnehmers. Der Versicherungsnehmer entrichtet nur selbst, wenn der Versicherer keinen Sitz in der EU oder im EWR hat und weder Bevollmächtigter noch Fiskalvertreter bestellt sind und der Versicherer nicht von der Befugnis zur Selbstberechnung Gebrauch macht (`vn_entrichtet_nur_im_abs3`).
* **Fassung 2028 öffnet den Fiskalvertreter für alle Versicherer (`fiskalvertreter_fassung`, `fiskalvertreter_inland`):** bis 2027 nur für Versicherer mit Sitz in einem Mitgliedstaat der EU oder des EWR außerhalb Österreichs, die im Dienstleistungsverkehr Verträge abschließen (§ 7 Abs 1a), ab 2028 ohne diese Einschränkung (Lesart 1 unten; der Dienstleistungsverkehr ist nicht eigens abgebildet).
* **Die Meldung des Versicherungsnehmers hat sich verlängert: bis 2027 monatlich zum 15. des Folgemonats, ab 2028 jährlich zum 30. April des Folgejahres (`vn_erklaerung_frist`).** Die Anmeldung des Versicherers bleibt monatlich zum 15. des zweitfolgenden Monats (`anmeldung_15`); neu ist, dass sie elektronisch beim Finanzamt einzureichen ist und dass eine Berichtigung die Schwelle von 5 Prozent bezogen auf die ursprünglich angemeldete Steuer hat (bis 2027 1 Prozent, bezogen auf die auf die tatsächlichen Einnahmen entfallende Steuer, und nur für den Säumniszuschlag), `abweichung_unbeachtlich`.
* **Die Sondervorauszahlung beträgt ein Zwölftel der Steuer der zwölf Anmeldungszeiträume vor November (`sondervorauszahlung_zwoelftel`),** fällig am 15. Dezember; sie wird auf den Anmeldungszeitraum November angerechnet.
* **Erstattung nach § 9 ist die Steuer auf den zurückgezahlten Teil (`erstattung_hoechstens_steuer`), nicht mehr als gezahlt und nichts bei Prämienreserve oder versicherter Prämienrückgewähr (`erstattung_ausgeschlossen`).** Berechnet wird die Differenz der Steuern, nicht ein Satz vom Rückzahlungsbetrag (Beispiel `erstattung_beispiel`).
* **Die Rentenversicherung erstattet nur, wenn alle Renten bei demselben Versicherer zusammen 350 Euro nicht übersteigen (`renten_erstattung_grenze`).**

**Annahmen und Lesarten:** (1) Fiskalvertreter: Das Modell lässt den Fiskalvertreter bis 2027 nur bei EU- oder EWR-Sitz des Versicherers außerhalb Österreichs zu (Dienstleistungsverkehr vorausgesetzt) und ab 2028 immer; kommt ein Fiskalvertreter in Betracht, geht er dem Bevollmächtigten und der Selbstentrichtung des Versicherungsnehmers vor. Der Wortlaut sagt zu einem Fiskalvertreter bei Versicherern außerhalb der EU und des EWR nichts Näheres (Abs 3 nennt nur den Bevollmächtigten). (2) Die Haftung: Das Modell bildet nur ab, wer entrichtet; wer haftet, ist daraus nicht abgeleitet (der Versicherer haftet immer, § 7 Abs 1). (3) Sondervorauszahlung: Division durch 12 mit Abschneiden (das Gesetz sagt nichts zur Rundung). (4) Abweichung bis 2027: Die 1-Prozent-Grenze bezieht sich auf die auf die tatsächlichen Einnahmen entfallende Steuer, ab 2028 die 5-Prozent-Grenze auf die ursprünglich angemeldete und entrichtete Steuer. (5) § 9 Abs 3 zweiter Satz: der Gesamtbetrag aller Renten bei demselben Versicherer (einschließlich der hier erstatteten) muss bis 350 Euro reichen.

**Definitionssätze (ausgewiesen):** `schuldner_immer_vn`, `fiskalvertreter_fassung`, `anmeldung_15`, `vn_erklaerung_frist`, `abweichung_unbeachtlich`, `erstattung_ausgeschlossen`, `erstattung_ohne_rueckzahlung` und `renten_erstattung_grenze` entfalten die Definitionen und prüfen den Wortlaut an Zahlen; die Aussage steckt im Wortlaut des Gesetzes, nicht im Beweis. Die übrigen Sätze (Obergrenzen, Monotonie, Summen, Unterschiede der Fassungen) sind eigene Aussagen über die Rechenregeln.

## Nicht modelliert

* Die Haftungsbescheide, die Stundung, die Fristverschiebung nach § 108 Abs 3 BAO, die Steueraufsicht (§ 10), die Fassung 2028 des § 12; die Verordnung nach § 8 Abs 9 und die Verschiebung des Inkrafttretens (§ 12 Abs 3 Z 36).
* § 7 Abs 4 (Steuer als Teil des Versicherungsentgelts; Anrechnung von Teilzahlungen; Haftung bei nicht gezahlter motorbezogener Steuer): nur als Hinweis. § 7 Abs 3 (Informationspflicht des Versicherers bis 31. März des Folgejahres und seine Haftung bei Verletzung), § 7 Abs 1a bis 2027
  (Voraussetzung des Dienstleistungsverkehrs nach § 5 Z 13 VAG 2016, Eignung des Fiskalvertreters), die Haftung des Bevollmächtigten im Einzelnen.
* § 9 Abs 1: der Antrag auf Erstattung und die Befugnis des Versicherers, den Erstattungsbetrag selbst zu berechnen und abzusetzen (das Modell berechnet nur den Betrag, der auf Antrag erstattet wird).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 9 VersStG 1953 in den Fassungen bis 2027 und ab 2028 (Schuldner, Fiskalvertreter, Fristen, Sondervorauszahlung, Erstattung), VwGH 2012/17/0151, 97/17/0311, 83/17/0162 | `schuldner_immer_vn`, `vn_entrichtet_nur_im_abs3`, `fiskalvertreter_fassung`, `vn_erklaerung_frist`, `abweichung_2028_grosszuegiger`, `erstattung_hoechstens_steuer`, `renten_erstattung_grenze`

namespace AustrianLawLean.VersStG.Steuerschuld

open Grundlagen

/-- Die beiden Fassungen der §§ 7 bis 9. -/
inductive Fassung where
  | bis2027
  | ab2028
  deriving DecidableEq, Repr

/-! ## Steuerschuldner (§ 7) -/

/-- Wer die Steuer entrichtet. -/
inductive Entrichter where
  | versicherer
  | bevollmaechtigter
  | fiskalvertreter
  | versicherungsnehmer
  deriving DecidableEq, Repr

/-- Die Lage des Versicherers. Keine Vorgaben. -/
structure Lage where
  /-- Wohnsitz oder Sitz in einem Mitgliedstaat der EU oder einem Vertragsstaat des EWR. -/
  sitzEuEwr : Bool
  /-- Wohnsitz oder Sitz im Inland. -/
  sitzImInland : Bool
  /-- Bevollmächtigter zur Entgegennahme des Versicherungsentgelts bestellt (ab 2028 mit Wohnsitz im Inland und mit übertragener Steuerentrichtung). -/
  bevollmaechtigter : Bool
  /-- Fiskalvertreter bestellt. -/
  fiskalvertreter : Bool
  /-- Der Versicherer macht von der Befugnis Gebrauch, die Steuer selbst zu berechnen und für Rechnung des Versicherungsnehmers zu entrichten. -/
  versichererRechnetSelbst : Bool
  deriving DecidableEq, Repr

/-- Der Fiskalvertreter kommt in Betracht: bis 2027 (§ 7 Abs 1a) nur bei Sitz in EU oder EWR außerhalb Österreichs (der Dienstleistungsverkehr ist vorausgesetzt), ab 2028 (§ 7 Abs 2) immer (Lesart 1). -/
def fiskalvertreterZulaessig : Fassung → Bool → Bool → Bool
  | .bis2027, sitzEuEwr, sitzImInland => sitzEuEwr && !sitzImInland
  | .ab2028, _, _ => true

/-- § 7: Steuerschuldner ist immer der Versicherungsnehmer. -/
def schuldner : Entrichter := .versicherungsnehmer

/-- § 7 Abs 1 bis 3: wer die Steuer entrichtet (Lesart 1: Fiskalvertreter geht vor). -/
def entrichter (f : Fassung) (l : Lage) : Entrichter :=
  if l.fiskalvertreter && fiskalvertreterZulaessig f l.sitzEuEwr l.sitzImInland then .fiskalvertreter
  else if !l.sitzEuEwr && !l.bevollmaechtigter then (if l.versichererRechnetSelbst then .versicherer else .versicherungsnehmer)
  else if l.bevollmaechtigter then .bevollmaechtigter
  else .versicherer

/-- Befund: Der Steuerschuldner ist der Versicherungsnehmer, nie der Versicherer (VwGH 2012/17/0151: alleiniger Steuerschuldner). -/
theorem schuldner_immer_vn : schuldner = .versicherungsnehmer := rfl

/-- Befund: Der Versicherungsnehmer entrichtet die Steuer nur im Fall des Abs 3: kein Sitz in EU und EWR, kein Bevollmächtigter, kein (zugelassener) Fiskalvertreter und der Versicherer rechnet nicht selbst. -/
theorem vn_entrichtet_nur_im_abs3 (f : Fassung) (l : Lage) (h : entrichter f l = .versicherungsnehmer) :
    l.sitzEuEwr = false ∧ l.bevollmaechtigter = false ∧ l.versichererRechnetSelbst = false := by
  unfold entrichter at h
  cases f <;> cases hs : l.sitzEuEwr <;> cases hb : l.bevollmaechtigter <;> cases hr : l.versichererRechnetSelbst <;>
    cases hf : l.fiskalvertreter <;> cases hi : l.sitzImInland <;> simp [fiskalvertreterZulaessig, hs, hb, hr, hf, hi] at h ⊢

/-- Befund: Die Fassungen unterscheiden sich beim Fiskalvertreter: Versicherer ohne Sitz in EU und EWR mit Fiskalvertreter: bis 2027 zahlt der Versicherungsnehmer, ab 2028 der Fiskalvertreter. -/
theorem fiskalvertreter_fassung :
    entrichter .bis2027 ⟨false, false, false, true, false⟩ = .versicherungsnehmer ∧
    entrichter .ab2028 ⟨false, false, false, true, false⟩ = .fiskalvertreter := by
  decide

/-- Befund: Bis 2026 kann nur ein Versicherer außerhalb Österreichs einen Fiskalvertreter bestellen (§ 7 Abs 1a: Sitz in einem anderen Mitgliedstaat der EU oder des EWR): ein inländischer Versicherer mit
    „Fiskalvertreter“ entrichtet selbst; ab 2028 steht der Fiskalvertreter allen Versicherern offen (§ 7 Abs 2). -/
theorem fiskalvertreter_inland :
    entrichter .bis2027 ⟨true, true, false, true, false⟩ = .versicherer ∧
    entrichter .bis2027 ⟨true, false, false, true, false⟩ = .fiskalvertreter ∧
    entrichter .ab2028 ⟨true, true, false, true, false⟩ = .fiskalvertreter := by
  decide

/-- Beispiele: Inländischer Versicherer zahlt selbst; ausländischer Versicherer in der EU mit Bevollmächtigtem: dieser; ohne Sitz in EU, ohne Bevollmächtigten: der Versicherungsnehmer, es sei denn, der Versicherer rechnet selbst. -/
example :
    entrichter .bis2027 ⟨true, true, false, false, false⟩ = .versicherer ∧
    entrichter .bis2027 ⟨false, false, true, false, false⟩ = .bevollmaechtigter ∧
    entrichter .bis2027 ⟨false, false, false, false, false⟩ = .versicherungsnehmer ∧
    entrichter .bis2027 ⟨false, false, false, false, true⟩ = .versicherer ∧
    entrichter .ab2028 ⟨true, false, false, false, false⟩ = .versicherer := by
  decide

/-! ## Erhebung (§ 8) -/

/-- § 8 Abs 1: der 15. des zweitfolgenden Monats nach dem Anmeldungszeitraum `monat` des Jahres. -/
def anmeldungFaelligkeit (jahr monat : Nat) : Datum :=
  let d := (Datum.mk jahr monat 1).plusMonate 2
  ⟨d.jahr, d.monat, 15⟩

/-- Befund: Die Anmeldung ist am 15. des zweitfolgenden Monats fällig (beide Fassungen): November 2026 am 15. Jänner 2027, Dezember am 15. Februar. -/
theorem anmeldung_15 (jahr monat : Nat) : (anmeldungFaelligkeit jahr monat).tag = 15 := by
  simp [anmeldungFaelligkeit]

/-- Beispiele zur Fälligkeit. -/
example : anmeldungFaelligkeit 2026 11 = ⟨2027, 1, 15⟩ ∧ anmeldungFaelligkeit 2026 12 = ⟨2027, 2, 15⟩ ∧
    anmeldungFaelligkeit 2027 3 = ⟨2027, 5, 15⟩ := by
  decide

/-- Fälligkeit der Steuererklärung des Versicherungsnehmers bei Selbstberechnung (§ 8 Abs 3 bis 2027; Abs 6 ab 2028): bis 2027 der 15. des auf den Zahlungsmonat folgenden Monats, ab 2028 der 30. April des Jahres nach der Zahlung. -/
def vnErklaerungFaelligkeit (f : Fassung) (zahlung : Datum) : Datum :=
  match f with
  | .bis2027 =>
      let d := (Datum.mk zahlung.jahr zahlung.monat 1).plusMonate 1
      ⟨d.jahr, d.monat, 15⟩
  | .ab2028 => ⟨zahlung.jahr + 1, 4, 30⟩

/-- Befund: Die Frist des Versicherungsnehmers: Zahlung am 20. Oktober 2026: bis 2027 am 15. November 2026, nach der Fassung ab 2028 wäre es der 30. April 2027; bei Zahlung am 3. Dezember 2026 nach der Fassung bis 2027 am 15. Jänner 2027 (die Fassung ab 2028 gäbe den 30. April 2027). -/
theorem vn_erklaerung_frist :
    vnErklaerungFaelligkeit .bis2027 ⟨2026, 10, 20⟩ = ⟨2026, 11, 15⟩ ∧
    vnErklaerungFaelligkeit .ab2028 ⟨2026, 10, 20⟩ = ⟨2027, 4, 30⟩ ∧
    vnErklaerungFaelligkeit .bis2027 ⟨2026, 12, 3⟩ = ⟨2027, 1, 15⟩ := by
  decide

/-- Der Unterschied zweier Zahlen. -/
def abstand (a b : Nat) : Nat := if a ≤ b then b - a else a - b

/-- § 8 Abs 1 (bis 2027) und Abs 2 (ab 2028): die Abweichung bleibt unbeachtlich: bis 2027 höchstens 1 Prozent der auf die tatsächlichen Einnahmen entfallenden Steuer (nur für den Säumniszuschlag), ab 2028 höchstens 5 Prozent der ursprünglich angemeldeten und entrichteten Steuer (Lesart 4). Erster Betrag: entrichtete (bis 2027) bzw. berichtigte Steuer (ab 2028); zweiter: tatsächliche (bis 2027) bzw. ursprünglich angemeldete Steuer (ab 2028). -/
def abweichungUnbeachtlich (f : Fassung) (a b : Nat) : Bool :=
  match f with
  | .bis2027 => decide (abstand a b * 100 ≤ b)
  | .ab2028 => decide (abstand a b * 100 ≤ 5 * b)

/-- Befund: 3 Prozent Abweichung: bis 2027 beachtlich, ab 2028 unbeachtlich; bei 5 Prozent genau und bei 6 Prozent. -/
theorem abweichung_unbeachtlich :
    abweichungUnbeachtlich .bis2027 10300 10000 = false ∧ abweichungUnbeachtlich .ab2028 10300 10000 = true ∧
    abweichungUnbeachtlich .ab2028 10500 10000 = true ∧ abweichungUnbeachtlich .ab2028 10600 10000 = false ∧
    abweichungUnbeachtlich .bis2027 10100 10000 = true ∧ abweichungUnbeachtlich .bis2027 10101 10000 = false := by
  decide

/-- Grenze von 5 Prozent, auch nach unten (die berichtigte Steuer liegt unter der angemeldeten). -/
example : abweichungUnbeachtlich .ab2028 10501 10000 = false ∧ abweichungUnbeachtlich .ab2028 9500 10000 = true
    ∧ abweichungUnbeachtlich .ab2028 9499 10000 = false := by decide

/-- Befund: Ab 2028 gilt die Schwelle für kleine Abweichungen großzügiger als bis 2027: was bis 2027 unbeachtlich ist, ist es (bei gleichem Bezug) auch ab 2028. -/
theorem abweichung_2028_grosszuegiger (a b : Nat) (h : abweichungUnbeachtlich .bis2027 a b = true) :
    abweichungUnbeachtlich .ab2028 a b = true := by
  simp only [abweichungUnbeachtlich, decide_eq_true_eq] at h ⊢
  omega

/-- § 8 Abs 1a (bis 2027) und Abs 3 (ab 2028): die Sondervorauszahlung: ein Zwölftel der Steuer der letzten zwölf Anmeldungszeiträume (abgeschnitten, Lesart 3). -/
def sondervorauszahlung (letzte12 : List Nat) : Nat := letzte12.sum / 12

/-- Befund: Die Sondervorauszahlung ist ein Zwölftel der Summe (nach unten gerundet; zwölf Zwölftel erreichen die Summe höchstens knapp nicht). -/
theorem sondervorauszahlung_zwoelftel (xs : List Nat) :
    12 * sondervorauszahlung xs ≤ xs.sum ∧ xs.sum < 12 * sondervorauszahlung xs + 12 := by
  unfold sondervorauszahlung
  omega

/-- Beispiel: zwölf Monate zu je 1 000 Euro: Sondervorauszahlung 1 000 Euro. -/
example : sondervorauszahlung (List.replicate 12 100000) = 100000 := by decide

/-! ## Erstattung (§ 9) -/

/-- § 9 Abs 1: die Erstattung: Steuer auf das ursprüngliche Entgelt minus Steuer auf das nach der Rückzahlung verbleibende, wenn erstattungsfähig. -/
def erstattung (entgeltCent zurueckCent satzBp : Nat) (praemienreserve praemienrueckgewaehr : Bool) : Nat :=
  if praemienreserve || praemienrueckgewaehr then 0
  else Steuersatz.steuerCent entgeltCent satzBp - Steuersatz.steuerCent (entgeltCent - min zurueckCent entgeltCent) satzBp

/-- § 9 Abs 3: Rentenversicherung: Erstattung der Steuer, wenn der Versicherungsnehmer über 60 Jahre alt, erwerbsunfähig oder nicht nur vorübergehend verhindert ist, seinen Lebensunterhalt durch eigenen Erwerb zu bestreiten (Parameter `ueber60OderErwerbsunfaehig` fasst die drei Fälle zusammen), und der Gesamtbetrag der Jahresrenten bei demselben Versicherer (einschließlich dieser) 350 Euro nicht übersteigt (Lesart 5). -/
def rentenErstattung (ueber60OderErwerbsunfaehig : Bool) (gesamtJahresrenteCent : Nat) : Bool :=
  ueber60OderErwerbsunfaehig && decide (gesamtJahresrenteCent ≤ 35000)

/-- Befund: Erstattet wird höchstens die ursprünglich gezahlte Steuer. -/
theorem erstattung_hoechstens_steuer (e z s : Nat) (a b : Bool) :
    erstattung e z s a b ≤ Steuersatz.steuerCent e s := by
  unfold erstattung
  split <;> omega

/-- Befund: Bei Prämienreserve oder ausdrücklich versicherter Prämienrückgewähr wird nichts erstattet. -/
theorem erstattung_ausgeschlossen (e z s : Nat) :
    erstattung e z s true false = 0 ∧ erstattung e z s false true = 0 ∧ erstattung e z s true true = 0 := by
  simp [erstattung]

/-- Befund: Ohne Rückzahlung keine Erstattung. -/
theorem erstattung_ohne_rueckzahlung (e s : Nat) : erstattung e 0 s false false = 0 := by
  simp [erstattung]

/-- Beispiel (Differenz der Steuern, nicht Satz auf den Rückzahlungsbetrag): Entgelt 1 000,05 Euro, zurückgezahlt 500,03 Euro, 11 Prozent: Steuer 110,0055 gleich 110,01 Euro; verbleibend 500,02 Euro: 55,0022 gleich 55,00 Euro; erstattet 55,01 Euro (11 Prozent von 500,03 Euro wären 55,0033 gleich 55,00 Euro). -/
theorem erstattung_beispiel :
    erstattung 100005 50003 1100 false false = 5501 ∧ Steuersatz.steuerCent 50003 1100 = 5500 := by
  decide

/-- Befund: Die Rente: bis 350 Euro insgesamt erstattet, darüber nicht; und nicht bei Versicherungsnehmer unter 60 ohne Erwerbsunfähigkeit. -/
theorem renten_erstattung_grenze :
    rentenErstattung true 35000 = true ∧ rentenErstattung true 35001 = false ∧ rentenErstattung false 10000 = false := by
  decide

end AustrianLawLean.VersStG.Steuerschuld
