import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Salzburger Berufsjägergesetz: Zulassung zur Berufsjägerprüfung, Ablehnung, Wiederholung, Befristung der Gleichwertigkeit

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 31. Dezember 2026.
Fassung: § 2 (`LSB40019345`), § 3 (`LSB40019346`), § 6 (`LSB40016124`), § 7 (`LSB40019476`), § 9 (`LSB40023009`).
Fassung: Verordnung Berufsjäger - Prüfungsgebühr, Gesetzesnummer 10000637 (LGBl. Nr. 38/1990 in der Fassung LGBl. Nr. 111/2001): § 1 (`LSB40003083`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 2 Abs 1 lit f:** „eine abgeschlossene Berufsjägerausbildung nach der von der Salzburger Jägerschaft erlassenen
  Berufsjäger-Ausbildungsordnung, die die Teilnahme an einem mindestens dreimonatigen Berufsjägerkurs zu umfassen hat;“
* **§ 2 Abs 1 lit h:** „eine dreijährige Verwendung in einem von der Salzburger Jägerschaft anerkannten Jagdbetrieb und die
  Führung eines vom Betriebsführer bestätigten Tagebuches über die Art der Beschäftigung während dieser Verwendung
  (Ausbildungszeit); wenn der Dienstgeber zustimmt oder das Dienstverhältnis vor Ablauf der Ausbildungszeit endet, kann die
  Berufsjägerprüfung frühestens sechs Monate vor dem Ende der Ausbildungszeit abgelegt werden;“
* **§ 2 Abs 1 Schlussteil:** „Die Zeit eines nach lit f geforderten Kursbesuches wird auf das Erfordernis der dreijährigen
  Ausbildungszeit angerechnet. Die Zeit der Ausbildung nach lit g wird im Ausmaß der tatsächlichen Dauer, höchstens jedoch im
  Ausmaß von zwölf Monaten angerechnet.“
* **§ 3 Abs 2 (Auszug):** „Der Einreichungstermin muss mindestens drei Wochen vor dem Prüfungstermin liegen.“
* **§ 3 Abs 4:** „Die Zulassung darf nur verweigert werden, wenn eine der Voraussetzungen hiefür nicht gegeben ist.“
* **§ 6 Abs 6:** „Hat der Kandidat die Prüfung nicht bestanden, kann die Prüfung einmal frühestens nach einem Monat wiederholt
  werden.“
* **§ 7 Abs 3:** „Gibt der Antragsteller bekannt, dass die Unterlagen gemäß § 3 Abs 3 lit. j nicht vorgelegt werden können, ist
  die Anerkennung befristet auf zwei Jahre ab Rechtskraft des Bescheides auszusprechen […]. Werden die Nachweise innerhalb dieser
  Frist vorgelegt, ist die Anerkennung unbefristet zu erteilen. Werden die Nachweise nicht vorgelegt, kann die Frist um ein Jahr
  auf höchstens insgesamt drei Jahre erstreckt werden.“
* **§ 7 Abs 3a:** „Die zweijährige Frist gemäß Abs 3 erster Satz beginnt erst dann zu laufen, sobald a) ein in einem
  Beschwerdeverfahren vor dem Verwaltungsgericht nicht mehr abänder- oder aufhebbarer Bescheid vorliegt oder b) über die
  Beschwerde durch Erkenntnis des Verwaltungsgerichts in der Sache selbst entschieden worden ist.“

Annahmen (Lesarten, im Modell ausdrücklich):
* **Stichtag der Ausbildung:** Nach § 9 Abs 11 gelten die Bestimmungen der Fassung seit 1. September 2017 für Ausbildungen, die ab
  diesem Tag begonnen werden. Für früher begonnene Ausbildungen gibt das Modell bei einer Zulassung bis 31. August 2022 `offen` aus
  (die alte Fassung ist hier nicht geprüft); ab 1. September 2022 wendet es die neuen Bestimmungen an (§ 9 Abs 11).
* **Anrechnung (Schlussteil zu § 2 Abs 1):** Kurszeit wird voll angerechnet, Forstzeit höchstens zwölf Monate. Die Anrechnung zählt
  nur zur dreijährigen Ausbildungszeit (Lesart).
