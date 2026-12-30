import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Chancengleichheitsgesetz (K-ChG): Personen, Mindestbetrag, Hilfe zum Lebensunterhalt

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Abruf vom 29. Dezember 2026 (LGBl. Nr. 8/2010, Gesetzesnummer 20000218). Quellen (RIS, Landesnormen, CC BY 4.0):
§ 5 (LKT40018031), § 5 Abs 8 bis 13 (dieselbe Fassung), § 7 (LKT40019857), § 8 (LKT40019890).
Wortlaut der Bestimmungen aus dem Volltext des RIS-Abrufs.

## Geltungsbeginn

* § 5 (Personen): diese Fassung seit 1. 5. 2023 (RIS-Index). Davor galten andere Fassungen, nicht verglichen.
* § 5 Abs 8 bis 13 (Verlegung): dieselbe Fassung seit 1. 5. 2023; siehe `KtnChancG.Verlegung`.
* § 7 (Mindestbetrag Abs 9): diese Fassung seit 29. 11. 2024. Für frühere Daten gibt `mindestbetrag` `none`.
* § 8 (Lebensunterhalt, Prozentsätze Abs 2): diese Fassung seit 1. 1. 2025. Für frühere Daten gibt `ab2025` `none`.

Die Funktionen mit einem Datum nehmen es als `stichtag` und geben ein Ergebnis nur für die geprüfte Fassung aus.

## Eingaben, die das Gesetz nicht selbst beantwortet

* Der Netto-Ausgleichszulagen-Richtsatz für Alleinstehende pro Monat (§ 8 Abs 2) ist ein Betrag in Cent,
  der außerhalb dieses Gesetzes festgesetzt wird (§ 293 ASVG); er ist **Eingabe** (`richtsatz`).
* Ob ein Krankenhaus-, Suchtkrank- oder Rehabilitationsaufenthalt nach § 5 Abs 7 vorliegt, ist in der Eingabe `hauptwohnsitzUndAufenthalt`
  schon berücksichtigt (die Tatsache, nicht die Rechtsfolge).
* Die Frage, ob Einkommen oder Vermögen den Anspruch ausschließt (§ 6 Abs 3 bis 10), ist nicht modelliert; das Ergebnis
  gilt für Personen ohne eigenes Einkommen und Vermögen oder mit der Berücksichtigung durch die Eingabe.

## Befunde

* **Fremde, die nicht asylberechtigt sind, brauchen fünf Jahre Aufenthalt.** Nach § 5 Abs 3 müssen sie dauerhaft niedergelassen und seit
  mindestens fünf Jahren tatsächlich und rechtmäßig im Bundesgebiet sein. Fehlt das, gibt es Leistungen nur, wenn die Gleichstellung
  nach Abs 4 zwingend geboten ist, oder wenn die Landesregierung nachsieht (Abs 6). Das Modell gibt dann `offen` aus, nie ‚nein‘:
  Abs 6 sieht ein Ermessen vor, das wir nicht ausüben (`personVoraussetzung`).
* **Der Mindestbetrag von fünf Euro im Monat** (§ 7 Abs 9) wirkt wie eine Schwelle: darunter gibt es nach dem Wortlaut keinen Anspruch
  auf Leistungen nach § 8 (`mindestbetrag`, Beispiel 499 und 500 Cent).
* **Prozentsätze ohne Rundungsregel** (§ 8 Abs 2). Ergibt ein Prozentsatz keine ganzen Cent, sagt das Gesetz nicht, wie zu runden ist.
  Bei 21 vH und 18 vH trifft das für die meisten echten Netto-Richtsätze zu. `anteil` gibt dann `none` aus, nicht einen gerundeten Betrag (Beispiel: 123,45 Euro zu 21 vH). Das ist ein Befund gegen den Wortlaut,
  keine Auslegung (die gelesenen Entscheidungen runden ohne Begründung auf ganze Cent); `anteil_exakt` zeigt, dass ein Ergebnis genau
  dem Produkt entspricht.

## Rechtsprechung

Stichprobe: Suche nach Gesetzestitel und den Normen § 5, § 6a, § 7 und § 8 (Lvwg und Vwgh, Abfrage vom 29. 12. 2026; nur die
jüngsten Treffer abgerufen). Die folgenden Entscheidungen wurden im Text gelesen; keine widerspricht der Rechnung des Modells.
* **LVwG Kärnten 21. 8. 2025, KLVwG-533/5/2025** (ECLI:AT:LVWGKA:2025:KLVwG.533.5.2025): Das Deutsch-Österreichische Fürsorgeabkommen erweitert § 5 K-ChG. Solche völkerrechtlichen
  Ansprüche sind nicht modelliert; das Modell antwortet ohne ‚zwingend‘ `offen`, nie ‚nein‘.
