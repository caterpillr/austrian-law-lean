import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermark: Steiermärkische Öffnungszeitenverordnung 2008 (§§ 1 bis 9)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Stand 23. Dezember 2026 (Landesnorm, CC BY 4.0). Steiermärkische Öffnungszeitenverordnung 2008,
LGBl. Nr. 101/2007, Änderungen LGBl. Nr. 105/2011, 98/2012, 97/2017, Gesetzesnummer 20000709. Dokumentnummern:
§ 1 (`LST40010247`), § 2 (`LST40010248`), § 3 (`LST40010249`), § 4 (`LST40021782`), § 5 (`LST40010251`), § 6 (`LST40010252`),
§ 7 (`LST40010253`), § 9 (`LST40010255`), § 11 (`LST40010257`) (Inkrafttreten), § 11a (`LST40021783`), § 12 (`LST40010259`).
Die Verordnung stützt sich auf §§ 4, 4a und 5 des Öffnungszeitengesetzes 2003 (ÖZG).

## Geltungsbeginn

Die Verordnung gilt seit 1. Jänner 2008 (§ 11). Für frühere Stichtage sagt das Modell nichts (`offen`). § 11a nennt
die Inkrafttretenstage der Änderungen: § 7 Z 2 seit 1. Jänner 2012, § 3 Abs 1 seit 31. Oktober 2012, § 4 Z 2 seit
29. November 2017. Vor diesen Tagen gilt die frühere Fassung, die nicht gelesen ist; das Modell gibt dort für die
geänderte Regel (§ 3 Abs 1 Wallfahrtsorte, § 7 Veranstaltungen) `offen`. Die Vorgängerverordnung 2003 (LGBl. Nr. 65/2003) ist mit § 12 außer Kraft.

## Zitate

* **§ 1 Abs 1 Stmk:** „Bäckereibetriebe dürfen für den Verkauf von Backwaren werktags ab 5.30 Uhr offen gehalten werden;
  ihre wöchentliche Gesamtoffenhaltezeit darf 87,5 Stunden betragen.“
* **§ 1 Abs 3 Stmk:** „Verkaufsstellen für Naturblumen und Verkaufsstellen für Obst im Gelände oder am Eingang von
  Krankenhäusern dürfen an Samstagen (werktags) bis 19.30 Uhr offen gehalten werden …“
* **§ 1 Abs 4 Stmk:** „Der Verkauf […] im Handel mit Kerzen, Grablichtern und Naturblumen am Muttertag, am 30. Oktober, 23.
  und 24. Dezember, sofern diese Tage auf einen Sonntag fallen, und am 1. November eines jeden Jahres innerhalb eines
  Zeitraumes von 8 bis 18 Uhr, begrenzt mit acht Stunden, gestattet.“
* **§ 2 Stmk:** „Die Verkaufsstellen im Gelände von Camping- und Badeplätzen dürfen […] vom 1. Juni bis 30. September an
  Samstagen (werktags) bis 21.00 Uhr offen gehalten werden.“
* **§ 3 Abs 1 Stmk** (Auszug): „In den Wallfahrtsorten […] dürfen vom 1. Mai bis 30. September die Verkaufsstellen für
  Ansichtskarten, Reiseandenken, Devotionalien und dergleichen an Samstagen (werktags) bis 19.00 Uhr offen gehalten
  werden.“
* **§ 3 Abs 3 Stmk** (Auszug): „… 1. der Benediktinerabtei Seckau: […] an Sonn- und Feiertagen in der Zeit vom 1. November
  bis einschließlich Ostermontag von 9.30 bis 11 Uhr und in der übrigen Jahreszeit von 9.30 bis 11 Uhr und von 13 bis 16
  Uhr, 2. dem Stift Admont und dem Stift Vorau: […] an Sonn- und Feiertagen in der Zeit vom 1. April bis 30. September von
  9 bis 12 Uhr gestattet.“
