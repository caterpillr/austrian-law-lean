import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZDG.Verlaengerung

/-!
# Wer Zivildiener beschäftigen darf: Anerkennung, Widerruf, Vorgesetzte, Meldepflichten (§§ 4, 38, 39 ZDG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, Gesetzesnummer `10005603`: § 4 (`NOR40282448`), § 38 (`NOR40282465`), § 39
(`NOR40263261`). Zum Vergleich: §§ 4 und 38 in der bis 28. Dezember 2026 geltenden Fassung (`NOR40263247`, `NOR40263260`). Die Änderungen
durch BGBl. I Nr. 126/2026 (zum Inkrafttreten siehe `ZDG.Verlaengerung`) betreffen § 4 Abs 3 Satz 2 und 3 sowie § 38 Abs 1 Z 4, Abs 3
und Abs 5a Satz 2.

Zitate:
* **§ 4 Abs 2:** „In Betracht kommen Einrichtungen 1. des Bundes, der Länder, der Gemeinden und Gemeindeverbände, 2. sonstiger
  öffentlich-rechtlicher Körperschaften oder 3. sonstiger juristischer Personen, die nicht auf Gewinn berechnet sind und ihre
  Geschäftsleitung oder ihren Sitz im Inland haben.“
* **§ 4 Abs 3:** „Geeignet ist eine Einrichtung, wenn sie 1. überwiegend der Erbringung von Dienstleistungen der in § 3 Abs. 2 und 3
  genannten Gebiete dient und 2. eine dem Wesen des Zivildienstes entsprechende Einschulung, Beschäftigung, Leitung und Betreuung der
  Zivildienstpflichtigen gewährleistet und 3. dafür Sorge trägt, dass die technische Infrastruktur zur computerunterstützten Absolvierung
  des Ausbildungsmoduls gemäß § 22a im Wege des E-Learnings zur Verfügung gestellt wird.“
* **§ 4 Abs 3 Satz 2 und 3** (seit 29. Dezember 2026): „Eine dem Wesen des Zivildienstes als Wehrersatzdienst entsprechende Leitung im
  Sinne der Z 2 liegt vor, wenn zumindest ein Vorgesetzter in der jeweiligen Einrichtung bzw. Einsatzstelle vollzeitbeschäftigt ist und
  während der Arbeitszeiten der Zivildienstleistenden ein Vorgesetzter in der jeweiligen Einrichtung oder Einsatzstelle beschäftigt ist.“
  „Eine dem Wesen des Zivildienstes entsprechende Beschäftigung im Sinne der Z 2 liegt vor, wenn der Zivildienstleistende entweder in der
  Einrichtung tätig ist, der er zugewiesen ist oder in einer einzelnen Einsatzstelle je Arbeitstag tätig ist.“
* **§ 4 Abs 1 Z 2:** „wie viele Zivildienstplätze in der Einrichtung zugelassen werden sowie, falls der Rechtsträger dies beantragt, dass
  diese Zahl für die Dauer von höchstens zwei Monaten um höchstens zwei Plätze überschritten werden darf;“
* **§ 4 Abs 4:** „Die Anerkennung nach Abs. 1 ist vom Landeshauptmann zu widerrufen, wenn 1. dies der Rechtsträger der Einrichtung
  beantragt oder 2. die Einrichtung den in den Abs. 2 und 3 festgelegten Voraussetzungen nicht mehr entspricht oder 3. der Rechtsträger der
  Einrichtung die ihm obliegenden Pflichten nicht erfüllt oder 4. die Einrichtung wiederholt arbeits- und sozialrechtliche Bestimmungen
  nicht eingehalten hat oder 5. die Einrichtung in den letzten drei Jahren keinen Nachweis über die positive Absolvierung des Moduls gemäß
  Abs. 3a durch einen Vorgesetzten im Sinne des § 38 Abs. 5a erbracht hat oder 6. der Rechtsträger für diese Einrichtung drei Jahre lang
  keine Zivildienstpflichtigen durch Bedarfsanmeldung im Sinne des § 8 Abs. 3 beantragt hat.“
* **§ 4 Abs 4a:** „Der Ausspruch nach Abs. 1 Z 2 kann vom Landeshauptmann von Amts wegen abgeändert werden, wenn im Zuge der behördlichen
  Überwachung festgestellt wird, dass in den drei vorangegangenen Jahren der angemeldete Bedarf jährlich im Durchschnitt weniger als
  70 Prozent der in der Einrichtung zugelassenen Zivildienstplätze beträgt. Die zugelassene Anzahl der Zivildienstplätze kann auf den
  Durchschnittswert der Bedarfsmeldungen der vorangegangenen drei Jahre abgesenkt werden.“
* **§ 4 Abs 5** (Satz über die Bedarfsdeckung): „Unterschreitet die Bedarfsdeckung der Zivildiensteinrichtungen im Bundesgebiet im
  vorangegangenen Kalenderjahr den Wert von 90%, können Anerkennungen zusätzlicher Einrichtungen und Plätze nur im Bereich der in den § 8
  Abs. 1 angeführten Sparten erfolgen.“