* **LVwG Kärnten 7. 2. 2018, KLVwG-2099/7/2017** (ECLI:AT:LVWGKA:2018:KLVwG.2099.7.2017) und **KLVwG-2100/6/2017**
  (ECLI:AT:LVWGKA:2018:KLVwG.2100.6.2017): ergingen zu § 8 in einer früheren Fassung.
* **VwGH 15. 3. 2024, Ra 2023/10/0019** (ECLI:AT:VWGH:2024:RA2023100019.L01): Taschengeld und Familienbeihilfe, nicht modelliert.
* **VwGH 8. 7. 2025, Ra 2024/10/0151** (ECLI:AT:VWGH:2025:RA2024100151.L01): Wegfall der Anrechnung des Elterneinkommens nach dem früheren § 6 Abs 1 lit b, nicht modelliert.
* **VwGH Ra 2024/10/0148** (30. 3. 2026) und **Ra 2024/10/0062** (28. 3. 2025) betreffen § 8 Abs 2 (Zusammenrechnung der
  Prozentsätze; alleinstehend oder Haushaltsgemeinschaft) und widersprechen dem Modell nicht.

## Nicht modelliert

* § 5 Abs 2 (Obdachlose mit Hauptwohnsitzbestätigung): Tatsache, als Eingabe `hauptwohnsitzUndAufenthalt` zu führen.
* § 5 Abs 4 und Abs 6 als Rechtsanspruch: das Modell sagt ‚offen‘, wo die Landesregierung nachsehen könnte; ein Rechtsanspruch
  fällt nach Abs 6 weg, der Umfang ist Ermessen.
* § 6a (Kürzung von Leistungen) ganz: Abs 1 verlangt die Leistung nur in dem „unerlässlichen Ausmaß“, Abs 4 die stufenweise
  Kürzung je § 8-Betrag, Abs 5 die Vermögenskürzung mit Freibetrag. Die Kürzung wird in diesem Paket nicht geprüft.
* § 8 Abs 4 (die Summe nach Abs 2 lit b wird auf alle volljährigen Personen gleichmäßig verteilt) und § 8 Abs 2 lit b (Haushalt) und
  Abs 7 (Erhöhung um 10 vH bzw. 7 vH je Person) und Abs 9 (Taschengeld in stationären Einrichtungen).
* § 5 Abs 10 und 12 (Zuzug nach Kärnten) und § 5 Abs 13 als Bedingung der Zuzugsfristen: nicht modelliert.
* § 25 Abs 4 (Bemessung des Betrags nach § 8 ab dem Tag des Antrags, Monat zu 30 Tagen), § 29 Abs 5 und § 29a Abs 4 (Fristen).
* § 6 (Einkommen und Vermögen, Freibeträge, Bemessung); § 6 Abs 4 lit d und f (Kostenbeitrag) und die Verordnung nach Abs 10.
* § 6 Abs 8 lit b (Freibetrag für Ersparnisse).
* § 6a Abs 5 letzter Satz: Ende der Kürzung, wenn der Wert erreicht ist (braucht den Freibetrag des § 6 Abs 8).
* § 7 Abs 2: Rechtsanspruch „nach Maßgabe der … angebotenen und tatsächlich verfügbaren Ressourcen“ ist keine Rechenregel.
* § 8 Abs 2 lit f (Zuschlag für die Nach- und Umschulungsmaßnahme): der Betrag wird jährlich mit dem Anpassungsfaktor nach § 108f ASVG
  vervielfacht, und der Faktor steht nicht im Gesetz.
* § 5a (Subsidiarität gegenüber anderen Leistungen) und § 6 Abs 1 bis 10 außer den oben genannten Stellen: Einkommen und Vermögen,
  Freibeträge, Verordnung nach Abs 10.
* § 7 Abs 5a (Dauerleistung, wenn der Bedarf mehr als drei Monate besteht), § 8 Abs 1 und Abs 3 (Zusatzleistungen).
* § 22 (Mitwirkung), § 26 (Neubemessung, Rückwirkung), § 27 (Einstellung), § 45 bis § 47 (Vereinbarungen mit Leistungserbringern), § 53
  (Übergang früherer Fassungen).
