import AustrianLawLean.NoVAG.Tarif
import AustrianLawLean.UStG.Steuersatz

/-!
# NoVA: Vorgänge, Schuldner, Befreiungen und Vergütung (§§ 1 bis 5, § 6 Abs 9 NoVAG)

Fassung: RIS, geltende Fassung vom 5. Dezember 2026, CC BY 4.0. NoVAG § 1 (`NOR40273764`), § 3 (`NOR40273766`; ab 1. Jänner 2027 `NOR40281985`, BGBl. I Nr. 104/2026), § 4
(`NOR40273767`), § 5 (`NOR40273768`), § 6 (`NOR40279854`), § 15 (`NOR40281986`, ab 1. Jänner 2027).

Zitate:
* **§ 1 Z 1 NoVAG:** „Der Normverbrauchsabgabe unterliegen die folgenden Vorgänge: 1. Die Lieferung
  von bisher im Inland nicht zum Verkehr zugelassenen Kraftfahrzeugen, die ein Unternehmer (§ 2
  UStG 1994) im Inland gegen Entgelt im Rahmen seines Unternehmens ausführt, ausgenommen die
  Lieferung an einen anderen Unternehmer zur gewerblichen Weiterveräußerung. 2. Der
  innergemeinschaftliche Erwerb (Art. 1 UStG 1994) von Kraftfahrzeugen, ausgenommen der Erwerb
  durch Unternehmer zur gewerblichen Weiterveräußerung. 3. a) Die erstmalige Zulassung von
  Kraftfahrzeugen zum Verkehr im Inland, sofern die Steuerpflicht nicht bereits nach Z 1 oder Z 2
  eingetreten ist […]“
* **§ 3 Abs 1 Z 1 und Z 2 Satz 1 NoVAG:** „Von der Normverbrauchsabgabe sind befreit 1. Vorgänge in
  Bezug auf Kraftfahrzeuge, die auf Grund ihres Antriebes (insbesondere Elektro oder Wasserstoff)
  einen CO2-Emissionswert von 0 g/km aufweisen. 2. Vorführkraftfahrzeuge von Fahrzeughändlern sowie
  Kraftfahrzeuge, die auf den Fahrzeughändler zugelassen und nicht auf öffentlichen Straßen
  verwendet werden (sogenannte „Tageszulassung“), wenn die Zulassung nicht länger als drei Monate
  dauert.“
* **§ 3 Abs 2 Z 2 Satz 1 NoVAG:** „Von der Normverbrauchsabgabe sind unter der Voraussetzung der
  Bekanntgabe der Fahrzeugidentifizierungsnummer und der Sperre des Fahrzeuges in der
  Genehmigungsdatenbank nach § 30a Kraftfahrgesetz 1967 befreit: […] 2. Vorgänge in Bezug auf
  Kraftfahrzeuge, die von Menschen mit Behinderung zur persönlichen Fortbewegung verwendet werden,
  sofern bescheinigt wird, dass der Mensch mit Behinderung für das Kraftfahrzeug die
  Steuerbefreiung gemäß § 4 Abs. 3 Z 9 Versicherungssteuergesetz 1953, BGBl. Nr. 133/1953, in der
  jeweils geltenden Fassung, in Anspruch nimmt.“
* **§ 3 Abs 3 Satz 1 NoVAG:** „Vorgänge in Bezug auf folgende Kraftfahrzeuge sind von der
  Normverbrauchsabgabe im Wege der Vergütung (§ 12) befreit, wenn die vorwiegende Verwendung (mehr
  als 80%) für den begünstigten Zweck nachgewiesen wird: 1. Begleitfahrzeuge für Sondertransporte 2.
  Fahrschulkraftfahrzeuge 3. Miet-, Taxi- und Gästewagen […]“