* **§ 4 Stmk** (Auszug): Sonn- und Feiertage 8 bis 18 Uhr, begrenzt mit acht Stunden, in Orten mit Sport- und
  Freizeiteinrichtungen: Z 1 Sommersaison (lit a: 1. Mai bis 30. September; lit b: 15. Mai bis 15. November; lit c: 1. Juni
  bis 30. September), Z 2 Wintersaison vom 1. Dezember bis einschließlich dem ersten Sonntag nach Ostern, Z 3 ganzjährig in
  Piber am Gelände des Bundesgestütes.
* **§ 5 Stmk:** Kirchenfeste an Sonn- und Feiertagen innerhalb eines Zeitraumes von 8 bis 18 Uhr, begrenzt mit acht Stunden.
* **§ 6 Stmk** (Auszug): Eisenerz an Sonn- und Feiertagen von 1. Mai bis 31. Oktober von 9 bis 17 Uhr; Bärnbach an
  Sonn- und Feiertagen von 9 bis 18 Uhr; Riegersburg in der Sommerzeit von 8 bis 18 Uhr, begrenzt mit acht Stunden;
  Spielfeld an Sonn- und Feiertagen von 5 bis 24 Uhr.
* **§ 7 Stmk** (Auszug): Veranstaltungen (Fronleichnam in Bad Aussee, Altaussee, Grundlsee; sportliche und motorsportliche
  Veranstaltungen) an Sonn- und Feiertagen innerhalb eines Zeitraumes von 8 bis 18 Uhr, begrenzt mit acht Stunden.
* **§ 9 Stmk:** „Das Rösten und der Verkauf von Kastanien sind vom 1. Oktober bis einschließlich 31. März eines jeden Jahres
  auch an Sonn- und Feiertagen von 8 bis 22 Uhr gestattet.“

## Lesarten

* **Ergänzen, nicht ersetzen:** Die Verordnung nennt Ausnahmen (§§ 1 bis 9). Das Modell gibt `ja` nur für Zeiten,
  die sie erlaubt, und sonst `offen`. Ein `nein` gibt die Verordnung nicht aus.
* **Werktag (Lesart):** „werktags“ und „Samstag (werktags)“ meinen Montag bis Samstag ohne Feiertag. Die Eingabe
  `feiertag` trägt die Tatsache.
* **Bäckerei am Morgen:** § 1 Abs 1 erlaubt ab 5.30 Uhr; das Bundesrecht (§ 4 Abs 2 ÖZG) gibt dasselbe. Das Modell
  nimmt den Zeitraum 5.30 bis 5.59 Uhr.
* **Ortslisten:** Die Gemeinden und Orte der §§ 3, 4, 6, 7 sind Tatsachen der Eingabe (`ort` und `gebietsListe`),
  nicht aus dem Gesetz gelesen. `gebietsListe` wird für Wallfahrtsorte, Sportorte, Piber und Veranstaltungen gelesen;
  Stifte, Ausflugsziele und Kirchenfeste sind durch `ort` bestimmt. § 7 gilt nur in den dort genannten Gebieten.
* **Waren:** §§ 2 bis 7 erlauben nur den Verkauf der dort genannten Waren. Ob die angebotene Ware dazu gehört, ist die
  Eingabe `warenImKatalog`; die Warenlisten selbst sind nicht modelliert.
* **24. und 31. Dezember:** Die Verordnung nennt diese Tage (außer den Sonntagen des § 1 Abs 4) nicht; an Werktagen
  regelt sie das Öffnungszeitengesetz 2003 (§ 6). Das Modell gibt dort `offen`.
* **„Begrenzt mit acht Stunden“:** Das Zeitfenster 8 bis 18 Uhr lässt jeden Zeitpunkt zu, aber die Öffnung ist auf acht
  Stunden begrenzt. Das Modell prüft die Dauer des Tages (`dauerMinuten ≤ 480`); es prüft nicht, welche acht Stunden.
* **§ 1 Abs 4 (Kerzen, Grablichter):** Der Zusatz „sofern diese Tage auf einen Sonntag fallen“ erfasst nach dem Satzbau
  den 30. Oktober sowie den 23. und 24. Dezember; der 1. November steht für sich („eines jeden Jahres“).