* **Ende der Ausbildungszeit:** Beginn der Verwendung plus 36 Monate, verkürzt um die Anrechnung (`ausbildungsEnde`, `Datum.plusMonate`).
  Das Ende ist ein Tag der Ausbildung und kein Fristende; eine Verschiebung auf einen Werktag wird nicht angewandt.
* **Früherer Antritt (lit h, Satz 2):** „frühestens sechs Monate vor dem Ende“ ist `DatumZurueck.monateZurueck ende 6`; mit Zustimmung
  oder Ende des Dienstverhältnisses ist der Antritt ab diesem Tag zulässig. Maßgeblich ist der Prüfungstag (`pruefungstag`, „abgelegt
  werden“), nicht der Tag der Zulassungsentscheidung, die vorher ergeht (§ 3 Abs 4).
* **Dauer der Verwendung (lit h):** Neben dem Kalender verlangt das Modell die tatsächlich absolvierten Monate (`verwendungsMonate`):
  36 abzüglich der Anrechnung, beim früheren Antritt sechs weniger (Lesart).
* **Ablehnung (§ 3 Abs 4):** Die Ablehnung ist nur zulässig, wenn eine Voraussetzung fehlt. Ist keine Voraussetzung feststehend
  fehlend, aber eine Wertung offen, bleibt die Ablehnung `offen`.
* **Wiederholung (§ 6 Abs 6):** Der Monat wird ab dem Prüfungstag gerechnet (`Datum.plusMonate`). Die Wiederholung ist nur einmal
  zulässig, so wie der Wortlaut „einmal“ sagt.
* **Stichtag der Fassung von § 6 Abs 6 und § 7 Abs 3:** § 6 Abs 6 seit 1. Juni 2014 (§ 9 Abs 10), § 7 Abs 3 und 3a für Bescheide ab
  1. September 2017 (Lesart: Fassung nach LGBl 28/2017, § 9 Abs 11). Früher gibt das Modell `offen` aus.
* **Befristung (§ 7 Abs 3):** Sie gilt nur, wenn der Antragsteller bekannt gibt, dass die Schießprüfungsbestätigung (lit j) nicht
  vorgelegt werden kann. Sonst gibt es keine Befristung nach Abs 3 (`keineBefristung`, Lesart).
* **Zählweise der Zweijahresfrist:** Das Ende ist der Jahrestag des Beginns (letzter Tag der Frist). Ein Fristende auf einen Samstag,
  Sonntag oder Feiertag wird hier nicht verschoben; der Wortlaut nennt dafür keine Regel, und die Verschiebung ist nicht festgelegt.

Zur Prüfungsgebühr:
* **§ 3 Abs 5:** „Die Höhe der Prüfungsgebühr ist von der Salzburger Jägerschaft durch Verordnung festzulegen; sie darf die Höhe des mit der Prüfung verbundenen Aufwandes nicht überschreiten. Die Prüfungsgebühr muss bis zum Beginn der Prüfung entrichtet sein.“
* **§ 1 der Verordnung:** „Die Prüfungsgebühr für die Berufsjägerprüfung (§§ 2 ff des Berufsjägergesetzes, LGBl. Nr. 29/1964) beträgt 25,44 €.“

## Rechtsprechung

Keine Entscheidung zu diesem Gesetz im Rechtsinformationssystem gefunden (Suche nach dem Titel in Vwgh, Lvwg, Vfgh; ohne Treffer).

## Spannungen

### Prüfungsgebühr: Verordnung zum alten Gesetz neben § 3 Abs 5
**Art:** Novelle. **Wortlaut:** Die Verordnung im RIS nennt „§§ 2 ff des Berufsjägergesetzes, LGBl. Nr. 29/1964“; dieses Gesetz ist seit 1994 außer Kraft (§ 9 Abs 1), und § 3 Abs 5 gibt die Festsetzung der Salzburger Jägerschaft. **Rechtsprechung:** keine gefunden. **Modell:** Ob die 25,44 € noch gelten, ist offen; eine Verordnung der Jägerschaft ist nicht im RIS gefunden. Der geschuldete Betrag ist deshalb Eingabe (`gebuehrEntrichtet`).

