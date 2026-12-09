import AustrianLawLean.FMGwG.Meldung
import AustrianLawLean.FMGwG.Sorgfaltspflichten

/-!
# Sparbuch: Sparurkunde, Losungswort, Legitimation, Verlust und Zinsen (§§ 31, 32 BWG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Bankwesengesetz (BWG), Gesetzesnummer `10004827`:
§ 31 (`NOR40189823`), § 32 (`NOR40189824`). Eine kundgemachte künftige Fassung gibt es für beide nicht (Abfrage mit `--datum 2029-06-01`:
dieselben Dokumentnummern). Das FM-GwG (`FMGwG.Sorgfaltspflichten`, `FMGwG.Meldung`) steuert die Identifizierung und die Meldung bei.

Zitate:
* **§ 31 Abs 1 BWG:** „Spareinlagen sind Geldeinlagen bei Kreditinstituten, die nicht dem Zahlungsverkehr, sondern der Anlage dienen und
  als solche nur gegen die Ausfolgung von besonderen Urkunden (Sparurkunden) entgegengenommen werden dürfen.“
* **§ 31 Abs 3 BWG:** „Bei Spareinlagen, deren Guthabenstand weniger als 15 000 Euro oder Euro-Gegenwert beträgt, und die nicht auf den Namen
  des gemäß den Bestimmungen des FM-GwG identifizierten Kunden lauten, muss der Vorbehalt gemacht werden, dass Verfügungen über die
  Spareinlage nur gegen Angabe eines von ihm bestimmten Losungswortes vorgenommen werden dürfen. […] Über eine Spareinlage, die von Todes
  wegen erworben worden ist, kann ohne Angabe des Losungswortes verfügt werden; dasselbe gilt für den Fall der Vorlage der Sparurkunde im Zuge
  einer gerichtlichen oder verwaltungsbehördlichen Zwangsvollstreckung.“
* **§ 31 Abs 4 BWG:** „Ein Kreditinstitut, dem der Verlust einer Sparurkunde unter Angabe des Namens, der Anschrift und des Geburtsdatums des
  Verlustträgers gemeldet worden ist, hat den behaupteten Verlust in den Aufzeichnungen zu der betreffenden Spareinlage zu vermerken und darf
  innerhalb von vier Wochen nach einer solchen Meldung keine Auszahlung aus der Spareinlage leisten.“
* **§ 31 Abs 5 BWG:** „Nach dem 30. Juni 2002 dürfen Sparurkunden, für die noch keine Identitätsfeststellung gemäß den Bestimmungen des FM-GwG
  erfolgt ist, nicht rechtsgeschäftlich übertragen oder erworben werden.“
* **§ 32 Abs 2 Satz 1 BWG:** „Auszahlungen aus einer Spareinlage dürfen nur gegen Vorlage der Sparurkunde geleistet werden.“
* **§ 32 Abs 4 BWG:** „Unbeschadet eines Verfügungsvorbehalts gemäß § 31 Abs. 3 und unbeschadet § 5 Z 3 FM-GwG ist das Kreditinstitut zur
  Auszahlung gegen Vorlage der Sparurkunde und nach Maßgabe der folgenden Z 1 bis 3 berechtigt: 1. Bei Spareinlagen, deren Guthabenstand weniger
  als 15 000 Euro oder Euro-Gegenwert beträgt, und die nicht auf den Namen des gemäß den Bestimmungen des FM-GwG identifizierten Kunden lauten,
  darf gegen Nennung des Losungswortes an den gemäß § 6 Abs. 1 Z 1 FM-GwG identifizierten Vorleger der Sparurkunde ausbezahlt werden; 2. bei
  Spareinlagen, deren Guthabenstand mindestens 15 000 Euro oder Euro-Gegenwert beträgt, oder die auf den Namen des gemäß den Bestimmungen des
  FM-GwG identifizierten Kunden lauten, darf nur an den gemäß den Bestimmungen des FM-GwG identifizierten Kunden ausbezahlt werden; 3. bei
  Spareinlagen, die nicht auf den Namen des gemäß den Bestimmungen des FM-GwG identifizierten Kunden lauten, und deren Guthabenstand seit der
  letzten Vorlage der Sparurkunde 15 000 Euro oder Euro-Gegenwert ausschließlich auf Grund von Zinsgutschriften erreicht oder überschritten hat,
  darf bei der ersten auf die Erreichung oder Überschreitung folgenden Vorlage der Sparurkunde gegen Nennung des Losungswortes an den gemäß § 6
  Abs. 1 Z 1 FM-GwG identifizierten Vorleger der Sparurkunde ausbezahlt werden; […] Die Auszahlung nach vorstehenden Bestimmungen ist nur
  zulässig, wenn nicht eine Meldung über den Verlust der Sparurkunde, ein behördliches Verbot oder eine behördliche Sperre die Auszahlung hemmt.“