* **§ 3 Abs 2 Z 3 und Z 4 lit a, b NoVAG, Fassung ab 1. Jänner 2027 (`NOR40281985`, BGBl. I Nr. 104/2026)**
  (Auszug): „3. Vorgänge in Bezug auf Kraftfahrzeuge, die als Einsatzfahrzeuge zur vorwiegenden Verwendung (mehr als
  80%) – durch eine Gebietskörperschaft im Bereich des öffentlichen Sicherheitsdienstes, des Amtes für
  Betrugsbekämpfung, des Zollamtes Österreich, der Justizwache und des Bundesheeres oder – durch eine Feuerwehr,
  jeweils zur Erfüllung ihrer Aufgaben bestimmt sind, sofern die Zulassung für die jeweilige Organisation bescheinigt
  wird. 4. Für die Inanspruchnahme einer Befreiung gemäß Z 2 oder 3 gilt Folgendes: a) […] muss die Bescheinigung dem
  Unternehmer – in Fällen der Z 2 innerhalb von zwei Wochen, – in Fällen der Z 3 innerhalb von drei Monaten, ab
  Lieferung vorgelegt werden. […] b) In allen übrigen Fällen muss die Bescheinigung – in Fällen der Z 2 innerhalb von
  zwei Wochen, – in Fällen der Z 3 innerhalb von drei Monaten, ab Zulassung dem zuständigen Finanzamt vorgelegt
  werden.“ In Abs 3 entfällt die frühere Z 7 („Einsatzfahrzeuge der Feuerwehren“, Fassung bis 31. Dezember 2026,
  `NOR40273766`); die frühere Z 8 wird Z 7. Inkrafttreten: § 15 Abs 30 (`NOR40281986`, BGBl. I Nr. 104/2026, Art. 1 Z 3): „§ 3 Abs. 2
  und 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2026 tritt mit 1. Jänner 2027 in Kraft.“
* **§ 4 NoVAG:** „Abgabenschuldner ist 1. in den Fällen der Lieferung (§ 1 Z 1 und 4 lit. a), des
  Eigenverbrauchs und der Nutzungsänderung (§ 1 Z 4 lit. b und c) der Unternehmer, der die Lieferung
  ausführt oder einen der sonstigen Tatbestände des § 1 Z 4 lit. b und c setzt, 1a. im Falle des
  innergemeinschaftlichen Erwerbes der Erwerber, 2. im Falle der erstmaligen Zulassung (§ 1 Z 3)
  derjenige, für den das Kraftfahrzeug zugelassen wird. Wird das Kraftfahrzeug für mehrere
  Personen zugelassen, so sind diese Gesamtschuldner (§ 6 Abs. 1 BAO) […]“
* **§ 5 NoVAG:** „(1) Die Abgabe ist in den Fällen der Lieferung (§ 1 Z 1 und 4 lit. a) und in den
  Fällen des innergemeinschaftlichen Erwerbes (§ 1 Z 2) nach dem Entgelt im Sinne des § 4 UStG 1994
  zu bemessen. (2) Die Abgabe ist in allen anderen Fällen (§ 1 Z 3 und 4 lit. b und c) nach dem ohne
  Umsatzsteuerkomponente ermittelten gemeinen Wert des Kraftfahrzeuges zu bemessen. […] (3) Die
  Normverbrauchsabgabe gehört nicht zur Bemessungsgrundlage.“
* **§ 6 Abs 9 NoVAG:** „Wird für ein Fahrzeug nach der Lieferung durch den Fahrzeughändler oder der
  erstmaligen Zulassung beim unmittelbar folgenden umsatzsteuerpflichtigen Rechtsgeschäft über das
  Kraftfahrzeug die Normverbrauchsabgabe für die Berechnung des Entgelts einbezogen, dann ist dem
  Erwerber des Fahrzeuges ein Betrag von 16,67% der Normverbrauchsabgabe zu vergüten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NoVAG 1991 §6" --gericht Vwgh` (14 Treffer, zehn gesichtet). Zu § 6 Abs 9