## Befunde

* Im neuen Recht ist die Zulassung `nichtZugelassen`, wenn eine Voraussetzung des § 2 Abs 1 feststehend fehlt, auch wenn Wertungen offen sind (`zulassungW` mit `und`).
* Die Forstzeit wird nur bis zwölf Monate angerechnet: Ohne Kurs endet die Ausbildungszeit bei 24 Monaten Forstzeit 24 Monate nach Beginn (mit drei Monaten Kurs 21 Monate),
  nicht früher (Beispiel zu `ausbildungsEnde`).
* Kalenderzeit allein genügt nicht: Wer auch mit dem früheren Antritt zu wenige Monate Verwendung hat, ist nicht zuzulassen
  (`verwendung_zu_kurz_nein`).
* Die Ablehnung der Zulassung ist nicht zulässig, wenn alle Voraussetzungen erfüllt sind (`ablehnung_alles_erfuellt`).
* Nach einer Wiederholung ist keine weitere nach § 6 Abs 6 zulässig (`wiederholung_nur_einmal`).

## Geltungsbeginn

Gelesen: § 9 Abs 1 bis 13 mit den Inkraftsetzungen: 1. Jänner 1994 (Abs 1); 1. Jänner 2014 für § 7 Abs 3a (Abs 9); 1. Juni 2014 für
§ 3 Abs 2, § 4 Abs 1, § 5 Abs 2, § 6 Abs 6 und § 8 (Abs 10); 1. September 2017 für § 2 Abs 1, § 3 Abs 3 und 4 sowie § 7 Abs 2 und 3
(Abs 11), mit dem Übergang: „die Bestimmungen finden, soweit nicht Abweichendes geregelt ist, auf jene Ausbildungen Anwendung, die ab dem
1. September 2017 begonnen werden“. Die Regeln dieses Moduls gelten für Ausbildungen, die ab 1. September 2017 begonnen werden
und außerdem für Zulassungen ab 1. September 2022 (`neuesRecht`); sonst ist das Ergebnis `offen`. Die Wiederholung nach § 6 Abs 6 gilt seit 1. Juni 2014; die Befristung
nach § 7 Abs 3 und 3a wird für Bescheide ab 1. September 2017 angewandt (Lesart); davor `offen`.

## Nicht modelliert

* § 1 Abs 1: Bestellung als Jagdschutzorgan nur nach vollständig absolvierter Verwendung. Das Modell prüft die Zulassung, nicht die Bestellung; der frühere Antritt ist deshalb keine Bestellung. § 1 Abs 2 und 3 (hauptberufliche Tätigkeit, Berufsbezeichnung): nicht gerechnet.
* § 2 Abs 2 (Anerkennung des Jagdbetriebs und Widerruf): Verwaltungsentscheidung der Jägerschaft; § 2 Abs 3 (Betriebe außerhalb des Landes) geht in die Eingabe `jagdbetriebAnerkannt` ein; § 2 Abs 4 ist entfallen.
* § 3 Abs 1, Abs 3 (Unterlagen als solche, Form des Ansuchens): Beilagen ohne eigene Rechtsfolge außer der Frist nach Abs 2.
* § 4 (Prüfungsgegenstände) und § 5 (Prüfungskommission): Stoff und Besetzung.
* § 6 Abs 1 bis 5, 7 und 8 (Rücktritt, Ablegung, Ergebnis, Niederschrift, Entschädigung): Prüfungsablauf; das Prüfungsergebnis ist Sache der Kommission.
* § 7 Abs 3 Satz 3 (Erstreckung um ein Jahr): ob sie erfolgt ist, ist keine Eingabe; `erstreckbar` heißt nur, dass sie möglich ist (Ermessen). Der Stand nach dem Ablauf ohne Erstreckung ist nicht geregelt.
* § 7 Abs 1, 2, 4 (Gleichwertigkeit anderer Bundesländer, Anerkennung im Ausland nach dem BQ-AnerG): Verweis auf ein eigenes Gesetz, nur die Befristung nach Abs 3 ist modelliert.
* § 8 (Umsetzungshinweis Unionsrecht) und § 9 Abs 1 bis 8, 12, 13 (Inkrafttreten, Übergang, frühere Fassungen): nur soweit für Stichtage genannt.
* Die Ausbildungsordnung der Salzburger Jägerschaft (§ 2 Abs 1 lit f, § 9 Abs 2): nicht im Gesetz; die Dauer des Kurses ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 6 Abs 6, 7 Abs 3 und 3a Salzburger Berufsjägergesetz: Zulassung und Ausbildungszeit, Anrechnung, Ablehnung, Wiederholung, Befristung der Anerkennung | `verwendung_zu_kurz_nein`