* Leistungen nach §§ 8a bis 16 (Überbrückungshilfe, Krankenversicherung, Therapien, Wohnen, Fahrtkosten).
* @nicht-modelliert 20000218/p5/abs2: Gleichstellung Obdachloser; in der Eingabe zum Aufenthalt enthalten
* @nicht-modelliert 20000218/p5/abs7: medizinisch begründete Aufenthalte; in der Eingabe berücksichtigt
* @nicht-modelliert 20000218/p5/abs10: Zuzug nach Kärnten (Einzelarbeitsplatz), eigene Regel, noch nicht gerechnet
* @nicht-modelliert 20000218/p5/abs12: Zuzug nach Kärnten, Beginn nach dem Monatsende, noch nicht gerechnet
* @nicht-modelliert 20000218/p7/abs1: Liste der Leistungsarten
* @nicht-modelliert 20000218/p7/abs2: Rechtsanspruch nach verfügbaren Ressourcen, keine Rechenregel
* @nicht-modelliert 20000218/p7/abs3: Grundsätze zum Bedarf
* @nicht-modelliert 20000218/p7/abs4: Grundsatz der Nachhaltigkeit
* @nicht-modelliert 20000218/p7/abs5: Leistungsformen, stationär mit Zustimmung; Ermessen
* @nicht-modelliert 20000218/p7/abs5a: Geld- und Sachleistungen, Dauerleistungen; Prognose
* @nicht-modelliert 20000218/p7/abs6: fachgerechte Erbringung
* @nicht-modelliert 20000218/p7/abs7: Eignung der Personen
* @nicht-modelliert 20000218/p7/abs8: Pfändungsverbot und Übertragung mit Zustimmung; nicht gerechnet
* @nicht-modelliert 20000218/p8/abs1: Begriff des Lebens- und Wohnbedarfs
* @nicht-modelliert 20000218/p8/abs2/litb: Prozentsätze für Volljährige in Haushaltsgemeinschaft, Aufteilung nach Abs 4, noch nicht gerechnet
* @nicht-modelliert 20000218/p8/abs2/litf: Zuschlag für Schulungsmaßnahmen, noch nicht gerechnet
* @nicht-modelliert 20000218/p8/abs3: Härtefallleistungen („dürfen“), Ermessen
* @nicht-modelliert 20000218/p8/abs4: Aufteilung der Summe nach lit b
* @nicht-modelliert 20000218/p8/abs5: Alterssicherung („darf“), Ermessen
* @nicht-modelliert 20000218/p8/abs6: Verweis auf § 12 Abs 5 K-SHG 2021
* @nicht-modelliert 20000218/p8/abs7: Erhöhung für Ältere und Pflegende ohne Pension, noch nicht gerechnet
* @nicht-modelliert 20000218/p8/abs8: keine Haushaltsgemeinschaft in betreuten Wohnformen; Tatsache der Eingabe
* @nicht-modelliert 20000218/p8/abs9: Taschengeld in stationären Einrichtungen, noch nicht gerechnet

-/

-- Modultabelle: §§ 5, 7 Abs 9, 8 Abs 2 K-ChG: Personen, Mindestbetrag, Prozentsätze | `mindestbetrag_unter_fuenf_euro`, `anteil_exakt`

namespace AustrianLawLean.KtnChancG

open AustrianLawLean.Grundlagen

/-- Ausschlussgründe nach § 5 Abs 5 lit a bis e. -/
inductive Ausschluss where
  /-- lit a: Personen ohne tatsächlichen Aufenthalt in Kärnten. -/
  | ohneAufenthalt
  /-- lit b: Asylwerber. -/
  | asylwerber
  /-- lit c: ausreisepflichtige Fremde. -/
  | ausreisepflichtig
  /-- lit d: wegen Vorsatztaten zu einer unbedingten Freiheitsstrafe von zumindest sechs Monaten verurteilt, für die Zeit der
      Verbüßung in einer Anstalt. -/
  | strafhaft
  /-- lit e: subsidiär Schutzberechtigte. -/
  | subsidiaerSchutz
  deriving DecidableEq, Repr

/-- Die Tatsachen zur Person (§ 5). Alle Felder sind Pflichtangaben; nichts wird vorausgefüllt. -/
structure Person where
  /-- § 5 Abs 1: Hauptwohnsitz und tatsächlicher Aufenthalt in Kärnten (Abs 7 und 8 schon berücksichtigt). -/
  hauptwohnsitzUndAufenthalt : Bool
  /-- § 5 Abs 3 erster Teil: österreichische Staatsbürgerschaft oder Asylberechtigung. -/
  staatsbuergerOderAsyl : Bool
  /-- § 5 Abs 3 zweiter Teil: dauerhaft niedergelassen und seit mindestens fünf Jahren tatsächlich und rechtmäßig im Bundesgebiet. -/
  niedergelassenFuenfJahre : Bool
  /-- § 5 Abs 5: zutreffende Ausschlussgründe. -/
  ausschluesse : List Ausschluss