* **§ 9 (Kastanien):** Für Kastanien trägt „auch an Sonn- und Feiertagen“ nur die Sonntagsregel; Werktage sind
  `offen` (Lesart, nicht entschieden).

## Nicht modelliert

* Das Bundesrecht dazu (§§ 3 bis 6 ÖZG, auch der 24. und 31. Dezember) rechnet `OeZG.Offenhaltezeiten`; dieses Modul sagt nur, was die Landesverordnung erlaubt.
* **§ 1 Abs 1 und Abs 2 (Wochen-Gesamtzeit 87,5 Stunden):** nicht modelliert; sie zählt nicht.
* **§ 3 Abs 2 (Wallfahrtsorte an Sonn- und Feiertagen):** Die Wallfahrtszeit ist im Text nicht bestimmt; das Modell
  gibt `offen`.
* **§ 4 Z 2 zwischen 1. April und dem ersten Sonntag nach Ostern:** Ostern ist keine Eingabe; für April gibt das
  Modell `offen`.
* **§ 7 Z 1 (Fronleichnam):** Das Datum ist nicht berechnet; die Eingabe `veranstaltung` trägt es.
* **§ 8 (Erzeugerverkauf):** Die sinngemäße Geltung der §§ 2 bis 6 für Erzeuger ist nicht modelliert.
* **§ 10 (Beschäftigung):** nicht Offenhalten; nicht modelliert.

## Befunde

* Beim Offenhalten gibt das Modell nie `nein` aus (`nie_nein`).
* Die Verordnung ist eine Sammlung von Ausnahmen an Sonn- und Feiertagen, Samstagen und an einzelnen Tagen. Für einen
  allgemeinen Laden an einem gewöhnlichen Werktag sagt sie nichts; das Modell gibt dort `offen`.
-/

-- Modultabelle: §§ 1 bis 7 und 9 Steiermärkische Öffnungszeitenverordnung 2008 (Zeiten je Ort und Tag) | `nie_nein`

namespace AustrianLawLean.StmkOeffnV

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Verkaufsstellen und Orte, auf die die Verordnung Zeiten knüpft. -/
inductive Ort where
  /-- Sonstige Verkaufsstelle ohne besondere Regel. -/
  | allgemein
  /-- Bäckereibetrieb (§ 1 Abs 1). -/
  | baeckerei
  /-- Naturblumen oder Obst am Krankenhaus (§ 1 Abs 3). -/
  | naturblumenKrankenhaus
  /-- Camping- oder Badeplatz (§ 2). -/
  | campingBadeplatz
  /-- Wallfahrtsort, Ansichtskarten und Reiseandenken am Samstag (§ 3 Abs 1). -/
  | wallfahrtsort
  /-- Benediktinerabtei Seckau (§ 3 Abs 3 Z 1). -/
  | stiftSeckau
  /-- Stift Admont oder Stift Vorau (§ 3 Abs 3 Z 2). -/
  | stiftAdmontVorau
  /-- Sportort, Sommersaison lit a (§ 4 Z 1 lit a). -/
  | sportSommerA
  /-- Sportort, Sommersaison lit b (§ 4 Z 1 lit b). -/
  | sportSommerB
  /-- Sportort, Sommersaison lit c (§ 4 Z 1 lit c). -/
  | sportSommerC
  /-- Sportort, Wintersaison (§ 4 Z 2). -/
  | sportWinter
  /-- Bundesgestüt Piber (§ 4 Z 3). -/
  | piber
  /-- Verkaufsstelle anlässlich eines Kirchenfestes (§ 5). -/
  | kirchenfest
  /-- Ausflugsziel Eisenerz (§ 6 Z 1). -/
  | eisenerz
  /-- Ausflugsziel Bärnbach (§ 6 Z 2). -/
  | baernbach
  /-- Ausflugsziel Riegersburg (§ 6 Z 3). -/
  | riegersburg
  /-- Ausflugsziel Spielfeld (§ 6 Z 4). -/
  | spielfeld
  /-- Verkaufsstelle anlässlich einer Veranstaltung (§ 7). -/
  | veranstaltung
  /-- Kastanien (§ 9). -/
  | kastanien
  /-- Handel mit Kerzen, Grablichtern oder Naturblumen (§ 1 Abs 4). -/
  | kerzen
  deriving DecidableEq, Repr