namespace AustrianLawLean.SlbgBJG.Zulassung

open AustrianLawLean.Grundlagen

/-- Ergebnis der Zulassung (§ 2 Abs 1, § 3 Abs 4). `offen`: eine Wertung ist nicht entschieden oder die Fassung ist nicht geprüft. -/
inductive Ergebnis where
  | zugelassen
  | nichtZugelassen
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis der Befristung nach § 7 Abs 3 und 3a. -/
inductive Anerkennung where
  /-- Nachweise innerhalb der Frist vorgelegt: unbefristet (§ 7 Abs 3 Satz 2). -/
  | unbefristet
  /-- Befristung nicht anzuwenden (keine Erklärung nach § 7 Abs 3 Satz 1, Lesart). -/
  | keineBefristung
  /-- Innerhalb der zwei Jahre, ohne Nachweise. -/
  | befristet
  /-- Nach den zwei Jahren, bis zum Ende der möglichen Erstreckung (Ermessen: „kann“). -/
  | erstreckbar
  /-- Nach drei Jahren seit Rechtskraft: keine Erstreckung mehr. Was dann gilt, regelt der Text nicht. -/
  | nichtMehrErstreckbar
  /-- Der Bescheid ist vor dem 1. September 2017 rechtskräftig geworden (Lesart, § 9 Abs 11) oder nicht geprüft: `offen`. -/
  | offen
  deriving DecidableEq, Repr

/-- Tatsachen über den Bewerber. Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Bewerber where
  /-- Geburtsdatum (§ 2 Abs 1 lit a). -/
  geburt : Datum
  /-- Tag der Entscheidung über die Zulassung (Lesart). -/
  zulassungstag : Datum
  /-- Tag der Prüfung (§ 2 Abs 1 lit h: „abgelegt werden“). -/
  pruefungstag : Datum
  /-- Bis zum Prüfungstag tatsächlich absolvierte Monate der Verwendung (§ 2 Abs 1 lit h). -/
  verwendungsMonate : Nat
  /-- Beginn der Ausbildung (§ 9 Abs 11). -/
  ausbildungsbeginn : Datum
  /-- Beginn der dreijährigen Verwendung im anerkannten Jagdbetrieb (§ 2 Abs 1 lit h). -/
  verwendungsbeginn : Datum
  /-- Monate des mindestens dreimonatigen Berufsjägerkurses (§ 2 Abs 1 lit f und Schlussteil). -/
  kursMonate : Nat
  /-- Monate der Forstausbildung nach lit g (Schlussteil: höchstens zwölf werden angerechnet). -/
  forstMonate : Nat
  /-- Zustimmung des Dienstgebers zum früheren Antritt oder Ende des Dienstverhältnisses vor Ablauf (§ 2 Abs 1 lit h, Satz 2). -/
  vorzeitig : Bool
  /-- Tagebuch vom Betriebsführer bestätigt (§ 2 Abs 1 lit h). -/
  tagebuch : Bool
  /-- Berufsjägerausbildung nach der Ausbildungsordnung abgeschlossen (§ 2 Abs 1 lit f). -/
  ausbildungAbgeschlossen : Bool
  /-- Verwendung in einem von der Salzburger Jägerschaft anerkannten Jagdbetrieb (§ 2 Abs 1 lit h), oder in einem außerhalb Salzburgs gelegenen, der Anerkennung entsprechenden Betrieb (§ 2 Abs 3). -/
  jagdbetriebAnerkannt : Bool
  /-- Österreichische Staatsbürgerschaft (§ 2 Abs 1 lit b). -/
  staatsbuergerschaft : Bool
  /-- Allgemeine Schulpflicht erfüllt (§ 2 Abs 1 lit e). -/
  schulpflicht : Bool
  /-- Jagdprüfung nach §§ 49 bis 53 JG 1993 oder anerkannt (§ 2 Abs 1 lit i). -/
  jagdpruefung : Bool
  /-- Schießprüfung für Lang- und Faustfeuerwaffen (§ 2 Abs 1 lit j). -/
  schiesspruefung : Bool