* **§ 32 Abs 7 BWG:** „Die Verzinsung der Einzahlungen auf Spareinlagen beginnt mit dem Wertstellungstag (§ 37), wobei der Monat zu 30 und das Jahr
  zu 360 Tagen zu rechnen ist. Beträge, die innerhalb von 14 Tagen nach Einzahlung wieder abgehoben werden, sind nicht zu verzinsen, wobei
  Auszahlungen aus Spareinlagen stets zu Lasten der zuletzt einbezahlten Beträge zu erfolgen haben. Bei Auszahlungen aus Spareinlagen sind die
  Zinsen für den ausbezahlten Betrag bis einschließlich dem der Auszahlung vorangegangenen Kalendertag zu berechnen.“
* **§ 32 Abs 8 BWG:** „Spareinlagen können auf eine bestimmte Laufzeit gebunden werden. Vor Fälligkeit geleistete Zahlungen sind als Vorschüsse
  zu behandeln und zu verzinsen. Für diese Vorschüsse ist 1 vT pro vollem Monat für die nicht eingehaltene Bindungsdauer zu berechnen. Es ist
  jedoch an Vorschußzinsen nicht mehr zu berechnen, als insgesamt an Habenzinsen auf den hereingekommenen Betrag vergütet wird“ […].

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BWG §32" --gericht Justiz --text` (20 Treffer, die ersten zehn gelesen) und `"BWG §31"` (20 Treffer, die ersten drei gelesen).
* **OGH RS0122157 (10 Ob 61/07d, ECLI:AT:OGH0002:2007:RS0122157):** „Beim Verbot der Auszahlung an einen anderen als den erstidentifizierten
  Sparbuchinhaber gemäß § 32 Abs 4 Z 2 BWG handelt es sich jedenfalls um eine gesetzliche Bestimmung, welche die Berechtigung der Bank zur
  (schuldbefreienden) Zahlung regelt.“ Und: „Auszahlungen an den (wirklichen) Vertreter des identifizierten Kunden sind daher in Übereinstimmung mit
  den allgemeinen Grundsätzen des Privatrechtes und § 1424 ABGB wirksam.“ (siehe Spannungen).
* **OGH RS0122474 (9 Ob 108/06g, ECLI:AT:OGH0002:2007:RS0122474):** „Der Schutzzweck des § 32 Abs 4 Z 2 BWG bzw § 40 Abs 1 BWG ist in der Verhinderung von
  Geldwäsche und Terrorismusfinanzierung zu sehen, nicht aber darin, zivilrechtliche Schranken zu Gunsten des einen oder anderen Anspruchswerbers auf
  ein Sparkonto aufzustellen. Die Regelung versteht sich daher nicht als Übertragungsverbot.“ (Das Modell rechnet keine Übertragung und behandelt
  § 31 Abs 5 nicht als Zahlungsverbot.)
* **OGH RS0127419 (2 Ob 204/10d, ECLI:AT:OGH0002:2011:RS0127419):** „Haben die Vertragspartner keine Bindung der Spareinlage für eine bestimmt Frist
  vereinbart, so kann der Kunde seinen Rückzahlungsanspruch jederzeit geltend machen. Der Anspruch wird mit der Vorlage der Sparurkunde zur
  sofortigen Auszahlung fällig gestellt.“ Das Modell fragt deshalb nicht nach einer Kündigung, sondern nach der Vorlage.
* **OGH RS0134239 (11 Os 74/22z):** siehe `ESAEG.Deckung` (Anspruch auf Erstattung der gedeckten Spareinlage).

## Spannungen

### Auszahlung an den Vertreter des identifizierten Kunden trotz „nur an den … identifizierten Kunden“
**Art:** Ergänzung

**Wortlaut:** § 32 Abs 4 Z 2 BWG „darf nur an den gemäß den Bestimmungen des FM-GwG identifizierten Kunden ausbezahlt werden“ (`NOR40189824`)

