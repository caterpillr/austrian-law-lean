import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# StKBFG 2019 – Sozialstaffel der Elternbeiträge und Sozialstaffel-Beitragsersatz (§§ 9 und 10)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20001504`, abgerufen am 29. Dezember 2026 (letzte Änderung LGBl. Nr. 83/2026).
§ 9 (`LST40036606`, ab 14. 9. 2026), § 10 (`LST40031030`, ab 11. 9. 2023). Eine Kundmachung der aufgewerteten Beträge fand die
RIS-Suche nach ‚Sozialstaffel‘ im Landesrecht am 30. Dezember 2026 nicht (siehe ‚Geltungsbeginn‘).

§ 9 Abs 1 Z 2 (Wortlaut, Auszug): „Für alle Kinder bis zum Schuleintritt, die eine der genannten Einrichtungen besuchen, werden für jene
Betriebszeiten, in denen die Sozialstaffel angeboten wird, Kostenbeiträge in maximal jener Höhe eingehoben, die sich auf Grund der
Sozialstaffel gemäß Abs. 2 ergeben.“

§ 9 Abs 2 (Wortlaut, Auszug): „Ausgehend von einer mindestens halbtägigen Einschreibung pro Kind an 5 Tagen pro Woche wird die
Sozialstaffel laut folgender Tabelle festgesetzt.“ Spaltenkopf: „Maximaler monatlicher Elternbeitrag in Euro für je zwei tägliche
Betreuungsstunden“.

§ 9 Abs 3 (Wortlaut): „Für weitere Kinder, für die ein haushaltszugehöriger Elternteil Familienbeihilfe bezieht, ist bei der
Berechnung des Elternbeitrages eine Rückstufung um eine Stufe in der Einkommensstaffel je weiteres Kind vorzunehmen. Für Eltern mit
mehreren Kindern und einem Familiennettoeinkommen über der Einkommenshöchstgrenze ist die Staffel zum Zweck der Rückstufung in
Schritten von jeweils € 250,86 fiktiv fortzuführen.“

§ 9 Abs 5 (Wortlaut, Auszug): „Die Höhe des Beitragsersatzes ergibt sich aus der Differenz zwischen dem Kostenbeitrag, den die Eltern
(Erziehungsberechtigten) des jeweiligen Kindes auf Grund der Sozialstaffel gemäß Abs. 2 in der höchsten Einkommensstufe zu leisten
hätten, und dem Kostenbeitrag, der sich nach dieser Sozialstaffel auf Grund des ermittelten monatlichen Familiennettoeinkommens
errechnet.“

§ 9 Abs 6 (Wortlaut, Auszug): „Wenn Eltern (Erziehungsberechtigte) den Erhalterinnen/Erhaltern keine oder unzureichende
Einkommensunterlagen vorlegen, ist maximal der Elternbeitrag der höchsten Einkommensstufe vorzuschreiben, es kann in diesem Fall kein
Beitragsersatz gewährt werden.“

§ 10 Abs 4 (Wortlaut, Auszug): „Die errechneten Differenzkosten werden zu 63 % vom Land Steiermark und zu 37 % von der
Hauptwohnsitzgemeinde des jeweiligen Kindes getragen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Tabellen stehen seit der Fassung LGBl. Nr. 71/2023 (§ 29a Abs 1 Z 1: 11. September 2023) im Gesetz. Sie sind
wertgesichert: in § 9 Einkommen und Beitrag ab dem Kinderbetreuungsjahr 2024/25 (Abs 9), in § 10 das Einkommen ab 2024/25 und der
Stundenbeitrag mit Beginn des Kalenderjahres ab 2024 (Abs 7). Die aufgewerteten Beträge stehen nicht im Gesetzestext. Deshalb gibt
`gesetzstaffel` die Tabellen nur für das Fenster heraus, in dem der Text selbst gilt: § 9 vom 11. September 2023 bis 31. August 2024,
§ 10 bis 31. Dezember 2023. Für jeden anderen Tag ist die Antwort `none`; die Rechenregeln nehmen dann eine `Staffel` als Eingabe.
Frühere Fassungen (ab 14. September 2020) hatten andere Tabellen und sind nicht modelliert. Die Vorfassung des § 9
(`LST40031027`, 11. September 2023 bis 13. September 2026) hat dieselben Tabellen und dieselbe Regel für fehlende Unterlagen; nach ihr
galt die Höchstgrenze für das ganze Betriebsjahr, die Wahl ‚angeboten oder nicht‘ (`staffelAngeboten`) ist neu. Die Regeln hier folgen
der Fassung 2026, die Beträge sind die von 2023.

## Rechtsprechung

Die RIS-Suche vom 30. Dezember 2026 (VwGH: ‚Sozialstaffel Kinderbetreuung‘, ‚Sozialstaffel Beitragsersatz‘; LVwG Steiermark:
‚Sozialstaffel‘, ‚Beitragsersatz Kinderbetreuung‘) ergab keine Entscheidung zu § 9 oder § 10. Die LVwG-Treffer betreffen nach der
Trefferliste das Pflichtjahr (LVwG 41.25-7341/2022) und die Kommunalsteuer (61.37-165/2019).

## Lesarten

* **Rückstufung mit fiktiven Stufen:** Die höchste Stufe beginnt bei 3 135,82 Euro. Über ihr zählt jede weitere Strecke von
  250,86 Euro als eigene fiktive Stufe; das entspricht der Breite der Stufe darunter (2 884,96 bis 3 135,81).
* **Ungerade Stundenzahl:** Der Beitrag gilt ‚für je zwei tägliche Betreuungsstunden‘. Für fünf oder sieben Stunden sagt der Text
  nicht, wie der Rest zählt (`none`). Unter fünf Stunden (keine halbtägige Einschreibung) `none`.