/-- Wertungen, die das Gesetz nicht selbst entscheidet (Prüfungsvorsitz, Kommission). Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Wertungen where
  /-- Körperliche und geistige Eignung zum Jagdschutzdienst (§ 2 Abs 1 lit c). -/
  eignung : Wertung.Wertung
  /-- Keine Verurteilungen, die die Bestellung ausschließen (§ 2 Abs 1 lit d). -/
  vorstrafenfrei : Wertung.Wertung
  /-- Forstfachschule oder zumindest gleichwertige forstliche Ausbildung (§ 2 Abs 1 lit g). -/
  forst : Wertung.Wertung

/-- Stichtag der Ausbildungen nach dem neuen Recht (§ 9 Abs 11). -/
def ausbildungStichtag : Datum := ⟨2017, 9, 1⟩

/-- Neues Recht: Ausbildung ab 1. September 2017, oder Zulassung ab 1. September 2022 (§ 9 Abs 11 Satz 4). -/
def neuesRecht (b : Bewerber) : Bool :=
  Datum.le ausbildungStichtag b.ausbildungsbeginn || Datum.le ⟨2022, 9, 1⟩ b.zulassungstag

/-- § 2 Abs 1 lit a: achtzehn Jahre am Zulassungstag. -/
def alterErfuellt (b : Bewerber) : Bool :=
  Datum.le (Datum.plusJahre b.geburt 18) b.zulassungstag

/-- Schlussteil zu § 2 Abs 1: Kurs voll, Forstzeit höchstens zwölf Monate. -/
def anrechnung (b : Bewerber) : Nat := b.kursMonate + min b.forstMonate 12

/-- Ende der Ausbildungszeit: drei Jahre ab Beginn, verkürzt um die Anrechnung (§ 2 Abs 1 lit h und Schlussteil). -/
def ausbildungsEnde (b : Bewerber) : Datum :=
  Datum.plusMonate b.verwendungsbeginn (36 - anrechnung b)

/-- § 2 Abs 1 lit h: die Verwendung dauert drei Jahre abzüglich der Anrechnung, und die Ausbildungszeit ist am Prüfungstag
abgelaufen; bei Zustimmung des Dienstgebers oder Ende des Dienstverhältnisses darf die Prüfung bis zu sechs Monate davor liegen. -/
def zeitErfuellt (b : Bewerber) : Bool :=
  (Datum.le (ausbildungsEnde b) b.pruefungstag && decide (36 - anrechnung b ≤ b.verwendungsMonate))
    || (b.vorzeitig && Datum.le (DatumZurueck.monateZurueck (ausbildungsEnde b) 6) b.pruefungstag
      && decide (36 - anrechnung b - 6 ≤ b.verwendungsMonate))

/-- Alle Tatsachen des § 2 Abs 1 (lit a bis j, ohne lit c, d, g). -/
def tatsachenErfuellt (b : Bewerber) : Bool :=
  alterErfuellt b && b.staatsbuergerschaft && b.schulpflicht && b.ausbildungAbgeschlossen
    && decide (3 ≤ b.kursMonate) && zeitErfuellt b && b.tagebuch && b.jagdbetriebAnerkannt
    && b.jagdpruefung && b.schiesspruefung