**Rechtsprechung:** OGH 10 Ob 61/07d, RS0122157: „Der Wortlaut des Auszahlungsverbotes des § 32 Abs 4 Z 2 BWG steht einer Auszahlung an einen - mit einer
banküblichen Vollmacht oder einem sonstigen Nachweis einer Vertretungsmacht ausgestatteten - Bevollmächtigten des Kunden nicht entgegen.“

**Modell:** Das Modell folgt der Rechtsprechung: `auszahlung` lässt die Auszahlung auch an den bevollmächtigten Vertreter zu (Feld `vorlegerVertreter`), `auszahlungWortlaut` rechnet
nach dem bloßen Wortlaut (nur an den Kunden); `vertreter_unterschied` zeigt den Unterschied an einem Beispiel. Die Anscheinsvollmacht und die Pflicht des Vertreters, sich
zu identifizieren, sind nicht modelliert.

## Befunde

* **Losungswort nur bei kleinen, nicht namentlichen Sparbüchern (`losungswort_nur_unter_15000_oder_zinsen`):** Gegen Nennung des Losungswortes wird nur ausbezahlt, wenn das Sparbuch
  nicht auf den Namen des identifizierten Kunden lautet und das Guthaben unter 15 000 Euro liegt (Z 1) oder die Schwelle seit der letzten Vorlage nur durch Zinsgutschriften
  erreicht wurde (Z 3). Bei einem namentlichen Sparbuch genügt das Losungswort nie (`namentlich_nie_losungswort`); ab 15 000 Euro (ohne Zinsfall) nur der identifizierte Kunde
  (`ab_15000_nur_identifizierter_kunde`; allgemein wird an den Kunden nur an ihn selbst oder seinen Vertreter ausbezahlt, `an_kunden_nur_kunde_oder_vertreter`). Beispiel: 9 999 Euro auf einem Sparbuch ohne Namen: auszahlbar gegen Losungswort an den identifizierten Vorleger
  (`beispiel_auszahlung`).
* **Hemmung geht vor (`hemmung_geht_vor`):** Eine Verlustmeldung, ein behördliches Verbot oder eine behördliche Sperre hemmt die Auszahlung in jedem Fall; nach einer Verlustmeldung ist vier Wochen keine
  Auszahlung zulässig (`verlustmeldung_vier_wochen`: Meldung am 1. Dezember 2026, Sperre bis 29. Dezember 2026, Auszahlung frühestens am 30. Dezember 2026, im Modell). Die Verlustmeldung hemmt nur in diesen vier Wochen (§ 31 Abs 4); danach setzt der Aufrufer `hemmung` nicht mehr auf wahr (ein behördliches Verbot oder eine Sperre kann weiter hemmen).
* **Ohne Sparurkunde keine Auszahlung (`ohne_urkunde_keine_auszahlung`).** Zusammen mit § 16 Abs 3 FM-GwG (siehe `FMGwG.Meldung.sparauszahlung`) ergibt sich bei einem nicht identifizierten Sparbuch ab
  15 000 Euro zusätzlich die Meldung an die Geldwäschemeldestelle und die Sperre von sieben Kalendertagen (`beispiel_meldung_und_auszahlung`).
* **Zinsen: Monat 30, Jahr 360 (`zinsen_beispiel`, `innerhalb_14_tage_keine_zinsen`):** Auf 10 000 Euro zu 2 vH Jahreszins sind für 90 Tage (drei Monate zu je 30 Tagen) 50 Euro Zinsen; was innerhalb von
  14 Tagen wieder abgehoben wird, wird nicht verzinst. Mehr Zinssatz, mehr Tage oder mehr Betrag bringen nie weniger Zinsen (`zinsen_mono`).
* **Ausgewiesen:** `ohne_urkunde_keine_auszahlung` und `hemmung_geht_vor` entfalten die Reihenfolge der Prüfung in `auszahlungMit`; `zinsen_beispiel` und `vorschusszinsen_beispiel` sind Rechenbeispiele, keine Sätze über das Gesetz.
* **Vorschusszinsen (`vorschusszinsen_le_habenzinsen`, `vorschusszinsen_beispiel`):** Bei vorzeitiger Auszahlung einer gebundenen Spareinlage sind 1 vT je vollem Monat der nicht eingehaltenen Bindung zu berechnen,
  aber nie mehr als die Habenzinsen: 10 000 Euro, fünf Monate zu kurz: 50 Euro; bei nur 30 Euro Habenzinsen nur 30 Euro.