* **Alter:** Die erste Tabelle gilt ‚ab dem 3. Lebensjahr‘, die zweite für Kinder ‚unter drei Jahren‘ in alterserweiterten Gruppen und
  Kinderhäusern. Wörtlich beginnt das dritte Lebensjahr mit dem zweiten Geburtstag; dann treffen dort beide Überschriften auf
  Zweijährige zu (`none`). In Krippen gilt die zweite Tabelle für jedes Alter. In § 10 trennt der dritte Geburtstag klar.
* **Pflichtjahr:** Für Kinder im verpflichtenden Kinderbetreuungsjahr wird außerhalb der Hauptferien für die ersten 30 Wochenstunden
  kein Kostenbeitrag eingehoben (§ 8 Abs 1 Z 2, § 4 Abs 1 lit e), bei fünf Tagen also für sechs Stunden am Tag; ersatzfähig und
  beitragspflichtig sind nur die Stunden darüber. In den Hauptferien zählen alle Stunden.
* **Zweijährige im Kindergarten:** Nur die erste Tabelle nennt Kindergärten; das Modell wendet sie ab dem zweiten Geburtstag an
  (‚ab dem 3. Lebensjahr‘). Gegenlesart ‚ab drei Jahren‘: dann nennt keine Tabelle den Zweijährigen im Kindergarten.
* **Verspäteter Antrag (§ 9 Abs 1 Z 1 zweiter Satz):** ‚wobei in den in § 4 Abs. 4 beschriebenen Anlassfällen der
  Sozialstaffel-Beitragsersatz gewährt wird‘ steht im Satz über die nur wochenweise geöffneten Einrichtungen. Für diese gewährt das
  Modell den Ersatz; für alle anderen bleibt er in diesen Fällen offen (`none`, `spaeter_antrag_offen`).
* **Fünf Tage in der Woche:** Die Tabelle geht von der Einschreibung an fünf Tagen aus (§ 9 Abs 2 erster Satz); das wird
  vorausgesetzt, für andere Einschreibungen sagt das Modell nichts.
* **Bis zum Schuleintritt** (§ 9 Abs 1, § 10 Abs 1): vorausgesetzt. Die Funktionen sind nur auf Kinder vor dem Schuleintritt
  anzuwenden.
* **Wochenweise Hauptferien (§ 9 Abs 5 dritter und vierter Satz):** ein Viertel des Monatsbetrags je Woche (`ersatzWoche`).
* **Weitere Kinder:** Die Zahl ist eine Eingabe: jedes weitere Kind mit Familienbeihilfe im Haushalt neben dem betreuten.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): Die Überschriften der Tabellen in § 9 Abs 2 überschneiden sich
für Zweijährige in alterserweiterten Gruppen und Kinderhäusern (‚ab dem 3. Lebensjahr‘ und ‚unter drei Jahren‘).

## Befunde

* **Mehr Geschwister erhöhen den Höchstbeitrag nie, mehr Einkommen senkt ihn nie** (für die Staffeln des Gesetzestextes,
  `beitrag_monoton_kinder`, `beitrag_monoton_einkommen`).
* **Ohne Einkommensnachweise höchstens der Höchstbeitrag und kein Ersatz** (§ 9 Abs 6, `ohne_unterlagen_kein_ersatz`).
* **Beitrag und Ersatz ergänzen einander zum Höchstbeitrag**, wo die Voraussetzungen erfüllt sind (`beitrag_plus_ersatz`).

## Nicht modelliert

* Die Aufwertung der Beträge (§ 9 Abs 9, § 10 Abs 7).
* Die Berechnung des Familiennettoeinkommens (§ 9 Abs 4; StKBFG-Durchführungsverordnung 2023 §§ 4 und 5, `LST40031090`,
  `LST40031091`): das Einkommen ist eine Eingabe. § 6 der Verordnung (Frist für Einkommensnachweise) ist nicht gelesen.
* Welche Wochen bei stillgelegten Hauptferien zählen; `wochenBetrag` teilt nur den Monatsbetrag. Rundung eines nicht durch vier teilbaren Centbetrags: nicht geregelt (`none`).
* Nachzahlung und Rückerstattung bei falschen Unterlagen (§ 9 Abs 6 zweiter Satz), Aufbewahrung und Kontrolle.
* Verfahren, Bescheid und Auszahlung (§ 9 Abs 7 und 8, § 10 Abs 5 und 6).
* Die Leistungen nach dem Behindertengesetz und dem Kinder- und Jugendhilfegesetz zählen nicht als Beiträge.

Keine Rechtsauskunft. Siehe README.

@nicht-modelliert p9/abs1/z2/satz1: die Wahl zum Beginn des Betriebsjahres und der einmalige Wechsel sind in der Eingabe `staffelAngeboten` enthalten
@nicht-modelliert p9/abs1/z2/satz3: welche Leistungen als Beiträge zählen
@nicht-modelliert p9/abs4: Verordnungsauftrag; das Einkommen ist eine Eingabe
@nicht-modelliert p9/abs6/satz2: Nachzahlung und Rückerstattung bei falschen Unterlagen
@nicht-modelliert p9/abs6/satz4: Kontrollrecht des Landes
@nicht-modelliert p9/abs6/satz5: Auskunftspflicht
@nicht-modelliert p9/abs7: Zuständigkeit und Bescheid
@nicht-modelliert p9/abs8: Auszahlung an die Erhalterin
@nicht-modelliert p9/abs9: Wertsicherung mit einem Index, den der Text nicht zahlenmäßig nennt
@nicht-modelliert p10/abs5: Bescheid des Landes und der Gemeinde
@nicht-modelliert p10/abs6: Auszahlung
@nicht-modelliert p10/abs7: Wertsicherung
-/

namespace AustrianLawLean.StKBFG.Sozialstaffel

open AustrianLawLean.Grundlagen