/-- Tatsachen, an die die Verordnung Zeiten knüpft. Keine Eingabe ist voreingestellt. -/
structure Lage where
  /-- Art der Verkaufsstelle oder des Ortes. -/
  ort : Ort
  /-- Gesetzlicher Feiertag (Werktag: nicht Feiertag). -/
  feiertag : Bool
  /-- Der Ort steht in der Liste der jeweiligen Vorschrift (Wallfahrtsorte, Stifte, Sportorte, Ausflugsziele, Gebiete). -/
  gebietsListe : Bool
  /-- Sommerzeit nach dem Zeitzählungsgesetz (§ 6 Z 3). -/
  sommerzeit : Bool
  /-- Eine Veranstaltung nach § 7 läuft am Tag (Fronleichnam, sportliche oder motorsportliche Veranstaltung). -/
  veranstaltung : Bool
  /-- Öffnungsdauer des Tages in Minuten (für „begrenzt mit acht Stunden“). -/
  dauerMinuten : Nat
  /-- Die angebotene Ware gehört zu den Waren, für die die jeweilige Vorschrift (§§ 2 bis 7) den Verkauf erlaubt. -/
  warenImKatalog : Bool

/-- Die Verordnung gilt seit 1. Jänner 2008 (§ 11). -/
def gilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2008, 1, 1⟩ stichtag

/-- Eine Erlaubnis nach Zeitfenster: `ja`, wenn sie gilt, sonst `offen` (Schweigen ist nicht nein). -/
def ausgabe (erlaubt : Bool) : Wertung :=
  if erlaubt then Wertung.ja else Wertung.offen

/-- § 1 Abs 1: Bäckerei werktags ab 5.30 Uhr (als Erweiterung bis 5.59 Uhr modelliert). -/
def baeckereiFrueh (l : Lage) (t : Uhrzeit) : Bool :=
  l.ort == .baeckerei && Uhrzeit.zwischen (Uhrzeit.um 5 30) (Uhrzeit.um 5 59) t

/-- § 1 Abs 4: Kerzen, Grablichter und Naturblumen am Muttertag (zweiter Sonntag im Mai), am 30. Oktober, 23. und
    24. Dezember, wenn diese auf einen Sonntag fallen, und am 1. November jedes Jahres. -/
def kerzenTag (d : Datum) : Bool :=
  (d.monat == 10 && d.tag == 30 && d.wochentag == 6) || (d.monat == 11 && d.tag == 1)
    || (d.monat == 5 && decide (8 ≤ d.tag) && decide (d.tag ≤ 14) && d.wochentag == 6)
    || (d.monat == 12 && (d.tag == 23 || d.tag == 24) && d.wochentag == 6)

/-- Werktag Montag bis Samstag, kein Feiertag: nur die Bäckerei (§ 1 Abs 1) ist hier geregelt. -/
def werktagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  gilt stichtag && !l.feiertag && decide (stichtag.wochentag ≤ 5) && baeckereiFrueh l t

/-- Monat und Tag als Zahl `MMTT` (1. Mai ist 501), damit Zeiträume über den Jahreswechsel einfach sind. -/
def mmtt (d : Datum) : Nat := d.monat * 100 + d.tag

/-- Liegt der Tag im Zeitraum von `von` bis `bis` (beide eingeschlossen, MMTT)? -/
def imZeitraum (d : Datum) (von bis : Nat) : Bool :=
  decide (von ≤ mmtt d ∧ mmtt d ≤ bis)

/-- Samstag (werktags): § 1 Abs 3 (Naturblumen und Obst am Krankenhaus bis 19.30 Uhr), § 2 (Camping bis 21.00 Uhr,
    1. Juni bis 30. September), § 3 Abs 1 (Wallfahrtsorte bis 19.00 Uhr, 1. Mai bis 30. September), sowie die
    Bäckerei. Die Zeit nach 18.00 Uhr ist die Erweiterung zum Bundesrecht. -/
def samstagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  gilt stichtag && !l.feiertag &&
    ((baeckereiFrueh l t) ||
     (match l.ort with
      | .naturblumenKrankenhaus => Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 19 30) t
      | .campingBadeplatz =>
          l.warenImKatalog && imZeitraum stichtag 601 930 && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 21 0) t
      | .wallfahrtsort =>
          l.warenImKatalog && l.gebietsListe && Datum.le ⟨2012, 10, 31⟩ stichtag && imZeitraum stichtag 501 930
            && Uhrzeit.zwischen (Uhrzeit.um 18 1) (Uhrzeit.um 19 0) t
      | _ => false))

/-- Sonn- und Feiertag: §§ 3, 4, 5, 6, 7, 9 (Orte, Saisonzeiten, Kirchenfeste, Ausflugsziele, Veranstaltungen,
    Kastanien). Der Winterzeitraum von § 4 Z 2 endet mit dem ersten Sonntag nach Ostern, dessen Datum nicht berechnet
    ist: im April gibt das Modell für ihn `offen`. Außer bei Kastanien muss die Ware zum Katalog der Vorschrift gehören. Spielfeld „bis 24 Uhr“ ist als 23.59 Uhr modelliert. -/
def sonnFeiertagErlaubt (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Bool :=
  gilt stichtag && (l.feiertag || stichtag.wochentag == 6) && (l.ort == .kastanien || l.warenImKatalog) &&
    (match l.ort with
     | .stiftSeckau =>
         Uhrzeit.zwischen (Uhrzeit.um 9 30) (Uhrzeit.um 11 0) t
           || (imZeitraum stichtag 501 1031 && Uhrzeit.zwischen (Uhrzeit.um 13 0) (Uhrzeit.um 16 0) t)
     | .stiftAdmontVorau => imZeitraum stichtag 401 930 && Uhrzeit.zwischen (Uhrzeit.um 9 0) (Uhrzeit.um 12 0) t
     | .sportSommerA =>
         l.gebietsListe && imZeitraum stichtag 501 930 && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .sportSommerB =>
         l.gebietsListe && imZeitraum stichtag 515 1115 && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .sportSommerC =>
         l.gebietsListe && imZeitraum stichtag 601 930 && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .sportWinter =>
         l.gebietsListe && Datum.le ⟨2017, 11, 29⟩ stichtag
           && (imZeitraum stichtag 1201 1231 || imZeitraum stichtag 101 331)
           && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .piber => l.gebietsListe && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .kirchenfest => l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .eisenerz => imZeitraum stichtag 501 1031 && Uhrzeit.zwischen (Uhrzeit.um 9 0) (Uhrzeit.um 17 0) t
     | .baernbach => Uhrzeit.zwischen (Uhrzeit.um 9 0) (Uhrzeit.um 18 0) t
     | .riegersburg => l.sommerzeit && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .spielfeld => Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 23 59) t
     | .veranstaltung =>
         l.veranstaltung && l.gebietsListe && Datum.le ⟨2012, 1, 1⟩ stichtag && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t
     | .kastanien =>
         (imZeitraum stichtag 1001 1231 || imZeitraum stichtag 101 331) && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 22 0) t
     | _ => false)

/-- Offenhalten nach dieser Verordnung: `ja`, wenn eine Regel der Verordnung die Zeit erlaubt, sonst `offen`.
    Der 1. November zählt an jedem Wochentag (§ 1 Abs 4). Am 24. und 31. Dezember gilt an Werktagen `offen`
    (§ 6 ÖZG, nicht gerechnet). -/