**Annahmen:** Beträge in Cent, Zinssätze in Basispunkten (1 vH gleich 100). Die Zinsen werden auf ganze Cent abgerundet (das Gesetz sagt nichts zur Rundung; Lesart). Die Tage der Zinsrechnung zählt der Aufrufer
nach der 30/360-Regel (`tage30360`: Tag 31 gilt wie 30, keine Sonderregel für das Februarende; Lesart, keine Rechtsprechung gefunden). „Innerhalb von 14 Tagen nach Einzahlung“ ist so gerechnet,
dass eine Abhebung bis einschließlich zum vierzehnten Tag nach dem Einzahlungstag nicht verzinst wird. „1 vT“ ist ein Promille des Vorschusses je Monat (vom Tausend). Die Vier-Wochen-Sperre
zählt vom Tag der Verlustmeldung 28 Tage (der Tag der Meldung zählt nicht; das BWG ordnet keine Fristregel an, Lesart).

## Nicht modelliert

* Der Inhalt der Sparurkunde (§ 31 Abs 2: die Bezeichnung „Sparbuch“ ist Kreditinstituten mit Spareinlagenberechtigung vorbehalten), die Vermerke (§ 32 Abs 1), das Überweisungsverbot (Abs 3), der Jahresabschluss (Abs 5),
  der Zinssatz in der Urkunde (Abs 6), Laufzeitbindung nach FM-GwG-Identifizierung (Abs 8 letzter Satz), die Verjährung (Abs 9) und die Übertragung des Sparbuchs (§ 31 Abs 5): Das Modell prüft
  nur die Berechtigung zur Auszahlung.
* Die Einlagensicherung für das Sparbuch (siehe `ESAEG.Deckung`), die Anscheinsvollmacht (RS0122157), die Beweislast für die Kundeneigenschaft (RS0102509: „Der Beweis der Kundeneigenschaft obliegt demjenigen,
  der sich darauf gegenüber der Bank beruft und Auskunft erhalten will.“) und die Rechtsfolgen einer Zahlung an den falschen Vorleger.
* Der zweite Halbsatz des § 32 Abs 7 Satz 2 (Auszahlungen stets zu Lasten der zuletzt einbezahlten Beträge): Die Zinsrechnung bekommt `tageBisAbhebung` und den Betrag vom Aufrufer.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BWG.Sparbuch

open Grundlagen
open Grundlagen.Datum

/-- Das Sparbuch, um das es geht. Alle Felder sind Angaben des Aufrufers. -/
structure Sparurkunde where
  /-- Guthabenstand in Cent. -/
  guthabenCent : Nat
  /-- Das Sparbuch lautet auf den Namen des gemäß FM-GwG identifizierten Kunden. -/
  namentlich : Bool
  deriving DecidableEq, Repr

/-- Die Vorlage der Sparurkunde bei der Auszahlung. Alle Felder sind Angaben des Aufrufers. -/
structure Vorlage where
  /-- Die Sparurkunde wird vorgelegt (§ 32 Abs 2 Satz 1). -/
  urkundeVorgelegt : Bool
  /-- Der Vorleger ist gemäß § 6 Abs 1 Z 1 FM-GwG identifiziert. -/
  vorlegerIdentifiziert : Bool
  /-- Der Vorleger ist der gemäß FM-GwG identifizierte Kunde selbst. -/
  vorlegerIstKunde : Bool
  /-- Der Vorleger ist ein bevollmächtigter Vertreter des identifizierten Kunden (mit bankblicher Vollmacht oder sonstigem Nachweis der Vertretungsmacht). -/
  vorlegerVertreter : Bool
  /-- Das Losungswort wird genannt. -/
  losungswortGenannt : Bool
  /-- Eine Verlustmeldung, ein behördliches Verbot oder eine behördliche Sperre hemmt die Auszahlung (§ 32 Abs 4 letzter Satz);
      eine Verlustmeldung nur innerhalb der vier Wochen des § 31 Abs 4 (siehe `verlustmeldungSperreBis`), danach setzt der Aufrufer `false`. -/
  hemmung : Bool
  /-- § 32 Abs 4 Z 3: Das Guthaben hat seit der letzten Vorlage 15 000 Euro ausschließlich durch Zinsgutschriften erreicht; es ist die erste Vorlage danach. -/
  schwelleNurDurchZinsen : Bool
  deriving DecidableEq, Repr