/-- Eine Sozialstaffel: die zehn Beträge zu den Einkommensstufen. Die neun Obergrenzen der Stufen 1 bis 9 und der Schritt der
fiktiven Stufen (§ 9 Abs 3) sind Teil der Staffel, damit aufgewertete Staffeln eingegeben werden können. Einkommen in Cent. -/
structure Staffel where
  g1 : Nat
  g2 : Nat
  g3 : Nat
  g4 : Nat
  g5 : Nat
  g6 : Nat
  g7 : Nat
  g8 : Nat
  g9 : Nat
  schritt : Nat
  betraege : List Nat
  deriving DecidableEq

/-- Die Einkommensgrenzen der Tabellen in § 9 Abs 2 und § 10 Abs 2 (Cent). -/
def gesetzGrenzen (betraege : List Nat) : Staffel :=
  ⟨188145, 200689, 213233, 225777, 238321, 250865, 263409, 288495, 313581, 25086, betraege⟩

/-- § 9 Abs 2, erste Tabelle (ab dem 3. Lebensjahr), Cent je zwei tägliche Betreuungsstunden im Monat.
@key p9/abs2/satz1 -/
def kindergartenStaffel : Staffel :=
  gesetzGrenzen [0, 1002, 1504, 2005, 2508, 3011, 3511, 4014, 4516, 5018]

/-- § 9 Abs 2, zweite Tabelle (Krippen und unter Dreijährige), Cent je zwei tägliche Betreuungsstunden im Monat. -/
def krippenStaffel : Staffel :=
  gesetzGrenzen [1582, 2584, 3086, 3587, 4090, 4593, 5093, 5596, 6098, 6600]

/-- § 10 Abs 2, erste Tabelle (ab drei Jahren), in Zehntausendstel Euro je Betreuungsstunde (0,5322 Euro = 5322).
@key p10/abs2 -/
def tagesmutterStaffelAbDrei : Staffel :=
  gesetzGrenzen [0, 5322, 8122, 10785, 13448, 16111, 18771, 21572, 24233, 26894]

/-- § 10 Abs 2, zweite Tabelle (unter drei Jahren), in Zehntausendstel Euro je Betreuungsstunde. -/
def tagesmutterStaffelUnterDrei : Staffel :=
  gesetzGrenzen [6455, 10543, 12587, 14631, 16675, 18718, 20762, 22806, 24850, 26894]

/-- 1, wenn das Einkommen über der Grenze liegt. -/
def ueber (grenze einkommen : Nat) : Nat := if grenze < einkommen then 1 else 0

/-- § 9 Abs 2 und 3: die Einkommensstufe, über der höchsten in fiktiven Schritten fortgezählt (Lesart: die höchste Stufe ist
selbst ein Schritt breit). `einkommen` in Cent, Stufen ab 1. -/
def stufeFiktiv (s : Staffel) (einkommen : Nat) : Nat :=
  1 + ueber s.g1 einkommen + ueber s.g2 einkommen + ueber s.g3 einkommen + ueber s.g4 einkommen + ueber s.g5 einkommen +
    ueber s.g6 einkommen + ueber s.g7 einkommen + ueber s.g8 einkommen + ueber s.g9 einkommen +
    (einkommen - (s.g9 + 1)) / s.schritt

/-- § 9 Abs 3: Rückstufung um eine Stufe je weiteres Kind, höchstens bis zur ersten, oberhalb der zehnten gedeckelt.
@key p9/abs3 -/
def stufe (s : Staffel) (einkommen weitereKinder : Nat) : Nat :=
  min 10 (max 1 (stufeFiktiv s einkommen - weitereKinder))

/-- Betrag der Stufe (1 bis 10). -/
def stufenBetrag (s : Staffel) (i : Nat) : Nat := s.betraege.getD (i - 1) 0

/-- § 9 Abs 2 und 3: der Tabellenbetrag für das Einkommen nach der Rückstufung. -/
def tarif (s : Staffel) (einkommen weitereKinder : Nat) : Nat := stufenBetrag s (stufe s einkommen weitereKinder)

/-- § 8 Abs 1 Z 2: die Stunden am Tag, für die ein Beitrag eingehoben werden darf und Ersatz möglich ist: im
Pflichtjahr außerhalb der Hauptferien nur die über sechs (Lesart: 30 Wochenstunden bei fünf Tagen), sonst alle.
@key p9/abs1/satz1 -/
def beitragsStunden (imPflichtjahr hauptferien : Bool) (stunden : Nat) : Nat :=
  if imPflichtjahr && !hauptferien then stunden - 6 else stunden

/-- Ob § 9 Abs 2 die Stundenzahl abdeckt: mindestens halbtägig eingeschrieben (fünf Stunden) und die beitragspflichtigen
Stunden gerade (‚je zwei‘). -/
def rechenbar (imPflichtjahr hauptferien : Bool) (stunden : Nat) : Bool :=
  decide (5 ≤ stunden ∧ beitragsStunden imPflichtjahr hauptferien stunden % 2 = 0)

/-- § 9 Abs 2 erster Satz, Spaltenkopf: der Tabellenwert je Monat bei `stunden` täglichen Betreuungsstunden, wobei die
Sozialstaffel angeboten wird und die Einkommensunterlagen vorliegen (sonst `hoechstbeitragMonat`); bei Stundenzahlen, zu denen
der Text nichts sagt, `none`. -/
def monatsbeitrag (s : Staffel) (einkommen weitereKinder stunden : Nat) (imPflichtjahr hauptferien : Bool) : Option Nat :=
  if rechenbar imPflichtjahr hauptferien stunden then
    some (beitragsStunden imPflichtjahr hauptferien stunden / 2 * tarif s einkommen weitereKinder)
  else none

/-- § 9 Abs 1: die erfassten Einrichtungen. -/
inductive Einrichtung where
  | krippe
  | kindergarten
  | kinderhaus
  | alterserweitert
  | heilpaedKooperativ
  | heilpaedIntegration
  deriving DecidableEq

