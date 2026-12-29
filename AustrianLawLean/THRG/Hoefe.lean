import AustrianLawLean.Hoefe.Gemeinsam

/-!
# Tiroler Höferechtsgesetz: Stundung, Veräußerung, Versorgung und Nachtragserbteilung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, Gesetzesnummer 10001710 (Gesetz vom 12. Juni 1900, Art. 2 aus BGBl. Nr. 657/1989,
Art. 31 und 32 aus BGBl. I Nr. 112/2003). Modelliert: § 22 Abs 1 und 3 (`NOR12035059`, Fassung 1990; Abs 3 nicht gesondert geändert), § 23 Abs 1
(`NOR40214155`, Fassung 2019), § 25 Abs 1, 3, 4 und 5 (`NOR40173256`, Fassung 2015), Art. 2 Z 2 (`NOR12160259`). Die §§ 1 bis 14 sind im Bundesgesetz
nur mit der Anmerkung „Landessache“ abgedruckt (Art. 15 Abs. 1 B-VG); sie sind hier nicht modelliert.

## Geltungsbeginn

Das Gesetz (Erbteilung) gilt für Erbfälle nach dem 1. Jänner 1990, wenn der Erblasser nach dem Inkrafttreten verstirbt (Art. 2 Z 2 Abs 1); § 25 gilt,
wenn der Anerbe nach dem Inkrafttreten überträgt (Art. 2 Z 2 Abs 2). Die modellierten Paragraphen haben ihre heutige Fassung seit 2015 (§ 25), 2017 bzw.
2019 (§ 23 Abs 1). Für Vorgänge vor dem 1. Juni 2019 gibt jede Funktion `offen` (`mitFassung`), weil die früheren Fassungen hier nicht gelesen sind.

## Modelliert

* `stundungW`: die Stundung der Abfindung um höchstens drei Jahre ab der Rechtskraft der Einantwortung (§ 22 Abs 1 Satz 2).
* `sofortFaelligW`: die sofortige Fälligkeit bei Veräußerung vor Ablauf der Frist, außer an Ehegatte, Elternteil oder Kind (§ 22 Abs 3).
* `versorgungMinderjaehrigW`: die Versorgung minderjähriger Nachkommen „bis zu ihrer Selbsterhaltungsfähigkeit, längstens aber bis zum Eintritt der
  Volljährigkeit“ (§ 23 Abs 1).
* `nachtragPflicht`: die Nachtragserbteilung (§ 25 Abs 1, 3 und 4; Verwendung nach Abs 4 Z 1 als Eingabe, bei Tausch nach Z 2 `offen`; Abs 2 nicht).
  Für § 25 Abs 5 (Antragsrecht) gibt es hier keine eigene Funktion; die Dreijahresrechnung steht in `Hoefe/Gemeinsam.lean` (`erloeschenRechnerisch`).

Die Zehnjahresfrist, der Mehrbetrag und das Erlöschen des Antragsrechts sind dieselben wie im Kärntner Erbhöfegesetz; sie stehen
im gemeinsamen Modul `Hoefe/Gemeinsam.lean`.

## Annahmen

* **Minderjährig beim Tod (§ 25 Abs 1):** „falls er minderjährig ist“ bezieht sich auf den Tod des Verstorbenen (Lesart).
* **Nachkommen auf dem Hof (§ 23 Abs 1):** „auf dem Hof aufwachsen und mit dem Anerben als Miterben eintreten“ ist eine Eingabe (`aufHofUndMiterbe`).
* **Volljährigkeit:** der 18. Geburtstag (Lesart, siehe `Hoefe/Gemeinsam.lean`).
* **Frist der Stundung (§ 22 Abs 1):** der Tag `ende` ist der letzte Tag der Stundung; „höchstens drei Jahre ab der Rechtskraft“ heißt bis zum Jahrestag
  (`Datum.plusJahre`).
* **„Vor Ablauf“ (§ 22 Abs 3):** bis einschließlich zum Tag `frist` (Lesart).

## Befunde

