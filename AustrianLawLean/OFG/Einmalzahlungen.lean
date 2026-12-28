import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zusatz- und Einmalzahlungen: §§ 17b bis 17d, 17f, 17h, 17i, 17k und 17q OFG 1947

Fassung: RIS, geltende Fassung am 27. Dezember 2026. Opferfürsorgegesetz (OFG), BGBl. Nr. 183/1947, Gesetzesnummer 10008113:
§ 17b (`NOR40019750`), § 17c (`NOR40019751`), § 17d (`NOR40019753`, seit 1. 12. 2001), § 17f (`NOR40102109`), § 17h
(`NOR40102111`), § 17i (`NOR40114196`), § 17k (`NOR40189099`), § 17q (`NOR40249296`, seit 30. 12. 2022). Dazu ASVG,
Gesetzesnummer 10008147: § 638 (`NOR40102067`), § 772a (`NOR40248150`), § 776 (`NOR40252085`), § 759b (`NOR40244695`),
§ 771 (`NOR40245135`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 17b OFG** (Auszug): „Die Zusatzzahlung beträgt für Versorgungsberechtigte, die mit dem Ehegatten im gemeinsamen
  Haushalt leben, 141,71 € und für die übrigen Versorgungsberechtigten 94,47 €.“
* **§ 17c Abs 2 OFG** (Auszug): „um den Betrag von 21,80 € zu erhöhen.“
* **§ 17d OFG** (Auszug): „500 S (36,34 €) und für die übrigen Versorgungsberechtigten 350 S (25,44 €)“
* **§ 17f OFG** (Auszug): „die oder deren Ehegatten keinen Anspruch auf eine Ausgleichszulage aus der Pensionsversicherung
  oder eine vom Einkommen abhängige Leistung nach dem Kriegsopferversorgungsgesetz 1957 haben.“
* **§ 638 Abs 1 und 2 ASVG** (Auszug): „Dieser Zuschuss beträgt 210 €.“ und „in der Höhe von 30 € je Monat ab dem
  erstmaligen Ausgleichszulagenbezug bis einschließlich April 2009.“
* **§ 17h Abs 1 OFG** (Auszug): „gebührt für das Jahr 2008 eine Einmalzahlung in Höhe von 150 €.“
* **§ 17i Abs 1 OFG** (Auszug): „eine Einmalzahlung in Höhe von 4,2 % der einkommensabhängigen Rente.“
* **§ 17k Abs 1 OFG** (Auszug): „Anspruch auf eine ungekürzte einkommensabhängige Rente nach diesem Bundesgesetz haben,
  gebührt eine Einmalzahlung in Höhe von 100,00 Euro.“
* **§ 17q Abs 1 OFG** (Auszug): „Die Einmalzahlung für das Kalenderjahr 2022 ist unter sinngemäßer Anwendung des § 772a
  Abs. 1 ASVG zu errechnen.“
* **§ 17q Abs 2 OFG** (Auszug): „Der Teuerungsausgleich gebührt unter der Voraussetzung, dass die in jedem Einzelfall
  zustehende einkommensabhängige Rente den für die versorgungsberechtigte Person zutreffenden Richtsatz gemäß § 293 ASVG
  nicht überschreitet“
* **§ 776 Abs 1 ASVG** (Auszug): „ein Betrag, der von 500 € linear auf 0 € absinkt“

## Geltungsbeginn

§ 19 Abs 5 und 6 OFG setzt § 17b mit 1. Jänner 1998 und § 17c mit 1. Jänner 1999 in Kraft; § 19 Abs 8 Z 1 und 2 setzt
§ 17d mit 1. Dezember 2001 und die Eurofassung der §§ 17b und 17c (Abs 1 und 2) mit 1. Jänner 2002 in Kraft. Die
Eurobeträge der §§ 17b und 17c sind die heutige Fassung; ausgezahlt wurde 1998 und 1999 in Schilling, die Schillingbeträge
sind nicht gelesen. Jede Zahlung ist an einen Bezugsmonat gebunden (Eingabe `bezug`); die Vorschriften sind abgelaufen und
betreffen nur Ansprüche aus diesem Monat.

## Materialien

Die Begründung zum Initiativantrag 3013/A XXVII. GP (parlament.gv.at, gelesen am 27. Dezember 2026) zu § 17q: ‚Zudem
wurden Teuerungsausgleiche von 150 € und 300 € gewährt.‘ und ‚sollen die finanziellen Zuwendungen des ASVG nachvollzogen
werden‘. Materialien zur Fassung vor der Ausschussberatung.

## Rechtsprechung

Abfragen vom 27. Dezember 2026, Rechtssätze: VwGH `OFG §17b`, `§17c`, `§17d`, `§17f`, `§17h`, `§17i`, `§17k` und `§17q` je
kein Treffer, Justiz zu §§ 17b, 17d und 17f keiner.

## Befunde

* **Die Einmalzahlung 2022 kann knapp über 500 € liegen und danach wieder sinken (`sprung_772a_1200`):** 41,67 % von
  1 199,99 € sind 500,04 €, ab 1 200 € sind es 500 €. Lesart: die Prozentsätze steigen und fallen linear zwischen den
  Endwerten jeder Zeile (960 € bis 1 199,99 € und 1 800 € bis 2 250 €).
* **Die Zahlung 2023 springt bei 2 000 € und 2 500 € nicht (`direktzahlung_grenzen`).**
* **Haben beide Ehegatten Anspruch, gibt es im gemeinsamen Haushalt nur eine Zahlung (`paar_nur_einmal`):** §§ 17b bis 17d
  ordnen sie der höheren Leistung zu; bei gleich hohen Leistungen sagt der Text nichts (`offen_bei_gleicher_hoehe`).

**Annahmen:** (1) Beträge in Cent. (2) Wer „Versorgungsberechtigte“ ist, `bezug`, der gemeinsame Haushalt und die
Ausgleichszulage sind Eingaben. (3) Beim Zusatz nach § 17c Abs 2 gilt die Erhöhung nur für Personen mit Zahlung nach
Abs 1. (4) **Lesart** zu § 17q Abs 2: Der Teuerungsausgleich ist die Summe der beiden ASVG-Ausgleiche (150 € und 300 €);
der Wortlaut „betraglich festzusetzen“ nennt keine Summe.

## Nicht modelliert

* §§ 17e, 17g und 17l bis 17p (Anpassung: `OFG.Anpassung`); § 17j (Verweis auf § 113h KOVG).
* Die Auszahlungstermine und die Befreiungen von Einkommensteuer, Krankenversicherungsbeitrag und Pfändung (§§ 17h Abs 3,
  17i Abs 3, 17k Abs 3, 17q Abs 4 und 5) rechnen keinen Betrag.
* § 638 Abs 1 Satz 3 ASVG, zweiter Halbsatz (Witwen- bzw. Witwerpension neben Waisenpensionen im gemeinsamen Haushalt: nur
  zur Witwen- bzw. Witwerpension): `energiezuschuss` unterscheidet keine Waisen; angenommen ist, dass keine Waisenleistung im
  Haushalt zusammentrifft.
* § 17q Abs 3 nimmt „Abs. 1 letzter Satz“ sinngemäß: Basis ist die laufende Rente (Eingabe).
* Rundung der Prozentrechnungen: Das Gesetz sagt nichts; die Ergebnisse sind Brüche (Zähler und Nenner in Cent).

## Stellen ohne Modell

@nicht-modelliert 10008113/p17c/abs3: Befreiung bzw. Nichtanrechnung der Zahlung; sie ändert keinen der hier gerechneten Beträge, und die Abgaben- und Einkommensregeln, die sie durchbricht, sind nicht im Modell
@nicht-modelliert 10008113/p17h/abs2: Tag bzw. Weg der Auszahlung; das Modell rechnet nur den Betrag
@nicht-modelliert 10008113/p17h/abs3: Befreiung bzw. Nichtanrechnung der Zahlung; sie ändert keinen der hier gerechneten Beträge, und die Abgaben- und Einkommensregeln, die sie durchbricht, sind nicht im Modell
@nicht-modelliert 10008113/p17i/abs2: Tag bzw. Weg der Auszahlung; das Modell rechnet nur den Betrag
@nicht-modelliert 10008113/p17i/abs3: Befreiung bzw. Nichtanrechnung der Zahlung; sie ändert keinen der hier gerechneten Beträge, und die Abgaben- und Einkommensregeln, die sie durchbricht, sind nicht im Modell
@nicht-modelliert 10008113/p17k/abs2: Tag bzw. Weg der Auszahlung; das Modell rechnet nur den Betrag
@nicht-modelliert 10008113/p17k/abs3: Befreiung bzw. Nichtanrechnung der Zahlung; sie ändert keinen der hier gerechneten Beträge, und die Abgaben- und Einkommensregeln, die sie durchbricht, sind nicht im Modell
@nicht-modelliert 10008113/p17q/abs4: Tag bzw. Weg der Auszahlung; das Modell rechnet nur den Betrag
@nicht-modelliert 10008113/p17q/abs5: Befreiung bzw. Nichtanrechnung der Zahlung; sie ändert keinen der hier gerechneten Beträge, und die Abgaben- und Einkommensregeln, die sie durchbricht, sind nicht im Modell
@nicht-modelliert 10008147/p638/abs3: Auszahlung und Bemessung des Bundesbeitrags; kein Anspruch der berechtigten Person
@nicht-modelliert 10008147/p638/abs4: Befreiung bzw. Nichtanrechnung der Zahlung; sie ändert keinen der hier gerechneten Beträge, und die Abgaben- und Einkommensregeln, die sie durchbricht, sind nicht im Modell
@nicht-modelliert 10008147/p638/abs5: Bescheid nur bei Ablehnung und auf Verlangen: Verfahrensregel, die § 17f nur entsprechend übernimmt und die das Modul nicht rechnet
@nicht-modelliert 10008147/p772a/abs2: Gesamtpensionseinkommen aus der Pensionsversicherung; § 17q Abs 1 letzter Satz OFG setzt an seine Stelle die laufende Rente
@nicht-modelliert 10008147/p772a/abs3: Tag bzw. Weg der Auszahlung; das Modell rechnet nur den Betrag
@nicht-modelliert 10008147/p772a/abs4: Befreiung bzw. Nichtanrechnung der Zahlung; sie ändert keinen der hier gerechneten Beträge, und die Abgaben- und Einkommensregeln, die sie durchbricht, sind nicht im Modell
@nicht-modelliert 10008147/p776/abs2: Gesamtpensionseinkommen; an seine Stelle tritt nach § 17q Abs 3 OFG die laufende Rente
@nicht-modelliert 10008147/p776/abs3: Tag bzw. Weg der Auszahlung; das Modell rechnet nur den Betrag
@nicht-modelliert 10008147/p776/abs4: Befreiung bzw. Nichtanrechnung der Zahlung; sie ändert keinen der hier gerechneten Beträge, und die Abgaben- und Einkommensregeln, die sie durchbricht, sind nicht im Modell
@nicht-modelliert 10008147/p759b/abs1/z1: § 17q Abs 2 OFG verweist auf § 759b nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p759b/abs1/z2: § 17q Abs 2 OFG verweist auf § 759b nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p759b/abs1/z3: § 17q Abs 2 OFG verweist auf § 759b nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p759b/abs1/s1: § 17q Abs 2 OFG verweist auf § 759b nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p759b/abs1a: § 17q Abs 2 OFG verweist auf § 759b nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p759b/abs2: § 17q Abs 2 OFG verweist auf § 759b nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p759b/abs3: § 17q Abs 2 OFG verweist auf § 759b nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p759b/abs4: § 17q Abs 2 OFG verweist auf § 759b nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p759b/abs5: § 17q Abs 2 OFG verweist auf § 759b nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p759b/abs6: § 17q Abs 2 OFG verweist auf § 759b nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p759b/abs7: § 17q Abs 2 OFG verweist auf § 759b nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p771/abs1/z1: § 17q Abs 2 OFG verweist auf § 771 nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p771/abs1/z2: § 17q Abs 2 OFG verweist auf § 771 nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p771/abs1/z3: § 17q Abs 2 OFG verweist auf § 771 nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p771/abs1/z4: § 17q Abs 2 OFG verweist auf § 771 nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p771/abs1/z5: § 17q Abs 2 OFG verweist auf § 771 nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p771/abs1/s1: § 17q Abs 2 OFG verweist auf § 771 nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p771/abs2: § 17q Abs 2 OFG verweist auf § 771 nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p771/abs3: § 17q Abs 2 OFG verweist auf § 771 nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p771/abs4: § 17q Abs 2 OFG verweist auf § 771 nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p771/abs5: § 17q Abs 2 OFG verweist auf § 771 nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p771/abs6: § 17q Abs 2 OFG verweist auf § 771 nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p771/abs7: § 17q Abs 2 OFG verweist auf § 771 nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls
@nicht-modelliert 10008147/p771/abs8: § 17q Abs 2 OFG verweist auf § 771 nur für die betragliche Festsetzung; die Ansprüche nach dem ASVG selbst sind nicht Gegenstand des Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17b bis 17d, 17f, 17h, 17i, 17k und 17q OFG | `sprung_772a_1200`, `direktzahlung_grenzen`, `paar_nur_einmal`

namespace AustrianLawLean.OFG.Einmalzahlungen

/-- Lage einer versorgungsberechtigten Person in einem Stichmonat der §§ 17b bis 17d. -/
structure Haushaltslage where
  /-- Bezieht im Stichmonat eine vom Einkommen abhängige Leistung nach dem OFG. -/
  bezug : Bool
  /-- Lebt mit dem Ehegatten im gemeinsamen Haushalt (§ 17a Abs 2 nennt die §§ 17b ff. nicht). -/
  gemeinsamerHaushalt : Bool
  /-- Anspruch auf eine zusätzliche Ausgleichszulage (selbst oder im Haushalt lebender Ehegatte). -/
  ausgleichszulage : Bool
  /-- Der im Haushalt lebende Ehegatte bezieht ebenfalls eine solche Leistung. -/
  ehegatteBezieht : Bool
  /-- Eigene Leistung in Cent. -/
  eigene : Nat
  /-- Leistung des Ehegatten in Cent. -/
  andere : Nat
  deriving Repr

/-- Gemeinsamer Kern der §§ 17b bis 17d: Zahlung in Cent an diese Person; `none`, wenn bei zwei Berechtigten mit gleich
hoher Leistung nicht bestimmt ist, wem sie gebührt. -/
def zusatz (mitEhegatte ohne : Nat) (l : Haushaltslage) : Option Nat :=
  if !l.bezug || l.ausgleichszulage then some 0
  else if !l.gemeinsamerHaushalt then some ohne
  else if !l.ehegatteBezieht then some mitEhegatte
  else if l.andere < l.eigene then some mitEhegatte
  else if l.eigene < l.andere then some 0
  else none

/-- § 17b OFG (August 1998): 141,71 € bzw. 94,47 €. @key 10008113/p17b/t1 -/
def zusatz1998 (l : Haushaltslage) : Option Nat := zusatz 14171 9447 l

/-- § 17c Abs 1 OFG (Juli 1999): 65,41 € bzw. 43,60 €. @key 10008113/p17c/abs1 -/
def zusatz1999 (l : Haushaltslage) : Option Nat := zusatz 6541 4360 l

/-- § 17c Abs 2 OFG: Erhöhung um 21,80 € ohne besondere Pensionszulage 1999, sonst um die Differenz zu 21,80 €. `pensionszulage`
in Cent (0: kein Anspruch); nur zu einer Zahlung nach Abs 1. @key 10008113/p17c/abs2 -/
def erhoehung1999 (l : Haushaltslage) (pensionszulage : Nat) : Option Nat :=
  match zusatz1999 l with
  | none => none
  | some 0 => some 0
  | some a => some (a + (2180 - pensionszulage))

/-- § 17d OFG (Dezember 2001): 36,34 € bzw. 25,44 €. @key 10008113/p17d/t1 -/
def zusatz2001 (l : Haushaltslage) : Option Nat := zusatz 3634 2544 l

def alleinstehend : Haushaltslage :=
  { bezug := true, gemeinsamerHaushalt := false, ausgleichszulage := false, ehegatteBezieht := false, eigene := 50000,
    andere := 0 }

theorem betraege_allein :
    zusatz1998 alleinstehend = some 9447 ∧ zusatz1999 alleinstehend = some 4360 ∧ zusatz2001 alleinstehend = some 2544 := by
  decide

theorem erhoehung_1999_ohne_zulage_und_teilweise :
    erhoehung1999 alleinstehend 0 = some 6540 ∧ erhoehung1999 alleinstehend 1000 = some 5540 ∧
    erhoehung1999 alleinstehend 2180 = some 4360 ∧ erhoehung1999 alleinstehend 3000 = some 4360 := by decide

theorem ausgleichszulage_schliesst_aus :
    zusatz1998 { alleinstehend with ausgleichszulage := true } = some 0 ∧
    erhoehung1999 { alleinstehend with ausgleichszulage := true } 0 = some 0 := by decide

def paar : Haushaltslage := { alleinstehend with gemeinsamerHaushalt := true, ehegatteBezieht := true, andere := 40000 }

theorem paar_nur_einmal :
    zusatz1998 paar = some 14171 ∧ zusatz1998 { paar with eigene := 40000, andere := 50000 } = some 0 := by decide

theorem offen_bei_gleicher_hoehe : zusatz2001 { paar with andere := 50000 } = none := by decide

/-- § 17f OFG mit § 638 Abs 1 ASVG: 210 € im November 2008. `l.bezug`: einkommensabhängige Leistung nach dem OFG;
`l.ausgleichszulage`: die Person oder ihr Ehegatte hat eine Ausgleichszulage oder eine einkommensabhängige Leistung nach dem
KOVG. Haben beide Ehegatten im gemeinsamen Haushalt Anspruch, gebührt der Zuschuss nur zur höheren Leistung (§ 638 Abs 1 Satz 3,
entsprechend angewendet). Der Fall mit Waisenpensionen ist nicht modelliert (siehe Kopf).
@key 10008113/p17f
@key 10008147/p638/abs1 -/
def energiezuschuss (l : Haushaltslage) : Option Nat := zusatz 21000 21000 l

/-- § 17f mit § 638 Abs 2 ASVG: 30 € je Monat ab dem erstmaligen Bezug (Dezember 2008 bis April 2009) bis April 2009.
`monat`: 12 für Dezember 2008, 1 bis 4 für 2009. `ausgeschlossen`: Ausgleichszulage oder KOVG-Leistung der Person oder des
Ehegatten (§ 17f). Andere Monate: `none`.
@key 10008147/p638/abs2 -/
def energiezuschussErstmals (ausgeschlossen : Bool) (monat : Nat) : Option Nat :=
  if ausgeschlossen then some 0
  else match monat with
  | 12 => some (5 * 3000)
  | 1 => some (4 * 3000)
  | 2 => some (3 * 3000)
  | 3 => some (2 * 3000)
  | 4 => some 3000
  | _ => none

theorem energiezuschuss_werte :
    energiezuschuss alleinstehend = some 21000 ∧ energiezuschuss { alleinstehend with ausgleichszulage := true } = some 0 ∧
    energiezuschuss paar = some 21000 ∧ energiezuschuss { paar with eigene := 40000, andere := 50000 } = some 0 ∧
    energiezuschussErstmals false 12 = some 15000 ∧ energiezuschussErstmals false 4 = some 3000 ∧
    energiezuschussErstmals true 12 = some 0 ∧ energiezuschussErstmals false 11 = none := by decide

/-- § 17h Abs 1 OFG: 150 € für 2008 bei gewöhnlichem Aufenthalt im Inland, Anspruch im November 2008, ohne Pension und ohne
Einmalzahlung nach dem KOVG. @key 10008113/p17h/abs1 -/
def einmal2008 (inland bezug pensionOderKovg : Bool) : Nat :=
  if inland && bezug && !pensionOderKovg then 15000 else 0

/-- § 17i Abs 1 OFG: 4,2 % der einkommensabhängigen Rente vom Dezember 2009, als Tausendstelcent (`rente` in Cent).
@key 10008113/p17i/abs1 -/
def einmal2010Tausendstel (inland bezug : Bool) (rente : Nat) : Nat :=
  if inland && bezug then rente * 42 else 0

/-- § 17k Abs 1 OFG: 100 € bei ungekürzter Rente im Dezember 2016 und gewöhnlichem Aufenthalt im Inland. @key 10008113/p17k/abs1 -/
def einmal2016 (inland ungekuerzteRente : Bool) : Nat :=
  if inland && ungekuerzteRente then 10000 else 0

theorem einmal_werte :
    einmal2008 true true false = 15000 ∧ einmal2008 false true false = 0 ∧ einmal2008 true true true = 0 ∧
    einmal2010Tausendstel true true 100000 = 4200000 ∧ einmal2016 true true = 10000 ∧ einmal2016 true false = 0 ∧
    einmal2016 false true = 0 := by decide

/-- § 772a Abs 1 ASVG: Einmalzahlung nach der Höhe `x` (Cent) als Bruch in Cent (Zähler, Nenner). Sätze in
Hundertstelprozent: 14,2 % bis 960 €; linear von 14,2 % auf 41,67 % bis 1 199,99 €; 500 € bis 1 799,99 €; linear von 27,77 %
auf 0 % bis 2 250 €; darüber nichts.
@key 10008147/p772a/abs1 -/
def tabelle772a (x : Nat) : Nat × Nat :=
  if x ≤ 96000 then (x * 1420, 10000)
  else if x ≤ 119999 then (x * (1420 * (119999 - x) + 4167 * (x - 96000)), 23999 * 10000)
  else if x ≤ 179999 then (50000, 1)
  else if x ≤ 225000 then (x * 2777 * (225000 - x), 45000 * 10000)
  else (0, 1)

/-- § 776 Abs 1 ASVG: Direktzahlung 2023 nach `x` (Cent) als Bruch in Cent: 30 % bis 1 666,66 €, 500 € bis 2 000 €, linear von
500 € auf 0 € bis 2 500 €, darüber nichts.
@key 10008147/p776/abs1 -/
def tabelle776 (x : Nat) : Nat × Nat :=
  if x ≤ 166666 then (x * 30, 100)
  else if x ≤ 200000 then (50000, 1)
  else if x ≤ 250000 then (50000 * (250000 - x), 50000)
  else (0, 1)

/-- Lage für § 17q: Anspruch im Stichmonat und keine anzurechnende wiederkehrende Leistung aus der Sozialversicherung. -/
def berechtigt17q (renteAnspruch anrechenbareLeistung : Bool) : Bool := renteAnspruch && !anrechenbareLeistung

/-- § 17q Abs 1 OFG: Einmalzahlung 2022 (Oktober 2022) als Bruch in Cent, `rente` die laufende einkommensabhängige Rente.
@key 10008113/p17q/abs1 -/
def einmal2022 (renteAnspruch anrechenbar : Bool) (rente : Nat) : Nat × Nat :=
  if berechtigt17q renteAnspruch anrechenbar then tabelle772a rente else (0, 1)

/-- § 17q Abs 3 OFG: Direktzahlung 2023 (Jänner 2023). @key 10008113/p17q/abs3 -/
def direkt2023 (renteAnspruch anrechenbar : Bool) (rente : Nat) : Nat × Nat :=
  if berechtigt17q renteAnspruch anrechenbar then tabelle776 rente else (0, 1)

/-- § 17q Abs 2 OFG: Teuerungsausgleich in Cent, 450 € (**Lesart**, Annahme 4), wenn die Voraussetzungen des Abs 1 vorliegen
und die Rente den Richtsatz des § 293 ASVG nicht überschreitet. @key 10008113/p17q/abs2
@key 10008147/p759b/abs1/satz1
@key 10008147/p771/abs1/satz1 -/
def teuerungsausgleich (renteAnspruch anrechenbar : Bool) (rente richtsatz : Nat) : Nat :=
  if berechtigt17q renteAnspruch anrechenbar && decide (rente ≤ richtsatz) then 45000 else 0

/-- Zeilengrenzen: 136,32 € bei 960 €, 500,04 € bei 1 199,99 €, 500 € ab 1 200 €. -/
theorem sprung_772a_1200 :
    tabelle772a 96000 = (136320000, 10000) ∧ tabelle772a 119999 = (119999 * (4167 * 23999), 239990000) ∧
    (tabelle772a 119999).1 / (tabelle772a 119999).2 = 50003 ∧ tabelle772a 120000 = (50000, 1) ∧
    tabelle772a 225000 = (0, 450000000) ∧ tabelle772a 225001 = (0, 1) := by decide

/-- 2023: Bei 1 666,66 € sind es 499,998 € (30 %), ab 1 666,67 € 500 €; bei 2 000 € beide Zeilen 500 €. -/
theorem direktzahlung_grenzen :
    tabelle776 166666 = (4999980, 100) ∧ tabelle776 166667 = (50000, 1) ∧ tabelle776 200000 = (50000, 1) ∧
    tabelle776 250000 = (0, 50000) ∧ tabelle776 225000 = (1250000000, 50000) ∧ tabelle776 250001 = (0, 1) := by decide

theorem teuerungsausgleich_grenze :
    teuerungsausgleich true false 110000 110000 = 45000 ∧ teuerungsausgleich true false 110001 110000 = 0 ∧
    teuerungsausgleich true true 100000 110000 = 0 := by decide

/-- Die Lesart zu § 17q Abs 2 (Summe der beiden ASVG-Ausgleiche) und ihre Gegenlesarten liefern verschiedene Beträge: nur der
eine (150 €) oder nur der andere (300 €) Ausgleich wäre weniger als die 450 €, die das Modell ausgibt. -/
theorem teuerungsausgleich_lesarten :
    teuerungsausgleich true false 110000 120000 = 15000 + 30000 ∧ teuerungsausgleich true false 110000 120000 ≠ 15000 ∧
    teuerungsausgleich true false 110000 120000 ≠ 30000 := by decide

theorem anrechenbare_leistung_schliesst_aus (r : Nat) :
    einmal2022 true true r = (0, 1) ∧ direkt2023 true true r = (0, 1) := ⟨rfl, rfl⟩

example : einmal2022 true false 150000 = (50000, 1) ∧ direkt2023 false false 100000 = (0, 1) := by decide

end AustrianLawLean.OFG.Einmalzahlungen