/-- Welche Tabelle des § 9 Abs 2 gilt. -/
inductive Tabelle where
  | abDrei
  | unterDrei
  deriving DecidableEq

/-- § 9 Abs 2, Überschriften der Tabellen: `jahre` sind die vollendeten Lebensjahre. `none`: die Überschriften treffen beide zu
oder keine. Lesart: im Kindergarten und im Heilpädagogischen Kindergarten gilt die erste Tabelle ab dem zweiten Geburtstag
(‚ab dem 3. Lebensjahr‘); nach der Gegenlesart ‚ab drei Jahren‘ nennt keine Tabelle die Zweijährigen. -/
def tabelle : Einrichtung → Nat → Option Tabelle
  | .krippe, _ => some .unterDrei
  | .kindergarten, j => if 2 ≤ j then some .abDrei else none
  | .heilpaedKooperativ, j => if 2 ≤ j then some .abDrei else none
  | .heilpaedIntegration, j => if 2 ≤ j then some .abDrei else none
  | .kinderhaus, j => if 3 ≤ j then some .abDrei else if j < 2 then some .unterDrei else none
  | .alterserweitert, j => if 3 ≤ j then some .abDrei else if j < 2 then some .unterDrei else none

/-- Die Staffel des Gesetzestextes zur Tabelle. -/
def Tabelle.staffel : Tabelle → Staffel
  | .abDrei => kindergartenStaffel
  | .unterDrei => krippenStaffel

/-- Ende des Fensters, für das die Beträge des § 9 aus dem Text selbst gelten: der 31. August 2024 (vor der ersten Aufwertung). -/
def fensterEndeAchtNeun : Datum := ⟨2024, 8, 31⟩

/-- Beginn: 11. September 2023 (§ 29a Abs 1 Z 1). -/
def inkraft2023 : Datum := ⟨2023, 9, 11⟩

/-- § 9: die Staffel des Gesetzestextes, nur für Tage, an denen ihre Beträge gelten; sonst `none` (Aufwertung nach Abs 9). -/
def gesetzstaffel (t : Tabelle) (stichtag : Datum) : Option Staffel :=
  if Datum.le inkraft2023 stichtag && Datum.le stichtag fensterEndeAchtNeun then some t.staffel else none

/-- § 10: die Stundenbeiträge des Gesetzestextes, nur bis 31. Dezember 2023 (Abs 7: Aufwertung ab 2024). `unterDrei`:
das Kind ist noch keine drei Jahre alt. -/
def gesetzstaffelTagesmutter (unterDrei : Bool) (stichtag : Datum) : Option Staffel :=
  if Datum.le inkraft2023 stichtag && Datum.le stichtag ⟨2023, 12, 31⟩ then
    some (if unterDrei then tagesmutterStaffelUnterDrei else tagesmutterStaffelAbDrei)
  else none

/-- Voraussetzungen des § 9 Abs 1 und Abs 6. -/
structure Fall where
  /-- § 9 Abs 1 Z 1: die Voraussetzungen nach § 1 sind für die Gruppe erfüllt. -/
  gruppeFoerdert : Bool
  /-- § 9 Abs 1 Z 1: der Personalbeitrag scheitert nur an zu geringen Kinderzahlen. -/
  nurWegenKinderzahl : Bool
  /-- § 9 Abs 1 Z 2: die Sozialstaffel wird für die Betriebszeit angeboten. -/
  staffelAngeboten : Bool
  /-- § 9 Abs 1 Z 3: das Kind hat den Hauptwohnsitz in der Steiermark. -/
  wohnsitzSteiermark : Bool
  /-- § 9 Abs 1 Z 3: ein Elternteil im gemeinsamen Haushalt arbeitet in der Steiermark. -/
  arbeitsplatzSteiermark : Bool
  /-- § 9 Abs 6 dritter Satz: ausreichende Einkommensunterlagen liegen vor. -/
  unterlagen : Bool
  /-- § 9 Abs 1 Z 1 zweiter Satz: Die Förderung für die Gruppe fehlt ausschließlich wegen eines Anlassfalls des § 4 Abs 4 (die
  Ausnahmegenehmigung kann nur wegen verspäteter Antragstellung nicht erteilt werden), aus keinem anderen Grund. -/
  nurVerspaeteterAntrag : Bool
  /-- § 9 Abs 1 Z 1 zweiter Satz: Betrieb in den Hauptferien stillgelegt und nur wochenweise geöffnet. -/
  nurWochenweise : Bool
  deriving DecidableEq

/-- § 9 Abs 1 Z 1: die Voraussetzung zur Gruppe. Beim verspäteten Antrag (§ 4 Abs 4) wird der Ersatz bei nur wochenweise
geöffneten Einrichtungen gewährt; für andere ist es offen (`none`, Lesart im Dateikopf).
@key p9/abs1/z1/satz1 p9/abs1/z1/satz2 -/
def Fall.gruppeErfuellt (f : Fall) : Option Bool :=
  if f.gruppeFoerdert || f.nurWegenKinderzahl then some true
  else if f.nurVerspaeteterAntrag then (if f.nurWochenweise then some true else none)
  else some false

/-- § 9 Abs 1: die Voraussetzungen für den Beitragsersatz. Fehlt die Sozialstaffel oder der Bezug zur Steiermark, ist die Antwort
`some false`, auch wenn die Gruppe offen ist.
@key p9/abs1/satz1 p9/abs1/z3 -/
def Fall.voraussetzungen (f : Fall) : Option Bool :=
  if f.staffelAngeboten && (f.wohnsitzSteiermark || f.arbeitsplatzSteiermark) then f.gruppeErfuellt else some false