/-- Wie wird ausbezahlt? Ehrlicher Ergebnistyp: „nicht berechtigt“ ist nicht „berechtigt“. -/
inductive Auszahlung where
  /-- § 32 Abs 4 Z 1 oder Z 3: Auszahlung gegen Nennung des Losungswortes an den identifizierten Vorleger. -/
  | gegenLosungswort
  /-- § 32 Abs 4 Z 2: Auszahlung nur an den identifizierten Kunden (nach der Rechtsprechung auch an seinen bevollmächtigten Vertreter). -/
  | anIdentifiziertenKunden
  /-- Die Voraussetzungen der Z 1 bis 3 sind nicht erfüllt (Vorleger nicht identifiziert, Losungswort fehlt oder falscher Vorleger). -/
  | nichtBerechtigt
  /-- § 32 Abs 4 letzter Satz: Verlustmeldung, behördliches Verbot oder Sperre hemmt die Auszahlung. -/
  | gehemmt
  /-- § 32 Abs 2 Satz 1: Ohne Vorlage der Sparurkunde keine Auszahlung. -/
  | keineSparurkunde
  deriving DecidableEq, Repr

/-- Schwelle des § 31 Abs 3 und § 32 Abs 4 BWG: 15 000 Euro, in Cent. -/
def schwelleCent : Nat := 1500000

/-- Berechtigung zur Auszahlung nach § 32 Abs 2 und 4 BWG. `vertreterZulaessig` wählt, ob der bevollmächtigte Vertreter wie der Kunde behandelt wird (Rechtsprechung,
    OGH RS0122157; `true`) oder nur der Kunde selbst (bloßer Wortlaut; `false`). -/
def auszahlungMit (vertreterZulaessig : Bool) (s : Sparurkunde) (v : Vorlage) : Auszahlung :=
  if !v.urkundeVorgelegt then .keineSparurkunde
  else if v.hemmung then .gehemmt
  else if !s.namentlich && (decide (s.guthabenCent < schwelleCent) || v.schwelleNurDurchZinsen) then
    -- Z 1 (unter 15 000 Euro, nicht namentlich) oder Z 3 (Schwelle nur durch Zinsen erreicht)
    if v.vorlegerIdentifiziert && v.losungswortGenannt then .gegenLosungswort else .nichtBerechtigt
  else
    -- Z 2: ab 15 000 Euro oder namentlich
    if v.vorlegerIstKunde || (vertreterZulaessig && v.vorlegerVertreter) then .anIdentifiziertenKunden else .nichtBerechtigt

/-- Berechtigung zur Auszahlung nach der Rechtsprechung (Vertreter zulässig). -/
def auszahlung (s : Sparurkunde) (v : Vorlage) : Auszahlung := auszahlungMit true s v

/-- Berechtigung zur Auszahlung nach dem bloßen Wortlaut des § 32 Abs 4 Z 2 (nur der Kunde selbst). -/
def auszahlungWortlaut (s : Sparurkunde) (v : Vorlage) : Auszahlung := auszahlungMit false s v

/-- Der letzte Tag der Auszahlungssperre nach einer Verlustmeldung (§ 31 Abs 4): vier Wochen (28 Tage) nach der Meldung. -/
def verlustmeldungSperreBis (meldung : Datum) : Datum := Datum.plusTage meldung 28

/-- Der erste Tag, an dem nach einer Verlustmeldung wieder ausgezahlt werden darf. -/
def verlustmeldungFruehestens (meldung : Datum) : Datum := Datum.folgetag (verlustmeldungSperreBis meldung)

/-- Die Tage der Zinsrechnung nach der 30/360-Regel des § 32 Abs 7 BWG (Monat 30 Tage, Jahr 360 Tage; Tag 31 gilt wie 30) vom Wertstellungstag `von` bis
    zum Tag der Auszahlung `bis` (die Zinsen laufen bis einschließlich dem Vortag der Auszahlung). Für `von ≤ bis`. -/
def tage30360 (von bis : Datum) : Nat :=
  360 * (bis.jahr - von.jahr) + 30 * bis.monat - 30 * von.monat + min bis.tag 30 - min von.tag 30