* **§ 38 Abs 5a:** „Der Vorgesetzte ist verpflichtet, das Modul gemäß § 4 Abs. 3a positiv zu absolvieren und dem Rechtsträger der
  Einrichtung die Bestätigung über den positiven Abschluss zeitgerecht zu übermitteln. Der Rechtsträger der Einrichtung hat die Bestätigung an
  den Landeshauptmann zu übermitteln. Die positive Absolvierung dieses Moduls ist
  längstens alle drei Jahre zu wiederholen. Erfolgt kein zeitgerechter Nachweis über die positive Absolvierung, ist die Ausübung der
  Vorgesetztenfunktion durch diese Person nicht mehr zulässig.“
* **§ 39 Abs 1 Z 1:** „unverzüglich die Zivildienstserviceagentur zu verständigen, wenn der Zivildienstleistende die ihm nach den §§ 22,
  23 und 23c Abs. 2 Z 2 obliegenden Pflichten vernachlässigt oder insgesamt 24 Kalendertage aus gesundheitlichen Gründen dienstunfähig
  ist (§ 19a) oder wenn die Voraussetzungen für eine Änderung des Zuweisungsbescheides nach den §§ 17 und 18 eintreten,“

**Zum Inkrafttreten der Novelle 2024:** § 76c Abs 39 nennt für BGBl. I Nr. 104/2024 als Tag ‚XX. XXXX 202X‘; so ist es im
Bundesgesetzblatt selbst kundgemacht (ausgegeben am 18. Juli 2024). Das Modell nimmt den Ablauf des Kundmachungstages (Art 49 Abs 1 B-VG),
also den 19. Juli 2024 (**Annahme**).

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "ZDG §4" --gericht Vwgh --text` (41 Treffer, die ersten 10 gelesen, die übrigen überflogen, kein Widerspruch gefunden), `"ZDG §38"`
(3 Treffer).
* **VwGH 14. 2. 2024, Ro 2021/11/0009** (Rechtssatz, `ECLI:AT:VWGH:2024:RO2021110009.J04`): Bei § 4 Abs 4 Z 3 kommt es »nicht auf die bloße
  Anzahl der festgestellten Pflichtverstöße, sondern vielmehr auf Art und Ausmaß des Fehlverhaltens des Rechtsträgers an. Auch eine
  einmalige Pflichtverletzung kann bei entsprechender Gravität ausnahmsweise einen Widerruf rechtfertigen.« Die Gesamtbetrachtung ist darum
  eine Wertung. Ebenso **VwGH 16. 12. 2025, Ra 2024/11/0112** (`ECLI:AT:VWGH:2025:RA2024110112.L01`).

## Geltungsbeginn

Gelesen in `NOR40270926` (§ 76c ZDG): § 4 Abs 1 Z 2 gilt in der Fassung seit 1. Oktober 2013 (Abs 31), § 4 Abs 4a seit 1. Jänner 2019
(Abs 37), § 4 Abs 3 Z 2 und 3, Abs 4 Z 5 und § 38 Abs 5a seit 1. Juli 2019 (Abs 38; Übergang in § 76b Abs 13), § 4 Abs 5 und § 39 Abs 1 Z 1
in der Fassung BGBl. I Nr. 104/2024 (Abs 39, Tag im Bundesgesetzblatt als ‚XX. XXXX 202X‘; Annahme
19. Juli 2024). Für frühere Tage geben die Funktionen
mit Stichtag `none`. `widerrufen` antwortet für alle sechs Gründe erst ab 1. Juli 2019, weil die Z 5 erst seit diesem Tag gilt (die
Z 1 bis 4 und 6 sind älter). `inBetracht`, `keineBedarfsanmeldung` und `unterSiebzigProzent` sind Bausteine ohne eigenen Stichtag.

## Befunde

* **Jeder Widerrufsgrund genügt** (`grund_genuegt`): Steht eine der sechs Ziffern fest, ist zu widerrufen.
* **Genau 70 Prozent schützen die Plätze** (`siebzig_prozent_genau_keine_kuerzung`): Gekürzt werden darf nur bei weniger.
* **Genau 90 Prozent sperren nichts** (`neunzig_prozent_genau_offen`): Die Sparten-Beschränkung greift nur darunter.

## Annahmen und Lesarten

* § 4 Abs 3 Satz 2 und 3 sagen, wann die wesensgemäße Leitung oder Beschäftigung „vorliegt, wenn …“. Das ist eine hinreichende
  Bedingung; ob es daneben andere Wege gibt, sagt der Text nicht: Fehlt ein Merkmal, ist das Ergebnis `offen`, kein Umkehrschluss.
* ‚in den letzten drei Jahren‘ und ‚drei Jahre lang‘: Der Nachweis bzw. die Anmeldung zählt bis einschließlich des gleich bezeichneten
  Tages drei Jahre später. Hat es nie einen Nachweis gegeben und ist die Anerkennung jünger als drei Jahre, ist es offen.
* Fällt der Jahrestag auf einen freien Tag, sind die Tage bis zum nächsten Werktag offen (Lesart zu § 33 Abs 2 AVG; Gegenlesart: reiner
  Zeitablauf ohne Verschiebung).
* **§ 4 Abs 4a, ‚jährlich im Durchschnitt weniger als 70 Prozent‘:** gerechnet wird der Durchschnitt der drei Jahre (Lesart A). Lesart B
  verlangt, dass der Bedarf in jedem der drei Jahre unter 70 Prozent liegt. Wo beide auseinandergehen, ist das Ergebnis `offen` (bei 10
  Plätzen: 10, 5 und 5 angemeldet, im Mittel 66,7 Prozent).
* ‚längstens alle drei Jahre zu wiederholen‘: ebenso bis einschließlich des Jahrestages. Wurde das Modul nie absolviert, sagt der Text
  nicht, ab wann die Funktion unzulässig ist: offen.

## Nicht modelliert

* @nicht-modelliert 10005603/p4/abs3a: Nachweis der Betreuung durch das Modul; der Nachweis steht in `keinModulnachweis`.
* @nicht-modelliert 10005603/p4/abs3b: Ziel und Gestaltung des Moduls.
* @nicht-modelliert 10005603/p4/abs6: Verzeichnis der Einrichtungen.
* @nicht-modelliert 10005603/p38/abs1: Belehrung, Einschulung, Einsatz nach Qualifikation, Bekanntgabe des Arztes, ohne Zahl.
* @nicht-modelliert 10005603/p38/abs2: Technik für das Modul.
* @nicht-modelliert 10005603/p38/abs3: angemessene Beschäftigung und (erst ab Inkrafttreten der Verlängerung) Ausbildungen samt
  Verordnungsermächtigung, Wertung ohne Folge im Modell.
* @nicht-modelliert 10005603/p38/abs4: Verweis auf Schutzvorschriften.
* @nicht-modelliert 10005603/p38/abs5: Bekanntgabe der Vorgesetzten.
* @nicht-modelliert 10005603/p38/abs6: Aufsicht der Vorgesetzten.
* @nicht-modelliert 10005603/p38/abs7: Verordnungsermächtigung.
* @nicht-modelliert 10005603/p39/abs2: Meldung der Vorgesetzten an den Rechtsträger, ohne Zahl.
* @nicht-modelliert 10005603/p39/abs3: Gleichstellung mit anzeigeberechtigten Organen.
* @nicht-modelliert 10005603/p39/abs4: ärztliche Überprüfung bei Zweifeln; die 24 Tage stehen in `meldepflicht`.
* @nicht-modelliert 10005603/p4/abs1/satz1: Anerkennung auf Antrag durch den Landeshauptmann, Zuständigkeit und Verfahren.
* @nicht-modelliert 10005603/p4/abs1/satz2: Einleitung zum Inhalt des Anerkennungsbescheides.
* @nicht-modelliert 10005603/p4/abs1/z1/satz1-2: Inhalt des Bescheides: Dienstleistungen der Zivildienstpflichtigen.
* @nicht-modelliert 10005603/p4/abs1/z3: Inhalt des Bescheides: Zuordnung zu einem Gebiet.
* @nicht-modelliert 10005603/p4/abs1/z4: Inhalt des Bescheides: Einsatzstellen und Plätze.
* @nicht-modelliert 10005603/p4/abs1/z5: Inhalt des Bescheides: Feststellung zur Beherrschung; Rechtsfolge im Modell nicht gerechnet.
* @nicht-modelliert 10005603/p39/abs1/satz1: Einleitung der Pflichten des Rechtsträgers; die Meldepflicht der Z 1 steht in `meldepflicht`.
* @nicht-modelliert 10005603/p39/abs1/z2: Aufzeichnungen über Dienstabwesenheiten, Verweis auf §§ 23a und folgende.
* @nicht-modelliert 10005603/p39/abs1/z3: Aufzeichnungen über qualifizierte Tätigkeiten, Verweis.
* @nicht-modelliert 10005603/p39/abs1/z4: Mitwirkung bei der Bekanntgabe der Vertrauensperson, Verweis auf § 37d Abs 4.
* Der Inhalt des Anerkennungsbescheids außer Z 2 (§ 4 Abs 1), das Ausbildungsmodul (§ 4 Abs 3a, 3b), das Anhörungsrecht und die
  Zuständigkeit (§ 4 Abs 5 übrige Sätze), das Verzeichnis (Abs 6).
* Die Belehrungs-, Einschulungs- und Fürsorgepflichten des § 38 Abs 1 bis 4, 5, 6 und 7 und die Aufzeichnungs- und Mitwirkungspflichten
  des § 39 Abs 1 Z 2 bis 4, Abs 2 und 3 (Pflichten ohne Zahl oder ohne Folge im Modell), die ärztliche Untersuchung bei Zweifeln
  (§ 39 Abs 4 Sätze 1 und 2).
* Die Verwaltungsstrafen (§ 67 ZDG, in `AustrianLawLean.ZDG.Strafen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 38, 39 ZDG (Anerkennung und Widerruf der Einrichtungen, Vorgesetzte, Meldungen) | `grund_genuegt`, `siebzig_prozent_genau_keine_kuerzung`

