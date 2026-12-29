import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.LandesChancengleichheit

/-!
# Kärntner Chancengleichheitsgesetz (K-ChG): Personen, Kürzung, Mindestbetrag, Hilfe zum Lebensunterhalt

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Abruf vom 29. Dezember 2026 (LGBl. Nr. 8/2010, Gesetzesnummer 20000218). Quellen (RIS, Landesnormen, CC BY 4.0):
§ 5 (LKT40018031), § 5 Abs 8 bis 13 (dieselbe Fassung), § 6a (LKT40018033), § 7 (LKT40019857), § 8 (LKT40019890).
Wortlaut der Bestimmungen aus dem Volltext des RIS-Abrufs (`state/topics/antidiskriminierung-1-rest`), zitiert mit `zitate.py`.

## Geltungsbeginn

* § 5 (Personen) und § 6a (Kürzung): diese Fassung seit 1. 5. 2023 (RIS-Index). Davor galten andere Fassungen, nicht verglichen.
* § 5 Abs 8 bis 13 (Verlegung): dieselbe Fassung seit 1. 5. 2023; siehe `LandesChancengleichheit`.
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

* **Ausländische Personen brauchen fünf Jahre Aufenthalt.** Nach § 5 Abs 3 gilt für Fremde: dauerhaft niedergelassen und seit
  mindestens fünf Jahren tatsächlich und rechtmäßig im Bundesgebiet. Fehlt das, gibt es Leistungen nur, wenn die Gleichstellung
  nach Abs 4 zwingend geboten ist, oder wenn die Landesregierung nachsieht (Abs 6). Das Modell gibt dann `offen` aus, nie ‚nein‘:
  Abs 6 sieht ein Ermessen vor, das wir nicht ausüben (`personVoraussetzung`).
* **Der Mindestbetrag von fünf Euro im Monat** (§ 7 Abs 9) wirkt wie eine Schwelle: darunter gibt es nach dem Wortlaut keinen Anspruch
  auf Leistungen nach § 8 (`mindestbetrag`, Beispiel 499 und 500 Cent).
* **Prozentsätze ohne Rundungsregel** (§ 8 Abs 2). Ergibt ein Prozentsatz keine ganzen Cent, sagt das Gesetz nicht, wie zu runden ist.
  `anteil` gibt dann `none` aus, nicht einen gerundeten Betrag (Beispiel: 123,45 Euro zu 21 vH). Das ist ein Befund gegen den Wortlaut,
  keine Auslegung; `anteil_exakt` zeigt, dass ein Ergebnis genau dem Produkt entspricht.
* **Kürzung um höchstens die Hälfte** (§ 6a Abs 4). Nach dem Wortlaut ist eine Kürzung über 50 vH des § 8-Betrags nur in
  Ausnahmefällen aus besonderen Umständen zulässig. Das Modell prüft die Summe der Kürzung gegen den § 8-Betrag
  (**Lesart**: mehrere Stufen werden nicht zusammengerechnet; der Wortlaut sagt „stufenweise um maximal 50 vH des jeweiligen Betrages“).
* **Ermahnung vor der Kürzung** (§ 6a Abs 3): Bei lit b bis d muss eine schriftliche Ermahnung vorausgehen; bei lit a und e nicht.
  Fehlt sie, ist die Kürzung `nein` (`kuerzungZulaessig`).
* **Kürzung wegen Vermögensverschenkung** (§ 6a Abs 5): höchstens 25 vH, ausgelöst nur durch Verschenkung in den letzten drei Jahren
  vor dem Bezug oder während des Bezugs. Die Dauer ‚höchstens zehn Jahre‘ rechnet `vermoegenKuerzungEnde` ab dem Beginn der Kürzung
  (**Lesart**).

## Rechtsprechung

Suche nach dem Gesetzestitel und den Normen § 5, § 6a, § 7 und § 8 (Lvwg und Vwgh, Abfrage vom 29. 12. 2026, Ergebnisse in
`state/topics/antidiskriminierung-1-rest/Krnt-20000218-cases.txt`): elf Entscheidungen des Landesverwaltungsgerichts (2019 bis 2025)
und drei des Verwaltungsgerichtshofs (Ra 2023/10/0019 zweimal, Ra 2024/10/0151). Die Lvwg-Entscheidungen liegen nur als Volltext vor und
sind für dieses Modell nicht einzeln ausgewertet; sie zeigen Beträge aus früheren Fassungen (etwa KLVwG-533/5/2025 für 2023). Ein
Rechtssatz zu § 5 Abs 3, § 6a oder § 8 Abs 2 über den Wortlaut hinaus ist im Abruf nicht enthalten. Der Vwgh-Rechtssatz
Ra 2024/10/0151 betrifft § 6 Abs 4 (Einkommen eines Elternteils), nicht modelliert.

