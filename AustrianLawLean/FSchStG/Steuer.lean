import AustrianLawLean.Grundlagen.Datum

/-!
# Feuerschutzsteuer: Gegenstand, Bemessung, Satz von 8 vH, Pauschalanteile, Erstattung und Säumnisfolgen (§§ 1 bis 7 FSchStG 1952, Fassungen bis 2026, 2027 und ab 2028)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027. Feuerschutzsteuergesetz 1952 (Gesetzesnummer 10003831): § 1 (`NOR12056033`),
§ 2 (`NOR12056034`), § 3 (`NOR40273402`; bis 2026 `NOR12056035`), § 4 (`NOR12056036`), § 9 (`NOR40282574`, BGBl. I Nr. 129/2026).
Die §§ 5 (`NOR40018868`), 6 (`NOR40217563`) und 7 (`NOR12057818`) gelten in ihrer bisherigen Fassung noch 2027; die
Fassungen des BGBl. I Nr. 97/2025 (§ 5 `NOR40273403`, § 6 `NOR40273404`, § 7 `NOR40273405`) gelten erst ab 1. Jänner 2028.
§§ 1, 2 und 4 sind in allen Fassungen dieselben Dokumente.

Zitate:
* **§ 1 Abs 1 FSchStG:** „Der Steuer unterliegt die Entgegennahme von Versicherungsentgelten aus Feuerversicherungen, wenn die versicherten Gegenstände bei der
  Entgegennahme des Versicherungsentgeltes im Inland sind.“
* **§ 1 Abs 3 FSchStG:** „Der Steuer unterliegt nicht die Entgegennahme von Versicherungsentgelten aus Feuerversicherungen bei bäuerlichen Brandschadenversicherungsvereinen,
  die vorwiegend die Gewährung von Sachleistungen (Hand- und Spanndienste) zum Gegenstand haben.“
* **§ 2 Abs 1 FSchStG:** „Versicherungsentgelt im Sinne dieses Gesetzes ist jede Leistung, die für die Begründung und zur Durchführung des Versicherungsverhältnisses an den
  Versicherer zu bewirken ist, mit Ausnahme der vom Versicherungsnehmer gesondert angeforderten Feuerschutzsteuer selbst […]. Zum Versicherungsentgelt gehört nicht, was zur
  Abgeltung einer Sonderleistung des Versicherers oder aus einem sonstigen in der Person des einzelnen Versicherungsnehmers liegenden Grund gezahlt wird […]. Wird das
  Versicherungsentgelt für eine Versicherung, die außer einer Feuerversicherung noch andere Risken umfaßt, nur in einem Gesamtbetrag angegeben, ist Versicherungsentgelt der auf die
  Feuerversicherung entfallende Teil des Gesamtbetrages.“
* **§ 2 Abs 2 FSchStG:** „Wird auf die Prämie ein Gewinnanteil verrechnet und nur der Unterschied zwischen Prämie und Gewinnanteil an den Versicherer gezahlt, so ist dieser
  Unterschiedsbetrag Versicherungsentgelt.“
* **§ 3 Abs 1 und 2 FSchStG:** „Die Steuer wird vom Gesamtbetrag der in jedem Kalendermonat vereinnahmten Versicherungsentgelte berechnet.“ „Der Gesamtbetrag darf um die für
  Rückversicherungen gezahlten Versicherungsentgelte nicht gekürzt werden.“
* **§ 3 Abs 4 FSchStG (ab 1. 1. 2027):** „Wird das Versicherungsentgelt für eine Versicherung, die außer der Feuerversicherung noch andere Versicherungen umfasst, nur in einem
  Gesamtbetrag angegeben und lässt sich der Anteil, der auf die Feuerversicherung entfällt, nicht ermitteln, so kann die Steuer bei der 1. Versicherung für kerntechnische Anlagen von
  46,3 v. H., 2. Versicherung von Elektro-Anlagen und -Geräten von 5 v. H., 3. Haushaltsversicherung von 25 v. H., 4. Kraftfahrzeug-Kaskoversicherung von 0,25 v. H., 5. Kühlgutversicherung
  von 5 v. H., 6. Transport-Lagerversicherung, wenn die einzelne Lagerung länger als zwei Monate währt, von 40 v. H. des Gesamtbetrages berechnet werden.“
* **§ 4 FSchStG:** „Die Steuer beträgt 8 vH des Gesamtbetrages des Versicherungsentgeltes.“
* **§ 5 Abs 1 FSchStG:** „Steuerschuldner ist der Versicherer.“ **§ 5 Abs 3 (bis 2027) und Abs 4 (ab 2028):** „Der Steuerschuldner ist berechtigt, die Steuer bis zur Höhe von
  4 vH des Versicherungsentgeltes neben dem Versicherungsentgelt vom Versicherungsnehmer gesondert anzufordern.“