/-- § 9 Abs 5 zweiter Satz: nur volle Betriebsmonate, in denen das Kind eingeschrieben ist; § 9 Abs 5 erster Satz: Differenz
zum Beitrag der höchsten Stufe; § 9 Abs 6 dritter Satz: ohne Unterlagen kein Ersatz. Im Pflichtjahr nur die beitragspflichtigen
Stunden.
@key p9/abs5/satz1-2
@key p9/abs6/satz3 -/
def ersatzMonat (s : Staffel) (f : Fall) (einkommen weitereKinder stunden : Nat) (imPflichtjahr hauptferien
    vollerBetriebsmonat : Bool) : Option Nat :=
  if rechenbar imPflichtjahr hauptferien stunden then
    if f.unterlagen && vollerBetriebsmonat then
      f.voraussetzungen.map fun erfuellt =>
        if erfuellt then
          beitragsStunden imPflichtjahr hauptferien stunden / 2 * stufenBetrag s 10 -
            beitragsStunden imPflichtjahr hauptferien stunden / 2 * tarif s einkommen weitereKinder
        else 0
    else some 0
  else none

/-- § 9 Abs 2 zweiter Satz: bei nur wochenweise geöffneten Einrichtungen in den Hauptferien ist der Monatsbetrag durch vier
zu teilen; § 9 Abs 5 dritter und vierter Satz: auch der Beitragsersatz wird wochenweise gewährt (Lesart: ebenfalls ein Viertel).
Geht die Teilung in ganzen Cent nicht auf, sagt der Text nichts zur Rundung (`none`).
@key p9/abs2/satz2 -/
def wochenBetrag (monat : Nat) : Option Nat :=
  if monat % 4 = 0 then some (monat / 4) else none

/-- § 9 Abs 5 dritter und vierter Satz: der Beitragsersatz für eine Woche wochenweiser Einschreibung in den Hauptferien, ein Viertel
des Monatsbetrags (Lesart). Ein voller Betriebsmonat wird hier nicht verlangt.
@key p9/abs5/satz3-4 -/
def ersatzWoche (s : Staffel) (f : Fall) (einkommen weitereKinder stunden : Nat) (imPflichtjahr : Bool) : Option Nat :=
  (ersatzMonat s f einkommen weitereKinder stunden imPflichtjahr true true).bind wochenBetrag

/-- Vier Wochenbeträge ergeben genau den Monatsbetrag. -/
theorem stkbfg_vier_wochen (monat woche : Nat) (h : wochenBetrag monat = some woche) : 4 * woche = monat := by
  unfold wochenBetrag at h
  split at h
  · injection h; omega
  · cases h

example : wochenBetrag 1504 = some 376 := by decide
example : wochenBetrag 1002 = none := by decide

/-- § 9 Abs 1 Z 2 und Abs 6 dritter Satz: der Höchstbeitrag, den die Erhalterin verlangen darf, wenn sie die Sozialstaffel
anbietet: ohne Unterlagen der Betrag der höchsten Stufe. Ohne Sozialstaffel regelt § 9 nichts (`none`).
@key p9/abs1/z2/satz2 -/
def hoechstbeitragMonat (s : Staffel) (f : Fall) (einkommen weitereKinder stunden : Nat) (imPflichtjahr hauptferien : Bool) :
    Option Nat :=
  if f.staffelAngeboten && rechenbar imPflichtjahr hauptferien stunden then
    some (beitragsStunden imPflichtjahr hauptferien stunden / 2 *
      (if f.unterlagen then tarif s einkommen weitereKinder else stufenBetrag s 10))
  else none

/-- § 9 Abs 6 erster Satz (nach § 10 Abs 3 sinngemäß auch für Arbeitgeberinnen und Arbeitgeber von Tageseltern): Wer die ermäßigten
Elternbeiträge einhebt, muss die für den Beitragsersatz maßgeblichen Unterlagen mindestens drei Jahre aufbewahren. Ab wann die
drei Jahre laufen, sagt der Text nicht. Innerhalb von drei Jahren ab `entstanden` (Tag, an dem die Unterlage vorliegt) gibt die
Funktion `ja`, danach `offen`; ohne ermäßigte Beiträge regelt der Satz nichts (`none`), ebenso vor dem 11. September 2023.
@key p9/abs6/satz1 -/
def aufzubewahren (ermaessigtEingehoben : Bool) (entstanden stichtag : Datum) : Option Wertung.Wertung :=
  if !ermaessigtEingehoben || Datum.lt stichtag inkraft2023 then none
  else some (if Datum.le stichtag (entstanden.plusJahre 3) then .ja else .offen)

/-- § 10 Abs 1 Z 1 bis 3 (‚bis zum Schuleintritt‘ ist vorausgesetzt): die Voraussetzungen für Arbeitgeberinnen und Arbeitgeber von Tageseltern.
@key p10/abs1 -/
def tagesmutterVoraussetzungen (foerderungNachParagraf3 beitragHoechstensStaffel wohnsitzOderArbeitsplatz : Bool) : Bool :=
  foerderungNachParagraf3 && beitragHoechstensStaffel && wohnsitzOderArbeitsplatz

/-- § 10 Abs 4 erster und zweiter Satz: Beitragsersatz je voller Betreuungsstunde im Monat, in Zehntausendstel Euro. Nur volle
Kalendermonate; § 10 Abs 3 verweist auf § 9 Abs 3, 4 und 6.
@key p10/abs3
@key p10/abs4/satz1-2 -/
def tagesmutterErsatz (s : Staffel) (voraussetzungen unterlagen vollerMonat : Bool)
    (einkommen weitereKinder volleStunden : Nat) : Nat :=
  if voraussetzungen && unterlagen && vollerMonat then
    volleStunden * (stufenBetrag s 10 - tarif s einkommen weitereKinder)
  else 0