## Nicht modelliert

* § 5 Abs 2 (Obdachlose mit Hauptwohnsitzbestätigung): Tatsache, als Eingabe `hauptwohnsitzUndAufenthalt` zu führen.
* § 5 Abs 4 Satz 2 und Abs 6 als Rechtsanspruch: das Modell sagt ‚offen‘, wo die Landesregierung nachsehen könnte; ein Rechtsanspruch
  fällt nach Abs 6 weg, der Umfang ist Ermessen.
* § 6 (Einkommen und Vermögen, Freibeträge, Bemessung); § 6 Abs 4 lit d und f (Kostenbeitrag) und die Verordnung nach Abs 10.
* § 6 Abs 8 lit b (Freibetrag für Ersparnisse, „2000%“ des Richtsatzes im RIS-Text). Der Wert erscheint unplausibel hoch
  (Lesart: ein Tippfehler für 200 %?); nicht nachgeprüft, nicht gerechnet. Siehe PR-Hinweise.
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
-/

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

/-- Voraussetzungen der Person (§ 5 Abs 1, 3, 4, 5 und 6). `zwingend` ist die Wertung nach § 5 Abs 4 („zwingend geboten“).
    Ein ‚nein‘ folgt nur aus Abs 1, denn Abs 6 erlaubt der Landesregierung, die Voraussetzungen der Abs 3 bis 5 nachzusehen
    (Ermessen, daher `offen`). -/
def personVoraussetzung (p : Person) (zwingend : Wertung.Wertung) : Wertung.Wertung :=
  if !p.hauptwohnsitzUndAufenthalt then .nein
  else if !p.ausschluesse.isEmpty then .offen
  else if p.staatsbuergerOderAsyl then .ja
  else if p.niedergelassenFuenfJahre then .ja
  else match zwingend with
    | .ja => .ja
    | _ => .offen

/-- Gründe für eine Kürzung nach § 6a Abs 1 lit a bis e. -/
inductive Kuerzungsgrund where
  /-- lit a: Notlage vorsätzlich oder grob fahrlässig selbst herbeigeführt. -/
  | notlageSelbst
  /-- lit b: nicht sparsamer Umgang mit eigenen Mitteln. -/
  | nichtSparsam
  /-- lit c: nicht alle gebotenen Handlungen zur Durchsetzung von Ansprüchen nach § 6 Abs 2. -/
  | rechtsverfolgung
  /-- lit d: nicht zum zumutbaren Einsatz der Arbeitskraft bereit. -/
  | arbeitskraft
  /-- lit e: schuldhafte Verletzung von Pflichten nach § 16c des Integrationsgesetzes. -/
  | integrationspflicht
  deriving DecidableEq, Repr

/-- § 6a Abs 3: Der Kürzung nach lit b bis d hat eine schriftliche Ermahnung voranzugehen; bei lit a und e nicht. -/
def ermahnungNoetig : Kuerzungsgrund → Bool
  | .notlageSelbst => false
  | .integrationspflicht => false
  | _ => true

/-- § 6a Abs 1, 3 und 4: Ist eine Kürzung der Leistung nach § 8 zulässig? Beträge in Cent: `betrag` ist der Betrag nach § 8,
    `kuerzung` die Kürzung. Mehr als 50 vH (Abs 4) nur in Ausnahmefällen (`ausnahme`). `none`, wenn die Kürzung den Betrag
    übersteigt (unmögliche Eingabe). -/
def kuerzungZulaessig (g : Kuerzungsgrund) (betrag kuerzung : Nat) (ermahnt : Bool)
    (ausnahme : Wertung.Wertung) : Option Wertung.Wertung :=
  if betrag < kuerzung then none
  else if ermahnungNoetig g && !ermahnt then some .nein
  else if kuerzung * 100 ≤ betrag * 50 then some .ja
  else match ausnahme with
    | .ja => some .ja
    | .nein => some .nein
    | .offen => some .offen