* **§ 6 Abs 1 FSchStG (bis 2027):** „Der Versicherer (§ 5 Abs. 1) oder der Bevollmächtigte (§ 5 Abs. 2) hat spätestens am 15. Tag (Fälligkeitstag) des auf einen Kalendermonat
  (Anmeldungszeitraum) zweitfolgenden Kalendermonates die Steuer für den Anmeldungszeitraum nach den Prämieneinnahmen selbst zu berechnen. […] Weicht die zeitgerecht entrichtete Abgabe
  von der auf die tatsächlichen Einnahmen entfallenden Abgabe um nicht mehr als ein Prozent ab, so bleibt diese Differenz für die Verpflichtung zur Entrichtung eines Säumniszuschlages
  außer Betracht.“
* **§ 6 Abs 1 und 2 FSchStG (ab 2028):** „Der Steuerschuldner hat spätestens am 15. Tag (Fälligkeitstag) des auf einen Kalendermonat (Anmeldungszeitraum) zweitfolgenden Kalendermonates
  die Steuer für den Anmeldungszeitraum nach den Prämieneinnahmen selbst zu berechnen und abzuführen“; „Weicht die ursprünglich angemeldete und entrichtete Steuer von der berichtigten
  Steuer für einen Anmeldungszeitraum um nicht mehr als fünf Prozent ab, so zieht die Berichtigung keine Säumnisfolgen im Sinne des § 217 Bundesabgabenordnungen (BAO), BGBl. Nr. 194/1961,
  in der jeweils geltenden Fassung, nach sich.“
* **§ 7 FSchStG (bis 2027):** „Wird das Versicherungsentgelt ganz oder zum Teil zurückgewährt, weil die Versicherung vorzeitig aufhört oder das Versicherungsentgelt herabgesetzt worden ist,
  so wird die Steuer auf Antrag insoweit erstattet, als sie bei Berücksichtigung dieser Umstände nicht zu erheben gewesen wäre.“ **(ab 2028):** „Wird das Versicherungsentgelt ganz oder zum Teil
  zurückgezahlt, weil die Versicherung vorzeitig aufhört oder das Versicherungsentgelt oder die Versicherungssumme herabgesetzt worden ist, so wird die Steuer auf Antrag insoweit erstattet,
  als sie bei Berücksichtigung dieser Umstände nicht zu erheben gewesen wäre.“