namespace AustrianLawLean.ZDG.Einrichtung

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open Grundlagen.Wertung (Wertung)

/-- § 4 Abs 4 Z 5, § 4 Abs 3a, § 38 Abs 5a: in Kraft seit 1. Juli 2019. -/
def abJuli2019 : Datum := ⟨2019, 7, 1⟩

/-- Die Fassungen seit der Novelle 2024 (Annahme zum Tag, siehe Kopf). -/
def abNovelle2024 : Datum := ⟨2024, 7, 19⟩

/-! ## Wer kommt in Betracht? (§ 4 Abs 2 und 3) -/

/-- Der Rechtsträger. -/
inductive Traeger where
  /-- Z 1: Bund, Länder, Gemeinden und Gemeindeverbände. -/
  | gebietskoerperschaft
  /-- Z 2: sonstige öffentlich-rechtliche Körperschaft. -/
  | koerperschaftOeffentlichenRechts
  /-- Z 3: sonstige juristische Person. -/
  | juristischePerson (nichtAufGewinn sitzOderLeitungImInland : Bool)
  /-- Eine natürliche Person oder sonst keine juristische Person. -/
  | keineJuristischePerson
  deriving DecidableEq, Repr

/-- § 4 Abs 2: Kommt der Rechtsträger in Betracht?
    @key 10005603/p4/abs2/z1
    @key 10005603/p4/abs2/z2
    @key 10005603/p4/abs2/z3

    @key 10005603/p4/abs2/satz1 -/