* **Das Tiroler Gesetz verlangt für die Verwendung des Mehrbetrags keine „gleichwertigen“ Grundstücke.** § 25 Abs 4 Z 1 nennt
  „Grundstücken, die der Bewirtschaftung des Hofes dienen“ oder die Erhaltung der Leistungsfähigkeit. Die Eingabe `verwendet` zählt nur solche Verwendungen.
* **COVID-19 (2020-03-22 bis 2020-04-30):** Die Fristen dieser Regeln sind solche des materiellen Rechts; die Hemmungsregeln der COVID-19-Gesetze sind hier nicht angewandt, Fristen, die in diese Zeit fielen, sind nicht geprüft.
* **Die Versorgung nach Abs 1 endet mit der Volljährigkeit, auch wenn der Nachkomme sich noch nicht selbst erhält.** Am Tag des 18. Geburtstags endet sie
  (`versorgungW`, Beispiel unten). Abs 2 (volljährige Nachkommen mit schwerer Beeinträchtigung, soweit der Hof es leisten kann) ist nicht modelliert; für
  sie gibt die Funktion `nein`, das ist nicht die Antwort des Gesetzes. Ob die Nachkommen „auf dem Hof aufwachsen“, ist eine Tatsache, die das Modell
  nicht prüft.
* **Die Stundung kann nicht gegen den Willen der Abfindungsberechtigten verlängert werden** (§ 22 Abs 1 Satz 3). Das Modell gibt für eine Frist über drei
  Jahre `nein`, wenn das Gericht entscheidet; einigen sich die Miterben, gibt es `none` (keine gerichtliche Stundung).

## Nicht modelliert

* §§ 1 bis 14 (Beschränkungen der Verfügungsfreiheit, „geschlossener Hof“): nur die Anmerkung „Landessache“ im Bundesgesetz.
* § 15 und § 16 (Bestimmung des Anerben, Miteigentum, Ehegatten), § 17 (Geschwisterhöfe), § 18 (Ausschließungsgründe; Abs 1 Z 4 „durch seinen Beruf“
  ist eine Wertung), § 19 (Zurücktreten, Wahlrecht): Rangregeln und Wertungen.
* § 20 und § 21 (Erbteilung, Übernahmswert, Zugehör): billiges Ermessen und Schätzung.
* § 24 (Ausgedinge und Fruchtgenuss des überlebenden Ehegatten): Wertungen und Fristen bis zur Volljährigkeit des Anerben (in § 24 Abs 2 bis dahin; im
  Anerbengesetz bis zum 25. Lebensjahr; dieses Gesetz ist nicht in diesem Paket).
* § 25 Abs 2 (Zwangsversteigerung) und § 26 (Verfügungsfreiheit, Pflichtteil, gewillkürte Erbfolge): Verweise und Wertungen.
* § 27 (Gemeindewälder, Fideikommiss und Lehen), § 28 (Wirksamkeit mit der Eröffnung des Grundbuchs, alte Vorschriften), § 29 (Vollziehung): ohne
  Rechtsfolge für den Einzelfall.

## Rechtsprechung

