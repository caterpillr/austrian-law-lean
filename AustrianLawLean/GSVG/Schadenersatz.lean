import AustrianLawLean.ASVG.Legalzession332

/-!
# GSVG: Übergang von Schadenersatzansprüchen, Konkurrenz und Verjährung (§§ 190 bis 192)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 190 (`NOR40062038`),
§ 191 (`NOR12098689`), § 192 (`NOR12098690`). Ergänzend gelesen: §§ 332, 336, 337 ASVG, § 1489 ABGB und aus den
Schlussbestimmungen die Übergangsregel zu § 190 Abs 1 (Anstaltspflege vor 1997, nicht gerechnet). BGBl. I Nr. 147/2026 ändert
diese Paragraphen nicht.

Wer durch einen Versicherungsfall geschädigt wird und von einem anderen Ersatz verlangen kann, verliert diesen Anspruch insoweit
an den Versicherungsträger, als dieser leisten muss; Schmerzengeld bleibt.

Personenkreis: Personen, denen nach dem GSVG Leistungen zustehen oder für die als Familienangehörige oder Angehörige (§ 83)
Leistungen zu gewähren sind. Die Regel gilt für jeden Versicherungsfall und jeden Jahrgang.

Gleich wie §§ 332 Abs 1 und 2, 336 und 337 Abs 2 ASVG (importiert) sind Übergang, Schmerzengeld, Fonds, Anrechnung, Regress
gegen Kollegen, Verteilung und Verjährung. Anders sind: Krankenbehandlung wird mit dem doppelten Betrag der Kosten der ärztlichen
Hilfe abgegolten (statt halbem Krankengeld), es gibt keine Regeln für Rehabilitationsgeld, für den Anspruch gegen den
Dienstgeber (§ 332 Abs 3 ASVG) und für Mitschüler (§ 332 Abs 6 ASVG).

Zitate:
* **§ 190 Abs 1 GSVG:** „geht der Anspruch auf den Versicherungsträger insoweit über, als dieser Leistungen zu erbringen hat.“
  „Ansprüche auf Schmerzengeld gehen auf den Versicherungsträger nicht über.“ „Die Kosten einer Krankenbehandlung sind mit dem
  doppelten Betrag der für die Gewährung der ärztlichen Hilfe erwachsenen Kosten abzugelten.“
* **§ 190 Abs 2 GSVG:** „in Unkenntnis des Überganges des Anspruches gemäß Abs. 1 geleistet hat, auf die nach diesem
  Bundesgesetz zustehenden Leistungsansprüche ganz oder zum Teil anrechnen.“
* **§ 190 Abs 3 GSVG:** „a) der Dienstnehmer den Versicherungsfall vorsätzlich oder grob fahrlässig verursacht hat oder b) der
  Versicherungsfall durch ein Verkehrsmittel verursacht wurde, für dessen Betrieb auf Grund gesetzlicher Vorschrift eine erhöhte
  Haftpflicht besteht.“
* **§ 191 GSVG:** „Ein gerichtlich festgestellter Schmerzengeldanspruch geht hiebei den Ersatzansprüchen der Versicherungsträger
  im Range vor.“
* **§ 192 GSVG:** „Für die Verjährung der Ersatzansprüche nach diesem Bundesgesetz gelten die Bestimmungen des § 1489 des
  Allgemeinen Bürgerlichen Gesetzbuches.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (Justiz): `GSVG §190` 1 Treffer (gelesen), `GSVG §192` 0; § 191 nicht abgefragt. VwGH, VfGH
und BVwG nicht abgefragt.
* RS0084167 (OGH): »Auch dann, wenn der Zustand der Hilflosigkeit des Geschädigten nur teilweise durch die dem Schädiger
  anzulastenden Unfallsfolgen bedingt ist, gehen die sachlich und zeitlich kongruenten Schadenersatzansprüche des Geschädigten
  gegen den Schädiger bis zur vollen Höhe des geleisteten Hilflosenzuschusses auf den Sozialversicherungsträger über.« Zum
  früheren Hilflosenzuschuss; nicht gerechnet (heute Pflegegeld).