/-- § 10 Abs 4 dritter Satz: 63 % Land, 37 % Hauptwohnsitzgemeinde; in Millionstel Euro, damit nichts gerundet wird.
@key p10/abs4/satz3 -/
def anteile (differenz : Nat) : Nat × Nat := (63 * differenz, 37 * differenz)

/-! ## Sätze -/

theorem stkbfg_ueber_mono (g : Nat) {a b : Nat} (h : a ≤ b) : ueber g a ≤ ueber g b := by
  unfold ueber; split <;> split <;> omega

/-- Die fiktive Stufe wächst mit dem Einkommen (für jede Staffel). -/
theorem stufeFiktiv_monoton (s : Staffel) {a b : Nat} (h : a ≤ b) : stufeFiktiv s a ≤ stufeFiktiv s b := by
  have h1 := stkbfg_ueber_mono s.g1 h
  have h2 := stkbfg_ueber_mono s.g2 h
  have h3 := stkbfg_ueber_mono s.g3 h
  have h4 := stkbfg_ueber_mono s.g4 h
  have h5 := stkbfg_ueber_mono s.g5 h
  have h6 := stkbfg_ueber_mono s.g6 h
  have h7 := stkbfg_ueber_mono s.g7 h
  have h8 := stkbfg_ueber_mono s.g8 h
  have h9 := stkbfg_ueber_mono s.g9 h
  have hd : (a - (s.g9 + 1)) / s.schritt ≤ (b - (s.g9 + 1)) / s.schritt := Nat.div_le_div_right (by omega)
  unfold stufeFiktiv
  omega

/-- Die Stufe wächst mit dem Einkommen und sinkt mit der Zahl der weiteren Kinder. -/
theorem stkbfg_stufe_monoton (s : Staffel) {a b k l : Nat} (h : a ≤ b) (hk : l ≤ k) : stufe s a k ≤ stufe s b l := by
  have := stufeFiktiv_monoton s h
  unfold stufe
  omega

theorem stkbfg_stufe_grenzen (s : Staffel) (e k : Nat) : 1 ≤ stufe s e k ∧ stufe s e k ≤ 10 := by
  unfold stufe; omega

/-- Eine Staffel, deren Beträge von Stufe zu Stufe nicht fallen. -/
def Aufsteigend (s : Staffel) : Prop := ∀ i j : Nat, i < 11 → j < 11 → i ≤ j → stufenBetrag s i ≤ stufenBetrag s j

/-- Die vier Staffeln des Gesetzestextes steigen von Stufe zu Stufe nicht ab. -/
theorem gesetz_aufsteigend :
    Aufsteigend kindergartenStaffel ∧ Aufsteigend krippenStaffel ∧ Aufsteigend tagesmutterStaffelAbDrei ∧
      Aufsteigend tagesmutterStaffelUnterDrei := by
  have h : ∀ s ∈ [kindergartenStaffel, krippenStaffel, tagesmutterStaffelAbDrei, tagesmutterStaffelUnterDrei],
      ∀ i : Fin 11, ∀ j : Fin 11, i.val ≤ j.val → stufenBetrag s i.val ≤ stufenBetrag s j.val := by decide
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro i j hi hj hij <;> exact h _ (by simp) ⟨i, hi⟩ ⟨j, hj⟩ hij

/-- **Mehr Einkommen senkt den Tabellenbetrag nie** (bei aufsteigender Staffel). -/
theorem beitrag_monoton_einkommen (s : Staffel) (hs : Aufsteigend s) {a b : Nat} (h : a ≤ b) (k : Nat) :
    tarif s a k ≤ tarif s b k := by
  have ha := stkbfg_stufe_grenzen s a k
  have hb := stkbfg_stufe_grenzen s b k
  exact hs _ _ (by omega) (by omega) (stkbfg_stufe_monoton s h (Nat.le_refl k))

/-- **Mehr weitere Kinder erhöhen den Tabellenbetrag nie** (bei aufsteigender Staffel). -/
theorem beitrag_monoton_kinder (s : Staffel) (hs : Aufsteigend s) (e : Nat) {k l : Nat} (h : l ≤ k) :
    tarif s e k ≤ tarif s e l := by
  have ha := stkbfg_stufe_grenzen s e k
  have hb := stkbfg_stufe_grenzen s e l
  exact hs _ _ (by omega) (by omega) (stkbfg_stufe_monoton s (Nat.le_refl e) h)

/-- **Beitrag und Ersatz ergänzen einander zum Höchstbeitrag**, wenn die Voraussetzungen erfüllt sind, die Unterlagen vorliegen,
der Betriebsmonat voll ist und die Staffel aufsteigt. -/
theorem beitrag_plus_ersatz (s : Staffel) (hs : Aufsteigend s) (f : Fall) (hv : f.voraussetzungen = some true)
    (hu : f.unterlagen = true) (e k stunden : Nat) (pj hf : Bool) (hr : rechenbar pj hf stunden = true) :
    ∃ b r, monatsbeitrag s e k stunden pj hf = some b ∧ ersatzMonat s f e k stunden pj hf true = some r ∧
      b + r = beitragsStunden pj hf stunden / 2 * stufenBetrag s 10 := by
  have hg := stkbfg_stufe_grenzen s e k
  have hle : tarif s e k ≤ stufenBetrag s 10 := hs _ _ (by omega) (by omega) hg.2
  have hm : beitragsStunden pj hf stunden / 2 * tarif s e k ≤ beitragsStunden pj hf stunden / 2 * stufenBetrag s 10 :=
    Nat.mul_le_mul_left _ hle
  refine ⟨beitragsStunden pj hf stunden / 2 * tarif s e k,
    beitragsStunden pj hf stunden / 2 * stufenBetrag s 10 - beitragsStunden pj hf stunden / 2 * tarif s e k, ?_, ?_, by omega⟩
  · simp [monatsbeitrag, hr]
  · simp [ersatzMonat, hr, hv, hu]