Abfrage `judikatur "Tiroler Höferechtsgesetz"` im RIS: keine Rechtssätze im Verwaltungsgerichtshof, Landesverwaltungsgericht und Verfassungsgerichtshof.
In der Justiz sind die Rechtssätze zu § 25 RS0050443 (Verkürzung des weichenden Miterben; Eingabe `verkuerzung`), RS0128826 und RS0128827 (Verwendung;
beide zur Fassung vor BGBl. I Nr. 87/2015 ergangen) gelesen, siehe `nachtragPflicht`. Zu §§ 22 und 23 ist kein Rechtssatz gespeichert. Die übrigen
Lesarten oben sind Annahmen; die Nachtragserbteilung ist gemeinsam mit dem Kärntner Gesetz geregelt (`Hoefe/Gemeinsam.lean`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 22, 23, 25 Tiroler Höferechtsgesetz (Stundung, Versorgung, Nachtragserbteilung) | `stundungW`, `nachtragPflicht`

namespace AustrianLawLean.THRG.Hoefe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Hoefe.Gemeinsam

/-- Die Stundung der Abfindung (§ 22 Abs 1 Satz 2) bis `ende`; höchstens drei Jahre ab der Rechtskraft der Einantwortung. Nur wenn sich die Miterben nicht
    einigen (`mangelsEinigung`); sonst `none`. -/
def stundungW (mangelsEinigung : Bool) (antrag : Wertung) (ende rechtskraft : Datum) : Option Wertung :=
  if mangelsEinigung then some (mitFassung rechtskraft (stundungZulaessigW antrag ende rechtskraft)) else none

/-- Werden die Ansprüche sofort fällig (§ 22 Abs 3)? Ja, bei Veräußerung vor Ablauf der Frist an jemand anderen als Ehegatte, Elternteil oder Kind;
    nicht für den Nachkommen, solange er auf dem Hof erhalten wird (`versorgtAufHof`, § 23 Abs 1 Satz 2). -/
def sofortFaelligW (uebertragung frist : Datum) (anFamilie versorgtAufHof : Bool) : Wertung :=
  if versorgtAufHof then .nein
  else mitFassung uebertragung (Wertung.ofBool (sofortFaellig uebertragung frist anFamilie))

/-- Versorgung minderjähriger Nachkommen (§ 23 Abs 1): „längstens aber bis zum Eintritt der Volljährigkeit“. `stichtag` ist das Datum, für das gefragt
    wird; `selbsterhaltend` ist eine Wertung. -/
def versorgungMinderjaehrigW (geburt stichtag : Datum) (aufHofUndMiterbe : Bool) (selbsterhaltend vonAndererSeite : Wertung) : Wertung :=
  mitFassung stichtag (versorgungW (volljaehrigAm geburt) stichtag aufHofUndMiterbe selbsterhaltend vonAndererSeite)

/-- Besteht eine Pflicht zur Nachtragserbteilung (§ 25 Abs 1 bis 4)? Beträge in Cent; `verwendet` nur für Verwendungen nach § 25 Abs 4 Z 1. `verkuerzung`:
    ob der weichende Miterbe gegenüber der nichtbäuerlichen Erbfolge verkürzt ist (RS0050443). `uebertragung` ist ein Rechtsgeschäft des Anerben unter
    Lebenden (RS0122789); die analoge Anwendung bei Übergabe zu Lebzeiten (RS0012934) ist nicht modelliert. `anFamilie` nimmt nur diesen Erwerb aus,
    nicht die weitere Übertragung durch den Angehörigen (§ 25 Abs 3). Zu `verwendet`: Eigenleistungen beim Neubau der Hofstelle zählen (RS0128826);
    Schuldentilgung kann Investition sein, nicht aber die Tilgung der Ausgleichszahlung an die weichenden Erben bei Veräußerung von Hofstelle oder
    Hofteil (RS0128827). -/
def nachtragPflicht (tod volljaehrig uebertragung : Datum) (minderjaehrigBeiTod anFamilie weitereGeradeLinie tausch : Bool)
    (erloes uebernahmswert verbesserungen verwendet : Int) (verkuerzung : Wertung) : Wertung :=
  let w := mitFassung uebertragung
    (nachtragsPflicht (rechtzeitig (nachtragsfristRechnerisch tod volljaehrig minderjaehrigBeiTod) uebertragung)
      anFamilie (offenerBetrag erloes uebernahmswert verbesserungen verwendet) verkuerzung)
  if Datum.lt uebertragung tod then .offen
  else if weitereGeradeLinie || tausch then Wertung.und .offen w else w

/-! ## Beispiele -/

example : stundungW true .ja ⟨2029, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja := by decide
example : stundungW true .ja ⟨2029, 3, 3⟩ ⟨2026, 3, 2⟩ = some .nein := by decide
example : stundungW true .nein ⟨2029, 3, 2⟩ ⟨2026, 3, 2⟩ = some .offen := by decide
example : stundungW true .ja ⟨2029, 3, 2⟩ ⟨2019, 5, 31⟩ = some .offen := by decide
example : stundungW false .ja ⟨2029, 3, 2⟩ ⟨2026, 3, 2⟩ = none := by decide

example : sofortFaelligW ⟨2028, 6, 1⟩ ⟨2029, 3, 2⟩ false false = .ja := by decide
example : sofortFaelligW ⟨2028, 6, 1⟩ ⟨2029, 3, 2⟩ true false = .nein := by decide
example : sofortFaelligW ⟨2029, 3, 3⟩ ⟨2029, 3, 2⟩ false false = .nein := by decide
example : sofortFaelligW ⟨2029, 3, 2⟩ ⟨2029, 3, 2⟩ false false = .ja := by decide

/-- Am Tag vor dem 18. Geburtstag ist der Nachkomme noch zu versorgen; am Geburtstag endet die Versorgung. -/
example : versorgungMinderjaehrigW ⟨2008, 6, 15⟩ ⟨2026, 6, 14⟩ true .nein .nein = .ja := by decide
example : versorgungMinderjaehrigW ⟨2008, 6, 15⟩ ⟨2026, 6, 15⟩ true .nein .nein = .nein := by decide
example : versorgungMinderjaehrigW ⟨2008, 6, 15⟩ ⟨2026, 6, 14⟩ true .ja .nein = .nein := by decide
example : versorgungMinderjaehrigW ⟨2008, 6, 15⟩ ⟨2026, 6, 14⟩ false .nein .nein = .nein := by decide

/-- Ein Verkauf im Jahr 2022 des Hofes mit Übernahmswert 100 000 Euro um 150 000 Euro, ohne Verbesserungen, bei Tod im Jahr 2020: die Nachtragserbteilung
    gilt, außer die Verwendung deckt den Betrag. -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false false false 15000000 10000000 0 0 .ja = .ja := by decide
/-- Ohne festgestellte Verkürzung des weichenden Miterben (RS0050443) bleibt es offen; steht fest, dass er nicht verkürzt ist, besteht keine Pflicht. -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false false false 15000000 10000000 0 0 .offen = .offen := by decide
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false false false 15000000 10000000 0 0 .nein = .nein := by decide
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false false false 15000000 10000000 0 5000000 .ja = .nein := by decide
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false true false false 15000000 10000000 0 0 .ja = .nein := by decide

/-- Verkauf an ein Enkelkind (`weitereGeradeLinie`): Wortlaut und Rechtssatz gehen auseinander, also offen. -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false true false 15000000 10000000 0 0 .ja = .offen := by decide
/-- Erwerb durch Tausch: Umfang des Wegfalls nicht gerechnet. -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false false true 15000000 10000000 0 0 .ja = .offen := by decide
/-- Solange der Nachkomme auf dem Hof erhalten wird, ist seine Abfindung nicht sofort zu zahlen. -/
example : sofortFaelligW ⟨2028, 6, 1⟩ ⟨2029, 3, 2⟩ false true = .nein := by decide

example : versorgungMinderjaehrigW ⟨2008, 6, 15⟩ ⟨2026, 6, 14⟩ true .nein .ja = .nein := by decide

/-- Eine Übertragung vor dem Tod liegt nicht „nach dem Tod“; die analoge Anwendung bei Übergabe zu Lebzeiten ist nicht gerechnet, daher `offen`. -/
example : nachtragPflicht ⟨2025, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2025, 6, 14⟩ false false false false 15000000 10000000 0 0 .ja = .offen ∧
    nachtragPflicht ⟨2025, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2025, 6, 15⟩ false false false false 15000000 10000000 0 0 .ja = .ja := by decide

/-- War der Anerbe beim Tod minderjährig, laufen die zehn Jahre ab der Volljährigkeit (hier 1. 1. 2030). -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2031, 6, 15⟩ true false false false 15000000 10000000 0 0 .ja = .ja ∧
    nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2031, 6, 15⟩ false false false false 15000000 10000000 0 0 .ja = .nein := by decide

end AustrianLawLean.THRG.Hoefe