/-- Die Voraussetzungen des § 2 Abs 1 als Wertung: `ja` erfüllt, `nein` feststehend fehlend, sonst `offen`. -/
def voraussetzungen (b : Bewerber) (w : Wertungen) : Wertung.Wertung :=
  Wertung.Wertung.und (Wertung.Wertung.ofBool (tatsachenErfuellt b))
    (Wertung.Wertung.und w.eignung (Wertung.Wertung.und w.vorstrafenfrei w.forst))

/-- Zulassung als Wertung; vor dem Stichtag des neuen Rechts `offen`. -/
def zulassungW (b : Bewerber) (w : Wertungen) : Wertung.Wertung :=
  if neuesRecht b = true then voraussetzungen b w else .offen

/-- Ergebnis der Zulassung. -/
def zulassung (b : Bewerber) (w : Wertungen) : Ergebnis :=
  match zulassungW b w with
  | .ja => .zugelassen
  | .nein => .nichtZugelassen
  | .offen => .offen

/-- § 3 Abs 4: die Zulassung darf nur verweigert werden, wenn eine Voraussetzung fehlt. -/
def ablehnungZulaessig (b : Bewerber) (w : Wertungen) : Wertung.Wertung :=
  Wertung.Wertung.nicht (zulassungW b w)

/-- § 3 Abs 2: die Terminsetzung lässt den Einreichungstermin mindestens drei Wochen (21 Tage) vor dem Prüfungstermin liegen (Vorsitz; die Einreichung des Bewerbers selbst ist nicht geregelt). -/
def einreichungRechtzeitig (tageVorPruefung : Nat) : Bool := 21 ≤ tageVorPruefung

/-- Betrag der im RIS geführten Verordnung zum Berufsjägergesetz von 1964 in Cent (25,44 €); ob er noch gilt, ist offen (Spannung
im Dateikopf). -/
def pruefungsgebuehrAltCent : Nat := 2544

/-- § 3 Abs 5: die Gebühr muss bis zum Beginn der Prüfung entrichtet sein. `festgesetzt`: der von der Salzburger Jägerschaft
verordnete Betrag in Cent (`none`: nicht bekannt, dann `offen`). -/
def gebuehrEntrichtet (festgesetzt : Option Nat) (gezahlt : Nat) (vorBeginn : Bool) : Wertung.Wertung :=
  if !vorBeginn then .nein
  else match festgesetzt with
    | none => .offen
    | some f => Wertung.Wertung.ofBool (decide (f ≤ gezahlt))

/-- § 6 Abs 6: nach einer nicht bestandenen Prüfung ist die Wiederholung einmal frühestens nach einem Monat zulässig. Der Tag genau einen Monat danach ist `offen` (Lesart von „nach einem Monat“).
Vor dem 1. Juni 2014 `offen` (§ 9 Abs 10). -/
def wiederholungFruehestens (bereitsWiederholt : Nat) (pruefung tag : Datum) : Wertung.Wertung :=
  if Datum.le ⟨2014, 6, 1⟩ tag = false then .offen
  else if 1 ≤ bereitsWiederholt then .nein
    else if tag = Datum.plusMonate pruefung 1 then .offen
  else if Datum.le (Datum.plusMonate pruefung 1) tag then .ja
  else .nein

/-- § 7 Abs 3 und 3a: Befristung der Anerkennung. Die Frist beginnt mit der Rechtskraft (Abs 3a). -/
def anerkennung (befristungAnwendbar : Bool) (rechtskraft tag : Datum) (nachweiseInFrist : Bool) : Anerkennung :=
  if befristungAnwendbar = false then .keineBefristung
  else if Datum.le ⟨2017, 9, 1⟩ rechtskraft = false then .offen
  else if nachweiseInFrist then .unbefristet
  else if Datum.le tag (Datum.plusJahre rechtskraft 2) then .befristet
  else if Datum.le tag (Datum.plusJahre rechtskraft 3) then .erstreckbar
  else .nichtMehrErstreckbar

/-! ## Beispiele und Sätze -/