(bis BGBl. I Nr. 26/2025: Abs 7) steht im Wortlaut der Rechtssätze zu VwGH Ro 2024/15/0031
(18. Dezember 2025; `ECLI:AT:VWGH:2025:RO2024150031.J01` bis `.J11`, gleich VwGH Ro 2025/15/0026 vom
20. Mai 2026): „Bei der Lieferung von Neufahrzeugen werden NoVA und Umsatzsteuer nebeneinander auf
Basis des Nettoentgeltes bemessen.“ (`ECLI:AT:VWGH:2025:RO2024150031.J03`); „Erwerber ist daher
jemand, der die Verfügungsmacht über ein Fahrzeug erlangt.“ (`ECLI:AT:VWGH:2025:RO2024150031.J01`);
nach `.J10` hatte der Gesetzgeber nicht den Leasingnehmer als Erwerber vor Augen (Wortlaut: „spricht
dafür“). Das Modell übernimmt den ersten Satz (NoVA ist nicht Teil der Umsatzsteuer-Bemessung bei der
Lieferung des Händlers, `nova_nicht_in_ust`); der Erwerberbegriff ist als Eingabe `erwerberIstBerechtigt`
modelliert (Anwendung: der Aufrufer entscheidet, ob der Erwerber die Verfügungsmacht erlangt hat).

## Befunde

* **Elektro ist nie steuerpflichtig (`elektro_nie_steuerpflichtig`):** Ein Fahrzeug mit CO2-Wert 0 g/km
  ist nach § 3 Abs 1 Z 1 befreit, ganz gleich, welche Befreiungen sonst vorliegen oder welches Jahr
  gilt. Umgekehrt (`steuerpflichtig_nur_mit_co2`) ist jedes steuerpflichtige Fahrzeug mit einem
  CO2-Wert über null oder ohne CO2-Wert zu besteuern.
* **Die Vergütung ist höchstens ein Fünftel (`verguetung_unter_einem_fuenftel`):** 16,67 % der NoVA
  an den Erwerber (den Zwischenhändler); der Satz beweist nur `5 * verguetung nova ≤ nova`. Nach dem
  Rechtssatz `.J10` beseitigen 16,67 % die Mehrbelastung durch die Einbeziehung der NoVA in die
  Bemessung der Umsatzsteuer vollständig, wenn die Vergütung dem Leasinggeber gewährt wird und dieser
  die Umsatzsteuer unter Einbeziehung der verbleibenden NoVA bemisst (20 % wären nur beim Leasingnehmer
  nötig); der Zweck laut Rechtssatz `.J03` ist, dass „es wirtschaftlich zu keiner Mehrbelastung des
  Abnehmers kommt“. Ob die Mehrbelastung im Einzelfall wegfällt, rechnet das Modell nicht.
* **Einsatzfahrzeuge der Feuerwehr: ab 2027 befreit statt vergütet (`feuerwehr_ab_2027_nie_im_wege_der_verguetung`,
  `feuerwehr_vor_2027_nie_direkt_befreit`):** Bis 31. Dezember 2026 gehörten sie zu Abs 3 (Z 7): Bei Verwendung zu
  mehr als 80 % für den Einsatz zahlte man und bekam die NoVA im Wege der Vergütung (§ 12) zurück. Ab 1. Jänner 2027
  sind sie nach Abs 2 Z 3 befreit, wenn die Zulassung für die Feuerwehr bescheinigt wird (Z 4: drei Monate); die
  Vergütung gibt es für sie nicht mehr. Die Gebietskörperschaften der Z 3 erster Gedankenstrich sind nicht
  modelliert. Beispiele und Vorher/Nachher in `Aenderungen.lean` (Änderungstest 14).
* **Bei der Lieferung des Händlers bemisst sich die Umsatzsteuer vom Nettoentgelt ohne NoVA
  (`nova_nicht_in_ust`)** (§ 5 Abs 3; VwGH Ro 2024/15/0031 `.J03`).

**Annahme:** Welches Entgelt die Bemessungsgrundlage ist, steht als Eingabe in `Fahrzeug`
(Cent, ohne NoVA und ohne Umsatzsteuer). Das Jahr des Vorgangs (`Sachverhalt.vorgangJahr`, maßgeblich für die Fassung
des § 3 Abs 2 und 3) ist nicht das Jahr der Werte (`ergebnis`, erster Parameter): Wer die Werte 2026 anwendet
(Altwerte, § 6 Abs 7), kann den Vorgang 2027 setzen. Ein Vorgang gilt nach der Fassung ab 1. Jänner 2027, wenn er in
einem Jahr ab 2027 liegt (Jahresgenauigkeit, weil Stichtag der 1. Jänner ist). Gemeint ist das Jahr, in dem die
Steuerschuld entsteht (§ 7 Abs 1: bei der Lieferung mit Ablauf des Kalendermonats der Lieferung, beim innergemeinschaftlichen
Erwerb am Tag des Erwerbs, bei der Zulassung am Tag der Zulassung), nicht das Jahr des Kaufvertrags. § 15 Abs 30
enthält keine Übergangsbestimmung („tritt mit 1. Jänner 2027 in Kraft“, nicht „auf Vorgänge nach“); dass für einen Vorgang
2026 die alte Fassung bleibt (auch bei einem Antrag auf Vergütung erst 2027), ist eine Annahme.