/-- § 9 Abs 6: ohne Unterlagen gibt es keinen Ersatz, für jede Staffel, jedes Einkommen und jede Kinderzahl. -/
theorem ohne_unterlagen_kein_ersatz (s : Staffel) (f : Fall) (hu : f.unterlagen = false) (e k stunden : Nat)
    (pj hf voll : Bool) (r : Nat) (h : ersatzMonat s f e k stunden pj hf voll = some r) : r = 0 := by
  unfold ersatzMonat at h
  split at h
  · simp [hu] at h; omega
  · cases h

/-- § 9 Abs 6 dritter Satz: ohne Unterlagen ist der Höchstbeitrag der Betrag der höchsten Stufe, für jedes Einkommen und jede
Kinderzahl. -/
theorem ohne_unterlagen_hoechstbeitrag (s : Staffel) (f : Fall) (hu : f.unterlagen = false) (ha : f.staffelAngeboten = true)
    (e k stunden : Nat) (pj hf : Bool) (hr : rechenbar pj hf stunden = true) :
    hoechstbeitragMonat s f e k stunden pj hf = some (beitragsStunden pj hf stunden / 2 * stufenBetrag s 10) := by
  simp [hoechstbeitragMonat, hu, ha, hr]

/-- Wird die Sozialstaffel angeboten und liegen die Unterlagen vor, ist der Höchstbeitrag der Tabellenwert. -/
theorem hoechstbeitrag_gleich_monatsbeitrag (s : Staffel) (f : Fall) (ha : f.staffelAngeboten = true) (hu : f.unterlagen = true)
    (e k stunden : Nat) (pj hf : Bool) :
    hoechstbeitragMonat s f e k stunden pj hf = monatsbeitrag s e k stunden pj hf := by
  simp [hoechstbeitragMonat, monatsbeitrag, ha, hu]

/-- § 9 Abs 6: drei Jahre Aufbewahrung. Am dritten Jahrestag sicher, am Tag danach offen; ohne ermäßigte Beiträge und vor dem
11. September 2023 keine Antwort. -/
theorem stkbfg_aufbewahrung_drei_jahre :
    aufzubewahren true ⟨2024, 3, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧ aufzubewahren true ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ = some .offen ∧
    aufzubewahren false ⟨2024, 3, 1⟩ ⟨2025, 3, 1⟩ = none ∧ aufzubewahren true ⟨2023, 9, 11⟩ ⟨2023, 9, 11⟩ = some .ja ∧
    aufzubewahren true ⟨2023, 9, 1⟩ ⟨2023, 9, 10⟩ = none := by decide

/-- § 10 Abs 4: die beiden Anteile ergeben zusammen den ganzen Betrag (in Millionstel Euro: das Hundertfache). -/
theorem stkbfg_anteile_summe (d : Nat) : (anteile d).1 + (anteile d).2 = 100 * d := by
  simp only [anteile]; omega

/-! ## Beispiele -/

/-- Ein Regelfall: Gruppe gefördert, Staffel angeboten, Wohnsitz in der Steiermark, Unterlagen vorhanden. -/
def musterFall : Fall := ⟨true, false, true, true, false, true, false, false⟩

example : ohne_unterlagen_hoechstbeitrag kindergartenStaffel { musterFall with unterlagen := false } rfl rfl 100000 0 8 false false
    (by decide) = ohne_unterlagen_hoechstbeitrag _ _ rfl rfl _ _ _ _ _ (by decide) := rfl

/-- § 9 Abs 1 Z 1 zweiter Satz: beim verspäteten Antrag wird der Ersatz bei nur wochenweise geöffneten Einrichtungen gewährt, sonst
ist er offen; ohne Unterlagen bleibt er null. -/
theorem spaeter_antrag_offen :
    ersatzMonat kindergartenStaffel { musterFall with gruppeFoerdert := false, nurVerspaeteterAntrag := true } 250000 0 8 false false
      true = none ∧
    ersatzMonat kindergartenStaffel
      { musterFall with gruppeFoerdert := false, nurVerspaeteterAntrag := true, nurWochenweise := true } 250000 0 8 false true true =
      some 8028 ∧
    ersatzMonat kindergartenStaffel
      { musterFall with gruppeFoerdert := false, nurVerspaeteterAntrag := true, unterlagen := false } 250000 0 8 false false true =
      some 0 := by decide

/-- Eine Woche in den Hauptferien: ein Viertel von 80,28 Euro. -/
example : ersatzWoche kindergartenStaffel musterFall 250000 0 8 false = some 2007 := by decide

/-- Grenzen der Stufen: 1 881,45 Euro ist Stufe 1, ein Cent mehr Stufe 2; 3 135,81 ist Stufe 9, 3 135,82 Stufe 10. -/
theorem stufen_grenzen_beispiel :
    stufe kindergartenStaffel 188145 0 = 1 ∧ stufe kindergartenStaffel 188146 0 = 2 ∧
    stufe kindergartenStaffel 313581 0 = 9 ∧ stufe kindergartenStaffel 313582 0 = 10 := by decide

/-- § 9 Abs 3: über der höchsten Grenze: 3 386,67 Euro ist noch fiktive Stufe 10, ein Cent mehr Stufe 11. Mit einem weiteren
Kind ergibt 3 386,67 Euro Stufe 9, 3 386,68 Euro weiter Stufe 10. -/
theorem fiktive_stufe_beispiel :
    stufe kindergartenStaffel 338667 1 = 9 ∧ stufe kindergartenStaffel 338668 1 = 10 ∧
    stufeFiktiv kindergartenStaffel 338668 = 11 := by decide

/-- § 9 Abs 2: ein Einkommen von 2 500 Euro, Kindergarten, acht Stunden: 4 mal 30,11 Euro. -/
example : monatsbeitrag kindergartenStaffel 250000 0 8 false false = some 12044 := by decide