/-- Ein Bewerber, der alle Tatsachen erfüllt (Ausbildungsbeginn 2018, Verwendung ab 1. Dezember 2023, Kurs drei Monate). -/
def beispielBewerber : Bewerber :=
  { geburt := ⟨2008, 12, 31⟩, zulassungstag := ⟨2026, 12, 31⟩, pruefungstag := ⟨2027, 1, 31⟩,
    verwendungsMonate := 36, ausbildungsbeginn := ⟨2018, 9, 1⟩,
    verwendungsbeginn := ⟨2023, 12, 1⟩, kursMonate := 3, forstMonate := 0, vorzeitig := false, tagebuch := true,
    ausbildungAbgeschlossen := true, jagdbetriebAnerkannt := true, staatsbuergerschaft := true,
    schulpflicht := true, jagdpruefung := true, schiesspruefung := true }

example : alterErfuellt beispielBewerber = true := by decide
example : alterErfuellt { beispielBewerber with zulassungstag := ⟨2026, 12, 30⟩ } = false := by decide

/-- Verwendung ab 1. Juni 2024, drei Monate Kurs: die Ausbildungszeit endet am 1. März 2027, sechs Monate davor am 1. September 2026. -/
example : zeitErfuellt { beispielBewerber with verwendungsbeginn := ⟨2024, 6, 1⟩, verwendungsMonate := 27, vorzeitig := true, pruefungstag := ⟨2026, 9, 1⟩ } = true := by decide
example : zeitErfuellt { beispielBewerber with verwendungsbeginn := ⟨2024, 6, 1⟩, verwendungsMonate := 27, vorzeitig := true, pruefungstag := ⟨2026, 8, 31⟩ } = false := by decide
example : zeitErfuellt { beispielBewerber with verwendungsbeginn := ⟨2024, 6, 1⟩, verwendungsMonate := 27, vorzeitig := false, pruefungstag := ⟨2026, 9, 1⟩ } = false := by decide
/-- Abgebrochene Verwendung: ein Monat genügt auch beim früheren Antritt nicht. -/
example : zeitErfuellt { beispielBewerber with verwendungsbeginn := ⟨2024, 6, 1⟩, verwendungsMonate := 1, vorzeitig := true } = false := by decide

/-- Die Forstzeit wird nur bis zwölf Monate angerechnet: ab 1. Januar 2020 endet die Ausbildungszeit am 1. Januar 2022 (24 Monate Forst
ergeben 12 angerechnete Monate, nicht 24). -/
example : ausbildungsEnde { beispielBewerber with verwendungsbeginn := ⟨2020, 1, 1⟩, kursMonate := 0, forstMonate := 24 } = ⟨2022, 1, 1⟩ := by decide

example : zulassung beispielBewerber ⟨.ja, .ja, .ja⟩ = .zugelassen := by decide
example : zulassung beispielBewerber ⟨.ja, .nein, .offen⟩ = .nichtZugelassen := by decide
example : zulassung beispielBewerber ⟨.ja, .offen, .ja⟩ = .offen := by decide
example : zulassung { beispielBewerber with ausbildungsbeginn := ⟨2017, 8, 31⟩, verwendungsbeginn := ⟨2017, 9, 1⟩, geburt := ⟨1980, 1, 1⟩, zulassungstag := ⟨2022, 8, 31⟩ } ⟨.ja, .ja, .ja⟩ = .offen := by decide
example : zulassung { beispielBewerber with ausbildungsbeginn := ⟨2017, 8, 31⟩, verwendungsbeginn := ⟨2017, 9, 1⟩, geburt := ⟨1980, 1, 1⟩, zulassungstag := ⟨2022, 9, 1⟩ } ⟨.ja, .ja, .ja⟩ = .zugelassen := by decide

example : ablehnungZulaessig beispielBewerber ⟨.ja, .ja, .ja⟩ = .nein := by decide
example : ablehnungZulaessig { beispielBewerber with jagdpruefung := false } ⟨.ja, .ja, .ja⟩ = .ja := by decide

example : einreichungRechtzeitig 21 = true ∧ einreichungRechtzeitig 20 = false := by decide

example : wiederholungFruehestens 0 ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein := by decide
example : wiederholungFruehestens 0 ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .offen := by decide
example : wiederholungFruehestens 0 ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .ja := by decide
example : wiederholungFruehestens 1 ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .nein := by decide