def inBetracht : Traeger → Bool
  | .gebietskoerperschaft | .koerperschaftOeffentlichenRechts => true
  | .juristischePerson n s => n && s
  | .keineJuristischePerson => false

/-- Befund: Ein auf Gewinn berechnetes Unternehmen kommt nicht in Betracht. (Ausgewiesen: folgt unmittelbar aus der Definition.) -/
theorem gewinnorientiert_nein (s : Bool) : inBetracht (.juristischePerson false s) = false := by rfl

example : inBetracht (.juristischePerson false true) = false := gewinnorientiert_nein true

example : inBetracht .gebietskoerperschaft = true ∧ inBetracht .koerperschaftOeffentlichenRechts = true ∧
    inBetracht (.juristischePerson true true) = true ∧ inBetracht (.juristischePerson true false) = false ∧
    inBetracht .keineJuristischePerson = false := by decide

/-- § 4 Abs 2 und 3: Erfüllt die Einrichtung die sachlichen Voraussetzungen (ohne Antrag und ohne die Grenzen des Abs 5)? `ueberwiegend`: dient überwiegend den Gebieten des § 3 Abs 2 und 3; `betreuung`:
    Einschulung, Leitung und Betreuung sind gewährleistet; `infrastruktur`: die Technik für das E-Learning-Modul wird gestellt.
    @key 10005603/p4/abs3/z1
    @key 10005603/p4/abs3/z2
    @key 10005603/p4/abs3/z3

    @key 10005603/p4/abs3/satz1 -/
def anerkennungsfaehig (r : Traeger) (ueberwiegend betreuung : Wertung) (infrastruktur : Bool) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag abJuli2019 then none
  else some (((Wertung.ofBool (inBetracht r && infrastruktur)).und ueberwiegend).und betreuung)

example : anerkennungsfaehig .gebietskoerperschaft .ja .ja true ⟨2027, 1, 4⟩ = some .ja ∧ anerkennungsfaehig .gebietskoerperschaft .ja .ja false ⟨2027, 1, 4⟩ = some .nein ∧
    anerkennungsfaehig .gebietskoerperschaft .offen .ja true ⟨2027, 1, 4⟩ = some .offen ∧ anerkennungsfaehig .keineJuristischePerson .ja .ja true ⟨2027, 1, 4⟩ = some .nein ∧
    anerkennungsfaehig .gebietskoerperschaft .ja .nein true ⟨2027, 1, 4⟩ = some .nein ∧
    anerkennungsfaehig .gebietskoerperschaft .ja .ja true ⟨2019, 6, 30⟩ = none := by decide

/-- § 4 Abs 3 Satz 2 (seit 29. Dezember 2026): Liegt die wesensgemäße Leitung vor? „liegt vor, wenn“ ist eine hinreichende
    Bedingung: Fehlt ein Merkmal, ist es `.offen`, nicht `nein`. Früher `none`.
    @key 10005603/p4/abs3/s1/satz1 -/
def leitungWesensgemaess (stichtag : Datum) (ein_vorgesetzterVollzeit waehrendArbeitszeitVorgesetzter : Bool) : Option Wertung :=
  if Datum.lt stichtag Verlaengerung.abNovelle2026 then none
  else some (if ein_vorgesetzterVollzeit && waehrendArbeitszeitVorgesetzter then .ja else .offen)

/-- § 4 Abs 3 Satz 3 (seit 29. Dezember 2026): Liegt die wesensgemäße Beschäftigung vor? `inZugewiesener`: tätig in der zugewiesenen
    Einrichtung; `einsatzstellenAmTag`: Zahl der Einsatzstellen, in denen er sonst an einem Arbeitstag tätig ist. Auch hier nur
    hinreichend: sonst `.offen`. Früher `none`.
    @key 10005603/p4/abs3/s1/satz2 -/
def beschaeftigungWesensgemaess (stichtag : Datum) (inZugewiesener : Bool) (einsatzstellenAmTag : Nat) : Option Wertung :=
  if Datum.lt stichtag Verlaengerung.abNovelle2026 then none
  else some (if inZugewiesener || einsatzstellenAmTag == 1 then .ja else .offen)

example :
    leitungWesensgemaess ⟨2027, 1, 4⟩ true true = some .ja ∧ leitungWesensgemaess ⟨2027, 1, 4⟩ false true = some .offen ∧
    leitungWesensgemaess ⟨2027, 1, 4⟩ true false = some .offen ∧ leitungWesensgemaess ⟨2026, 12, 28⟩ true true = none ∧
    beschaeftigungWesensgemaess ⟨2027, 1, 4⟩ true 3 = some .ja ∧ beschaeftigungWesensgemaess ⟨2027, 1, 4⟩ false 1 = some .ja ∧
    beschaeftigungWesensgemaess ⟨2027, 1, 4⟩ false 2 = some .offen ∧ beschaeftigungWesensgemaess ⟨2027, 1, 4⟩ false 0 = some .offen ∧
    beschaeftigungWesensgemaess ⟨2026, 12, 28⟩ false 1 = none := by decide