* RS0081296 (OGH, zu § 332 ASVG, hier **Analogie**): »Ein Rückgriff des Sozialversicherungsträgers gegen einen
  Familienangehörigen des selbst sozialversicherten Geschädigten ist zulässig, wenn dadurch der Familienunterhalt nicht
  geschmälert wird, weil der Ersatzanspruch nur aus dem Deckungsanspruch des Schädigers gegen seinen Haftpflichtversicherer
  befriedigt werden soll.« Modell: `regressGegenAngehoerigen`.
* Zur Legalzession nach § 332 ASVG (hier **Analogie**, am Modul `ASVG.Legalzession332` belegt): RS0027370 (Quotenvorrecht),
  RS0084961 (Zahlung und Vergleich).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 192 nennt nicht, wessen Kenntnis die Frist auslöst; das ist mit dem Fall des § 1489 ABGB vorzugeben.
* § 191 nennt nur Ansprüche der Träger der Sozialversicherung und den gerichtlich festgestellten Schmerzengeldanspruch; die
  übrigen Ansprüche der verletzten Person sind nicht gerechnet.
* § 190 Abs 3 nennt nicht die Schule; Mitschüler sind nicht erfasst.

## Befunde

* **Schmerzengeld bleibt der verletzten Person (`gsvg_schmerzengeld_bleibt`).**
* **Zuerst die Versicherung bei Mitverschulden, nach der Rechtsprechung (`gsvg_quotenvorrecht`).**

## Annahmen und Lesarten

* Die Leistung des Versicherungsträgers ist je Schadensposten als kongruenter und zeitlich gedeckter Betrag Eingabe; der Anspruch
  ist der nach Mitverschulden (§ 1304 ABGB).

## Mutation

Geprüft am 31. Dezember 2026 mit tools/mutiere.py. Die importierten Regeln tragen keine eigenen Mutanten. Der Überlebende in
`leistungMitFonds190` (Summanden vertauscht) ist gleichwertig.

## Nicht modelliert

* Die Zuordnung der Posten zu den Leistungen (Kongruenz) und der Zeitpunkt des Übergangs.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 190 bis 192 GSVG, OGH RS0081296, RS0027370 | `gsvg_schmerzengeld_bleibt`, `gsvg_quotenvorrecht`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.Schadenersatz

open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)
open AustrianLawLean.AVG.Fristen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG (Legalzession332.Posten Legalzession332.Regress)
open AustrianLawLean.ASVG.Legalzession332

/-! ## Der Übergang (§ 190 Abs 1) -/

/-- § 190 Abs 1 Sätze 1 und 4: Der auf den Versicherungsträger übergehende Teil des Anspruchs `anspruch` (Ersatz nach anderen
    Vorschriften, nach Mitverschulden, Cent) bei der Leistung `leistung`. `berechtigt`: der Person stehen Leistungen nach dem GSVG
    zu oder es sind für sie als Familienangehörige oder Angehörige Leistungen zu gewähren; sonst regelt § 190 nichts (`none`).
    @key 10008422/p190/abs1/satz1
    @key 10008422/p190/abs1/satz4 -/
def uebergang190 (berechtigt : Bool) (art : Posten) (anspruch leistung : Nat) : Option Nat :=
  if berechtigt then some (uebergang art false anspruch leistung) else none

/-- Was der verletzten Person nach dem Übergang bleibt. -/
def bleibt190 (berechtigt : Bool) (art : Posten) (anspruch leistung : Nat) : Option Nat :=
  (uebergang190 berechtigt art anspruch leistung).map (anspruch - ·)

/-- § 190 Abs 1 Satz 2: Zur Leistung zählen auch die nach § 148 Z 2 ASVG verrechneten Aufwendungen des Landesgesundheitsfonds.
    @key 10008422/p190/abs1/satz2 -/
def leistungMitFonds190 (traeger fonds : Nat) : Nat := leistungMitFonds traeger fonds