/-- § 6a Abs 5: Kürzung wegen verschenktem oder nicht angetretenem Vermögen, höchstens 25 vH. Sie wird nur durch die Verschenkung
    in den letzten drei Jahren vor dem Bezug oder während des Bezugs ausgelöst (`ausloeser`). Eine Härte oder die glaubhafte
    Darlegung, dass die Verschenkung nicht zur Anspruchserhöhung erfolgte (`haerte` ja), entfällt die Kürzung. -/
def vermoegenKuerzung (ausloeser : Bool) (betrag kuerzung : Nat) (haerte : Wertung.Wertung) :
    Option Wertung.Wertung :=
  if betrag < kuerzung then none
  else if !ausloeser then some .nein
  else if kuerzung * 100 > betrag * 25 then some .nein
  else match haerte with
    | .ja => some .nein
    | .nein => some .ja
    | .offen => some .offen

/-- § 6a Abs 5 Satz 1, „höchstens jedoch für zehn Jahre“: Ende der Vermögenskürzung, gezählt ab dem Beginn der Kürzung
    (Lesart). -/
def vermoegenKuerzungEnde (beginn : Datum) : Datum :=
  Datum.plusJahre beginn 10

/-- Fassung seit 29. 11. 2024 (§ 7 Abs 9). Davor `none`. -/
def fassung7 : Datum := ⟨2024, 11, 29⟩

/-- § 7 Abs 9: „Ein Anspruch auf Leistungen gemäß § 8 besteht ab einem errechneten Mindestbetrag von fünf Euro monatlich.“
    Beträge in Cent; 500 Cent sind fünf Euro. Darunter gibt es keinen Anspruch auf § 8-Leistungen (`nein`). -/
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

/-- § 8 Abs 2 lit a: alleinstehende oder alleinerziehende Person 100 vH des Richtsatzes. -/
def alleinstehend (stichtag : Datum) (richtsatz : Nat) : Option Nat :=
  ab2025 stichtag (anteil richtsatz 100)

/-- § 8 Abs 2 lit b: in Haushaltsgemeinschaft lebende volljährige Person; die Positionen 1 und 2 zu 70 vH, ab der dritten zu
    45 vH (**Lesart**: Position in der Haushaltsgemeinschaft). Position 0 ist keine Person: `none`. -/
def haushaltVolljaehrig (stichtag : Datum) (richtsatz position : Nat) : Option Nat :=
  if position = 0 then none
  else ab2025 stichtag (anteil richtsatz (if position ≤ 2 then 70 else 45))

/-- § 8 Abs 2 lit c: in Haushaltsgemeinschaft lebende unterhaltsberechtigte minderjährige Person, 21 vH. -/
def haushaltMinderjaehrig (stichtag : Datum) (richtsatz : Nat) : Option Nat :=
  ab2025 stichtag (anteil richtsatz 21)

/-- § 8 Abs 2 lit d: Zuschlag für Alleinerziehende nach der Zahl der minderjährigen Personen (1.: 12 vH, 2.: 9 vH, 3.: 6 vH,
    jede weitere: 3 vH). Die Nummer `kind` ist 1-basiert; 0 ist keine Person: `none`. -/
def alleinerziehendZuschlag (stichtag : Datum) (richtsatz kind : Nat) : Option Nat :=
  if kind = 0 then none
  else ab2025 stichtag (anteil richtsatz (if kind = 1 then 12 else if kind = 2 then 9 else if kind = 3 then 6 else 3))

/-- § 8 Abs 2 lit e: behinderungsbedingter Zuschlag pro Person, 18 vH. -/
def behinderungszuschlag (stichtag : Datum) (richtsatz : Nat) : Option Nat :=
  ab2025 stichtag (anteil richtsatz 18)

/-! ## Sätze und Beispiele -/

/-- Ohne Aufenthalt in Kärnten ist keine Leistung möglich, auch nicht durch eine Ausnahme nach Abs 6 (Abs 1 ist nicht
    nachsehbar). -/
theorem personVoraussetzung_nein_ohne_hauptwohnsitz (p : Person) (zwingend : Wertung.Wertung)
    (h : p.hauptwohnsitzUndAufenthalt = false) : personVoraussetzung p zwingend = .nein := by
  simp [personVoraussetzung, h]

/-- Beispiel: Staatsbürgerin mit Hauptwohnsitz in Kärnten, ohne Ausschluss: `ja`. -/
example : personVoraussetzung ⟨true, true, false, []⟩ .offen = .ja := by decide

