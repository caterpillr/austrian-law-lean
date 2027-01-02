/-!
# Arzneimittel: Abgabe, Apothekenvorbehalt, Selbstbedienung und Fernabsatz (§§ 59, 59a AMG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`): § 59 (`NOR40256829`),
§ 59a (`NOR40256830`), § 59 Abs 10 steht in `NOR40256829`; dazu Apothekengesetz (ApoG, `L`-Nummer 10010169) § 28 (`NOR40180740`). Eine Abfrage der Paragraphenliste mit Fassungsdatum 1. Juni 2028 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es
nicht. Die Rezeptpflicht und die Gültigkeit des Rezepts regelt das Rezeptpflichtgesetz (`AMG.Rezeptpflicht`); die Rezeptgebühr § 136 ASVG (`ASVG.Rezeptgebuehr`).

Zitate:
* **§ 59 Abs 1 AMG:** „Arzneimittel dürfen nur durch Apotheken abgegeben werden, sofern in den §§ 57 und 58 oder im folgenden nichts anderes bestimmt ist.“
* **§ 59 Abs 3 AMG:** „[…] jene Arzneimittel zu bestimmen, die selbst bei einer nach den Erfahrungen des täglichen Lebens vorhersehbaren nicht bestimmungsgemäßen Verwendung keine
  Gefährdung der Gesundheit oder des Lebens besorgen lassen und daher durch Drogisten oder durch Gewerbetreibende, die gemäß Gewerbeordnung 1994 zur Herstellung von
  Arzneimitteln berechtigt sind, abgegeben werden dürfen.“
* **§ 59 Abs 2, 4 und 7 AMG:** apothekeneigene Arzneispezialitäten nur durch die Apotheke, in der sie ganz oder überwiegend hergestellt werden; Kontaktlinsenflüssigkeiten der Verordnung nach
  Abs 3 auch durch Gewerbetreibende zum Kleinhandel mit Kontaktlinsen und deren Anpassung; medizinische Gase auch durch Gewerbetreibende zur Abgabe komprimierter technischer Gase.
* **§ 59 Abs 8 und 9 AMG:** „Die Abgabe von Arzneimitteln in Selbstbedienung oder durch Fernabsatz ist verboten.“ „Das Fernabsatzverbot gemäß Abs. 8 gilt nicht für in Österreich
  zugelassene oder registrierte nicht rezeptpflichtige Arzneispezialitäten, die im Wege des Fernabsatzes 1. innerhalb Österreichs durch öffentliche Apotheken, oder 2. nach Österreich
  durch Apotheken einer anderen EWR-Vertragspartei, die nach den dort geltenden Rechtsvorschriften dazu befugt sind, abgegeben werden.“
* **§ 59 Abs 10 AMG:** „Das Fernabsatzverbot gemäß Abs. 8 gilt nicht für Arzneispezialitäten, die den nationalen Rechtsvorschriften einer anderen EWR-Vertragspartei entsprechen, sofern diese dort nicht rezeptpflichtig sind, die im Wege des Fernabsatzes durch öffentliche Apotheken in das Gebiet dieser EWR-Vertragspartei abgegeben werden.“
* **§ 59a Abs 1 AMG:** „Die Abgabe von Arzneispezialitäten im Wege des Fernabsatzes gemäß § 59 Abs. 9 Z 1 und Abs. 10 darf nur durch öffentliche Apotheken erfolgen, die die
  Anforderungen gemäß Abs. 2 und 3 erfüllen.“
* **§ 59a Abs 2 AMG:** „Öffentliche Apotheken, die beabsichtigen, Arzneispezialitäten zum Verkauf an die Öffentlichkeit im Wege des Fernabsatzes anzubieten, haben dies vor Aufnahme der
  Tätigkeit dem Bundesamt für Sicherheit im Gesundheitswesen unter Angabe des Namens des Betreibers und der Anschrift, des Datums des Beginns der Tätigkeit und der Adresse der zu diesem
  Zweck genutzten Webseiten einschließlich aller Angaben zu deren Identifizierung anzuzeigen.“