/-- Fassung des § 5 seit 1. 5. 2023. Davor `none`. -/
def fassung5 : Datum := ⟨2023, 5, 1⟩

/-- Voraussetzungen der Person (§ 5 Abs 1, 3, 4, 5 und 6). `zwingend` ist die Wertung nach § 5 Abs 4 („zwingend geboten“).
    Ein ‚nein‘ folgt nur aus Abs 1 (auch Abs 5 lit a, ohne tatsächlichen Aufenthalt), denn Abs 6 erlaubt der Landesregierung,
    die Voraussetzungen der Abs 3 bis 5 nachzusehen (Ermessen, daher `offen`).
    @key 20000218/p5/abs1
    @key 20000218/p5/abs3
    @key 20000218/p5/abs4
    @key 20000218/p5/abs5
    @key 20000218/p5/abs6 -/
def personVoraussetzung (stichtag : Datum) (p : Person) (zwingend : Wertung.Wertung) : Option Wertung.Wertung :=
  if Datum.lt stichtag fassung5 then none
  else some
    (if !p.hauptwohnsitzUndAufenthalt || p.ausschluesse.contains .ohneAufenthalt then .nein
     else if !p.ausschluesse.isEmpty then .offen
     else if p.staatsbuergerOderAsyl then .ja
     else if p.niedergelassenFuenfJahre then .ja
     else match zwingend with
       | .ja => .ja
       | _ => .offen)

/-- Fassung seit 29. 11. 2024 (§ 7 Abs 9). Davor `none`. -/
def fassung7 : Datum := ⟨2024, 11, 29⟩

/-- § 7 Abs 9: „Ein Anspruch auf Leistungen gemäß § 8 besteht ab einem errechneten Mindestbetrag von fünf Euro monatlich.“
    Beträge in Cent; 500 Cent sind fünf Euro. Darunter gibt es keinen Anspruch auf § 8-Leistungen (`nein`);
    `ja` heißt nur, dass der Mindestbetrag erreicht ist, nicht dass die übrigen Voraussetzungen vorliegen.
    @key 20000218/p7/abs9 -/
def mindestbetrag (stichtag : Datum) (monatsbetragCent : Nat) : Option Wertung.Wertung :=
  if Datum.lt stichtag fassung7 then none
  else some (if 500 ≤ monatsbetragCent then .ja else .nein)

/-- Fassung seit 1. 1. 2025 (§ 8 Abs 2). Davor `none`. -/
def fassung8 : Datum := ⟨2025, 1, 1⟩

/-- Ergebnis nur für die Fassung ab 1. 1. 2025. -/
def ab2025 (stichtag : Datum) (x : Option Nat) : Option Nat :=
  if Datum.lt stichtag fassung8 then none else x

/-- Anteil von `p` vH eines Betrages in Cent. `none`, wenn der Anteil keine ganzen Cent ergibt: das Gesetz regelt keine Rundung. -/
def anteil (richtsatz p : Nat) : Option Nat :=
  if (richtsatz * p) % 100 = 0 then some (richtsatz * p / 100) else none

/-- § 8 Abs 2 lit a: alleinstehende oder alleinerziehende Person 100 vH des Richtsatzes.
    @key 20000218/p8/abs2/lita
    @key 20000218/p8/abs2/satz1 -/
def alleinstehend (stichtag : Datum) (richtsatz : Nat) : Option Nat :=
  ab2025 stichtag (anteil richtsatz 100)

/-- § 8 Abs 2 lit c: in Haushaltsgemeinschaft lebende unterhaltsberechtigte minderjährige Person, 21 vH.
    @key 20000218/p8/abs2/litc -/
def haushaltMinderjaehrig (stichtag : Datum) (richtsatz : Nat) : Option Nat :=
  ab2025 stichtag (anteil richtsatz 21)

/-- § 8 Abs 2 lit d: Zuschlag für Alleinerziehende nach der Zahl der minderjährigen Personen (1.: 12 vH, 2.: 9 vH, 3.: 6 vH,
    jede weitere: 3 vH). Die Nummer `kind` ist 1-basiert; 0 ist keine Person: `none`.
    @key 20000218/p8/abs2/litd -/
def alleinerziehendZuschlag (stichtag : Datum) (richtsatz kind : Nat) : Option Nat :=
  if kind = 0 then none
  else ab2025 stichtag (anteil richtsatz (if kind = 1 then 12 else if kind = 2 then 9 else if kind = 3 then 6 else 3))