/-- § 190 Abs 1 Satz 3: Der nicht durch die Sozialversicherung gedeckte Teil der Regresseinnahmen geht abzüglich des anteiligen
    Verwaltungskostenersatzes an den Fonds.
    @key 10008422/p190/abs1/satz3 -/
def ueberweisungAnFonds190 (ungedeckt verwaltungskostenAnteil : Nat) : Nat := ueberweisungAnFonds ungedeckt verwaltungskostenAnteil

/-- § 190 Abs 1 Satz 5: Die Kosten einer Krankenbehandlung werden mit dem doppelten Betrag der Kosten der ärztlichen Hilfe
    abgegolten.
    @key 10008422/p190/abs1/satz5 -/
def abgeltungKrankenbehandlung (aerztlicheHilfe : Nat) : Nat := 2 * aerztlicheHilfe

/-! ## Zahlung an die verletzte Person (§ 190 Abs 2) -/

/-- § 190 Abs 2: Soweit der Träger Zahlungen anrechnet, die der Ersatzpflichtige in Unkenntnis des Übergangs an die versicherte
    Person, Angehörige oder Hinterbliebene geleistet hat, erlischt der übergegangene Anspruch (`angerechnet` ist die Wahl des
    Trägers, höchstens das Gezahlte).
    @key 10008422/p190/abs2/satz1
    @key 10008422/p190/abs2/satz2 -/
def anspruchNachAnrechnung190 (uebergegangen gezahlt angerechnet : Nat) (inUnkenntnis : Bool) : Nat :=
  anspruchNachAnrechnung uebergegangen gezahlt angerechnet inUnkenntnis

/-! ## Regress gegen Betriebsangehörige (§ 190 Abs 3) -/

/-- § 190 Abs 3: Gegen eine Person, die beim Ereignis als Dienstnehmer:in in demselben Betrieb beschäftigt war, nur bei Vorsatz
    oder grober Fahrlässigkeit oder bei einem Verkehrsmittel mit erhöhter Haftpflicht (dann bis zur Haftpflichtsumme). Gegen
    andere beschränkt Abs 3 nicht.
    @key 10008422/p190/abs3/satz1
    @key 10008422/p190/abs3/lita
    @key 10008422/p190/abs3/litb
    @key 10008422/p190/abs3/s1 -/
def regress190 (dienstnehmerImSelbenBetrieb : Bool) (verschulden : Verschuldensgrad) (verkehrsmittel : Bool) (summe : Nat) :
    Regress :=
  regressKollege dienstnehmerImSelbenBetrieb verschulden verkehrsmittel summe

/-- Rückgriff gegen Familienangehörige, **Analogie** zu RS0081296: zulässig, wenn der Familienunterhalt nicht geschmälert wird,
    weil nur aus dem Deckungsanspruch gegen die Haftpflichtversicherung befriedigt wird. Sonst sagt der Rechtssatz nichts (offen),
    ebenso für Personen, die keine Familienangehörigen sind. -/
def regressGegenAngehoerigen (familienangehoeriger nurAusHaftpflichtdeckung : Bool) : Wertung :=
  if familienangehoeriger && nurAusHaftpflichtdeckung then ja else offen

/-! ## Konkurrenz und Verjährung (§§ 191, 192) -/

/-- § 191: Reicht die Haftpflichtsumme nicht, geht das gerichtlich festgestellte Schmerzengeld vor; die Träger teilen den Rest im
    Verhältnis ihrer Forderungen. `summe` ist die verfügbare Haftpflichtsumme (Cent).
    @key 10008422/p191/t1/satz1
    @key 10008422/p191/t1/satz2 -/
def anteil191 (summe festgestelltesSchmerzengeld forderung alleForderungen : Nat) : Nat :=
  anteil336 summe festgestelltesSchmerzengeld forderung alleForderungen

/-- § 192: Für die Verjährung gilt § 1489 ABGB; wessen Kenntnis zählt, ist mit dem Fall vorzugeben.
    @key 10008422/p192/t1 -/