* **§ 28 Abs 1 ApoG:** „Ärzten ist die Abgabe von Arzneimitteln nach Maßgabe der nachstehenden Bestimmungen gestattet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) zu § 59 und § 59a:

* RS0124010 (OGH, ECLI:AT:OGH0002:2008:RS0124010): Die Abgabe ist im Sinn eines Inverkehrbringens durch einen Verkaufsvorgang zu verstehen, von der Anwendung zu unterscheiden.
* RS0088817 (OGH, ECLI:AT:OGH0002:1995:RS0088817): »Der österreichische Apothekenvorbehalt gilt für alle, die Arzneimittel in Verkehr bringen«.
* RS0121929 und RS0121930 (OGH, ECLI:AT:OGH0002:2007:RS0121929, …RS0121930): zum früheren Versandhandelsverbot; für nicht verschreibungspflichtige Arzneimittel aus dem EWR hielt es dem Gemeinschaftsrecht nicht stand. Die geltende Fassung regelt das in § 59 Abs 9.
* VwGH 99/10/0127 (ECLI:AT:VWGH:1999:1999100127.X01): »Andere Arzneimittel unterliegen nicht der AbgrenzungsV 1995.«, zur früheren Verordnung auf Grund des § 59 Abs 3.

Das Modell führt die Freigabe für Drogisten als Parameter (`drogistenfreigabe`).

## Annahmen (Lesart)

* **Freigabe für Drogisten:** Welche Arzneimittel Drogisten abgeben dürfen, bestimmt eine Verordnung nach § 59 Abs 3; ob sie vorliegt und ob das Bundesamt nach Abs 5 oder 6 per Bescheid die Apothekenpflicht
  festgelegt oder aufgehoben hat, ist Parameter (`drogistenfreigabe`).
* **Fernabsatz:** Der Wortlaut des Abs 9 Z 1 verlangt „öffentliche Apotheken“ innerhalb Österreichs und das Anzeigeverfahren nach § 59a Abs 2 (§ 59a Abs 1 nennt § 59 Abs 9 Z 1 und Abs 10); bei der Abgabe aus einer
  EWR-Apotheke nach Österreich (Abs 9 Z 2) verlangt das Gesetz die Befugnis nach dem dortigen Recht (Parameter `befugtDort`), nicht die österreichische Anzeige.
* **Hausapotheken und Anstaltsapotheken:** Ärzte dürfen mit einer Hausapotheke nach § 28 Abs 1 ApoG Arzneimittel abgeben; Anstaltsapotheken sind Apotheken im Sinn des § 59 Abs 1. Beide sind keine „anderen“ Abgeber: das Modell entscheidet sie nicht (Abgeber `hausapothekeOderAnstaltsapotheke`, Ergebnis `nichtGeprueft`; für die Hausapotheke `ApothekenG.Hausapotheke`).
* **Anzeige:** `anzeigeErstattet` heißt: Die Anzeige nach § 59a Abs 2 Satz 1 ist vor Aufnahme der Tätigkeit erstattet und auf dem Stand (Änderungen sind nach Satz 2 unverzüglich angezeigt). Die Webseiten-Anforderungen des Abs 3 und die Regeln des Abs 5 bis 7 prüft das Modell nicht; `zulaessig` heißt deshalb: zulässig nach den geprüften Merkmalen.
* **EWR-Versand (Abs 10):** Die Bedingungen knüpfen an das Recht der Ziel-EWR-Vertragspartei; die Anzeige nach § 59a Abs 2 verlangt § 59a Abs 1 auch dafür. Das österreichische Zulassungs- und Rezeptpflichtrecht zählt dort nicht.
* **Rezeptpflicht bei Kontaktlinsen- und Gasgewerbe:** Wie bei Drogisten gibt das Modell Rezeptpflichtiges nicht ab (§ 1 Abs 5 Rezeptpflichtgesetz).
* **Selbstbedienung:** „in Selbstbedienung“ gilt nach dem Wortlaut für jede Abgabe, auch durch Apotheken (Abs 8 steht vor den Ausnahmen des Abs 9, die nur das Fernabsatzverbot betreffen).

