import AustrianLawLean.AUeG.Entgelt

/-!
# Vertragliche Vereinbarungen und Dienstzettel (§ 11 AÜG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Arbeitskräfteüberlassungsgesetz (AÜG)
§ 11 (`NOR40260828`). Gegenstück im allgemeinen Arbeitsrecht: Dienstzettel nach § 2 AVRAG in
`AngG.Arbeitsvertrag`.

Zitate:
* **§ 11 Abs 1 Satz 1 AÜG:** „Der Überlasser darf eine Arbeitskraft an einen Dritten nur nach
  Abschluss einer ausdrücklichen Vereinbarung überlassen, die unabhängig von der einzelnen
  Überlassung insbesondere folgende Bedingungen zwingend festzulegen hat: 1. Namen, Sitz und
  Anschrift des Überlassers; 2. Namen und Anschrift der Arbeitskraft; 3. Beginn des
  Vertragsverhältnisses; 4. bei Vertragsverhältnissen auf bestimmte Zeit das Ende des
  Vertragsverhältnisses und die Gründe für die Befristung; 5. Dauer der Kündigungsfrist,
  Kündigungstermin, Hinweis auf das einzuhaltende Kündigungsverfahren; 6. Bundesländer oder Staaten,
  in denen die überlassene Arbeitskraft beschäftigt werden soll; 7. allfällige Einstufung in ein
  generelles Schema; 8. vorgesehene Verwendung, voraussichtliche Art der Arbeitsleistung mit kurzer
  Beschreibung; 9. Anfangsbezug (Grundgehalt oder -lohn, weitere Entgeltbestandteile wie z. B.
  Sonderzahlungen, Vergütung von Überstunden), Fälligkeit und Art der Auszahlung des Entgelts; 10.
  Ausmaß des jährlichen Erholungsurlaubes; 11. vereinbarte tägliche oder wöchentliche Normalarbeitszeit,
  gegebenenfalls Angaben zu den Bedingungen für die Änderung von Schichtplänen; 12. Bezeichnung der
  auf das Vertragsverhältnis allenfalls anzuwendenden Normen der kollektiven Rechtsgestaltung
  (Kollektivvertrag, Betriebsvereinbarung) und Hinweis auf den Raum im Betrieb, in dem diese zur
  Einsichtnahme aufliegen; 13. Namen und Anschrift des Trägers der Sozialversicherung und der
  Betrieblichen Vorsorgekasse (BV-Kasse) des Arbeitnehmers oder für Arbeitnehmer, die dem BUAG
  unterliegen, Anschrift der Bauarbeiter-Urlaubs- und Abfertigungskasse; 14. Dauer und Bedingungen
  einer vereinbarten Probezeit; 15. gegebenenfalls den Anspruch auf eine vom Arbeitgeber
  bereitgestellte Fortbildung.“
* **§ 11 Abs 2 AÜG:** „Verboten sind insbesondere Vereinbarungen und Bedingungen, welche 1. den
  Anspruch auf Entgelt auf die Dauer der Beschäftigung im Betrieb des Beschäftigers einschränken; 2.
  die Arbeitszeit wesentlich unter dem Durchschnitt des zu erwartenden Beschäftigungsausmaßes
  festsetzen oder ein geringeres Ausmaß der Arbeitszeit für überlassungsfreie Zeiten festlegen; 3.
  bei vereinbarter Teilzeitbeschäftigung dem Arbeitgeber das Recht zur Anordnung von regelmäßiger
  Mehrarbeit einräumen; 4. das Vertragsverhältnis ohne sachliche Rechtfertigung befristen; 5. die
  Verfalls- oder Verjährungsvorschriften verkürzen; 6. die überlassene Arbeitskraft für die Zeit nach
  dem Ende des Vertragsverhältnisses zum Überlasser, insbesondere durch Konventionalstrafen,
  Reugelder oder Einstellungsverbote, in ihrer Erwerbstätigkeit beschränken; 7. die überlassene
  Arbeitskraft zur Zahlung eines Entgelts im Gegenzug zur Überlassung oder in dem Fall, dass eine
  überlassene Arbeitskraft nach Beendigung der Überlassung mit dem ehemaligen Beschäftiger ein
  Arbeitsverhältnis eingeht, verpflichten; 8. entgegen § 10 Abs. 6 den Zugang der überlassenen
  Arbeitskraft zu den Wohlfahrtseinrichtungen oder -maßnahmen des Beschäftigerbetriebes
  beschränken.“