/-! ## Plätze: die Überschreitung (§ 4 Abs 1 Z 2) -/

/-- § 4 Abs 1 Z 2: Darf die zugelassene Zahl der Plätze um `mehr` überschritten werden, vom Tag `von` bis einschließlich `bis`? Zwei
    Monate ab `von` enden am Tag vor dem gleich bezeichneten Tag. Nur, wenn der Bescheid
    das (auf Antrag) zulässt.
    @key 10005603/p4/abs1/z2 -/
def ueberschreitungZulaessig (imBescheid : Bool) (mehr : Nat) (von bis_ : Datum) : Option Bool :=
  if Datum.lt von ⟨2013, 10, 1⟩ then none
  else some (imBescheid && decide (mehr ≤ 2) && Datum.lt bis_ (von.plusMonate 2))

/-- Beispiele: zwei Plätze für zwei Monate ja (1. März bis 30. April), drei Plätze oder einen Tag länger nein, ohne Zulassung im Bescheid nein. -/
example :
    ueberschreitungZulaessig true 2 ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = some true ∧ ueberschreitungZulaessig true 2 ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = some false ∧ ueberschreitungZulaessig true 3 ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some false ∧
     ueberschreitungZulaessig false 1 ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some false ∧
    ueberschreitungZulaessig true 1 ⟨2013, 9, 30⟩ ⟨2013, 10, 30⟩ = none := by
  decide

/-! ## Widerruf der Anerkennung (§ 4 Abs 4) -/

/-- § 4 Abs 4 Z 5: Fehlt der Modulnachweis eines Vorgesetzten in den letzten drei Jahren? `anerkannt`: Tag der Anerkennung; `letzter`: Tag
    des letzten Nachweises. Vor Juli 2019 `none`. Für Einrichtungen, die vor dem 1. Juli 2019 anerkannt waren, ist der erste Nachweis erst
    bis 30. Juni 2020 zu erbringen (§ 76b Abs 13).
    @key 10005603/p4/abs4/z5 -/
def keinModulnachweis (anerkannt : Datum) (letzter : Option Datum) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag abJuli2019 then none
  else some (
    if Datum.lt anerkannt abJuli2019 && Datum.le stichtag ⟨2020, 6, 30⟩ then .nein
    else match letzter with
      | some n => (rechtzeitigMitOderOhneVerschiebung (n.plusJahre 3) stichtag).nicht
      | none =>
        if Datum.lt anerkannt abJuli2019 then .ja
        else (rechtzeitigMitOderOhneVerschiebung (anerkannt.plusJahre 3) stichtag).nicht.oder .offen)

/-- § 4 Abs 4 Z 6: Wurden drei Jahre lang keine Zivildienstpflichtigen angemeldet? `seit`: letzte Bedarfsanmeldung, sonst die Anerkennung.
    @key 10005603/p4/abs4/z6 -/
def keineBedarfsanmeldung (seit_ : Datum) (t : Datum) : Wertung := (rechtzeitigMitOderOhneVerschiebung (seit_.plusJahre 3) t).nicht

/-- Die sechs Widerrufsgründe des § 4 Abs 4. -/
structure Gruende where
  /-- Z 1: Der Rechtsträger beantragt den Widerruf. -/
  antrag : Bool
  /-- Z 2: Die Voraussetzungen der Abs 2 und 3 fehlen. -/
  voraussetzungenFehlen : Wertung
  /-- Z 3: Die Pflichten werden nicht erfüllt (Gesamtbetrachtung, VwGH Ro 2021/11/0009). -/
  pflichtenVerletzt : Wertung
  /-- Z 4: wiederholt arbeits- und sozialrechtliche Bestimmungen nicht eingehalten. -/
  arbeitsrechtWiederholt : Wertung
  /-- Z 5: kein Modulnachweis (`keinModulnachweis`). -/
  keinNachweis : Wertung
  /-- Z 6: keine Bedarfsanmeldung (`keineBedarfsanmeldung`). -/
  keineAnmeldung : Wertung

/-- § 4 Abs 4: Ist die Anerkennung zu widerrufen? Vor Juli 2019 `none`.
    @key 10005603/p4/abs4/z1
    @key 10005603/p4/abs4/z2
    @key 10005603/p4/abs4/z3
    @key 10005603/p4/abs4/z4

    @key 10005603/p4/abs4/satz1 -/
def widerrufen (g : Gruende) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag abJuli2019 then none
  else some ((Wertung.ofBool g.antrag).oder
    (g.voraussetzungenFehlen.oder (g.pflichtenVerletzt.oder (g.arbeitsrechtWiederholt.oder (g.keinNachweis.oder g.keineAnmeldung)))))