## Nicht modelliert

* § 3 Abs 1 Z 2 Satz 2: Wird die Tageszulassung von drei Monaten überschritten, entsteht die Steuerpflicht
  „mit dem Tag der Überschreitung“; das Modell kennt nur die Dauer in Monaten.
* § 1 Z 3 lit b und Z 4 (Weiterlieferung befreit gewesener Fahrzeuge, Eigenverbrauch, Wegfall der
  Befreiung), § 3 Abs 2 Z 1 und Z 3 erster Gedankenstrich (Ausfuhr, Einsatzfahrzeuge von Gebietskörperschaften),
  Abs 4 (Diplomaten), die Voraussetzung der Bekanntgabe der Fahrzeugidentifizierungsnummer und der Sperre in der
  Genehmigungsdatenbank (Abs 2 Einleitung), das Verfahren der Bescheinigung nach § 3 Abs 2 Z 4 (Fristen, Übergang der
  Steuerschuld, Verordnungsermächtigung: das Modell kennt nur „rechtzeitig vorgelegt“), die Befreiung bei
  Lieferung zu Finanzierungszwecken, §§ 7 bis 16 (Entstehen der Steuerschuld, Fälligkeit, Vergütung nach §§ 12 ff,
  Leasing nach Anlage 1), § 4 Gesamtschuld bei mehreren Zulassungsbesitzern.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NoVAG.Abgabe

open AustrianLawLean.NoVAG.Tarif

/-- Die steuerbaren Vorgänge nach § 1 Z 1 bis 3. -/
inductive Vorgang where
  /-- § 1 Z 1: Lieferung eines bisher im Inland nicht zugelassenen Fahrzeugs durch einen
      Unternehmer. -/
  | lieferung
  /-- § 1 Z 2: innergemeinschaftlicher Erwerb. -/
  | innergemeinschaftlicherErwerb
  /-- § 1 Z 3 lit a: erstmalige Zulassung im Inland. -/
  | erstzulassung
  /-- § 1 Z 3 lit b: Verwendung im Inland, wenn das Fahrzeug zuzulassen wäre. -/
  | verwendung
  deriving DecidableEq, Repr

/-- Wer die NoVA schuldet (§ 4). -/
inductive Schuldner where
  /-- § 4 Z 1: der Unternehmer, der liefert. -/
  | unternehmer
  /-- § 4 Z 1a: der Erwerber beim innergemeinschaftlichen Erwerb. -/
  | erwerber
  /-- § 4 Z 2: derjenige, für den das Fahrzeug zugelassen wird. -/
  | zulassungsbesitzer
  /-- § 4 Z 3: Zulassungsbesitzer und Verwender als Gesamtschuldner. -/
  | zulassungsbesitzerUndVerwender
  deriving DecidableEq, Repr

/-- § 4: der Abgabenschuldner je Vorgang. -/
def schuldner : Vorgang → Schuldner
  | .lieferung => .unternehmer
  | .innergemeinschaftlicherErwerb => .erwerber
  | .erstzulassung => .zulassungsbesitzer
  | .verwendung => .zulassungsbesitzerUndVerwender

/-- Die Art der Bemessungsgrundlage (§ 5 Abs 1 und 2). -/
inductive Bemessung where
  /-- § 5 Abs 1: Entgelt im Sinne des § 4 UStG 1994. -/
  | entgelt
  /-- § 5 Abs 2: gemeiner Wert ohne Umsatzsteuerkomponente. -/
  | gemeinerWert
  deriving DecidableEq, Repr

/-- § 5 Abs 1 und 2: das Entgelt bei Lieferung und innergemeinschaftlichem Erwerb, sonst der
    gemeine Wert. -/