example : anerkennung true ⟨2027, 1, 10⟩ ⟨2029, 1, 10⟩ false = .befristet := by decide
example : anerkennung true ⟨2027, 1, 10⟩ ⟨2029, 1, 11⟩ false = .erstreckbar := by decide
example : anerkennung true ⟨2027, 1, 10⟩ ⟨2030, 1, 11⟩ false = .nichtMehrErstreckbar := by decide
example : anerkennung true ⟨2027, 1, 10⟩ ⟨2030, 1, 11⟩ true = .unbefristet := by decide
example : anerkennung false ⟨2027, 1, 10⟩ ⟨2030, 1, 11⟩ false = .keineBefristung := by decide
example : anerkennung true ⟨2013, 12, 31⟩ ⟨2014, 1, 1⟩ false = .offen := by decide

/-- § 2 Abs 1 lit h: Fehlen auch mit dem früheren Antritt Monate der Verwendung, ist im neuen Recht nicht zuzulassen, was immer
die Wertungen sagen. -/
theorem verwendung_zu_kurz_nein (b : Bewerber) (w : Wertungen) (hn : neuesRecht b = true)
    (h : b.verwendungsMonate < 36 - anrechnung b - 6) : zulassung b w = .nichtZugelassen := by
  have h1 : ¬ 36 - anrechnung b ≤ b.verwendungsMonate := by omega
  have h2 : ¬ 36 - anrechnung b - 6 ≤ b.verwendungsMonate := by omega
  have hz : zeitErfuellt b = false := by simp [zeitErfuellt, h1, h2]
  have ht : tatsachenErfuellt b = false := by simp [tatsachenErfuellt, hz]
  unfold zulassung zulassungW voraussetzungen
  rw [ht, ite_eq_left hn]
  rcases w with ⟨e, v, f⟩
  cases e <;> cases v <;> cases f <;> rfl

/-- § 3 Abs 4: ist alles erfüllt, darf die Zulassung nicht verweigert werden. -/
theorem ablehnung_alles_erfuellt (b : Bewerber) (w : Wertungen) (hf : tatsachenErfuellt b = true)
    (hn : neuesRecht b = true) (he : w.eignung = .ja) (hv : w.vorstrafenfrei = .ja) (hfo : w.forst = .ja) :
    ablehnungZulaessig b w = .nein := by
  unfold ablehnungZulaessig zulassungW voraussetzungen
  simp [hn, hf, he, hv, hfo, Wertung.Wertung.und, Wertung.Wertung.nicht, Wertung.Wertung.ofBool]

/-- § 6 Abs 6: nach einer Wiederholung ist keine weitere zulässig. -/
theorem wiederholung_nur_einmal (n : Nat) (pruefung tag : Datum) (hn : 1 ≤ n) (ht : Datum.le ⟨2014, 6, 1⟩ tag = true) :
    wiederholungFruehestens n pruefung tag = .nein := by
  unfold wiederholungFruehestens
  simp [ht, hn]

/-- § 2 Abs 1 Schlussteil: die Forstzeit wird höchstens mit zwölf Monaten angerechnet. -/
theorem anrechnung_forst_hoechstens_zwoelf (b : Bewerber) : anrechnung b ≤ b.kursMonate + 12 := by
  unfold anrechnung
  have := Nat.min_le_right b.forstMonate 12
  omega

/-- § 3 Abs 5: nach Prüfungsbeginn nie rechtzeitig; ohne bekannten Betrag offen; sonst zählt der Betrag der Jägerschaft. -/
theorem gebuehr_entrichtet_grenze :
    gebuehrEntrichtet (some pruefungsgebuehrAltCent) 2544 true = .ja ∧ gebuehrEntrichtet (some pruefungsgebuehrAltCent) 2543 true = .nein ∧
      gebuehrEntrichtet (some 2544) 2544 false = .nein ∧ gebuehrEntrichtet none 2544 true = .offen := by decide

end AustrianLawLean.SlbgBJG.Zulassung