* **§ 11 Abs 4 AÜG:** „Über die Vereinbarung ist der Arbeitskraft unverzüglich nach Beginn des
  Vertragsverhältnisses ein Dienstzettel auszustellen, der die in Abs. 1 genannten Angaben enthalten
  muss.“
* **§ 11 Abs 5 Satz 1 und 2 AÜG:** „Verweigert der Überlasser die Ausstellung des Dienstzettels, ist
  die Arbeitskraft nicht verpflichtet, der Überlassung Folge zu leisten. Ein Dienstzettel ist dann
  nicht auszustellen, wenn eine schriftliche Vereinbarung ausgehändigt wurde, die alle genannten
  Angaben enthält.“
* **§ 11 Abs 6 AÜG:** „Hat die Arbeitskraft die Tätigkeit im Ausland zu verrichten, so hat der vor
  ihrer Abreise auszuhändigende Dienstzettel oder die schriftliche Vereinbarung zusätzlich folgende
  Angaben zu enthalten: 1. den Staat, den Ort und die voraussichtliche Dauer der Auslandstätigkeit, 2.
  die Währung, in der das Entgelt auszuzahlen ist, 3. eine allfällige zusätzliche Vergütung für die
  Auslandstätigkeit einschließlich eines höheren Mindestentgelts nach den lohnrechtlichen
  Bestimmungen des Staates der Auslandstätigkeit, 4. allfällige Bedingungen für die Rückführung nach
  Österreich, 5. allfälliger Aufwandersatz nach anwendbaren österreichischen Bestimmungen und nach den
  Bestimmungen des Staates der Auslandstätigkeit, 6. einen Hinweis auf die Website des Staates der
  Auslandstätigkeit […]“ (Richtlinie 2014/67/EU, im Wortlaut gekürzt).