def verjaehrung192 (f : ABGB.VerjaehrungSchadenersatz.Fall) (klage : AustrianLawLean.AVG.Fristen.Tag) : Wertung :=
  verjaehrung337Abs2 f klage

/-! ## Sätze -/

/-- § 190 Abs 1 Satz 4: Schmerzengeld bleibt der verletzten Person ganz, bei jeder Leistung. -/
theorem gsvg_schmerzengeld_bleibt (a l : Nat) : bleibt190 true .schmerzengeld a l = some a := by
  simp [bleibt190, uebergang190, (schmerzengeld_bleibt false a l).1]

/-- Mit Mitverschulden zur Hälfte (Quotenvorrecht, Analogie): Schaden 1 000, Leistung 400: Die Versicherung bekommt 400, die
    verletzte Person 100. -/
theorem gsvg_quotenvorrecht :
    uebergang190 true .heilungskosten (anspruchNachQuote 1000 1 2) 400 = some 400 ∧
    bleibt190 true .heilungskosten (anspruchNachQuote 1000 1 2) 400 = some 100 := by decide

/-! ## Beispiele -/

/-- Nie mehr als Anspruch oder Leistung; ohne Berechtigung nichts geregelt; Fonds und doppelte Abgeltung. -/
example : uebergang190 true .verdienstentgang 1000 600 = some 600 ∧ uebergang190 true .verdienstentgang 500 600 = some 500 ∧
    uebergang190 true .sachschaden 1000 0 = some 0 ∧ uebergang190 false .verdienstentgang 1000 600 = none ∧
    bleibt190 false .verdienstentgang 1000 600 = none ∧ leistungMitFonds190 100 40 = 140 ∧ ueberweisungAnFonds190 100 10 = 90 ∧
    abgeltungKrankenbehandlung 500 = 1000 := by decide

/-- Zahlung an die verletzte Person: nur bei Unkenntnis anrechenbar. -/
example : anspruchNachAnrechnung190 500 300 1000 true = 200 ∧ anspruchNachAnrechnung190 500 300 100 true = 400 ∧
    anspruchNachAnrechnung190 500 300 300 false = 500 := by decide

/-- Regress: Kollege nur bei Vorsatz, grober Fahrlässigkeit oder Verkehrsmittel; Angehörige nach RS0081296. -/
example : regress190 true .leicht false 0 = .ausgeschlossen ∧ regress190 true .grob false 0 = .keineBeschraenkungNachAbs5 ∧
    regress190 true .leicht true 5 = .bisVersicherungssumme 5 ∧ regress190 false .keines false 0 = .keineBeschraenkungNachAbs5 ∧
    regressGegenAngehoerigen true true = ja ∧ regressGegenAngehoerigen true false = offen ∧
    regressGegenAngehoerigen false true = offen := by decide

/-- § 191: Haftpflichtsumme 1 000, Schmerzengeld 400, Forderungen 600 und 300. -/
example : anteil191 1000 400 600 900 = 400 ∧ anteil191 1000 400 300 900 = 200 ∧ anteil191 1000 100 600 900 = 600 := by decide

/-- § 192: wie § 1489 ABGB; Kenntnis am 1. März 2023: am 2. März 2026 noch, am 3. März 2026 zu spät. -/
example :
    let w : ABGB.VerjaehrungSchadenersatz.Wissen := { tatsaechlich := some ⟨2023, 3, 1⟩ }
    let f : ABGB.VerjaehrungSchadenersatz.Fall :=
      { handlung := ⟨2023, 3, 1⟩, schadenseintritt := ⟨2023, 3, 1⟩, schaden := w, schaediger := w, ursache := w,
        geburt := .volljaehrig, hindernis := .keines }
    verjaehrung192 f (Datum.toTag ⟨2026, 3, 1⟩) = ja ∧ verjaehrung192 f (Datum.toTag ⟨2026, 3, 3⟩) = nein := by
  decide +kernel

end AustrianLawLean.GSVG.Schadenersatz