/-- Befund: Ein feststehender Grund genügt. -/
theorem grund_genuegt (g : Gruende) (t : Datum) (ht : Datum.lt t abJuli2019 = false)
    (h : g.antrag = true ∨ g.voraussetzungenFehlen = .ja ∨ g.pflichtenVerletzt = .ja ∨ g.arbeitsrechtWiederholt = .ja ∨
      g.keinNachweis = .ja ∨ g.keineAnmeldung = .ja) : widerrufen g t = some .ja := by
  obtain ⟨a, v, p, w, n, k⟩ := g
  simp only [widerrufen, ht, Bool.false_eq_true, ite_false]
  cases a <;> cases v <;> cases p <;> cases w <;> cases n <;> cases k <;> simp_all <;> rfl

example : widerrufen ⟨false, .nein, .ja, .nein, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .ja :=
  grund_genuegt _ _ (by decide) (Or.inr (Or.inr (Or.inl rfl)))

example :
    widerrufen ⟨false, .nein, .nein, .nein, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    widerrufen ⟨false, .nein, .offen, .nein, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .offen ∧
    widerrufen ⟨true, .nein, .nein, .nein, .nein, .nein⟩ ⟨2019, 6, 30⟩ = none := by decide

/-- Beispiele zu Z 5 und 6: letzter Nachweis am 10. März 2024: bis 10. März 2027 genügt er, ab 11. März fehlt er; ohne jeden Nachweis bei
    junger Anerkennung offen; vor Juli 2019 anerkannt, Frist bis 30. Juni 2020. -/
example :
    keinModulnachweis ⟨2021, 1, 1⟩ (some ⟨2024, 3, 10⟩) ⟨2027, 3, 10⟩ = some .nein ∧
    keinModulnachweis ⟨2021, 1, 1⟩ (some ⟨2024, 3, 10⟩) ⟨2027, 3, 11⟩ = some .ja ∧
    keinModulnachweis ⟨2026, 1, 1⟩ none ⟨2027, 3, 11⟩ = some .offen ∧
    keinModulnachweis ⟨2021, 1, 1⟩ none ⟨2027, 3, 11⟩ = some .ja ∧
    keinModulnachweis ⟨2010, 1, 1⟩ none ⟨2020, 6, 30⟩ = some .nein ∧
    keinModulnachweis ⟨2010, 1, 1⟩ none ⟨2019, 6, 30⟩ = none ∧
    keineBedarfsanmeldung ⟨2024, 3, 10⟩ ⟨2027, 3, 10⟩ = .nein ∧ keineBedarfsanmeldung ⟨2024, 3, 10⟩ ⟨2027, 3, 11⟩ = .ja ∧
    keineBedarfsanmeldung ⟨2024, 3, 13⟩ ⟨2027, 3, 14⟩ = .offen := by
  decide

/-! ## Kürzung der Plätze (§ 4 Abs 4a) und Sperre neuer Plätze (Abs 5) -/

/-- Liegt der Durchschnitt der Bedarfsmeldungen dreier Jahre (`summe3` geteilt durch drei) unter 70 Prozent der `plaetze`? -/
def unterSiebzigProzent (summe3 plaetze : Nat) : Bool := decide (summe3 * 100 < 70 * (3 * plaetze))

/-- Liegt der Bedarf in jedem der drei Jahre unter 70 Prozent der `plaetze` (Lesart B)? -/
def jedesJahrUnterSiebzig (j1 j2 j3 plaetze : Nat) : Bool :=
  decide (j1 * 100 < 70 * plaetze) && decide (j2 * 100 < 70 * plaetze) && decide (j3 * 100 < 70 * plaetze)

/-- § 4 Abs 4a Satz 1: Darf der Landeshauptmann die Zahl der Plätze kürzen? `j1`, `j2`, `j3`: angemeldeter Bedarf der drei vorangegangenen
    Jahre; `plaetze`: zugelassene Plätze (Lesart: unverändert in den drei Jahren). `ja`, wenn der Bedarf im Durchschnitt und in jedem Jahr unter
    70 Prozent liegt; `nein`, wenn er im Durchschnitt nicht darunter liegt; dazwischen `offen` (Lesarten, siehe Dateikopf). `none` vor 2019.
    @key 10005603/p4/abs4a/satz1 -/
def kuerzungErlaubt (j1 j2 j3 plaetze : Nat) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2019, 1, 1⟩ then none
  else some (if !unterSiebzigProzent (j1 + j2 + j3) plaetze then .nein
    else if jedesJahrUnterSiebzig j1 j2 j3 plaetze then .ja else .offen)

/-- § 4 Abs 4a Satz 2: Auf welche Zahl darf gekürzt werden? Auf den Durchschnitt der Bedarfsmeldungen. `none`: Eine Kürzung ist nicht
    erlaubt oder offen, oder der Durchschnitt ist keine ganze Zahl und der Text sagt nicht, wie gerundet wird.
    @key 10005603/p4/abs4a/satz2 -/
def gekuerztAuf (j1 j2 j3 plaetze : Nat) (stichtag : Datum) : Option Nat :=
  if kuerzungErlaubt j1 j2 j3 plaetze stichtag == some .ja && (j1 + j2 + j3) % 3 == 0 then some ((j1 + j2 + j3) / 3) else none

/-- Befund: Bei genau 70 Prozent ist keine Kürzung erlaubt. -/
theorem siebzig_prozent_genau_keine_kuerzung (s p : Nat) (h : s * 100 = 70 * (3 * p)) : unterSiebzigProzent s p = false := by
  simp [unterSiebzigProzent, h]

example : unterSiebzigProzent 21 10 = false := siebzig_prozent_genau_keine_kuerzung 21 10 (by decide)