/-- Zinsen in Cent auf `betragCent` zum Jahreszinssatz `satzBp` (Basispunkte, 1 vH gleich 100) für `tage` Tage mit Jahr zu 360 Tagen (§ 32 Abs 7), abgerundet. -/
def zinsenCent (betragCent satzBp tage : Nat) : Nat := betragCent * satzBp * tage / (10000 * 360)

/-- Beträge, die innerhalb von 14 Tagen nach Einzahlung wieder abgehoben werden, sind nicht zu verzinsen (§ 32 Abs 7 Satz 2): Die Zinsen sind dann 0. -/
def zinsenMitFrist (betragCent satzBp tage tageBisAbhebung : Nat) : Nat :=
  if tageBisAbhebung ≤ 14 then 0 else zinsenCent betragCent satzBp tage

/-- Vorschusszinsen bei vorzeitiger Auszahlung einer gebundenen Spareinlage (§ 32 Abs 8): 1 vT (ein Promille) des Vorschusses je vollem Monat der nicht eingehaltenen
    Bindungsdauer, höchstens die insgesamt vergüteten Habenzinsen. Abgerundet. -/
def vorschusszinsenCent (vorschussCent monateNichtEingehalten habenzinsenCent : Nat) : Nat :=
  min (vorschussCent * monateNichtEingehalten / 1000) habenzinsenCent

/-! ## Sätze zur Auszahlung -/

/-- Ohne Vorlage der Sparurkunde wird nie ausbezahlt (§ 32 Abs 2 Satz 1); ausgewiesen: Der Satz entfaltet die erste Zeile von `auszahlungMit`. -/
theorem ohne_urkunde_keine_auszahlung (b : Bool) (s : Sparurkunde) (v : Vorlage) (h : v.urkundeVorgelegt = false) :
    auszahlungMit b s v = .keineSparurkunde := by
  simp [auszahlungMit, h]

/-- Eine Verlustmeldung, ein Verbot oder eine Sperre hemmt die Auszahlung in jedem Fall (wenn die Urkunde vorliegt); ausgewiesen: Der Satz entfaltet die zweite Zeile von `auszahlungMit`. -/
theorem hemmung_geht_vor (b : Bool) (s : Sparurkunde) (v : Vorlage) (hu : v.urkundeVorgelegt = true) (hh : v.hemmung = true) :
    auszahlungMit b s v = .gehemmt := by
  simp [auszahlungMit, hu, hh]

/-- Bei einem namentlichen Sparbuch genügt das Losungswort nie (§ 32 Abs 4 Z 2). -/
theorem namentlich_nie_losungswort (b : Bool) (g : Nat) (v : Vorlage) :
    auszahlungMit b ⟨g, true⟩ v ≠ .gegenLosungswort := by
  unfold auszahlungMit
  cases hu : v.urkundeVorgelegt <;> cases hh : v.hemmung <;> cases b <;>
    cases hk : v.vorlegerIstKunde <;> cases hv : v.vorlegerVertreter <;> simp

/-- Ab 15 000 Euro (ohne den Zinsfall der Z 3) wird nie gegen Losungswort ausbezahlt, und an den identifizierten Kunden
    (`anIdentifiziertenKunden`) nur, wenn der Vorleger der Kunde selbst ist oder (nach der Rechtsprechung, `b = true`) sein
    bevollmächtigter Vertreter. -/