/-- Pflichtjahr: bei acht Stunden sind nur zwei beitragspflichtig (30,11 Euro), bei sechs keine; in den Hauptferien alle. -/
theorem pflichtjahr_beitrag :
    monatsbeitrag kindergartenStaffel 250000 0 8 true false = some 3011 ∧
    monatsbeitrag kindergartenStaffel 250000 0 6 true false = some 0 ∧
    monatsbeitrag kindergartenStaffel 250000 0 8 true true = some 12044 ∧
    ersatzMonat kindergartenStaffel musterFall 250000 0 8 true false true = some 2007 ∧
    ersatzMonat kindergartenStaffel musterFall 250000 0 10 true false true = some 4014 := by decide

/-- Zwei weitere Kinder stufen um zwei Stufen zurück: von 30,11 auf 20,05 Euro je zwei Stunden. -/
example : tarif kindergartenStaffel 250000 2 = 2005 ∧ tarif kindergartenStaffel 250000 9 = 0 := by decide

/-- Dreißig Wochenstunden sind sechs am Tag: ungerade Stundenzahlen und weniger als sechs bleiben offen. -/
example : monatsbeitrag kindergartenStaffel 250000 0 5 false false = none ∧
    monatsbeitrag kindergartenStaffel 250000 0 7 false false = none ∧
    monatsbeitrag kindergartenStaffel 250000 0 4 false false = none := by decide

/-- § 9 Abs 5 und 6: bei acht Stunden und 2 500 Euro beträgt der Ersatz 4 mal (50,18 − 30,11); ohne Unterlagen oder ohne
vollen Betriebsmonat null. -/
example : ersatzMonat kindergartenStaffel musterFall 250000 0 8 false false true = some 8028 ∧
    ersatzMonat kindergartenStaffel { musterFall with unterlagen := false } 250000 0 8 false false true = some 0 ∧
    ersatzMonat kindergartenStaffel musterFall 250000 0 8 false false false = some 0 := by decide

/-- § 9 Abs 1 Z 1: zu wenige Kinder schaden nicht; ohne Wohnsitz und Arbeitsplatz in der Steiermark keine Förderung. -/
example : ({ musterFall with gruppeFoerdert := false, nurWegenKinderzahl := true }).voraussetzungen = some true ∧
    ({ musterFall with gruppeFoerdert := false }).voraussetzungen = some false ∧
    ({ musterFall with wohnsitzSteiermark := false, arbeitsplatzSteiermark := true }).voraussetzungen = some true ∧
    ({ musterFall with wohnsitzSteiermark := false }).voraussetzungen = some false ∧
    ({ musterFall with staffelAngeboten := false }).voraussetzungen = some false := by decide

/-- § 9 Abs 6: ohne Unterlagen der Höchstbeitrag der Stufe 10. -/
example : hoechstbeitragMonat kindergartenStaffel { musterFall with unterlagen := false } 100000 0 6 false false = some 15054 ∧
    hoechstbeitragMonat kindergartenStaffel { musterFall with staffelAngeboten := false } 100000 0 6 false false = none := by
  decide

/-- § 9 Abs 2 Überschriften: die Zweijährigen in der alterserweiterten Gruppe bleiben offen, in der Krippe gilt Tabelle 2. -/
theorem tabelle_zweijaehrige :
    tabelle .alterserweitert 2 = none ∧ tabelle .kinderhaus 1 = some .unterDrei ∧
    tabelle .alterserweitert 3 = some .abDrei ∧ tabelle .krippe 2 = some .unterDrei ∧
    tabelle .kindergarten 2 = some .abDrei ∧ tabelle .kindergarten 1 = none := by decide

/-- Geltung: der Text selbst gilt vom 11. September 2023 bis 31. August 2024; davor und danach `none`. -/
theorem staffel_fenster :
    gesetzstaffel .abDrei ⟨2023, 9, 10⟩ = none ∧ gesetzstaffel .abDrei ⟨2023, 9, 11⟩ = some kindergartenStaffel ∧
    gesetzstaffel .unterDrei ⟨2024, 8, 31⟩ = some krippenStaffel ∧ gesetzstaffel .abDrei ⟨2024, 9, 1⟩ = none ∧
    gesetzstaffelTagesmutter false ⟨2023, 12, 31⟩ = some tagesmutterStaffelAbDrei ∧
    gesetzstaffelTagesmutter true ⟨2024, 1, 1⟩ = none := by decide

/-- § 10: 100 volle Stunden bei 2 500 Euro, Kind ab drei: 100 mal (2,6894 − 1,6111) Euro = 107,83 Euro, davon 63 % Land. -/
example : tagesmutterErsatz tagesmutterStaffelAbDrei true true true 250000 0 100 = 1078300 ∧
    anteile 1078300 = (67932900, 39897100) ∧
    tagesmutterErsatz tagesmutterStaffelAbDrei true false true 250000 0 100 = 0 := by decide

/-- § 10 Abs 1: alle drei Voraussetzungen. -/
example : tagesmutterVoraussetzungen true true true = true ∧ tagesmutterVoraussetzungen false true true = false := by decide

/-- Die beitragspflichtigen Stunden: im Pflichtjahr außerhalb der Hauptferien die über sechs. -/
example : beitragsStunden true false 8 = 2 ∧ beitragsStunden false false 8 = 8 ∧ beitragsStunden true true 8 = 8 ∧
    beitragsStunden true false 6 = 0 := by decide

end AustrianLawLean.StKBFG.Sozialstaffel

-- Modultabelle: §§ 9 und 10 StKBFG 2019 (Sozialstaffel der Elternbeiträge und Beitragsersatz) | `beitrag_monoton_einkommen`, `beitrag_plus_ersatz`, `ohne_unterlagen_kein_ersatz`, `stkbfg_aufbewahrung_drei_jahre`