def offenhalten (l : Lage) (stichtag : Datum) (t : Uhrzeit) : Wertung :=
  if l.ort == .kerzen then
    ausgabe (gilt stichtag && kerzenTag stichtag && l.dauerMinuten ≤ 480 && Uhrzeit.zwischen (Uhrzeit.um 8 0) (Uhrzeit.um 18 0) t)
  else if l.feiertag || stichtag.wochentag == 6 then ausgabe (sonnFeiertagErlaubt l stichtag t)
  else if stichtag.monat == 12 && (stichtag.tag == 24 || stichtag.tag == 31) then Wertung.offen
  else if stichtag.wochentag == 5 then ausgabe (samstagErlaubt l stichtag t)
  else ausgabe (werktagErlaubt l stichtag t)

/-! ## Beispiele und Sätze -/

/-- Ein allgemeiner Laden ohne besondere Lage. -/
def beispielLaden : Lage :=
  { ort := .allgemein, feiertag := false, gebietsListe := false, sommerzeit := false, veranstaltung := false, dauerMinuten := 0, warenImKatalog := true }

/-- Montag, 21. Dezember 2026. -/
def montag : Datum := ⟨2026, 12, 21⟩

/-- Samstag, 20. Juni 2026. -/
def samstagJuni : Datum := ⟨2026, 6, 20⟩

/-- Sonntag, 20. Dezember 2026. -/
def sonntag : Datum := ⟨2026, 12, 20⟩

/-- **Satz (Bäckerei am Morgen):** Montag um 5.30 Uhr ist erlaubt, 5.29 Uhr nicht. -/
example : offenhalten { beispielLaden with ort := .baeckerei } montag (Uhrzeit.um 5 30) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .baeckerei } montag (Uhrzeit.um 5 29) = Wertung.offen := by decide

/-- **Beispiel (Allgemeiner Laden am Werktag):** Die Verordnung sagt nichts; `offen`. -/
example : offenhalten beispielLaden montag (Uhrzeit.um 10 0) = Wertung.offen := by decide

/-- **Beispiel (Camping am Samstag):** Im Juni bis 21.00 Uhr, im Dezember nicht. -/
example : offenhalten { beispielLaden with ort := .campingBadeplatz } samstagJuni (Uhrzeit.um 21 0) = Wertung.ja := by
  decide

example : offenhalten { beispielLaden with ort := .campingBadeplatz } samstagJuni (Uhrzeit.um 21 1) = Wertung.offen := by
  decide

example : offenhalten { beispielLaden with ort := .campingBadeplatz } ⟨2026, 12, 19⟩ (Uhrzeit.um 19 0) = Wertung.offen := by
  decide

/-- **Beispiel (Kerzen am 30. Oktober):** Am Freitag, dem 30. Oktober 2026, nicht erfasst (`offen`); am Sonntag, dem
    30. Oktober 2022, bis 18.00 Uhr erlaubt. -/
example : offenhalten { beispielLaden with ort := .kerzen } ⟨2026, 10, 30⟩ (Uhrzeit.um 17 59) = Wertung.offen := by decide

example : offenhalten { beispielLaden with ort := .kerzen } ⟨2022, 10, 30⟩ (Uhrzeit.um 17 59) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .kerzen } ⟨2022, 10, 30⟩ (Uhrzeit.um 18 1) = Wertung.offen := by decide

/-- **Beispiel (Muttertag, 10. Mai 2026):** 8.00 Uhr erlaubt, 7.59 Uhr nicht. -/
example : offenhalten { beispielLaden with ort := .kerzen } ⟨2026, 5, 10⟩ (Uhrzeit.um 8 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .kerzen } ⟨2026, 5, 10⟩ (Uhrzeit.um 7 59) = Wertung.offen := by decide

/-- **Beispiel (Ware):** Ein Campingplatzgeschäft mit anderer Ware ist nicht erfasst. -/
example : offenhalten { beispielLaden with ort := .campingBadeplatz, warenImKatalog := false } samstagJuni
    (Uhrzeit.um 21 0) = Wertung.offen := by decide

/-- **Beispiel (Krankenhaus am Samstag):** 19.30 Uhr erlaubt, 19.31 Uhr nicht; am Samstag, dem 24. Dezember 2022, `offen`. -/
example : offenhalten { beispielLaden with ort := .naturblumenKrankenhaus } samstagJuni (Uhrzeit.um 19 30)
    = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .naturblumenKrankenhaus } samstagJuni (Uhrzeit.um 19 31)
    = Wertung.offen := by decide