## Befunde

* **Selbstbedienung ist nie zulässig (`selbstbedienung_nie_zulaessig`):** Auch Apotheken dürfen Arzneimittel nicht in Selbstbedienung abgeben; die Ausnahmen des Abs 9 betreffen nur den Fernabsatz.
* **Rezeptpflichtige Arzneimittel gibt es nie im Fernabsatz (`rezeptpflichtig_nie_im_fernabsatz`):** Abs 9 nimmt nur „nicht rezeptpflichtige“ Arzneispezialitäten vom Verbot aus.
* **Drogisten geben nie Rezeptpflichtiges ab (`drogist_nie_rezeptpflichtig`):** Die Abgabe durch Drogisten ist nur für die Arzneimittel einer Verordnung nach Abs 3 möglich, die „keine Gefährdung der Gesundheit oder des Lebens
  besorgen lassen“, und rezeptpflichtige Arzneimittel dürfen nach § 1 Abs 5 Rezeptpflichtgesetz nur in Apotheken abgegeben werden (`AMG.Rezeptpflicht.apothekenvorbehalt`); das Modell lässt rezeptpflichtige Arzneimittel deshalb nie zu (Modellentscheidung, im Satz als Bedingung `rezeptpflichtig` enthalten).
* **Sätze, die nur die Definition entfalten**, sind in den Docstrings als „ausgewiesen“ gekennzeichnet; das gilt für alle Befund-Sätze dieses Moduls.
* **Fernabsatz ohne Anzeige ist verboten (`fernabsatz_ohne_anzeige_verboten`):** Eine öffentliche Apotheke im Inland darf nur nach der Anzeige beim Bundesamt (§ 59a Abs 2) Arzneispezialitäten im Fernabsatz anbieten.

## Nicht modelliert

* Die Abgabe im Großhandel (§ 57) steht in `AMG.Grosshandel`, Ärztemuster (§ 58) in `AMG.Aerztemuster`, Handelspackung, Freistellung durch Bescheid und Versandregeln (§§ 59 Abs 5, 6, 59a Abs 3 bis 6, 61) in `AMG.Handelspackung`.
* @nicht-modelliert p59a/abs2/satz2: Anzeige von Änderungen der Angaben; `anzeigeErstattet` heißt: erstattet und auf dem Stand.
* @nicht-modelliert 10010169/p28/abs1: Hausapotheken; siehe `ApothekenG.Hausapotheke`, nicht Teil dieses Moduls.
* @nicht-modelliert 10010169/p28/abs2: Hausapotheken; siehe `ApothekenG.Hausapotheke`, nicht Teil dieses Moduls.
* @nicht-modelliert 10010169/p28/abs3: Hausapotheken; siehe `ApothekenG.Hausapotheke`, nicht Teil dieses Moduls.
* @nicht-modelliert 10010169/p28/abs4: Hausapotheken; siehe `ApothekenG.Hausapotheke`, nicht Teil dieses Moduls.
* @nicht-modelliert p59a/abs4/satz1: Angaben, die das Bundesamt im Internetportal bereitstellt; Pflicht der Behörde ohne Rechtsfolge für eine Abgabe.
* @nicht-modelliert p59a/abs4/z1-5: Inhalt dieser Angaben.
* @nicht-modelliert p59a/abs7: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 59, 59a AMG (Abgabe durch Apotheken, Drogisten und Gewerbe, Selbstbedienung, Fernabsatz mit Anzeige) | `selbstbedienung_nie_zulaessig`, `rezeptpflichtig_nie_im_fernabsatz`, `drogist_nie_rezeptpflichtig`, `fernabsatz_ohne_anzeige_verboten`