theorem ab_15000_nur_identifizierter_kunde (b : Bool) (g : Nat) (n : Bool) (v : Vorlage) (hg : 1500000 ≤ g)
    (hz : v.schwelleNurDurchZinsen = false) :
    auszahlungMit b ⟨g, n⟩ v ≠ .gegenLosungswort ∧
      (auszahlungMit b ⟨g, n⟩ v = .anIdentifiziertenKunden →
        v.vorlegerIstKunde = true ∨ (b = true ∧ v.vorlegerVertreter = true)) := by
  have hg' : ¬ g < schwelleCent := by unfold schwelleCent; omega
  unfold auszahlungMit
  cases hu : v.urkundeVorgelegt <;> cases hh : v.hemmung <;> cases b <;> cases n <;>
    cases hk : v.vorlegerIstKunde <;> cases hv : v.vorlegerVertreter <;>
    cases hi : v.vorlegerIdentifiziert <;> cases hl : v.losungswortGenannt <;> simp [hg', hz]

/-- In jedem Fall (auch bei kleinen oder namentlichen Sparbüchern und im Zinsfall) wird an den identifizierten Kunden
    (`anIdentifiziertenKunden`) nur ausbezahlt, wenn der Vorleger der Kunde selbst ist oder (nach der Rechtsprechung,
    `b = true`) sein bevollmächtigter Vertreter. -/
theorem an_kunden_nur_kunde_oder_vertreter (b : Bool) (s : Sparurkunde) (v : Vorlage)
    (h : auszahlungMit b s v = .anIdentifiziertenKunden) :
    v.vorlegerIstKunde = true ∨ (b = true ∧ v.vorlegerVertreter = true) := by
  obtain ⟨g, n⟩ := s
  unfold auszahlungMit schwelleCent at h
  simp only at h
  cases b <;> cases hu : v.urkundeVorgelegt <;> cases hh : v.hemmung <;> cases hn : n <;>
    cases hz : v.schwelleNurDurchZinsen <;> cases hi : v.vorlegerIdentifiziert <;> cases hl : v.losungswortGenannt <;>
    cases hk : v.vorlegerIstKunde <;> cases hv : v.vorlegerVertreter <;>
    by_cases hg : g < 1500000 <;> simp_all

/-- Gegen Losungswort wird nur ausbezahlt, wenn das Sparbuch nicht namentlich ist und das Guthaben unter 15 000 Euro liegt oder die Schwelle nur durch Zinsen
    erreicht wurde, und wenn der Vorleger identifiziert ist und das Losungswort nennt. -/
theorem losungswort_nur_unter_15000_oder_zinsen (b : Bool) (s : Sparurkunde) (v : Vorlage)
    (h : auszahlungMit b s v = .gegenLosungswort) :
    s.namentlich = false ∧ (s.guthabenCent < 1500000 ∨ v.schwelleNurDurchZinsen = true) ∧
      v.vorlegerIdentifiziert = true ∧ v.losungswortGenannt = true := by
  obtain ⟨g, n⟩ := s
  unfold auszahlungMit schwelleCent at h
  simp only at h ⊢
  cases b <;> cases hu : v.urkundeVorgelegt <;> cases hh : v.hemmung <;> cases hn : n <;>
    cases hz : v.schwelleNurDurchZinsen <;> cases hi : v.vorlegerIdentifiziert <;> cases hl : v.losungswortGenannt <;>
    cases hk : v.vorlegerIstKunde <;> cases hv : v.vorlegerVertreter <;>
    by_cases hg : g < 1500000 <;> simp_all

/-- Der Vertreter macht einen Unterschied: Ein bevollmächtigter Vertreter, der ein Sparbuch ab 15 000 Euro vorlegt, bekommt nach dem bloßen Wortlaut nichts (nur der
    Kunde selbst), nach der Rechtsprechung (OGH RS0122157) die Auszahlung. -/
theorem vertreter_unterschied :
    auszahlungWortlaut ⟨2000000, false⟩ ⟨true, true, false, true, false, false, false⟩ = .nichtBerechtigt ∧
    auszahlung ⟨2000000, false⟩ ⟨true, true, false, true, false, false, false⟩ = .anIdentifiziertenKunden := by
  decide

/-- Jeder Ausgang der Auszahlungsprüfung kommt vor. -/
theorem beispiel_auszahlung :
    -- 9 999 Euro, nicht namentlich, identifizierter Vorleger mit Losungswort
    auszahlung ⟨999900, false⟩ ⟨true, true, false, false, true, false, false⟩ = .gegenLosungswort ∧
    -- 20 000 Euro, identifizierter Kunde
    auszahlung ⟨2000000, false⟩ ⟨true, true, true, false, false, false, false⟩ = .anIdentifiziertenKunden ∧
    -- 20 000 Euro, Vorleger nicht der Kunde
    auszahlung ⟨2000000, false⟩ ⟨true, true, false, false, true, false, false⟩ = .nichtBerechtigt ∧
    -- Verlustmeldung
    auszahlung ⟨999900, false⟩ ⟨true, true, false, false, true, true, false⟩ = .gehemmt ∧
    -- keine Sparurkunde
    auszahlung ⟨999900, false⟩ ⟨false, true, false, false, true, false, false⟩ = .keineSparurkunde ∧
    -- Z 3: Schwelle nur durch Zinsen erreicht, Losungswort genügt noch einmal
    auszahlung ⟨1500100, false⟩ ⟨true, true, false, false, true, false, true⟩ = .gegenLosungswort := by
  decide

set_option maxRecDepth 8192 in
/-- Nach einer Verlustmeldung am 1. Dezember 2026 ist bis 29. Dezember 2026 keine Auszahlung zulässig, frühestens am 30. Dezember 2026. -/
theorem verlustmeldung_vier_wochen :
    verlustmeldungSperreBis ⟨2026, 12, 1⟩ = ⟨2026, 12, 29⟩ ∧ verlustmeldungFruehestens ⟨2026, 12, 1⟩ = ⟨2026, 12, 30⟩ := by
  decide

set_option maxRecDepth 8192 in
/-- Ein nicht identifiziertes Sparbuch mit 20 000 Euro: Antrag am 9. Dezember 2026: Meldung an die Geldwäschemeldestelle und Auszahlung frühestens am
    17. Dezember 2026 (`FMGwG.Meldung.sparauszahlung`); die Berechtigung nach § 32 Abs 4 hängt davon unabhängig am identifizierten Kunden. -/
theorem beispiel_meldung_und_auszahlung :
    FMGwG.Meldung.sparauszahlung false 2000000 ⟨2026, 12, 9⟩ none = .meldenAuszahlungFruehestens ⟨2026, 12, 17⟩ ∧
    auszahlung ⟨2000000, false⟩ ⟨true, true, true, false, false, false, false⟩ = .anIdentifiziertenKunden := by
  decide

/-! ## Sätze zu den Zinsen -/

/-- Zinsen: 10 000 Euro zu 2 vH für 90 Tage (drei Monate zu je 30 Tagen) bringen 50 Euro. Vom 1. Jänner bis zum 1. April 2027: 90 Tage nach der 30/360-Regel. -/
theorem zinsen_beispiel :
    tage30360 ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = 90 ∧
    zinsenCent 1000000 200 90 = 5000 ∧
    zinsenCent 1000000 200 (tage30360 ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩) = 5000 := by
  decide

/-- Die 30/360-Zählung über den Jahreswechsel und mit Tag 31: 1. November 2026 bis 1. Februar 2027 sind 90 Tage, 31. Jänner bis 31. März 2027 sind 60 Tage. -/
theorem tage30360_beispiele :
    tage30360 ⟨2026, 11, 1⟩ ⟨2027, 2, 1⟩ = 90 ∧ tage30360 ⟨2027, 1, 31⟩ ⟨2027, 3, 31⟩ = 60 := by
  decide

/-- Mehr Zinssatz, mehr Tage oder mehr Betrag bringen nie weniger Zinsen. -/
theorem zinsen_mono (b1 b2 s1 s2 t1 t2 : Nat) (hb : b1 ≤ b2) (hs : s1 ≤ s2) (ht : t1 ≤ t2) :
    zinsenCent b1 s1 t1 ≤ zinsenCent b2 s2 t2 := by
  unfold zinsenCent
  apply Nat.div_le_div_right
  calc b1 * s1 * t1 ≤ b2 * s1 * t1 := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hb)
    _ ≤ b2 * s2 * t1 := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hs)
    _ ≤ b2 * s2 * t2 := Nat.mul_le_mul_left _ ht

/-- Was innerhalb von 14 Tagen nach Einzahlung wieder abgehoben wird, wird nicht verzinst; am 15. Tag schon. -/
theorem innerhalb_14_tage_keine_zinsen :
    zinsenMitFrist 1000000 200 14 14 = 0 ∧ zinsenMitFrist 1000000 200 15 15 = zinsenCent 1000000 200 15 ∧
    0 < zinsenCent 1000000 200 15 := by
  decide

/-- Die Vorschusszinsen sind nie höher als die Habenzinsen (§ 32 Abs 8). -/
theorem vorschusszinsen_le_habenzinsen (v m h : Nat) : vorschusszinsenCent v m h ≤ h := by
  unfold vorschusszinsenCent
  exact Nat.min_le_right _ _

/-- 10 000 Euro, fünf Monate zu kurz gebunden, Habenzinsen 120 Euro: 50 Euro; bei nur 30 Euro Habenzinsen nur 30 Euro. -/
theorem vorschusszinsen_beispiel :
    vorschusszinsenCent 1000000 5 12000 = 5000 ∧ vorschusszinsenCent 1000000 5 3000 = 3000 := by
  decide

end AustrianLawLean.BWG.Sparbuch