example : offenhalten { beispielLaden with ort := .naturblumenKrankenhaus } ⟨2022, 12, 24⟩ (Uhrzeit.um 19 0)
    = Wertung.offen := by decide

/-- **Beispiel (Sportort im Winter):** Ab 29. November 2017, höchstens acht Stunden. -/
example : offenhalten { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 480 } sonntag
    (Uhrzeit.um 8 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .sportWinter, gebietsListe := true, dauerMinuten := 481 } sonntag
    (Uhrzeit.um 8 0) = Wertung.offen := by decide

/-- **Beispiel (Ausflugsziele, Kirchenfest, Piber, Veranstaltung):** je ein erlaubter Zeitpunkt. -/
example : offenhalten { beispielLaden with ort := .eisenerz } ⟨2026, 6, 14⟩ (Uhrzeit.um 17 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .baernbach } sonntag (Uhrzeit.um 18 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .riegersburg, sommerzeit := true } ⟨2026, 6, 14⟩ (Uhrzeit.um 8 0)
    = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .spielfeld } sonntag (Uhrzeit.um 5 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .kirchenfest } sonntag (Uhrzeit.um 8 0) = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .piber, gebietsListe := true } sonntag (Uhrzeit.um 8 0)
    = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .veranstaltung, veranstaltung := true, gebietsListe := true } sonntag
    (Uhrzeit.um 8 0) = Wertung.ja := by decide

/-- **Beispiel (Stift Vorau, Sonntag):** Im Juni bis 12.00 Uhr erlaubt, im Dezember nicht. -/
example : offenhalten { beispielLaden with ort := .stiftAdmontVorau, feiertag := false } samstagJuni (Uhrzeit.um 10 0)
    = Wertung.offen := by decide

example : offenhalten { beispielLaden with ort := .stiftAdmontVorau } ⟨2026, 6, 21⟩ (Uhrzeit.um 11 0) = Wertung.ja := by
  decide

example : offenhalten { beispielLaden with ort := .stiftAdmontVorau } sonntag (Uhrzeit.um 11 0) = Wertung.offen := by
  decide

/-- **Beispiel (Seckau, April):** Nachmittag im April bleibt offen, weil Ostermontag nicht berechnet ist. -/
example : offenhalten { beispielLaden with ort := .stiftSeckau } ⟨2026, 4, 12⟩ (Uhrzeit.um 14 0) = Wertung.offen := by
  decide

example : offenhalten { beispielLaden with ort := .stiftSeckau } ⟨2026, 6, 14⟩ (Uhrzeit.um 14 0) = Wertung.ja := by
  decide

/-- **Beispiel (Kastanien, Stichtag):** Am 1. Dezember bis 22.00 Uhr erlaubt; vor dem 1. Jänner 2008 sagt das Modell nichts. -/
example : offenhalten { beispielLaden with ort := .kastanien, feiertag := true } ⟨2026, 12, 6⟩ (Uhrzeit.um 21 0)
    = Wertung.ja := by decide

example : offenhalten { beispielLaden with ort := .kastanien, feiertag := true } ⟨2007, 12, 6⟩ (Uhrzeit.um 21 0)
    = Wertung.offen := by decide

/-- `ausgabe` gibt nur `ja` oder `offen` (ausgewiesen). -/
theorem ausgabe_ne_nein (b : Bool) : ausgabe b ≠ Wertung.nein := by cases b <;> decide

/-- **Satz (Schweigen ist nicht nein):** Beim Offenhalten gibt das Modell nie `nein` aus. -/
theorem nie_nein (l : Lage) (s : Datum) (t : Uhrzeit) : offenhalten l s t ≠ Wertung.nein := by
  unfold offenhalten
  repeat' split
  all_goals first | exact ausgabe_ne_nein _ | decide

end AustrianLawLean.StmkOeffnV