namespace AustrianLawLean.AMG.Abgabe

/-- Wer an Verbraucher abgibt. -/
inductive Abgeber where
  /-- Eine öffentliche Apotheke im Inland. -/
  | oeffentlicheApotheke
  /-- Ein Drogist oder ein Gewerbetreibender, der nach der Gewerbeordnung zur Herstellung von Arzneimitteln berechtigt ist (§ 59 Abs 3). -/
  | drogistOderGewerbetreibender
  /-- Eine ärztliche Hausapotheke (§ 28 ApoG) oder eine Anstaltsapotheke: im Modell nicht entschieden (Ergebnis `nichtGeprueft`). -/
  | hausapothekeOderAnstaltsapotheke
  /-- Gewerbetreibender zum Kleinhandel mit Kontaktlinsen und deren Anpassung; `linsenfluessigkeit`: Das Arzneimittel ist eine Kontaktlinsenflüssigkeit (§ 59 Abs 4). -/
  | kontaktlinsenGewerbe (linsenfluessigkeit : Bool)
  /-- Gewerbetreibender zur Abgabe komprimierter technischer Gase im Kleinverkauf; `medizinischesGas`: Das Arzneimittel ist ein medizinisches Gas (§ 59 Abs 7). -/
  | gasGewerbe (medizinischesGas : Bool)
  /-- Jeder andere (etwa ein Supermarkt ohne Drogistengewerbe, eine Privatperson); keine Apotheke und keine ärztliche Hausapotheke. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Weg der Abgabe. -/
inductive Kanal where
  /-- Persönlich, über den Ladentisch. -/
  | persoenlich
  /-- Selbstbedienung (§ 59 Abs 8). -/
  | selbstbedienung
  /-- Fernabsatz innerhalb Österreichs (§ 59 Abs 9 Z 1). -/
  | fernabsatzInland
  /-- Fernabsatz aus einer Apotheke einer anderen EWR-Vertragspartei nach Österreich (§ 59 Abs 9 Z 2); `befugtDort`: nach den dort geltenden Rechtsvorschriften dazu befugt. Abgeber ist dort die EWR-Apotheke; der Abgeber-Parameter von `pruefeAbgabe` wird in diesem Kanal nicht ausgewertet. -/
  | fernabsatzAusEWR (befugtDort : Bool)
  /-- Fernabsatz aus einer österreichischen öffentlichen Apotheke in eine andere EWR-Vertragspartei (§ 59 Abs 10); `entsprichtDort`: Die Spezialität entspricht dem Recht des Ziellandes;
      `dortRezeptfrei`: Sie ist dort nicht rezeptpflichtig. -/
  | fernabsatzInsEWR (entsprichtDort dortRezeptfrei : Bool)
  deriving DecidableEq, Repr

/-- Das Arzneimittel, soweit es für die Abgabe zählt. -/
structure Produkt where
  /-- Rezeptpflichtig (Verordnung nach § 1 oder Festsetzung nach § 2 Rezeptpflichtgesetz). -/
  rezeptpflichtig : Bool
  /-- In Österreich zugelassen oder registriert (§ 59 Abs 9). -/
  zugelassenOderRegistriert : Bool
  /-- Von einer Verordnung nach § 59 Abs 3 für Drogisten freigegeben und nicht per Bescheid nach Abs 5 den Apotheken vorbehalten (siehe `AMG.Handelspackung.drogistenfreigabe`). -/
  drogistenfreigabe : Bool
  /-- Apothekeneigene Arzneispezialität (§ 11a), die die abgebende Stelle nicht selbst ganz oder überwiegend herstellt oder deren Registrierungsinhaber sie nicht betreibt (§ 59 Abs 2). -/
  apothekeneigenFremd : Bool