/-- Befund: Je höher der angemeldete Bedarf, desto eher bleibt es bei den Plätzen. -/
theorem kuerzung_antiton (s₁ s₂ p : Nat) (h : s₁ ≤ s₂) (hk : unterSiebzigProzent s₂ p = true) : unterSiebzigProzent s₁ p = true := by
  simp only [unterSiebzigProzent, decide_eq_true_eq] at hk ⊢
  omega

example : unterSiebzigProzent 15 10 = true := kuerzung_antiton 15 20 10 (by decide) (by decide)

/-- Beispiele bei 10 Plätzen: 20 angemeldete Plätze in drei Jahren liegen unter 70 Prozent, 21 nicht; je 6 werden auf 6 gekürzt, 7, 7 und 6
    (zusammen 20) bleiben offen, weil 7 von 10 genau 70 Prozent sind. -/
example : unterSiebzigProzent 20 10 = true ∧ unterSiebzigProzent 21 10 = false ∧ kuerzungErlaubt 6 6 6 10 ⟨2027, 1, 4⟩ = some .ja ∧
    kuerzungErlaubt 6 6 6 10 ⟨2018, 12, 31⟩ = none ∧ gekuerztAuf 6 6 6 10 ⟨2019, 1, 1⟩ = some 6 ∧
    gekuerztAuf 6 6 6 10 ⟨2018, 12, 31⟩ = none ∧ gekuerztAuf 6 6 5 10 ⟨2027, 1, 4⟩ = none ∧
    kuerzungErlaubt 7 7 6 10 ⟨2027, 1, 4⟩ = some .offen ∧ gekuerztAuf 7 7 6 10 ⟨2027, 1, 4⟩ = none ∧
    kuerzungErlaubt 7 7 7 10 ⟨2027, 1, 4⟩ = some .nein := by decide

/-- Befund: Wo die beiden Lesarten auseinandergehen, ist die Kürzung offen: 10, 5 und 5 angemeldete Plätze bei 10 zugelassenen. -/
theorem kuerzung_lesarten_offen :
    kuerzungErlaubt 10 5 5 10 ⟨2027, 1, 4⟩ = some .offen ∧ unterSiebzigProzent (10 + 5 + 5) 10 = true ∧
    jedesJahrUnterSiebzig 10 5 5 10 = false := by decide

/-- Grenzen der Lesart B bei 1000 Plätzen (70 Prozent sind 700): jedes Jahr 699 liegt darunter, ein Jahr mit 700 nicht; 5, 5 und 5 werden auf 5
    gekürzt; 7, 7 und 7 von 10 nicht, obwohl die Summe durch drei teilbar ist. -/
example : jedesJahrUnterSiebzig 699 699 699 1000 = true ∧ jedesJahrUnterSiebzig 700 699 699 1000 = false ∧
    jedesJahrUnterSiebzig 699 700 699 1000 = false ∧ jedesJahrUnterSiebzig 699 699 700 1000 = false ∧
    gekuerztAuf 5 5 5 10 ⟨2027, 1, 4⟩ = some 5 ∧ gekuerztAuf 7 7 7 10 ⟨2027, 1, 4⟩ = none := by decide

/-- § 4 Abs 5: Sind neue Einrichtungen oder Plätze außerhalb der Sparten des § 8 Abs 1 gesperrt? `deckungPromille`: Bedarfsdeckung im
    Bundesgebiet im vorangegangenen Jahr in Promille. `ja` heißt gesperrt. `nein` heißt nur: diese Sperre greift nicht. Vor 2024 `none`.
    @key 10005603/p4/abs5 -/
def neuePlaetzeGesperrt (deckungPromille : Nat) (inSparte8Abs1 : Bool) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag abNovelle2024 then none else some (decide (deckungPromille < 900) && !inSparte8Abs1)

/-- Befund: Bei genau 90 Prozent Bedarfsdeckung sperrt nichts. -/
theorem neunzig_prozent_genau_offen (s : Bool) (t : Datum) (ht : Datum.lt t abNovelle2024 = false) :
    neuePlaetzeGesperrt 900 s t = some false := by
  simp [neuePlaetzeGesperrt, ht]

example : neuePlaetzeGesperrt 900 false ⟨2027, 1, 4⟩ = some false := neunzig_prozent_genau_offen _ _ (by decide)

example : neuePlaetzeGesperrt 899 false ⟨2027, 1, 4⟩ = some true ∧ neuePlaetzeGesperrt 899 true ⟨2027, 1, 4⟩ = some false ∧
    neuePlaetzeGesperrt 899 false ⟨2024, 7, 18⟩ = none := by decide

/-! ## Vorgesetzte (§ 38 Abs 5a) und Meldepflicht (§ 39 Abs 1 Z 1) -/

/-- § 38 Abs 5a: Darf die Person am Tag `stichtag` die Vorgesetztenfunktion ausüben? `letzte`: Tag der letzten positiven, nachgewiesenen
    Absolvierung des Moduls. Vor Juli 2019 `none`.
    @key 10005603/p38/abs5a/satz3
    @key 10005603/p38/abs5a/satz4
    @key 10005603/p38/abs5a/satz1
    @nicht-modelliert 10005603/p38/abs5a/satz2: Weitergabe der Bestätigung an den Landeshauptmann. -/