def bemessung : Vorgang → Bemessung
  | .lieferung => .entgelt
  | .innergemeinschaftlicherErwerb => .entgelt
  | .erstzulassung => .gemeinerWert
  | .verwendung => .gemeinerWert

/-- Die Befreiungsgründe dieses Moduls. -/
inductive Befreiungsgrund where
  /-- § 3 Abs 1 Z 1: CO2-Emissionswert 0 g/km (Elektro, Wasserstoff). -/
  | co2Null
  /-- § 3 Abs 1 Z 2: Vorführ- oder Tageszulassung bis drei Monate. -/
  | tageszulassung
  /-- § 3 Abs 2 Z 2: Fahrzeug eines Menschen mit Behinderung (Bescheinigung vorgelegt). -/
  | behinderung
  /-- § 3 Abs 2 Z 3 zweiter Gedankenstrich (ab 1. Jänner 2027): Einsatzfahrzeug der Feuerwehr, mehr als 80 %
      Verwendung, Zulassung für die Feuerwehr bescheinigt. -/
  | einsatzfahrzeugFeuerwehr
  deriving DecidableEq, Repr

/-- Der Sachverhalt neben den Fahrzeugdaten. -/
structure Sachverhalt where
  /-- § 3 Abs 1 Z 2: Dauer der Tageszulassung in Monaten (`none`: keine Tageszulassung). -/
  tageszulassungMonate : Option Nat := none
  /-- § 3 Abs 2 Z 2: Bescheinigung über die Befreiung nach § 4 Abs 3 Z 9 VersStG rechtzeitig
      vorgelegt. -/
  behindertenBescheinigung : Bool := false
  /-- § 3 Abs 3: Anteil der Verwendung für den begünstigten Zweck in Prozent (`none`: kein
      begünstigter Zweck nach Z 1 bis 8 bis 31. Dezember 2026, nach Z 1 bis 7 ab 1. Jänner 2027; die
      Einsatzfahrzeuge der Feuerwehren stehen ab 2027 nicht mehr in Abs 3, siehe `feuerwehrEinsatzProzent`). -/
  beguenstigteVerwendungProzent : Option Nat := none
  /-- Jahr des Vorgangs (Entstehen der Steuerschuld, § 7 Abs 1, bei der Lieferung das Jahr der Lieferung), maßgeblich
      für die Fassung des § 3 Abs 2 und 3 (§ 15 Abs 30: ab 1. Jänner 2027 neue Fassung). Standard 2026: Rechtslage
      bis 31. Dezember 2026. Nicht das Jahr der Werte und nicht das des Kaufvertrags. -/
  vorgangJahr : Nat := 2026
  /-- Verwendungsanteil in Prozent eines Einsatzfahrzeugs der Feuerwehr: bis 31. Dezember 2026 § 3 Abs 3 Z 7
      (Vergütung), ab 1. Jänner 2027 § 3 Abs 2 Z 3 zweiter Gedankenstrich (Befreiung); `none`: kein solches
      Fahrzeug. -/
  feuerwehrEinsatzProzent : Option Nat := none
  /-- § 3 Abs 2 Z 3 und Z 4 (ab 1. Jänner 2027): Die Zulassung für die Feuerwehr ist rechtzeitig
      (drei Monate) bescheinigt. -/
  einsatzBescheinigung : Bool := false
  deriving DecidableEq, Repr

/-- Der Ausgang der Prüfung. -/
inductive Ergebnis where
  /-- Die Abgabe ist in Cent zu entrichten. -/
  | steuerpflichtig (cent : Nat)
  /-- Befreit nach § 3 Abs 1 oder 2: es fällt keine NoVA an. -/
  | befreit (grund : Befreiungsgrund)
  /-- § 3 Abs 3: befreit im Wege der Vergütung (§ 12): der Betrag in Cent ist zunächst
      zu entrichten und wird danach vergütet. -/
  | befreitImWegeDerVerguetung (cent : Nat)
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 2: die Tageszulassung dauert nicht länger als drei Monate. -/
def tageszulassungBefreit : Option Nat → Bool
  | some m => decide (m ≤ 3)
  | none => false