/-- Ergebnis der Prüfung der Abgabe an Verbraucher. Jedes Verbot hat einen eigenen Grund. -/
inductive Abgabeergebnis where
  /-- Die Abgabe ist nach § 59 und § 59a zulässig, soweit das Modell sie prüft (Webseiten-Anforderungen, Menge, Verpackung nicht). -/
  | zulaessig
  /-- Nur Apotheken dürfen abgeben (§ 59 Abs 1). -/
  | nurDurchApotheke
  /-- Selbstbedienung ist verboten (§ 59 Abs 8). -/
  | selbstbedienungVerboten
  /-- Apothekeneigene Arzneispezialität einer anderen Apotheke (§ 59 Abs 2). -/
  | nurDurchHerstellendeApotheke
  /-- Fernabsatz ist verboten (§ 59 Abs 8; keine Ausnahme des Abs 9 trifft zu). -/
  | fernabsatzVerboten
  /-- Fernabsatz ist grundsätzlich zulässig, aber die Anzeige nach § 59a Abs 2 fehlt (§ 59a Abs 1). -/
  | fernabsatzOhneAnzeige
  /-- Der Abgeber ist eine ärztliche Hausapotheke oder eine Anstaltsapotheke: nicht entschieden (nicht „verboten“, nicht „zulässig“). -/
  | nichtGeprueft
  deriving DecidableEq, Repr

/-- Der Fernabsatz-Teil der Prüfung: Ware (Abs 9: zugelassen oder registriert, nicht rezeptpflichtig; Abs 10: Recht des Ziellandes), Abgeber und Anzeige (§ 59a Abs 1 und 2).
    * @key p59/abs9/satz1
    * @key p59/abs9/z1
    * @key p59/abs9/z2
    * @key p59/abs9/s1
    * @key p59/abs10
    * @key p59a/abs1
    * @key p59a/abs2/satz1 -/
def pruefeFernabsatz (a : Abgeber) (p : Produkt) (kanal : Kanal) (anzeigeErstattet : Bool) : Abgabeergebnis :=
  match kanal with
  | .fernabsatzInsEWR entspricht rezeptfrei =>
      if a = .oeffentlicheApotheke && entspricht && rezeptfrei then (if anzeigeErstattet then .zulaessig else .fernabsatzOhneAnzeige) else .fernabsatzVerboten
  | .fernabsatzInland =>
      if a = .oeffentlicheApotheke && p.zugelassenOderRegistriert && !p.rezeptpflichtig then (if anzeigeErstattet then .zulaessig else .fernabsatzOhneAnzeige)
      else .fernabsatzVerboten
  | .fernabsatzAusEWR befugt => if befugt && p.zugelassenOderRegistriert && !p.rezeptpflichtig then .zulaessig else .fernabsatzVerboten
  | _ => .fernabsatzVerboten

/-- § 59 Abs 1 bis 4 und 7 bis 10, § 59a Abs 1 und 2: Darf der Abgeber das Arzneimittel auf diesem Weg an Verbraucher abgeben? `anzeigeErstattet`: Die öffentliche Apotheke hat den
    Fernabsatz dem Bundesamt vor Aufnahme der Tätigkeit angezeigt (§ 59a Abs 2).
    * @key p59/abs1
    * @key p59/abs2
    * @key p59/abs3
    * @key p59/abs4
    * @key p59/abs7
    * @key p59/abs8 -/