def vorgesetztenfunktionZulaessig (letzte : Option Datum) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag abJuli2019 then none
  else some (match letzte with
    | some d => rechtzeitigMitOderOhneVerschiebung (d.plusJahre 3) stichtag
    | none => .offen)

/-- Beispiele: Modul am 10. März 2024: bis 10. März 2027 zulässig, ab 11. März nicht mehr. -/
example :
    vorgesetztenfunktionZulaessig (some ⟨2024, 3, 10⟩) ⟨2027, 3, 10⟩ = some .ja ∧
    vorgesetztenfunktionZulaessig (some ⟨2024, 3, 10⟩) ⟨2027, 3, 11⟩ = some .nein ∧
    vorgesetztenfunktionZulaessig none ⟨2027, 3, 11⟩ = some .offen ∧
    vorgesetztenfunktionZulaessig none ⟨2019, 6, 30⟩ = none := by decide

/-- § 39 Abs 1 Z 1: Muss der Rechtsträger die Zivildienstserviceagentur verständigen? `vernachlaessigt`: Pflichten nach §§ 22, 23, 23c Abs 2
    Z 2 vernachlässigt; `dienstunfaehigTage`: aus gesundheitlichen Gründen insgesamt dienstunfähige Kalendertage; `aenderungsgrund`: ein Grund
    der §§ 17 oder 18 ist eingetreten. Vor dem 19. Juli 2024 `none`.
    @key 10005603/p39/abs1/z1 -/
def meldepflicht (vernachlaessigt : Bool) (dienstunfaehigTage : Nat) (aenderungsgrund : Wertung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag abNovelle2024 then none
  else some ((Wertung.ofBool (vernachlaessigt || decide (24 ≤ dienstunfaehigTage))).oder aenderungsgrund)

/-- Befund: Ab dem 24. Tag der Dienstunfähigkeit muss gemeldet werden. -/
theorem vierundzwanzig_tage_melden (v : Bool) (n : Nat) (a : Wertung) (t : Datum) (h : 24 ≤ n) (ht : Datum.lt t abNovelle2024 = false) :
    meldepflicht v n a t = some .ja := by
  have : decide (24 ≤ n) = true := by simpa using h
  cases v <;> cases a <;> simp [meldepflicht, ht, this] <;> rfl

example : meldepflicht false 24 .nein ⟨2027, 1, 4⟩ = some .ja := vierundzwanzig_tage_melden _ _ _ _ (by decide) (by decide)

example : meldepflicht false 23 .nein ⟨2027, 1, 4⟩ = some .nein ∧ meldepflicht true 0 .nein ⟨2027, 1, 4⟩ = some .ja ∧
    meldepflicht false 0 .offen ⟨2027, 1, 4⟩ = some .offen ∧ meldepflicht false 30 .nein ⟨2024, 7, 18⟩ = none := by decide

/-! ## Grenztage der Fassungen und der Übergangsregel -/

/-- Beispiel: Ab 1. Juli 2019 gelten Modulnachweis und Vorgesetztenregel, ab 19. Juli 2024 die Meldepflicht und die 90-Prozent-Sperre. -/
example :
    keinModulnachweis ⟨2019, 7, 1⟩ none ⟨2019, 7, 1⟩ = some .offen ∧
    vorgesetztenfunktionZulaessig none ⟨2019, 7, 1⟩ = some .offen ∧
    widerrufen ⟨true, .nein, .nein, .nein, .nein, .nein⟩ ⟨2019, 7, 1⟩ = some .ja ∧
    meldepflicht true 0 .nein ⟨2024, 7, 19⟩ = some .ja ∧ neuePlaetzeGesperrt 899 false ⟨2024, 7, 19⟩ = some true := by
  decide

/-- Beispiel zu § 76b Abs 13: Eine vor dem 1. Juli 2019 anerkannte Einrichtung muss den ersten Nachweis erst bis 30. Juni 2020 erbringen;
    am 1. Juli 2020 gilt die Übergangsregel nicht mehr. Eine am 1. Juli 2019 anerkannte Einrichtung fällt nicht darunter. -/
example :
    keinModulnachweis ⟨2010, 1, 1⟩ none ⟨2020, 6, 30⟩ = some .nein ∧ keinModulnachweis ⟨2010, 1, 1⟩ none ⟨2020, 7, 1⟩ = some .ja ∧
    keinModulnachweis ⟨2019, 6, 30⟩ none ⟨2020, 6, 30⟩ = some .nein ∧ keinModulnachweis ⟨2019, 1, 1⟩ none ⟨2020, 7, 1⟩ = some .ja ∧ keinModulnachweis ⟨2019, 7, 1⟩ none ⟨2020, 6, 30⟩ = some .offen ∧
    keinModulnachweis ⟨2021, 3, 10⟩ none ⟨2024, 3, 10⟩ = some .offen ∧ keinModulnachweis ⟨2021, 3, 10⟩ none ⟨2024, 3, 11⟩ = some .offen ∧
    keinModulnachweis ⟨2021, 3, 10⟩ none ⟨2024, 3, 12⟩ = some .ja := by
  decide

/-! Grenztage und Grenzzahlen (Gegenproben zur Mutationsprüfung). -/
example : leitungWesensgemaess ⟨2026, 12, 29⟩ true true = some .ja ∧
    beschaeftigungWesensgemaess ⟨2026, 12, 29⟩ true 1 = some .ja := by decide

end AustrianLawLean.ZDG.Einrichtung