/-- § 8 Abs 2 lit e: behinderungsbedingter Zuschlag pro Person, 18 vH.
    @key 20000218/p8/abs2/lite -/
def behinderungszuschlag (stichtag : Datum) (richtsatz : Nat) : Option Nat :=
  ab2025 stichtag (anteil richtsatz 18)

/-! ## Sätze und Beispiele -/

/-- Ohne Hauptwohnsitz und Aufenthalt in Kärnten gibt es keine Leistung, auch nicht durch eine Nachsicht nach Abs 6.
    (Entfaltet nur die Definition.) -/
theorem personVoraussetzung_nein_ohne_hauptwohnsitz (stichtag : Datum) (p : Person) (zwingend : Wertung.Wertung)
    (hs : Datum.lt stichtag fassung5 = false) (h : p.hauptwohnsitzUndAufenthalt = false) :
    personVoraussetzung stichtag p zwingend = some .nein := by
  simp [personVoraussetzung, hs, h]

example : personVoraussetzung ⟨2027, 1, 1⟩ ⟨true, true, false, []⟩ .offen = some .ja := by decide
example : personVoraussetzung ⟨2027, 1, 1⟩ ⟨true, false, false, [.asylwerber]⟩ .nein = some .offen := by decide
example : personVoraussetzung ⟨2027, 1, 1⟩ ⟨true, false, false, [.ohneAufenthalt]⟩ .ja = some .nein := by decide
example : personVoraussetzung ⟨2027, 1, 1⟩ ⟨true, false, false, []⟩ .nein = some .offen := by decide
example : personVoraussetzung ⟨2027, 1, 1⟩ ⟨true, false, true, []⟩ .nein = some .ja := by decide
example : personVoraussetzung ⟨2023, 4, 30⟩ ⟨true, true, false, []⟩ .nein = none := by decide

/-- Beispiel Mindestbetrag: 499 Cent ist unter fünf Euro, 500 Cent erreicht sie. -/
example : mindestbetrag ⟨2025, 1, 1⟩ 499 = some .nein := by decide
example : mindestbetrag ⟨2025, 1, 1⟩ 500 = some .ja := by decide
example : mindestbetrag ⟨2024, 11, 28⟩ 500 = none := by decide

/-- Ein errechneter Betrag unter 500 Cent begründet keinen Anspruch, sofern die Fassung gilt. (Entfaltet nur die Definition.) -/
theorem mindestbetrag_unter_fuenf_euro (stichtag : Datum) (c : Nat)
    (hs : Datum.lt stichtag fassung7 = false) (hc : c < 500) : mindestbetrag stichtag c = some .nein := by
  have hn : ¬ (500 ≤ c) := by omega
  simp [mindestbetrag, hs, hn]

/-- Beispiel Prozentsatz: 1 000 € zu 70 vH sind 700 €; 123,45 € zu 21 vH ergeben keine ganzen Cent: `none`. -/
example : anteil 100000 70 = some 70000 := by decide
example : anteil 12345 21 = none := by decide

/-- Ergibt ein Anteil einen Betrag, ist er exakt; der Wortlaut rundet nicht. -/
theorem anteil_exakt (r p x : Nat) (h : anteil r p = some x) : x * 100 = r * p := by
  unfold anteil at h
  split at h
  · rename_i hm
    cases h
    exact Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero hm)
  · cases h

/-- Beispiel Alleinerziehende: die dritte minderjährige Person zu 6 vH von 1 000 € sind 60 €; 0 ist keine Person. -/
example : alleinerziehendZuschlag ⟨2025, 6, 1⟩ 100000 3 = some 6000 := by decide
example : alleinerziehendZuschlag ⟨2025, 6, 1⟩ 100000 0 = none := by decide

/-- Alleinstehende 100 vH, Minderjährige 21 vH, Behinderung 18 vH von 1 000 €; die vierte Person 3 vH. -/
example : alleinstehend ⟨2025, 1, 1⟩ 100000 = some 100000 := by decide
example : haushaltMinderjaehrig ⟨2025, 1, 1⟩ 100000 = some 21000 := by decide
example : behinderungszuschlag ⟨2025, 1, 1⟩ 100000 = some 18000 := by decide
example : alleinerziehendZuschlag ⟨2025, 1, 1⟩ 100000 1 = some 12000 := by decide
example : alleinerziehendZuschlag ⟨2025, 1, 1⟩ 100000 2 = some 9000 := by decide
example : alleinerziehendZuschlag ⟨2025, 1, 1⟩ 100000 4 = some 3000 := by decide
example : alleinstehend ⟨2024, 12, 31⟩ 100000 = none := by decide

end AustrianLawLean.KtnChancG