/-- § 3 Abs 3: vorwiegende Verwendung („mehr als 80%“) für den begünstigten Zweck. -/
def vorwiegendBeguenstigt : Option Nat → Bool
  | some p => decide (80 < p)
  | none => false

/-- § 3 Abs 2 Z 3 zweiter Gedankenstrich und Z 4 in der Fassung ab 1. Jänner 2027 (`NOR40281985`): Das
    Einsatzfahrzeug der Feuerwehr ist befreit, wenn der Vorgang ab 2027 liegt, die Verwendung mehr als 80 %
    beträgt und die Zulassung bescheinigt ist. -/
def feuerwehrBefreit (vorgangJahr : Nat) (p : Option Nat) (bescheinigt : Bool) : Bool :=
  decide (2027 ≤ vorgangJahr) && vorwiegendBeguenstigt p && bescheinigt

/-- § 3 Abs 3 Z 7 in der Fassung bis 31. Dezember 2026 (`NOR40273766`): Das Einsatzfahrzeug der Feuerwehr ist
    im Wege der Vergütung befreit, wenn der Vorgang vor 2027 liegt und die Verwendung mehr als 80 % beträgt. -/
def feuerwehrVerguetung (vorgangJahr : Nat) (p : Option Nat) : Bool :=
  decide (vorgangJahr < 2027) && vorwiegendBeguenstigt p

/-- § 3 Abs 1 Z 1, Abs 1 Z 2, Abs 2 Z 2 und 3 (Feuerwehr, ab 2027) und Abs 3, dann § 6: die Prüfung in der
    Reihenfolge des Gesetzes. Die Steuer rechnet `Tarif.steuer` für das Jahr der Werte. -/
def ergebnis (jahr : Nat) (f : Tarif.Fahrzeug) (s : Sachverhalt) : Ergebnis :=
  if f.co2 = some 0 then .befreit .co2Null
  else if tageszulassungBefreit s.tageszulassungMonate then .befreit .tageszulassung
  else if s.behindertenBescheinigung then .befreit .behinderung
  else if feuerwehrBefreit s.vorgangJahr s.feuerwehrEinsatzProzent s.einsatzBescheinigung then
    .befreit .einsatzfahrzeugFeuerwehr
  else if vorwiegendBeguenstigt s.beguenstigteVerwendungProzent ||
      feuerwehrVerguetung s.vorgangJahr s.feuerwehrEinsatzProzent then
    .befreitImWegeDerVerguetung (Tarif.steuer jahr f)
  else .steuerpflichtig (Tarif.steuer jahr f)

/-- § 6 Abs 9: Vergütung an den Erwerber in Cent: 16,67 % der NoVA (abgerundet auf ganze Cent,
    Annahme). -/
def verguetung (nova : Nat) : Nat := nova * 1667 / 10000

/-- Die Vergütung, wenn der Erwerber die Verfügungsmacht erlangt hat (VwGH Ro 2024/15/0031) und
    die NoVA beim unmittelbar folgenden umsatzsteuerpflichtigen Rechtsgeschäft einbezogen wurde. -/
def verguetungAnErwerber (erwerberIstBerechtigt noVAEinbezogen : Bool) (nova : Nat) : Nat :=
  if erwerberIstBerechtigt && noVAEinbezogen then verguetung nova else 0

/-- § 5 Abs 3 mit VwGH Ro 2024/15/0031: Bei der Lieferung eines Neufahrzeugs bemessen sich NoVA und
    Umsatzsteuer nebeneinander vom Nettoentgelt: Brutto = Entgelt + Umsatzsteuer vom Entgelt (nach
    `UStG.Steuersatz`) + NoVA. -/
def bruttoPreis (s : UStG.Steuersatz.Satz) (entgelt nova : Nat) : Nat :=
  UStG.Steuersatz.brutto s entgelt + nova

/-! ## Beispiele (alle Ausgänge) -/

/-- Ein Benziner (133 g/km, Bemessungsgrundlage 30 000 Euro) ist steuerpflichtig: 2 050 Euro. -/
example : ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 } {}
    = .steuerpflichtig 205000 := by decide