def pruefeAbgabe (a : Abgeber) (p : Produkt) (kanal : Kanal) (anzeigeErstattet : Bool) : Abgabeergebnis :=
  match kanal with
  | .selbstbedienung => .selbstbedienungVerboten
  | k =>
      if p.apothekeneigenFremd then .nurDurchHerstellendeApotheke
      else match k with
      | .persoenlich =>
          match a with
          | .oeffentlicheApotheke => .zulaessig
          | .drogistOderGewerbetreibender => if p.drogistenfreigabe && !p.rezeptpflichtig then .zulaessig else .nurDurchApotheke
          | .kontaktlinsenGewerbe fluessigkeit => if fluessigkeit && p.drogistenfreigabe && !p.rezeptpflichtig then .zulaessig else .nurDurchApotheke
          | .gasGewerbe gas => if gas && !p.rezeptpflichtig then .zulaessig else .nurDurchApotheke
          | .hausapothekeOderAnstaltsapotheke => .nichtGeprueft
          | .andere => .nurDurchApotheke
      | k => pruefeFernabsatz a p k anzeigeErstattet

/-- Befund: Selbstbedienung ist nie zulässig, auch nicht in der Apotheke. (ausgewiesen: entfaltet die Definition) -/
theorem selbstbedienung_nie_zulaessig (a : Abgeber) (p : Produkt) (z : Bool) :
    pruefeAbgabe a p .selbstbedienung z = .selbstbedienungVerboten := rfl

/-- Befund: Rezeptpflichtige Arzneimittel werden nie im Fernabsatz abgegeben. (ausgewiesen: entfaltet die Definition) -/
theorem rezeptpflichtig_nie_im_fernabsatz (a : Abgeber) (p : Produkt) (h : p.rezeptpflichtig = true) (b : Bool) (z : Bool) :
    pruefeAbgabe a { p with apothekeneigenFremd := false } .fernabsatzInland z = .fernabsatzVerboten ∧ pruefeAbgabe a { p with apothekeneigenFremd := false } (.fernabsatzAusEWR b) z = .fernabsatzVerboten := by
  simp [pruefeAbgabe, pruefeFernabsatz, h]

/-- Befund: Drogisten geben nie rezeptpflichtige Arzneimittel ab (persönliche Abgabe). (ausgewiesen: entfaltet die Definition) -/
theorem drogist_nie_rezeptpflichtig (p : Produkt) (h : p.rezeptpflichtig = true) (hf : p.apothekeneigenFremd = false) (z : Bool) :
    pruefeAbgabe .drogistOderGewerbetreibender p .persoenlich z = .nurDurchApotheke := by
  simp [pruefeAbgabe, h, hf]

/-- Befund: Eine öffentliche Apotheke im Inland braucht für den Fernabsatz die Anzeige nach § 59a Abs 2. (ausgewiesen: entfaltet die Definition) -/
theorem fernabsatz_ohne_anzeige_verboten (p : Produkt) (h1 : p.rezeptpflichtig = false) (h2 : p.zugelassenOderRegistriert = true) (hf : p.apothekeneigenFremd = false) :
    pruefeAbgabe .oeffentlicheApotheke p .fernabsatzInland false = .fernabsatzOhneAnzeige := by
  simp [pruefeAbgabe, pruefeFernabsatz, h1, h2, hf]

/-- Beispiele: Alle Ausgänge. Ein nicht rezeptpflichtiges, zugelassenes Mittel: Apotheke persönlich zulässig; Drogist nur mit Freigabe; Selbstbedienung verboten; Fernabsatz der angezeigten
    Apotheke zulässig, ohne Anzeige nicht; Fernabsatz durch einen Drogisten verboten; aus einer befugten EWR-Apotheke zulässig. -/