/-- Beispiel: Asylwerber mit Hauptwohnsitz: nicht ‚nein‘, sondern `offen` (Abs 5 lit b, Abs 6 Ermessen). -/
example : personVoraussetzung ⟨true, false, false, [.asylwerber]⟩ .nein = .offen := by decide

/-- Beispiel: Unionsbürger, fünf Jahre noch nicht erreicht, Gleichstellung nicht zwingend: `offen`. -/
example : personVoraussetzung ⟨true, false, false, []⟩ .nein = .offen := by decide

/-- Beispiel: Ausländische Person, dauerhaft niedergelassen mit fünf Jahren: `ja`. -/
example : personVoraussetzung ⟨true, false, true, []⟩ .nein = .ja := by decide

/-- Beispiel Kürzung: Notlage selbst herbeigeführt (lit a), 50 vH des § 8-Betrags (500 € → 250 €): zulässig. -/
example : kuerzungZulaessig .notlageSelbst 50000 25000 false .offen = some .ja := by decide

/-- Beispiel Kürzung: 51 vH ohne Ausnahme: nicht zulässig; mit offener Ausnahme: `offen`. -/
example : kuerzungZulaessig .notlageSelbst 50000 25500 false .nein = some .nein := by decide
example : kuerzungZulaessig .notlageSelbst 50000 25500 false .offen = some .offen := by decide

/-- Beispiel Ermahnung: nicht sparsam (lit b) ohne vorherige Ermahnung: `nein`; mit Ermahnung: zulässig. -/
example : kuerzungZulaessig .nichtSparsam 50000 10000 false .offen = some .nein := by decide
example : kuerzungZulaessig .nichtSparsam 50000 10000 true .offen = some .ja := by decide

/-- Satz: Ohne Ermahnung bei lit b bis d ist eine Kürzung ausgeschlossen (`nein`), solange die Kürzung nicht größer als der
    Betrag ist (sonst unmöglich, `none`). -/
theorem kuerzung_ohne_ermahnung_nein (g : Kuerzungsgrund) (betrag kuerzung : Nat) (ausnahme : Wertung.Wertung)
    (hg : ermahnungNoetig g = true) (hk : kuerzung ≤ betrag) :
    kuerzungZulaessig g betrag kuerzung false ausnahme = some .nein := by
  have hk' : ¬ (betrag < kuerzung) := by omega
  simp [kuerzungZulaessig, hg, hk']

/-- Beispiel Vermögen: ohne Verschenkung im Sinn des Abs 5: `nein`; 25 vH mit Verschenkung: `ja`. -/
example : vermoegenKuerzung false 50000 12500 .nein = some .nein := by decide
example : vermoegenKuerzung true 50000 12500 .nein = some .ja := by decide
example : vermoegenKuerzung true 50000 12600 .nein = some .nein := by decide

/-- Beispiel Mindestbetrag: 499 Cent ist unter fünf Euro, 500 Cent erreicht sie. -/
example : mindestbetrag ⟨2025, 1, 1⟩ 499 = some .nein := by decide
example : mindestbetrag ⟨2025, 1, 1⟩ 500 = some .ja := by decide
example : mindestbetrag ⟨2024, 11, 28⟩ 500 = none := by decide

/-- Satz: Ein errechneter Betrag unter 500 Cent begründet keinen Anspruch (`nein`), sofern die Fassung gilt. -/
theorem mindestbetrag_unter_fuenf_euro (stichtag : Datum) (c : Nat)
    (hs : Datum.lt stichtag fassung7 = false) (hc : c < 500) : mindestbetrag stichtag c = some .nein := by
  have hn : ¬ (500 ≤ c) := by omega
  simp [mindestbetrag, hs, hn]

/-- Beispiel Prozentsatz: 1 000 € zu 70 vH sind 700 €; 123,45 € zu 21 vH ergeben keine ganzen Cent: `none`. -/
example : anteil 100000 70 = some 70000 := by decide
example : anteil 12345 21 = none := by decide

/-- Satz: Ergibt ein Anteil einen Betrag, ist er exakt; der Wortlaut rundet nicht. -/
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

/-- Beispiel Haushalt: die dritte volljährige Person zu 45 vH; vor 2025 gibt es nichts. -/
example : haushaltVolljaehrig ⟨2025, 6, 1⟩ 100000 3 = some 45000 := by decide
example : haushaltVolljaehrig ⟨2024, 12, 31⟩ 100000 3 = none := by decide

end AustrianLawLean.KtnChancG