/-- Ein Elektroauto ist befreit; die Tageszulassung bis drei Monate ebenfalls, über drei Monate
    nicht; der Behinderten-Pkw ebenfalls; das Taxi (über 80 % Verwendung) wird im Wege der
    Vergütung befreit, bei 80 % genau nicht. -/
example :
    ergebnis 2026 { klasse := .pkw, co2 := some 0, bemessungsgrundlage := 4000000 } {}
      = .befreit .co2Null ∧
    ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { tageszulassungMonate := some 3 } = .befreit .tageszulassung ∧
    ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { tageszulassungMonate := some 4 } = .steuerpflichtig 205000 ∧
    ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { behindertenBescheinigung := true } = .befreit .behinderung ∧
    ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { beguenstigteVerwendungProzent := some 81 } = .befreitImWegeDerVerguetung 205000 ∧
    ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { beguenstigteVerwendungProzent := some 80 } = .steuerpflichtig 205000 := by
  decide

/-- Einsatzfahrzeug der Feuerwehr (Verwendung 90 %, Bemessungsgrundlage 30 000 Euro, 133 g/km): Vorgang 2026
    im Wege der Vergütung befreit (Abs 3 Z 7); Vorgang 2027 befreit mit Bescheinigung (Abs 2 Z 3), ohne
    Bescheinigung und bei genau 80 % steuerpflichtig (keine Vergütung mehr). -/
example :
    ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { feuerwehrEinsatzProzent := some 90 } = .befreitImWegeDerVerguetung 205000 ∧
    ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { vorgangJahr := 2027, feuerwehrEinsatzProzent := some 90, einsatzBescheinigung := true }
      = .befreit .einsatzfahrzeugFeuerwehr ∧
    ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { vorgangJahr := 2027, feuerwehrEinsatzProzent := some 90 } = .steuerpflichtig 205000 ∧
    ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { vorgangJahr := 2027, feuerwehrEinsatzProzent := some 80, einsatzBescheinigung := true }
      = .steuerpflichtig 205000 := by
  decide

/-- Schuldner und Bemessung je Vorgang. -/
example : schuldner .lieferung = .unternehmer ∧ schuldner .innergemeinschaftlicherErwerb = .erwerber ∧
    schuldner .erstzulassung = .zulassungsbesitzer ∧
    schuldner .verwendung = .zulassungsbesitzerUndVerwender ∧
    bemessung .lieferung = .entgelt ∧ bemessung .erstzulassung = .gemeinerWert := by
  decide

/-- Vergütung: 16,67 % von 2 050 Euro sind 341 Euro 73 Cent; ohne berechtigten Erwerber nichts. -/
example : verguetung 205000 = 34173 ∧ verguetungAnErwerber true true 205000 = 34173 ∧
    verguetungAnErwerber false true 205000 = 0 ∧ verguetungAnErwerber true false 205000 = 0 := by
  decide

/-! ## Sätze -/

/-- Befund: Ein Fahrzeug mit CO2-Wert 0 g/km ist nie steuerpflichtig und nie nur im Wege der
    Vergütung befreit, es ist nach § 3 Abs 1 Z 1 befreit, in jedem Jahr und bei jedem sonstigen
    Sachverhalt. -/
theorem elektro_nie_steuerpflichtig (jahr : Nat) (f : Tarif.Fahrzeug) (s : Sachverhalt)
    (h : f.co2 = some 0) : ergebnis jahr f s = .befreit .co2Null := by
  simp [ergebnis, h]

/-- Befund: Ab 1. Jänner 2027 ist ein Einsatzfahrzeug der Feuerwehr nie mehr im Wege der Vergütung befreit
    (Abs 3 Z 7 ist weggefallen): Gibt es sonst keinen begünstigten Zweck nach Abs 3, ist das Ergebnis nie
    `befreitImWegeDerVerguetung`, wie auch immer die übrigen Angaben sind. -/