theorem abgabe_beispiele :
    let frei : Produkt := ⟨false, true, true, false⟩
    let ohneFreigabe : Produkt := ⟨false, true, false, false⟩
    let rezept : Produkt := ⟨true, true, false, false⟩
    pruefeAbgabe .oeffentlicheApotheke frei .persoenlich false = .zulaessig ∧
    pruefeAbgabe .drogistOderGewerbetreibender frei .persoenlich false = .zulaessig ∧
    pruefeAbgabe .drogistOderGewerbetreibender ohneFreigabe .persoenlich false = .nurDurchApotheke ∧
    pruefeAbgabe .andere frei .persoenlich false = .nurDurchApotheke ∧
    pruefeAbgabe .oeffentlicheApotheke frei .selbstbedienung false = .selbstbedienungVerboten ∧
    pruefeAbgabe .oeffentlicheApotheke frei .fernabsatzInland true = .zulaessig ∧
    pruefeAbgabe .oeffentlicheApotheke frei .fernabsatzInland false = .fernabsatzOhneAnzeige ∧
    pruefeAbgabe .drogistOderGewerbetreibender frei .fernabsatzInland true = .fernabsatzVerboten ∧
    pruefeAbgabe .oeffentlicheApotheke frei (.fernabsatzAusEWR true) false = .zulaessig ∧
    pruefeAbgabe .oeffentlicheApotheke frei (.fernabsatzAusEWR false) false = .fernabsatzVerboten ∧
    pruefeAbgabe .oeffentlicheApotheke rezept .fernabsatzInland true = .fernabsatzVerboten ∧
    pruefeAbgabe .oeffentlicheApotheke rezept .persoenlich false = .zulaessig ∧
    pruefeAbgabe .hausapothekeOderAnstaltsapotheke frei .persoenlich false = .nichtGeprueft ∧
    pruefeAbgabe (.kontaktlinsenGewerbe true) frei .persoenlich false = .zulaessig ∧
    pruefeAbgabe (.kontaktlinsenGewerbe false) frei .persoenlich false = .nurDurchApotheke ∧
    pruefeAbgabe (.kontaktlinsenGewerbe true) ohneFreigabe .persoenlich false = .nurDurchApotheke ∧
    pruefeAbgabe (.gasGewerbe true) ohneFreigabe .persoenlich false = .zulaessig ∧
    pruefeAbgabe (.gasGewerbe false) frei .persoenlich false = .nurDurchApotheke ∧
    pruefeAbgabe (.gasGewerbe true) rezept .persoenlich false = .nurDurchApotheke ∧
    pruefeAbgabe .oeffentlicheApotheke ⟨false, true, false, true⟩ .persoenlich false = .nurDurchHerstellendeApotheke ∧
    pruefeAbgabe .oeffentlicheApotheke ⟨false, true, false, true⟩ .fernabsatzInland true = .nurDurchHerstellendeApotheke ∧
    pruefeAbgabe .oeffentlicheApotheke ⟨false, true, false, true⟩ .selbstbedienung true = .selbstbedienungVerboten ∧
    pruefeAbgabe .oeffentlicheApotheke ohneFreigabe (.fernabsatzInsEWR true true) true = .zulaessig ∧
    pruefeAbgabe .oeffentlicheApotheke rezept (.fernabsatzInsEWR true true) true = .zulaessig ∧
    pruefeAbgabe .oeffentlicheApotheke frei (.fernabsatzInsEWR true true) false = .fernabsatzOhneAnzeige ∧
    pruefeAbgabe .oeffentlicheApotheke frei (.fernabsatzInsEWR false true) true = .fernabsatzVerboten ∧
    pruefeAbgabe .oeffentlicheApotheke frei (.fernabsatzInsEWR true false) true = .fernabsatzVerboten ∧
    pruefeAbgabe .drogistOderGewerbetreibender frei (.fernabsatzInsEWR true true) true = .fernabsatzVerboten ∧
    pruefeAbgabe .oeffentlicheApotheke ⟨false, false, false, false⟩ .fernabsatzInland true = .fernabsatzVerboten := by
  decide

/-- Der Fernabsatz-Teil erlaubt nichts, was nicht Fernabsatz ist. -/
theorem amg_kein_fernabsatzweg (p : Produkt) (z : Bool) : pruefeFernabsatz .oeffentlicheApotheke p .persoenlich z = .fernabsatzVerboten := rfl

end AustrianLawLean.AMG.Abgabe
