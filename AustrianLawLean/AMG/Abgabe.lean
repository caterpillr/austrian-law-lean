/-!
# Arzneimittel: Abgabe, Apothekenvorbehalt, Selbstbedienung und Fernabsatz (§§ 57, 59, 59a AMG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Arzneimittelgesetz (AMG, Gesetzesnummer 10010441): § 57 (`NOR40259212`), § 59 (`NOR40256829`),
§ 59a (`NOR40256830`), § 59 Abs 10 steht in `NOR40256829`; dazu Apothekengesetz (ApoG, `L`-Nummer 10010169) § 28 (`NOR40180740`). Eine Abfrage der Paragraphenliste mit Fassungsdatum 1. Juni 2028 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es
nicht. Die Rezeptpflicht und die Gültigkeit des Rezepts regelt das Rezeptpflichtgesetz (`AMG.Rezeptpflicht`); die Rezeptgebühr § 136 ASVG (`ASVG.Rezeptgebuehr`).

Zitate:
* **§ 59 Abs 1 AMG:** „Arzneimittel dürfen nur durch Apotheken abgegeben werden, sofern in den §§ 57 und 58 oder im folgenden nichts anderes bestimmt ist.“
* **§ 59 Abs 3 AMG:** „[…] jene Arzneimittel zu bestimmen, die selbst bei einer nach den Erfahrungen des täglichen Lebens vorhersehbaren nicht bestimmungsgemäßen Verwendung keine
  Gefährdung der Gesundheit oder des Lebens besorgen lassen und daher durch Drogisten oder durch Gewerbetreibende, die gemäß Gewerbeordnung 1994 zur Herstellung von
  Arzneimitteln berechtigt sind, abgegeben werden dürfen.“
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
* **§ 57 Abs 1 AMG:** „Arzneimittel dürfen vom Hersteller, Depositeur oder Arzneimittel-Großhändler nur abgegeben werden an 1. öffentliche Apotheken, Anstaltsapotheken und tierärztliche
  Hausapotheken, […] 2. Drogisten oder andere Gewerbetreibende, die gemäß § 59 Abs. 3 zur Abgabe von Arzneimitteln befugt sind, 3. Hersteller ausschließlich zum Zweck der Herstellung von
  Arzneimitteln oder soweit sie gemäß der Gewerbeordnung 1994 zum Handel mit Arzneimitteln befugt sind, 4. Arzneimittel-Großhändler, 5. Gebietskörperschaften […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AMG §59" --gericht Vwgh` (5 Treffer, 9. Dezember 2026). Die Rechtssätze betreffen die Abgrenzungsverordnung 1995 (Abgabe durch Drogisten) und das Verwaltungsstrafrecht, nicht die hier
modellierte Regel (Beispiel: VwGH 99/10/0127, ECLI:AT:VWGH:1999:1999100127.X01: „Andere Arzneimittel unterliegen nicht der AbgrenzungsV 1995.“, zur früheren Verordnung auf Grund des § 59 Abs 3). Das Modell führt die
Freigabe für Drogisten als Parameter (`drogistenfreigabe`).

## Annahmen (Lesart)

* **Freigabe für Drogisten:** Welche Arzneimittel Drogisten abgeben dürfen, bestimmt eine Verordnung nach § 59 Abs 3; ob sie vorliegt und ob das Bundesamt nach Abs 5 oder 6 per Bescheid die Apothekenpflicht
  festgelegt oder aufgehoben hat, ist Parameter (`drogistenfreigabe`).
* **Fernabsatz:** Der Wortlaut des Abs 9 Z 1 verlangt „öffentliche Apotheken“ innerhalb Österreichs und das Anzeigeverfahren nach § 59a Abs 2 (§ 59a Abs 1 nennt § 59 Abs 9 Z 1 und Abs 10); bei der Abgabe aus einer
  EWR-Apotheke nach Österreich (Abs 9 Z 2) verlangt das Gesetz die Befugnis nach dem dortigen Recht (Parameter `befugtDort`), nicht die österreichische Anzeige.
* **Hausapotheken und Anstaltsapotheken:** Ärzte dürfen mit einer Hausapotheke nach § 28 Abs 1 ApoG Arzneimittel abgeben; Anstaltsapotheken sind Apotheken im Sinn des § 59 Abs 1. Beide sind keine „anderen“ Abgeber: das Modell entscheidet sie nicht (Abgeber `hausapothekeOderAnstaltsapotheke`, Ergebnis `nichtGeprueft`; für die Hausapotheke `ApothekenG.Hausapotheke`).
* **Anzeige:** `anzeigeErstattet` heißt: Die Anzeige nach § 59a Abs 2 Satz 1 ist vor Aufnahme der Tätigkeit erstattet und auf dem Stand (Änderungen sind nach Satz 2 unverzüglich angezeigt). Die Webseiten-Anforderungen des Abs 3 und die Regeln des Abs 5 bis 7 prüft das Modell nicht; `zulaessig` heißt deshalb: zulässig nach den geprüften Merkmalen.
* **Selbstbedienung:** „in Selbstbedienung“ gilt nach dem Wortlaut für jede Abgabe, auch durch Apotheken (Abs 8 steht vor den Ausnahmen des Abs 9, die nur das Fernabsatzverbot betreffen).

## Befunde

* **Selbstbedienung ist nie zulässig (`selbstbedienung_nie_zulaessig`):** Auch Apotheken dürfen Arzneimittel nicht in Selbstbedienung abgeben; die Ausnahmen des Abs 9 betreffen nur den Fernabsatz.
* **Rezeptpflichtige Arzneimittel gibt es nie im Fernabsatz (`rezeptpflichtig_nie_im_fernabsatz`):** Abs 9 nimmt nur „nicht rezeptpflichtige“ Arzneispezialitäten vom Verbot aus.
* **Drogisten geben nie Rezeptpflichtiges ab (`drogist_nie_rezeptpflichtig`):** Die Abgabe durch Drogisten ist nur für die Arzneimittel einer Verordnung nach Abs 3 möglich, die „keine Gefährdung der Gesundheit oder des Lebens
  besorgen lassen“, und rezeptpflichtige Arzneimittel dürfen nach § 1 Abs 5 Rezeptpflichtgesetz nur in Apotheken abgegeben werden (`AMG.Rezeptpflicht.apothekenvorbehalt`); das Modell lässt rezeptpflichtige Arzneimittel deshalb nie zu (Modellentscheidung, im Satz als Bedingung `rezeptpflichtig` enthalten).
* **Sätze, die nur die Definition entfalten**, sind in den Docstrings als „ausgewiesen“ gekennzeichnet; das gilt für alle Befund-Sätze dieses Moduls.
* **Fernabsatz ohne Anzeige ist verboten (`fernabsatz_ohne_anzeige_verboten`):** Eine öffentliche Apotheke im Inland darf nur nach der Anzeige beim Bundesamt (§ 59a Abs 2) Arzneispezialitäten im Fernabsatz anbieten.

## Nicht modelliert

* Der Fernabsatz in das Gebiet einer anderen EWR-Vertragspartei durch öffentliche Apotheken (§ 59 Abs 10: das Modell kennt dafür keinen Kanal; ein solcher Versand würde als `fernabsatzInland` fälschlich verboten, wenn die Spezialität in Österreich nicht zugelassen ist), die apothekeneigenen Arzneispezialitäten (§ 59 Abs 2), Kontaktlinsenflüssigkeiten und medizinische Gase (Abs 4, 7), die Änderungsanzeige als eigener Tatbestand (§ 59a Abs 2 Satz 2),
  die Abgabe von Ärztemustern (§ 58), die Ausnahmen des § 57 Abs 1 Z 5 bis 10 und Abs 2 bis 8 (Gebietskörperschaften, Bundesheer, Krankenanstalten ohne Anstaltsapotheke u. a.), radioaktive Arzneimittel, die Abgabe in Handelspackungen (§ 61), die
  Anforderungen an die Webseite (§ 59a Abs 3), Menge, Verpackung und Auslieferung im Fernabsatz (§ 59a Abs 5 bis 7), Beratung, die Hausapotheken der Ärzte (`ApothekenG.Hausapotheke`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AMG.Abgabe

/-- Wer an Verbraucher abgibt. -/
inductive Abgeber where
  /-- Eine öffentliche Apotheke im Inland. -/
  | oeffentlicheApotheke
  /-- Ein Drogist oder ein Gewerbetreibender, der nach der Gewerbeordnung zur Herstellung von Arzneimitteln berechtigt ist (§ 59 Abs 3). -/
  | drogistOderGewerbetreibender
  /-- Eine ärztliche Hausapotheke (§ 28 ApoG) oder eine Anstaltsapotheke: im Modell nicht entschieden (Ergebnis `nichtGeprueft`). -/
  | hausapothekeOderAnstaltsapotheke
  /-- Jeder andere (etwa eine Drogerie, ein Supermarkt, eine Privatperson); keine Apotheke und keine ärztliche Hausapotheke. -/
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
  deriving DecidableEq, Repr

/-- Das Arzneimittel, soweit es für die Abgabe zählt. -/
structure Produkt where
  /-- Rezeptpflichtig (Verordnung nach § 1 oder Festsetzung nach § 2 Rezeptpflichtgesetz). -/
  rezeptpflichtig : Bool
  /-- In Österreich zugelassen oder registriert (§ 59 Abs 9). -/
  zugelassenOderRegistriert : Bool
  /-- Von einer Verordnung nach § 59 Abs 3 für Drogisten freigegeben und nicht per Bescheid nach Abs 5 den Apotheken vorbehalten (Parameter). -/
  drogistenfreigabe : Bool

/-- Ergebnis der Prüfung der Abgabe an Verbraucher. Jedes Verbot hat einen eigenen Grund. -/
inductive Abgabeergebnis where
  /-- Die Abgabe ist nach § 59 und § 59a zulässig, soweit das Modell sie prüft (Webseiten-Anforderungen, Menge, Verpackung nicht). -/
  | zulaessig
  /-- Nur Apotheken dürfen abgeben (§ 59 Abs 1). -/
  | nurDurchApotheke
  /-- Selbstbedienung ist verboten (§ 59 Abs 8). -/
  | selbstbedienungVerboten
  /-- Fernabsatz ist verboten (§ 59 Abs 8; keine Ausnahme des Abs 9 trifft zu). -/
  | fernabsatzVerboten
  /-- Fernabsatz ist grundsätzlich zulässig, aber die Anzeige nach § 59a Abs 2 fehlt (§ 59a Abs 1). -/
  | fernabsatzOhneAnzeige
  /-- Der Abgeber ist eine ärztliche Hausapotheke oder eine Anstaltsapotheke: nicht entschieden (nicht „verboten“, nicht „zulässig“). -/
  | nichtGeprueft
  deriving DecidableEq, Repr

/-- Der Fernabsatz-Teil der Prüfung: Produkt (Abs 9: zugelassen oder registriert, nicht rezeptpflichtig), Abgeber und Anzeige (§ 59a Abs 1 und 2). -/
def pruefeFernabsatz (a : Abgeber) (p : Produkt) (kanal : Kanal) (anzeigeErstattet : Bool) : Abgabeergebnis :=
  if !(p.zugelassenOderRegistriert && !p.rezeptpflichtig) then .fernabsatzVerboten
  else match kanal with
    | .fernabsatzInland =>
        if a = .oeffentlicheApotheke then (if anzeigeErstattet then .zulaessig else .fernabsatzOhneAnzeige)
        else .fernabsatzVerboten
    | .fernabsatzAusEWR befugt => if befugt then .zulaessig else .fernabsatzVerboten
    | _ => .fernabsatzVerboten

/-- § 59 Abs 1, 3, 8 und 9, § 59a Abs 1 und 2: Darf der Abgeber das Arzneimittel auf diesem Weg an Verbraucher abgeben? `anzeigeErstattet`: Die öffentliche Apotheke hat den
    Fernabsatz dem Bundesamt vor Aufnahme der Tätigkeit angezeigt (§ 59a Abs 2). -/
def pruefeAbgabe (a : Abgeber) (p : Produkt) (kanal : Kanal) (anzeigeErstattet : Bool) : Abgabeergebnis :=
  match kanal with
  | .selbstbedienung => .selbstbedienungVerboten
  | .persoenlich =>
      match a with
      | .oeffentlicheApotheke => .zulaessig
      | .drogistOderGewerbetreibender => if p.drogistenfreigabe && !p.rezeptpflichtig then .zulaessig else .nurDurchApotheke
      | .hausapothekeOderAnstaltsapotheke => .nichtGeprueft
      | .andere => .nurDurchApotheke
  | k => pruefeFernabsatz a p k anzeigeErstattet

/-- Befund: Selbstbedienung ist nie zulässig, auch nicht in der Apotheke. (ausgewiesen: entfaltet die Definition) -/
theorem selbstbedienung_nie_zulaessig (a : Abgeber) (p : Produkt) (z : Bool) :
    pruefeAbgabe a p .selbstbedienung z = .selbstbedienungVerboten := rfl

/-- Befund: Rezeptpflichtige Arzneimittel werden nie im Fernabsatz abgegeben. (ausgewiesen: entfaltet die Definition) -/
theorem rezeptpflichtig_nie_im_fernabsatz (a : Abgeber) (p : Produkt) (h : p.rezeptpflichtig = true) (b : Bool) (z : Bool) :
    pruefeAbgabe a p .fernabsatzInland z = .fernabsatzVerboten ∧ pruefeAbgabe a p (.fernabsatzAusEWR b) z = .fernabsatzVerboten := by
  simp [pruefeAbgabe, pruefeFernabsatz, h]

/-- Befund: Drogisten geben nie rezeptpflichtige Arzneimittel ab (persönliche Abgabe). (ausgewiesen: entfaltet die Definition) -/
theorem drogist_nie_rezeptpflichtig (p : Produkt) (h : p.rezeptpflichtig = true) (z : Bool) :
    pruefeAbgabe .drogistOderGewerbetreibender p .persoenlich z = .nurDurchApotheke := by
  simp [pruefeAbgabe, h]

/-- Befund: Eine öffentliche Apotheke im Inland braucht für den Fernabsatz die Anzeige nach § 59a Abs 2. (ausgewiesen: entfaltet die Definition) -/
theorem fernabsatz_ohne_anzeige_verboten (p : Produkt) (h1 : p.rezeptpflichtig = false) (h2 : p.zugelassenOderRegistriert = true) :
    pruefeAbgabe .oeffentlicheApotheke p .fernabsatzInland false = .fernabsatzOhneAnzeige := by
  simp [pruefeAbgabe, pruefeFernabsatz, h1, h2]

/-- Beispiele: Alle Ausgänge. Ein nicht rezeptpflichtiges, zugelassenes Mittel: Apotheke persönlich zulässig; Drogist nur mit Freigabe; Selbstbedienung verboten; Fernabsatz der angezeigten
    Apotheke zulässig, ohne Anzeige nicht; Fernabsatz durch einen Drogisten verboten; aus einer befugten EWR-Apotheke zulässig. -/
theorem abgabe_beispiele :
    let frei : Produkt := ⟨false, true, true⟩
    let ohneFreigabe : Produkt := ⟨false, true, false⟩
    let rezept : Produkt := ⟨true, true, false⟩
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
    pruefeAbgabe .hausapothekeOderAnstaltsapotheke frei .persoenlich false = .nichtGeprueft := by
  decide

/-! ## § 57 Abs 1: Abgabe durch Hersteller, Depositeur und Großhändler -/

/-- An wen der Hersteller, Depositeur oder Arzneimittel-Großhändler abgeben will. -/
inductive Abnehmer where
  /-- Öffentliche Apotheken, Anstaltsapotheken und tierärztliche Hausapotheken (Z 1). -/
  | apotheke
  /-- Drogisten oder andere Gewerbetreibende, die nach § 59 Abs 3 zur Abgabe befugt sind (Z 2). -/
  | drogistBefugt
  /-- Hersteller, nur zum Zweck der Herstellung oder soweit zum Handel befugt (Z 3). -/
  | hersteller
  /-- Arzneimittel-Großhändler (Z 4). -/
  | grosshaendler
  /-- Ein Verbraucher, eine Privatperson oder ein Unternehmen, das in keiner Ziffer genannt ist. -/
  | verbraucher
  /-- Ein Abnehmer der Z 5 bis 10 (Gebietskörperschaften, Bundesheer, wissenschaftliche Institute u. a.) oder der Abs 2 bis 8: im Modell nicht entschieden. -/
  | sonstigerGenannter
  deriving DecidableEq, Repr

/-- Ergebnis zur Abgabe im Großhandel. Was das Modell nicht entscheidet, ist ein eigenes Ergebnis, nie „erlaubt“. -/
inductive Belieferung where
  /-- Der Abnehmer steht in Z 1 bis 4. -/
  | erlaubt
  /-- Der Abnehmer steht in keiner Ziffer des Abs 1: verboten (§ 57 Abs 1 „nur“). -/
  | verboten
  /-- Die Z 5 bis 10 und Abs 2 bis 8 sind nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 57 Abs 1 Z 1 bis 4: Darf der Hersteller, Depositeur oder Großhändler an diesen Abnehmer abgeben? -/
def belieferung : Abnehmer → Belieferung
  | .apotheke => .erlaubt
  | .drogistBefugt => .erlaubt
  | .hersteller => .erlaubt
  | .grosshaendler => .erlaubt
  | .verbraucher => .verboten
  | .sonstigerGenannter => .nichtModelliert

/-- Beispiele: Jeder Ausgang. -/
theorem belieferung_beispiele :
    belieferung .apotheke = .erlaubt ∧ belieferung .verbraucher = .verboten ∧ belieferung .sonstigerGenannter = .nichtModelliert := by
  decide

end AustrianLawLean.AMG.Abgabe