theorem feuerwehr_ab_2027_nie_im_wege_der_verguetung (jahr : Nat) (f : Tarif.Fahrzeug) (s : Sachverhalt)
    (n : Nat) (hj : 2027 ≤ s.vorgangJahr) (hz : s.beguenstigteVerwendungProzent = none) :
    ergebnis jahr f s ≠ .befreitImWegeDerVerguetung n := by
  have h1 : feuerwehrVerguetung s.vorgangJahr s.feuerwehrEinsatzProzent = false := by
    simp [feuerwehrVerguetung, Nat.not_lt.mpr hj]
  have h2 : vorwiegendBeguenstigt s.beguenstigteVerwendungProzent = false := by
    simp [vorwiegendBeguenstigt, hz]
  unfold ergebnis
  by_cases c1 : f.co2 = some 0 <;>
  by_cases c2 : tageszulassungBefreit s.tageszulassungMonate = true <;>
  by_cases c3 : s.behindertenBescheinigung = true <;>
  by_cases c4 : feuerwehrBefreit s.vorgangJahr s.feuerwehrEinsatzProzent s.einsatzBescheinigung = true <;>
  simp [c1, c2, c3, c4, h1, h2]

/-- Befund: Vor 2027 ist ein Einsatzfahrzeug der Feuerwehr nie nach Abs 2 Z 3 befreit, auch nicht mit
    Bescheinigung (die Befreiung gibt es erst ab 1. Jänner 2027). -/
theorem feuerwehr_vor_2027_nie_direkt_befreit (jahr : Nat) (f : Tarif.Fahrzeug) (s : Sachverhalt)
    (hj : s.vorgangJahr < 2027) : ergebnis jahr f s ≠ .befreit .einsatzfahrzeugFeuerwehr := by
  have h : feuerwehrBefreit s.vorgangJahr s.feuerwehrEinsatzProzent s.einsatzBescheinigung = false := by
    simp [feuerwehrBefreit, Nat.not_le.mpr hj]
  unfold ergebnis
  by_cases c1 : f.co2 = some 0 <;>
  by_cases c2 : tageszulassungBefreit s.tageszulassungMonate = true <;>
  by_cases c3 : s.behindertenBescheinigung = true <;>
  by_cases c5 : (vorwiegendBeguenstigt s.beguenstigteVerwendungProzent ||
      feuerwehrVerguetung s.vorgangJahr s.feuerwehrEinsatzProzent) = true <;>
  simp [c1, c2, c3, c5, h]

/-- Befund: Steuerpflichtig oder nur im Wege der Vergütung befreit ist ein Fahrzeug nur, wenn es
    nicht den CO2-Wert 0 g/km hat. -/
theorem steuerpflichtig_nur_mit_co2 (jahr : Nat) (f : Tarif.Fahrzeug) (s : Sachverhalt) (n : Nat)
    (h : ergebnis jahr f s = .steuerpflichtig n ∨ ergebnis jahr f s = .befreitImWegeDerVerguetung n) :
    f.co2 ≠ some 0 := by
  intro hc
  rw [elektro_nie_steuerpflichtig jahr f s hc] at h
  rcases h with h | h <;> cases h

/-- Befund: Die Vergütung nach § 6 Abs 9 beträgt höchstens ein Fünftel der NoVA (16,67 % der NoVA, nicht
    20 %). Das Modell beweist nur diese Obergrenze; dass 16,67 % die Mehrbelastung beim Zwischenhändler
    vollständig beseitigen, wenn dieser die Umsatzsteuer unter Einbeziehung der verbleibenden NoVA
    bemisst, ist Aussage des Rechtssatzes `.J10`, nicht Gegenstand des Satzes. -/
theorem verguetung_unter_einem_fuenftel (nova : Nat) : 5 * verguetung nova ≤ nova := by
  unfold verguetung
  omega

/-- Befund: Die Umsatzsteuer der Lieferung wird nicht von der NoVA berechnet: Steigt die NoVA um
    einen Betrag, steigt der Bruttopreis um genau diesen Betrag. -/
theorem nova_nicht_in_ust (s : UStG.Steuersatz.Satz) (entgelt n m : Nat) :
    bruttoPreis s entgelt (n + m) = bruttoPreis s entgelt n + m := by
  unfold bruttoPreis
  omega

/-- Beispiel: Entgelt 30 000 Euro, Umsatzsteuer 20 %, NoVA 2 050 Euro: 38 050 Euro. -/
example : bruttoPreis .normal 3000000 205000 = 3805000 := by decide

end AustrianLawLean.NoVAG.Abgabe