* **§ 11 Abs 7 AÜG:** „Die Angaben gemäß Abs. 1 Z 5, 6, 9 (ausgenommen die Angaben zum Grundgehalt
  oder -lohn), 10, 11, 14, 15 und Abs. 6 Z 2 und 3 können auch durch Verweisung auf die für das
  Arbeitsverhältnis geltenden Bestimmungen in Gesetzen oder in Normen der kollektiven Rechtsgestaltung
  oder in betriebsüblich angewendeten Reiserichtlinien erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "AÜG §11" --gericht Justiz` am 4. Dezember 2026 (13 Treffer, die ersten
zehn gesehen).
* **RS0051721** (OGH, `ECLI:AT:OGH0002:1991:RS0051721`): Zweck von Abs 2 Z 4 sei es „insbesondere, zum
  Schutz der Arbeitskraft zu verhindern, daß das wirtschaftliche Risiko des Überlassers auf die
  Arbeitskraft abgewälzt wird.“ Ob eine sachliche Rechtfertigung vorliegt, ist hier ein Parameter.
* **RS0029094** (OGH, `ECLI:AT:OGH0002:1991:RS0029094`): Die Vereinbarung einer kurzfristigen Probezeit
  sei „nach den allgemeinen arbeitsrechtlichen Regeln“ auch bei der Arbeitskräfteüberlassung zulässig
  (Probezeit ist nicht Befristung im Sinn der Z 4). Das Modell behandelt die Probezeit nur als
  Pflichtangabe nach Z 14.
* **RS0050704** (OGH, `ECLI:AT:OGH0002:1993:RS0050704`): Z 5 bedeute, dass die gesetzlichen Verfalls- und
  Verjährungsvorschriften ungeschmälert bleiben, sofern nicht normativ anzuwendende Kollektivverträge
  kürzere Fristen vorsehen. Das Modell nimmt `Klauseln.kuerztVerfall` als Tatsachenparameter.

## Befunde

* **Pflichtangaben mit Bedingungen (`befristung_nur_bei_befristet`):** Von den 15 Pflichtangaben des
  Abs 1 sind Z 4 (Ende und Gründe der Befristung), Z 14 (Probezeit) und Z 15 (Fortbildung) nur
  erforderlich, wenn es sie gibt. Fehlt sonst nichts, ist die Liste der fehlenden Angaben leer.
* **Mehr Angaben, weniger Mängel (`mehr_angaben_weniger_maengel`).**
* **Grundgehalt nie bloß durch Verweis (`grundgehalt_nie_durch_verweis`):** Die Verweisung auf
  Gesetze oder Kollektivverträge nach Abs 7 ist für das Grundgehalt oder -lohn (Z 9) ausgeschlossen,
  für Kündigungsfrist, Bundesländer, weitere Entgeltbestandteile, Urlaub, Arbeitszeit, Probezeit und
  Fortbildung erlaubt.
* **Dienstzettel und Folgepflicht (`keine_folgepflicht_bei_verweigerung`):** Verweigert der Überlasser
  Dienstzettel und schriftliche Vereinbarung mit allen Angaben, muss die Arbeitskraft der Überlassung
  nicht Folge leisten (Abs 5). Dass sie bei bloßer Verspätung ohne Verweigerung folgen muss, sagt das
  Gesetz nicht; das Modell nennt das `nichtGeregelt`.
* **Z 8 hängt an § 10 Abs 6 (`z8_verboten_nur_ohne_sachlichen_grund`):** Beschränkt eine Klausel den
  Zugang zu den Wohlfahrtseinrichtungen, ist sie nur verboten, wenn die Ungleichbehandlung nicht
  sachlich gerechtfertigt ist (Verknüpfung mit `Entgelt.zugangsbeschraenkungZulaessig`).

## Nicht modelliert

* Inhalt der Angaben, Zulässigkeit einer Befristung im Einzelfall (sachliche Rechtfertigung ist
  Parameter), „wesentlich unter dem Durchschnitt“ (Z 2), Konventionalstrafe nach Abs 3 (nur als
  Bool-Parameter), Änderungsmitteilung nach Abs 5 Satz 3 und Abs 8, Stempel- und Rechtsgebühren,
  Rechtsfolgen verbotener Klauseln (Nichtigkeit, Teilnichtigkeit), Abs 6 Z 6 im Wortlaut.
* Rechtsfolgen fehlender Angaben (Verwaltungsstrafe nach § 22 AÜG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AUeG.Vereinbarung

/-- Umstände, von denen abhängt, welche Pflichtangaben nach § 11 Abs 1 AÜG erforderlich sind. -/
structure Kontext where
  /-- Z 4: Das Vertragsverhältnis ist auf bestimmte Zeit geschlossen. -/
  befristet : Bool := false
  /-- Z 14: Eine Probezeit ist vereinbart. -/
  probezeitVereinbart : Bool := false
  /-- Z 15: Es besteht ein Anspruch auf vom Arbeitgeber bereitgestellte Fortbildung. -/
  fortbildungsanspruch : Bool := false
  deriving DecidableEq, Repr

/-- Ist die Pflichtangabe mit der Ziffer `z` (1 bis 15) in § 11 Abs 1 AÜG erforderlich? Z 4, Z 14 und
    Z 15 nur, wenn es Befristung, Probezeit bzw. Fortbildungsanspruch gibt. -/
def erforderlich (k : Kontext) (z : Nat) : Bool :=
  if z = 4 then k.befristet
  else if z = 14 then k.probezeitVereinbart
  else if z = 15 then k.fortbildungsanspruch
  else decide (1 ≤ z ∧ z ≤ 15)

/-- Die fehlenden Pflichtangaben (Ziffern aus § 11 Abs 1 AÜG), wenn `enthalten z` sagt, ob der Dienstzettel
    (die Vereinbarung) die Angabe zur Ziffer `z` enthält. -/
def fehlende (k : Kontext) (enthalten : Nat → Bool) : List Nat :=
  (List.range' 1 15).filter fun z => erforderlich k z && !enthalten z

/-- Satz: Enthält der Dienstzettel mehr Angaben, fehlt nie mehr. -/
theorem mehr_angaben_weniger_maengel (k : Kontext) (e e' : Nat → Bool) (h : ∀ z, e z = true → e' z = true)
    (z : Nat) (hz : z ∈ fehlende k e') : z ∈ fehlende k e := by
  simp only [fehlende, List.mem_filter, Bool.and_eq_true, Bool.not_eq_true'] at hz ⊢
  refine ⟨hz.1, hz.2.1, ?_⟩
  cases he : e z with
  | false => rfl
  | true => have := h z he; rw [hz.2.2] at this; cases this

/-- Satz zu Z 4: Ist das Vertragsverhältnis nicht befristet, fehlt nie die Angabe zur Befristung. -/
theorem befristung_nur_bei_befristet (k : Kontext) (e : Nat → Bool) (h : k.befristet = false) :
    4 ∉ fehlende k e := by
  simp [fehlende, erforderlich, h, List.range']

/-- Nicht-Leerheit: Ein Dienstzettel mit allen Angaben außer Z 9 und Z 14 (Probezeit vereinbart): es
    fehlen genau 9 und 14; ohne vereinbarte Probezeit fehlt nur 9; mit allen Angaben fehlt nichts. -/
example :
    fehlende { probezeitVereinbart := true } (fun z => z != 9 && z != 14) = [9, 14] ∧
    fehlende {} (fun z => z != 9 && z != 14) = [9] ∧
    fehlende { befristet := true, probezeitVereinbart := true, fortbildungsanspruch := true }
      (fun _ => true) = [] := by decide

/-- § 11 Abs 6 AÜG: Die Ziffern der zusätzlichen Auslandsangaben (1 bis 6), die fehlen. -/
def fehlendeAuslandsangaben (auslandstaetigkeit : Bool) (enthalten : Nat → Bool) : List Nat :=
  if auslandstaetigkeit then (List.range' 1 6).filter fun z => !enthalten z else []

/-- Nicht-Leerheit: Bei Auslandstätigkeit fehlt zum Beispiel Z 4; im Inland nie etwas. -/
example :
    fehlendeAuslandsangaben true (fun z => z != 4) = [4] ∧
    fehlendeAuslandsangaben false (fun _ => false) = [] := by decide

/-- § 11 Abs 7 AÜG: Darf die Angabe zu Z `z` durch Verweisung auf Gesetze, Kollektivverträge oder
    Reiserichtlinien erfolgen? Zulässig für Z 5, 6, 10, 11, 14, 15 und für Z 9 mit Ausnahme des
    Grundgehalts oder -lohns (`betrifftGrundgehalt`); für die Auslandsangaben Z 2 und 3 des Abs 6
    gilt Entsprechendes (hier nicht erfasst). -/
def verweisungZulaessig (z : Nat) (betrifftGrundgehalt : Bool) : Bool :=
  z == 5 || z == 6 || z == 10 || z == 11 || z == 14 || z == 15 || (z == 9 && !betrifftGrundgehalt)

/-- Satz zu Abs 7: Das Grundgehalt oder -lohn kann nie bloß durch Verweisung angegeben werden. -/
theorem grundgehalt_nie_durch_verweis : verweisungZulaessig 9 true = false := by decide

/-- Nicht-Leerheit: Verweis erlaubt für Z 10 und die weiteren Entgeltbestandteile, nicht für Z 1. -/
example :
    verweisungZulaessig 10 false = true ∧ verweisungZulaessig 9 false = true ∧
    verweisungZulaessig 1 false = false := by decide

/-- Vertragsklauseln, die § 11 Abs 2 AÜG betreffen (Tatsachenparameter, jeweils `true`, wenn die
    Klausel im Vertrag steht). -/
structure Klauseln where
  /-- Z 1: Entgelt nur für die Dauer der Beschäftigung im Beschäftigerbetrieb. -/
  entgeltNurBeiBeschaeftigung : Bool := false
  /-- Z 2: Arbeitszeit wesentlich unter dem erwarteten Beschäftigungsausmaß oder geringeres Ausmaß
      für überlassungsfreie Zeiten. -/
  arbeitszeitZuNiedrig : Bool := false
  /-- Z 3: Teilzeit mit Recht zur Anordnung regelmäßiger Mehrarbeit. -/
  regelmaessigeMehrarbeitBeiTeilzeit : Bool := false
  /-- Z 4: Befristung (Parameter `sachlichGerechtfertigt` im Aufruf). -/
  befristet : Bool := false
  /-- Z 5: Verfalls- oder Verjährungsvorschriften verkürzt. -/
  kuerztVerfall : Bool := false
  /-- Z 6: Beschränkung der Erwerbstätigkeit nach Vertragsende (Konventionalstrafe, Reugeld,
      Einstellungsverbot). -/
  beschraenktErwerbNachEnde : Bool := false
  /-- Z 7: Zahlung der Arbeitskraft für die Überlassung oder die Übernahme durch den Beschäftiger. -/
  arbeitskraftZahlt : Bool := false
  /-- Z 8: Beschränkung des Zugangs zu Wohlfahrtseinrichtungen (Parameter im Aufruf). -/
  beschraenktWohlfahrt : Bool := false
  deriving DecidableEq, Repr

/-- Die Ziffern des § 11 Abs 2 AÜG, gegen die die Klauseln verstoßen. Z 4 nur ohne sachliche
    Rechtfertigung der Befristung, Z 8 nur, wenn die Beschränkung nach § 10 Abs 6 nicht gerechtfertigt
    ist. -/
def verboteneZiffern (k : Klauseln) (befristungSachlich wohlfahrtSachlich : Bool) : List Nat :=
  (if k.entgeltNurBeiBeschaeftigung then [1] else []) ++
  (if k.arbeitszeitZuNiedrig then [2] else []) ++
  (if k.regelmaessigeMehrarbeitBeiTeilzeit then [3] else []) ++
  (if k.befristet && !befristungSachlich then [4] else []) ++
  (if k.kuerztVerfall then [5] else []) ++
  (if k.beschraenktErwerbNachEnde then [6] else []) ++
  (if k.arbeitskraftZahlt then [7] else []) ++
  (if k.beschraenktWohlfahrt && !Entgelt.zugangsbeschraenkungZulaessig wohlfahrtSachlich then [8]
   else [])

/-- Satz zu Z 4: Eine sachlich gerechtfertigte Befristung ist nicht verboten, eine ohne sachliche
    Rechtfertigung schon. -/
theorem befristung_verboten_nur_ohne_sachlichen_grund (k : Klauseln) (w : Bool) :
    4 ∈ verboteneZiffern k false w ↔ k.befristet = true := by
  cases hb : k.befristet <;> simp [verboteneZiffern, hb]

/-- Satz zu Z 8: Die Beschränkung des Zugangs ist nur ohne sachlichen Grund verboten
    (Verknüpfung mit § 10 Abs 6). -/
theorem z8_verboten_nur_ohne_sachlichen_grund (k : Klauseln) (b : Bool) :
    8 ∈ verboteneZiffern k b false ↔ k.beschraenktWohlfahrt = true := by
  cases hb : k.beschraenktWohlfahrt <;> simp [verboteneZiffern, hb, Entgelt.zugangsbeschraenkungZulaessig]

/-- Nicht-Leerheit: Ein Vertrag mit unbegründeter Befristung und verkürzter Verjährung verstößt
    gegen Z 4 und Z 5; mit sachlichem Grund nur gegen Z 5; ohne Klauseln gegen nichts; mit
    Wohlfahrtsbeschränkung ohne Rechtfertigung gegen Z 8, mit Rechtfertigung nicht. -/
example :
    verboteneZiffern { befristet := true, kuerztVerfall := true } false false = [4, 5] ∧
    verboteneZiffern { befristet := true, kuerztVerfall := true } true false = [5] ∧
    verboteneZiffern {} false false = [] ∧
    verboteneZiffern { beschraenktWohlfahrt := true } false false = [8] ∧
    verboteneZiffern { beschraenktWohlfahrt := true } false true = [] := by decide

/-- Wie sich die Arbeitskraft bei fehlendem Dienstzettel verhalten muss (§ 11 Abs 4 und 5 AÜG). -/
inductive Folgepflicht where
  /-- Dienstzettel oder vollständige schriftliche Vereinbarung ausgehändigt: Die Arbeitskraft muss
      der Überlassung Folge leisten, soweit sonst nichts entgegensteht. -/
  | verpflichtet
  /-- Der Überlasser verweigert den Dienstzettel: Die Arbeitskraft ist nicht verpflichtet,
      der Überlassung Folge zu leisten (Abs 5 Satz 1). -/
  | nichtVerpflichtet
  /-- Dienstzettel nicht ausgestellt, aber auch nicht verweigert: Das sagt das Gesetz nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 11 Abs 4 und 5 AÜG: Folgepflicht der Arbeitskraft. Ein Dienstzettel ist nicht auszustellen, wenn
    eine schriftliche Vereinbarung mit allen Angaben ausgehändigt wurde. -/
def folgepflicht (dienstzettelAusgestellt vereinbarungVollstaendigAusgehaendigt verweigert : Bool) :
    Folgepflicht :=
  if dienstzettelAusgestellt || vereinbarungVollstaendigAusgehaendigt then .verpflichtet
  else if verweigert then .nichtVerpflichtet
  else .nichtGeregelt

/-- Satz zu Abs 5: Bei Verweigerung ohne Dienstzettel und ohne vollständige Vereinbarung besteht keine
    Folgepflicht. -/
theorem keine_folgepflicht_bei_verweigerung :
    folgepflicht false false true = .nichtVerpflichtet := by decide

/-- Nicht-Leerheit: Alle drei Ausgänge werden erreicht. -/
example :
    folgepflicht true false false = .verpflichtet ∧
    folgepflicht false true true = .verpflichtet ∧
    folgepflicht false false true = .nichtVerpflichtet ∧
    folgepflicht false false false = .nichtGeregelt := by decide

/-- Satz: Mit Dienstzettel gibt es nie die Ausnahme von der Folgepflicht. -/
theorem mit_dienstzettel_folgepflicht (v w : Bool) : folgepflicht true v w = .verpflichtet := by
  simp [folgepflicht]

end AustrianLawLean.AUeG.Vereinbarung