* **§ 9 Abs 11 FSchStG:** „§ 3 Abs. 4, in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2025, tritt mit 1. Jänner 2027 in Kraft.
  § 5 Abs. 2 bis 5, § 6 und § 7, jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2025, treten mit 1. Jänner 2028 in Kraft.
  Der Bundesminister für Finanzen wird ermächtigt, durch Verordnung das Inkrafttreten dieser Bestimmungen bis zum 1. Jänner 2029 zu verschieben,
  wenn die notwendigen technischen Voraussetzungen für die Vollziehung dieser Bestimmungen noch nicht gegeben sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "FSchStG" --gericht Vwgh --text` (2 Treffer, beide gesichtet; „FSchStG 1952“ liefert 0 Treffer, so führt das RIS die Norm), `--gericht Vfgh`, `Justiz`, `Bvwg`: je 0 Treffer:
* **VwGH 97/17/0311, 25. 1. 1999** (`ECLI:AT:VWGH:1999:1997170311.X01`): »Die Abgabepflicht hinsichtlich der Feuerschutzsteuer entsteht gem § 1 Abs 1 FSchStG mit der Entgegennahme des Versicherungsentgeltes.« »Spätere Änderungen der Bemessungsgrundlage (hier ein so genannter Revisionsnachlass) nach bereits entstandener Steuerschuld können die Steuerschuld weder dem Grunde noch der Höhe
  nach beeinflussen.« Das Modell bildet das ab: Steuer und Fassung hängen am Tag der Entgegennahme (`fassung`); ein späterer Nachlass allein berechtigt nicht zur Erstattung (`nachlass_keine_erstattung`).
* **VwGH 1541/73, 6. 12. 1973** (`ECLI:AT:VWGH:1973:1973001541.X01`): „Ausführungen zur Frage des Versicherungsentgeltes.“ Eine Aussage, auf der das Modell aufbauen könnte, enthält der Rechtssatz nicht.

## Modellannahmen

* Beträge in Cent. Die Steuer ist 8 vH des Versicherungsentgelts, auf volle Cent kaufmännisch gerundet (Lesart 1).
* Das Modell rechnet je Entgelt; die Steuer wird nach § 3 Abs 1 vom Monatsgesamtbetrag berechnet. Bei der Summenbildung entsteht keine andere Steuer als bei Einzelrechnung, außer durch Rundung (`monatssteuer_einzeln`).
* Wo eine Eingabe fehlt, hat das Modell einen eigenen Ausgang (`anteilNichtErmittelbar`), nicht den Wert 0.

## Lesarten

* **Lesart 1 (Rundung):** Das Gesetz sagt nichts über die Rundung der Feuerschutzsteuer. Das Modell rundet die Steuer auf volle Cent kaufmännisch (nach dem Muster des § 204 BAO für festgesetzte Abgaben; für
  die Selbstberechnung gilt es nach dem Wortlaut des § 204 Abs 2 BAO sinngemäß).
* **Lesart 2 (Bezugsgröße der Abweichung):** Die Grenzen von einem Prozent (bis 2027) und fünf Prozent (ab 2028) beziehen sich nach dem Modell auf die richtige Steuer (die auf die tatsächlichen Einnahmen
  entfallende beziehungsweise die berichtigte). Im Wortlaut der Fassung ab 2028 steht keine Bezugsgröße.
* **Lesart 3 (Rückzahlung und Nachlass):** Der Rechtssatz zu 97/17/0311 lässt einen nachträglichen Nachlass die Steuerschuld nicht ändern. Das Modell lässt für ihn keine Erstattung zu und erstattet nach § 7 nur
  bei vorzeitiger Beendigung und bei Herabsetzung (des Entgelts; ab 2028 auch der Versicherungssumme). Wo die Linie zwischen Herabsetzung und Nachlass verläuft, sagt der Rechtssatz nicht.

## Befunde

* **Der Satz ist in allen Fassungen 8 vH, ab 2027 kommen die Pauschalen, erst ab 2028 die neue Erstattung und Toleranz (`satz_alle_fassungen`, `pauschal_nur_ab2027`, `saeumnis_ab2028_grosszuegiger`):**
  Seit 1. Jänner 2027 gelten die Pauschalanteile bei nicht ermittelbarem Feuerversicherungsanteil (§ 3 Abs 4). Die Toleranz von fünf statt einem Prozent und die Erstattung auch bei
  Herabsetzung der Versicherungssumme gelten erst ab 1. Jänner 2028 (§ 9 Abs 11 in der Fassung BGBl. I Nr. 129/2026, `verschoben_auf_2028`).
* **Ohne Anteil kein Betrag vor 2027 (`pauschal_nur_ab2027`):** Wer vor 2027 einen Gesamtbetrag nicht aufteilen kann, findet im Gesetz keine Pauschale; das Modell gibt `anteilNichtErmittelbar` aus.
  Bei der Transport-Lagerversicherung gilt die Pauschale von 40 vH nur, wenn die einzelne Lagerung länger als zwei Monate währt (`transport_kurz_keine_pauschale`).
* **Die Pauschale ist eine Kann-Regel (`pauschal_ist_wahlrecht`):** Wer keine Pauschale wählt und den Anteil nicht ermittelt, hat nach dem Modell ebenfalls `anteilNichtErmittelbar`.
* **Die §§ 5 bis 7 neu sind per Verordnung bis 1. Jänner 2029 verschiebbar (§ 9 Abs 11 Satz 3):** Die Verordnungen dürfen frühestens mit 1. Jänner 2028 zur Anwendung kommen. Eine
  solche Verordnung ist im Modell nicht berücksichtigt; es nimmt das Inkrafttreten am 1. Jänner 2028 an.
* **Die Weiterverrechnung an den Versicherungsnehmer ist höchstens die Hälfte der Steuer (`weiterverrechnung_hoechstens_haelfte`):** 4 vH des Versicherungsentgelts gegenüber 8 vH Steuer.

## Nicht modelliert

* Steuerschuldner und Haftung des Bevollmächtigten oder Fiskalvertreters (§ 5 Abs 2 und 3 in der Fassung ab 2028), Anzeige der Geschäftseröffnung, elektronische Anmeldung und Jahressteuererklärung (§ 6 Abs 3 bis 6),
  Aufzeichnungen und Verzeichnisse, Zuständigkeit des Finanzamts Österreich.
* Die Steuerpflicht nach § 1 Abs 4 FSchStG in Verbindung mit § 1 Abs 2 VersStG 1953 für ausländische Versicherer; die Umrechnung von Fremdwährung (§ 3 Abs 3); die Frage, was eine Feuerversicherung ist (§ 1 Abs 1 und 2).
* Der Umfang der Anteile bei Versicherungen, die nicht in Abs 4 genannt sind: Das Modell lässt dafür keinen Betrag zu.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 7 FSchStG 1952 (8 vH vom Versicherungsentgelt, Pauschalanteile ab 2027, Weiterverrechnung bis 4 vH, Erstattung, Toleranz 1 und 5 Prozent; Fassungen bis 2026, 2027 und ab 2028), VwGH 97/17/0311 | `steuer_beispiele`, `pauschal_beispiele`, `satz_alle_fassungen`, `pauschal_nur_ab2027`, `erstattung_beispiele`, `steuer_nach_erstattung`, `saeumnis_ab2028_grosszuegiger`, `weiterverrechnung_hoechstens_haelfte`

namespace AustrianLawLean.FSchStG.Steuer

open AustrianLawLean.Grundlagen

/-- Kaufmännische Rundung von `z / n`. -/
def rundeKaufm (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-- Die Fassungen des Gesetzes: bis 31. 12. 2026; 2027 (§ 3 Abs 4 neu, §§ 5 bis 7 noch alt); ab 1. 1. 2028 (auch §§ 5 bis 7 in der Fassung
    BGBl. I Nr. 97/2025; § 9 Abs 11). -/
inductive Fassung where
  /-- Bis 31. Dezember 2026. -/
  | bis2026
  /-- Kalenderjahr 2027: Pauschalen ja, Erstattung und Toleranz noch wie bis 2026. -/
  | ab2027
  /-- Ab 1. Jänner 2028 (ohne die Verschiebung durch Verordnung). -/
  | ab2028
  deriving DecidableEq, Repr

/-- Die Fassung nach dem Tag der Entgegennahme des Versicherungsentgelts (die Abgabepflicht entsteht mit der Entgegennahme, VwGH 97/17/0311). -/
def fassung (entgegennahme : Datum) : Fassung :=
  if Datum.le ⟨2028, 1, 1⟩ entgegennahme then .ab2028
  else if Datum.le ⟨2027, 1, 1⟩ entgegennahme then .ab2027 else .bis2026

/-- Die Versicherungen mit Pauschalanteil nach § 3 Abs 4 FSchStG (ab 2027). -/
inductive Pauschalart where
  /-- Z 1: Versicherung für kerntechnische Anlagen, 46,3 v. H. -/
  | kerntechnischeAnlagen
  /-- Z 2: Versicherung von Elektro-Anlagen und -Geräten, 5 v. H. -/
  | elektroAnlagen
  /-- Z 3: Haushaltsversicherung, 25 v. H. -/
  | haushalt
  /-- Z 4: Kraftfahrzeug-Kaskoversicherung, 0,25 v. H. -/
  | kaskoKfz
  /-- Z 5: Kühlgutversicherung, 5 v. H. -/
  | kuehlgut
  /-- Z 6: Transport-Lagerversicherung, 40 v. H., wenn die einzelne Lagerung länger als zwei Monate währt. -/
  | transportLager (laengerAlsZweiMonate : Bool)
  deriving DecidableEq, Repr

/-- Der Pauschalanteil in Zehntausendsteln (46,3 v. H. sind 4 630); `none`, wo das Gesetz keinen nennt (Transport-Lagerversicherung bis zwei Monate). -/
def Pauschalart.zehntausendstel : Pauschalart → Option Nat
  | .kerntechnischeAnlagen => some 4630
  | .elektroAnlagen => some 500
  | .haushalt => some 2500
  | .kaskoKfz => some 25
  | .kuehlgut => some 500
  | .transportLager true => some 4000
  | .transportLager false => none

/-- Das Versicherungsentgelt: ganz Feuerversicherung, gemischt mit bekannten Teilbeträgen oder ein nicht aufteilbarer Gesamtbetrag (Beträge in Cent). -/
inductive Entgelt where
  /-- Reine Feuerversicherung. -/
  | ganz (betrag : Nat)
  /-- Gemischte Versicherung mit angegebenem Feuerteil und übrigem Teil. -/
  | gemischt (feuer uebrige : Nat)
  /-- Gesamtbetrag, dessen Feuerteil sich nicht ermitteln lässt; `pauschal`: die gewählte Pauschale nach § 3 Abs 4 (ab 2027). -/
  | nichtAufteilbar (gesamt : Nat) (pauschal : Option Pauschalart)
  deriving DecidableEq, Repr

/-- Der Grund, aus dem die Entgegennahme nicht der Steuer unterliegt. -/
inductive Grund where
  /-- Die versicherten Gegenstände sind bei der Entgegennahme nicht im Inland (§ 1 Abs 1). -/
  | nichtImInland
  /-- Bäuerlicher Brandschadenversicherungsverein mit überwiegend Sachleistungen (§ 1 Abs 3). -/
  | baeuerlicherVerein
  deriving DecidableEq, Repr

/-- Der Ausgang. -/
inductive Ergebnis where
  /-- Die Entgegennahme unterliegt der Steuer nicht. -/
  | nichtSteuerbar (g : Grund)
  /-- Der Feuerteil ist nicht ermittelt und keine anwendbare Pauschale vorhanden: Das Gesetz nennt keinen Betrag. -/
  | anteilNichtErmittelbar
  /-- Steuer in Cent. -/
  | steuer (cent : Nat)
  deriving DecidableEq, Repr

/-- Die Steuer vom Versicherungsentgelt `basis` in Cent: 8 vH, kaufmännisch gerundet (Lesart 1). -/
def steuerVon (basis : Nat) : Nat := rundeKaufm (8 * basis) 100

/-- Die Steuer für ein Versicherungsentgelt, die Entgegennahme betreffend. `inland`: versicherte Gegenstände bei der Entgegennahme im Inland; `verein`: bäuerlicher Brandschadenversicherungsverein
mit überwiegend Sachleistungen. -/
def steuer (f : Fassung) (inland verein : Bool) (e : Entgelt) : Ergebnis :=
  if inland = false then .nichtSteuerbar .nichtImInland
  else if verein = true then .nichtSteuerbar .baeuerlicherVerein
  else match e with
    | .ganz b => .steuer (steuerVon b)
    | .gemischt fe _ => .steuer (steuerVon fe)
    | .nichtAufteilbar g p =>
      match f, p with
      | .ab2027, some art | .ab2028, some art =>
        match art.zehntausendstel with
        | some z => .steuer (rundeKaufm (8 * (g * z)) 1000000)
        | none => .anteilNichtErmittelbar
      | _, _ => .anteilNichtErmittelbar

/-- Eine Zahlung des Versicherungsnehmers, aufgeteilt nach § 2 Abs 1: was zum Versicherungsentgelt gehört und was nicht. -/
structure Zahlung where
  /-- Prämien, Beiträge, Umlagen und Ähnliches. -/
  praemie : Nat
  /-- Nebenkosten (Kosten für die Ausfertigung des Versicherungsscheines und sonstige Nebenkosten). -/
  nebenkosten : Nat
  /-- Entgelt für eine Sonderleistung oder aus einem in der Person liegenden Grund (zum Beispiel Mahnkosten). -/
  sonderleistung : Nat
  /-- Die vom Versicherungsnehmer gesondert angeforderte Feuerschutzsteuer. -/
  steuerGesondert : Nat
  deriving DecidableEq, Repr

/-- Das Versicherungsentgelt einer Zahlung: ohne Sonderleistung und ohne die gesondert angeforderte Steuer. -/
def Zahlung.versicherungsentgelt (z : Zahlung) : Nat := z.praemie + z.nebenkosten

/-- Der Gesamtbetrag, der in einem Kalendermonat der Steuer zugrunde liegt: Summe der vereinnahmten Versicherungsentgelte, nicht gekürzt um Rückversicherungsentgelte (§ 3 Abs 2). -/
def monatsbetrag (vereinnahmt : List Nat) (_rueckversichert : Nat) : Nat := vereinnahmt.sum

/-- Die Steuer eines Monats (nur reine Feuerversicherung): vom Gesamtbetrag. -/
def monatssteuer (vereinnahmt : List Nat) (rueckversichert : Nat) : Nat :=
  steuerVon (monatsbetrag vereinnahmt rueckversichert)

/-- Der Unterschiedsbetrag zwischen Prämie und Gewinnanteil (§ 2 Abs 2) ist das Versicherungsentgelt. -/
def unterschied (praemie gewinnanteil : Nat) : Nat := praemie - gewinnanteil

/-- Der Fälligkeitstag: der 15. des zweitfolgenden Kalendermonats nach dem Anmeldungszeitraum (§ 6 Abs 1), bezogen auf einen Tag der Entgegennahme. -/
def faelligkeit (entgegennahme : Datum) : Datum :=
  if entgegennahme.monat ≤ 10 then ⟨entgegennahme.jahr, entgegennahme.monat + 2, 15⟩
  else ⟨entgegennahme.jahr + 1, entgegennahme.monat - 10, 15⟩

/-- Die Höchstgrenze der gesondert anforderbaren Steuer in Cent: 4 vH des Versicherungsentgelts, auf ganze Cent abgerundet (§ 5 Abs 3 beziehungsweise Abs 4: „bis zur Höhe von“). -/
def hoechstWeiterverrechnung (entgelt : Nat) : Nat := entgelt * 4 / 100

/-- Der Grund einer Rückzahlung oder Minderung des Entgelts. -/
inductive Rueckgrund where
  /-- Die Versicherung hört vorzeitig auf. -/
  | vorzeitigeBeendigung
  /-- Das Versicherungsentgelt wurde herabgesetzt. -/
  | herabsetzungEntgelt
  /-- Die Versicherungssumme wurde herabgesetzt (nur in der Fassung ab 2028 genannt). -/
  | herabsetzungSumme
  /-- Ein nachträglicher Nachlass nach entstandener Steuerschuld, etwa ein Revisionsnachlass (VwGH 97/17/0311; Lesart 3). -/
  | nachlassNachEntstehung
  deriving DecidableEq, Repr

/-- Ob § 7 die Erstattung für diesen Grund vorsieht (Lesart 3 für den Nachlass). -/
def erstattungsfaehig (f : Fassung) : Rueckgrund → Bool
  | .vorzeitigeBeendigung => true
  | .herabsetzungEntgelt => true
  | .herabsetzungSumme => decide (f = .ab2028)
  | .nachlassNachEntstehung => false

/-- Die Erstattung nach § 7 in Cent bei einem Entgelt von `entgelt` Cent, von dem `rueck` Cent zurückgezahlt wurden: die Steuer, die „nicht zu erheben gewesen wäre“, als Unterschied der beiden Steuern (nicht als Steuer auf den Unterschied). -/
def erstattung (f : Fassung) (g : Rueckgrund) (entgelt rueck : Nat) : Nat :=
  if erstattungsfaehig f g then steuerVon entgelt - steuerVon (entgelt - rueck) else 0

/-- Bleibt die Abweichung zwischen entrichteter und richtiger Steuer in der Toleranz (ein Prozent bis 2027, fünf Prozent ab 2028, bezogen auf die richtige Steuer; Lesart 2), so zieht das keine Säumnisfolgen nach sich. -/
def saeumnisfolgenAusgeschlossen (f : Fassung) (entrichtet richtig : Nat) : Bool :=
  let diff := if entrichtet ≤ richtig then richtig - entrichtet else entrichtet - richtig
  match f with
  | .bis2026 | .ab2027 => decide (diff * 100 ≤ 1 * richtig)
  | .ab2028 => decide (diff * 100 ≤ 5 * richtig)

/-! ## Beispiele (jeder Ausgang kommt vor) -/

/-- Beispiel (alle drei Ausgänge und jede Eingabeart): 1 000 Euro Prämie bringen 80 Euro Steuer; bei gemischter Versicherung zählt nur der Feuerteil; der Gesamtbetrag ohne Aufteilung bringt vor 2027 keinen
Betrag, ab 2027 mit Haushaltspauschale 25 vH von 1 000 Euro, also 20 Euro; nicht im Inland oder bäuerlicher Verein sind nicht steuerbar. -/
theorem steuer_beispiele :
    steuer .bis2026 true false (.ganz 100000) = .steuer 8000 ∧
    steuer .bis2026 true false (.gemischt 40000 60000) = .steuer 3200 ∧
    steuer .bis2026 true false (.nichtAufteilbar 100000 (some .haushalt)) = .anteilNichtErmittelbar ∧
    steuer .ab2027 true false (.nichtAufteilbar 100000 (some .haushalt)) = .steuer 2000 ∧
    steuer .ab2027 true false (.nichtAufteilbar 100000 none) = .anteilNichtErmittelbar ∧
    steuer .ab2027 true false (.nichtAufteilbar 100000 (some (.transportLager false))) = .anteilNichtErmittelbar ∧
    steuer .bis2026 false false (.ganz 100000) = .nichtSteuerbar .nichtImInland ∧
    steuer .bis2026 true true (.ganz 100000) = .nichtSteuerbar .baeuerlicherVerein := by
  decide

/-- Beispiel (alle sechs Pauschalen bei 1 000 Euro, ab 2027): kerntechnisch 46,3 vH (Steuer 37,04 Euro), Elektro 5 vH (4,00 Euro), Haushalt 25 vH (20,00 Euro), Kasko 0,25 vH (0,20 Euro), Kühlgut 5 vH (4,00 Euro),
Transport-Lager mit mehr als zwei Monaten 40 vH (32,00 Euro). -/
theorem pauschal_beispiele :
    steuer .ab2027 true false (.nichtAufteilbar 100000 (some .kerntechnischeAnlagen)) = .steuer 3704 ∧
    steuer .ab2027 true false (.nichtAufteilbar 100000 (some .elektroAnlagen)) = .steuer 400 ∧
    steuer .ab2027 true false (.nichtAufteilbar 100000 (some .haushalt)) = .steuer 2000 ∧
    steuer .ab2027 true false (.nichtAufteilbar 100000 (some .kaskoKfz)) = .steuer 20 ∧
    steuer .ab2027 true false (.nichtAufteilbar 100000 (some .kuehlgut)) = .steuer 400 ∧
    steuer .ab2027 true false (.nichtAufteilbar 100000 (some (.transportLager true))) = .steuer 3200 := by
  decide

/-- Beispiel (Zahlung): Aus 1 000 Euro Prämie, 20 Euro Nebenkosten, 10 Euro Mahnkosten und 80 Euro gesondert angeforderter Steuer sind 1 020 Euro Versicherungsentgelt. -/
theorem zahlung_beispiel :
    (Zahlung.mk 100000 2000 1000 8000).versicherungsentgelt = 102000 := by
  decide

/-- Beispiel (Fassung und Fälligkeit): Die Entgegennahme am 31. 12. 2026 unterliegt der Fassung bis 2026, am 1. 1. 2027 und 31. 12. 2027 der Fassung 2027, am 1. 1. 2028 der
Fassung ab 2028; Entgegennahmen im November und Dezember 2026 sind am 15. 1. beziehungsweise 15. 2. 2027 fällig, eine im Oktober am 15. 12. 2026. -/
theorem fassung_faelligkeit_beispiele :
    fassung ⟨2026, 12, 31⟩ = .bis2026 ∧ fassung ⟨2027, 1, 1⟩ = .ab2027 ∧ fassung ⟨2027, 12, 31⟩ = .ab2027 ∧ fassung ⟨2028, 1, 1⟩ = .ab2028 ∧
    faelligkeit ⟨2026, 11, 5⟩ = ⟨2027, 1, 15⟩ ∧ faelligkeit ⟨2026, 12, 31⟩ = ⟨2027, 2, 15⟩ ∧
    faelligkeit ⟨2026, 10, 1⟩ = ⟨2026, 12, 15⟩ := by
  decide

/-- Beispiel (Erstattung, alle Rückgründe): Bei 1 000 Euro Entgelt und 400 Euro Rückzahlung sind es 32 Euro Erstattung bei vorzeitiger Beendigung und Herabsetzung des Entgelts; die
Herabsetzung der Versicherungssumme erstattet erst ab 2028; ein Nachlass nach Entstehung erstattet nichts. -/
theorem erstattung_beispiele :
    erstattung .bis2026 .vorzeitigeBeendigung 100000 40000 = 3200 ∧
    erstattung .bis2026 .herabsetzungEntgelt 100000 40000 = 3200 ∧
    erstattung .bis2026 .herabsetzungSumme 100000 40000 = 0 ∧
    erstattung .ab2027 .herabsetzungSumme 100000 40000 = 0 ∧
    erstattung .ab2028 .herabsetzungSumme 100000 40000 = 3200 ∧
    erstattung .ab2028 .nachlassNachEntstehung 100000 40000 = 0 := by
  decide

/-- Beispiel (Grenzen der Toleranz): Bei richtiger Steuer von 1 000 Euro ist 990 Euro entrichtet gerade noch tolerabel (ein Prozent), 989,99 Euro nicht; ab 2028 sind es 950 Euro und 949,99 Euro; bei Überzahlung
gilt dasselbe. -/
theorem saeumnis_grenzfaelle :
    saeumnisfolgenAusgeschlossen .bis2026 99000 100000 = true ∧
    saeumnisfolgenAusgeschlossen .bis2026 98999 100000 = false ∧
    saeumnisfolgenAusgeschlossen .bis2026 101000 100000 = true ∧
    saeumnisfolgenAusgeschlossen .ab2027 95000 100000 = false ∧
    saeumnisfolgenAusgeschlossen .ab2028 95000 100000 = true ∧
    saeumnisfolgenAusgeschlossen .ab2028 94999 100000 = false ∧
    saeumnisfolgenAusgeschlossen .ab2028 105001 100000 = false := by
  decide

/-! ## Sätze -/

/-- Der Satz ist in allen Fassungen derselbe: Für ganze und gemischte Versicherungen ist die Steuer in jeder Fassung gleich. -/
theorem satz_alle_fassungen (f g : Fassung) (inland verein : Bool) (b fe u : Nat) :
    steuer f inland verein (.ganz b) = steuer g inland verein (.ganz b) ∧
    steuer f inland verein (.gemischt fe u) = steuer g inland verein (.gemischt fe u) := by
  constructor <;> simp [steuer]

/-- Die Pauschalen gibt es erst ab 2027: Vor 2027 bleibt bei nicht aufteilbarem Gesamtbetrag der Anteil offen, auch wenn eine Pauschale gewählt wird. -/
theorem pauschal_nur_ab2027 (g : Nat) (art : Pauschalart) :
    steuer .bis2026 true false (.nichtAufteilbar g (some art)) = .anteilNichtErmittelbar := by
  simp [steuer]

/-- Die Pauschale ist ein Wahlrecht: Ohne gewählte Pauschale bleibt auch ab 2027 der Anteil offen. -/
theorem pauschal_ist_wahlrecht (g : Nat) :
    steuer .ab2027 true false (.nichtAufteilbar g none) = .anteilNichtErmittelbar := by
  simp [steuer]

/-- Bei der Transport-Lagerversicherung mit Lagerung bis zu zwei Monaten gibt es keine Pauschale. -/
theorem transport_kurz_keine_pauschale (g : Nat) :
    steuer .ab2027 true false (.nichtAufteilbar g (some (.transportLager false))) = .anteilNichtErmittelbar := by
  simp [steuer, Pauschalart.zehntausendstel]

/-- Definitionssatz, ausgewiesen: Bei gemischter Versicherung zählt der übrige Teil nicht (§ 2 Abs 1 letzter Satz): Die Steuer hängt nur vom Feuerteil ab. -/
theorem uebrige_risken_zaehlen_nicht (f : Fassung) (fe u v : Nat) :
    steuer f true false (.gemischt fe u) = steuer f true false (.gemischt fe v) := by
  simp [steuer]

/-- Die Steuer wächst mit dem Entgelt. -/
theorem steuerVon_monoton {a b : Nat} (h : a ≤ b) : steuerVon a ≤ steuerVon b := by
  unfold steuerVon rundeKaufm
  omega

/-- Die Rundung (Lesart) ändert die Steuer um weniger als einen Cent: Sie liegt höchstens einen halben Cent über 8 vH des Entgelts (Beträge in Cent) und um höchstens 0,49 Cent darunter. -/
theorem steuerVon_naeherung (b : Nat) : 100 * steuerVon b ≤ 8 * b + 50 ∧ 8 * b ≤ 100 * steuerVon b + 49 := by
  unfold steuerVon rundeKaufm
  omega

/-- Definitionssatz, ausgewiesen: Rückversicherungsentgelte kürzen den Gesamtbetrag nicht (§ 3 Abs 2): Die Steuer des Monats hängt nicht vom rückversicherten Betrag ab. -/
theorem rueckversicherung_kuerzt_nicht (v : List Nat) (r s : Nat) :
    monatssteuer v r = monatssteuer v s := rfl

/-- Die Monatssteuer ist die Steuer vom Gesamtbetrag; zwei Entgelte zusammen zahlen höchstens einen Cent mehr oder weniger als einzeln (Rundung). -/
theorem monatssteuer_einzeln (a b : Nat) :
    monatssteuer [a, b] 0 + 1 ≥ steuerVon a + steuerVon b ∧ steuerVon a + steuerVon b + 1 ≥ monatssteuer [a, b] 0 := by
  unfold monatssteuer monatsbetrag steuerVon rundeKaufm
  simp only [List.sum_cons, List.sum_nil, Nat.add_zero]
  omega

/-- Die Weiterverrechnung an den Versicherungsnehmer beträgt höchstens die Hälfte der Steuer vom selben Entgelt. -/
theorem weiterverrechnung_hoechstens_haelfte (e : Nat) :
    2 * hoechstWeiterverrechnung e ≤ steuerVon e := by
  unfold hoechstWeiterverrechnung steuerVon rundeKaufm
  omega

/-- Die Erstattung ist höchstens die Steuer. -/
theorem erstattung_hoechstens_steuer (f : Fassung) (g : Rueckgrund) (e r : Nat) :
    erstattung f g e r ≤ steuerVon e := by
  unfold erstattung
  split <;> omega

/-- Nach der Erstattung bleibt die Steuer vom verbleibenden Entgelt (ohne zusätzliche Rundung): Die Erstattung ist die Differenz der beiden Steuern, nicht die Steuer vom Unterschied. -/
theorem steuer_nach_erstattung (f : Fassung) (g : Rueckgrund) (e r : Nat) (h : erstattungsfaehig f g = true) :
    steuerVon e - erstattung f g e r = steuerVon (e - r) := by
  have hm : steuerVon (e - r) ≤ steuerVon e := steuerVon_monoton (Nat.sub_le e r)
  simp only [erstattung, h, ↓reduceIte]
  omega

/-- Lesart 3: Ein nachträglicher Nachlass nach Entstehung der Steuerschuld erstattet keine Steuer (VwGH 97/17/0311). -/
theorem nachlass_keine_erstattung (f : Fassung) (e r : Nat) :
    erstattung f .nachlassNachEntstehung e r = 0 := by
  simp [erstattung, erstattungsfaehig]

/-- Die Fassung ab 2028 ist bei der Toleranz großzügiger: Was bis 2027 ohne Säumnisfolgen bleibt, bleibt es auch ab 2028. -/
theorem saeumnis_ab2028_grosszuegiger (a r : Nat) :
    saeumnisfolgenAusgeschlossen .ab2027 a r = true → saeumnisfolgenAusgeschlossen .ab2028 a r = true := by
  unfold saeumnisfolgenAusgeschlossen
  simp only [decide_eq_true_eq]
  intro h
  split <;> split at h <;> omega

/-- 2027 rechnet bei Erstattung und Toleranz wie bis 2026 (§ 9 Abs 11 Satz 2). -/
theorem verschoben_auf_2028 (g : Rueckgrund) (e r a t : Nat) :
    erstattung .ab2027 g e r = erstattung .bis2026 g e r ∧
    saeumnisfolgenAusgeschlossen .ab2027 a t = saeumnisfolgenAusgeschlossen .bis2026 a t := by
  constructor
  · cases g <;> simp [erstattung, erstattungsfaehig]
  · rfl

/-- Der Fälligkeitstag ist immer der 15. -/
theorem faelligkeit_tag (d : Datum) : (faelligkeit d).tag = 15 := by
  unfold faelligkeit
  split <;> rfl

/-- Nicht-Leerheit des Hauptsatzes: Es gibt ein Entgelt, das eine Steuer von 80 Euro auslöst. -/
theorem steuer_nicht_leer : ∃ f e, steuer f true false e = .steuer 8000 :=
  ⟨.bis2026, .ganz 100000, by decide⟩

end AustrianLawLean.FSchStG.Steuer
