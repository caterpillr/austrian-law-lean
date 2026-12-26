import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.ASVG.Pflichtversicherung

/-!
# Pflichtversicherung und Beitragsgrundlage der gewerblich Selbständigen (§§ 2, 4, 25, 25a, 48 GSVG)

Fassung: RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. GSVG § 2 (`NOR40264392`), § 4
(`NOR40210875`), § 25 (`NOR40190640`), § 25a (`NOR40178451`), § 48 (`NOR12098523`), § 47 (`NOR40060141`);
ASVG § 108a (`NOR40114513`, Aufwertungszahlen in Anmerkung 1); Verordnung BGBl. II Nr. 263/2025, Art. 1 § 3
(`NOR40272990`). Die Fassungen der §§ 2, 4, 25, 25a und 48 ab 1. Jänner 2027 lauten im RIS gleich (Abfrage
mit Stichtag 1. Jänner 2027); die Änderungen der Beitragssätze ab 2027 stehen in `GSVG.Beitrag`.

Zitate:
* **§ 2 Abs 1 Z 4 GSVG:** „selbständig erwerbstätige Personen, die auf Grund einer betrieblichen Tätigkeit
  Einkünfte im Sinne der §§ 22 Z 1 bis 3 und 5 und (oder) 23 des Einkommensteuergesetzes 1988 (EStG 1988),
  BGBl. Nr. 400, erzielen, wenn auf Grund dieser betrieblichen Tätigkeit nicht bereits Pflichtversicherung
  nach diesem Bundesgesetz oder einem anderen Bundesgesetz in dem (den) entsprechenden Versicherungszweig(en)
  eingetreten ist. Solange ein rechtskräftiger Einkommensteuerbescheid oder ein sonstiger maßgeblicher
  Einkommensnachweis nicht vorliegt, ist die Pflichtversicherung nur dann festzustellen, wenn der Versicherte
  erklärt, daß seine Einkünfte aus sämtlichen der Pflichtversicherung nach diesem Bundesgesetz unterliegenden
  Tätigkeiten im Kalenderjahr die Versicherungsgrenze übersteigen werden.“ Z 1 nennt „die Mitglieder der
  Kammern der gewerblichen Wirtschaft“.
* **§ 2 Abs 2 GSVG:** „Die Pflichtversicherung in der Pensionsversicherung besteht für die im Abs. 1
  genannten Personen nur, wenn sie das 15. Lebensjahr vollendet haben.“
* **§ 4 Abs 1 Z 5 GSVG:** „Personen hinsichtlich ihrer selbständigen Erwerbstätigkeit im Sinne des § 2
  Abs. 1 Z 4, deren Einkünfte (§ 25) aus sämtlichen der Pflichtversicherung nach diesem Bundesgesetz
  unterliegenden Tätigkeiten im Kalenderjahr das Zwölffache des Betrages nach § 25 Abs. 4 nicht übersteigen;
  dies gilt nicht für Personen, die eine Erklärung nach § 2 Abs. 1 Z 4 zweiter Satz abgegeben haben;“
* **§ 25 Abs 1 Satz 1 GSVG:** „Für die Ermittlung der Beitragsgrundlage für Pflichtversicherte gemäß § 2
  Abs. 1 sind, soweit im folgenden nichts anderes bestimmt wird, die im jeweiligen Kalenderjahr auf einen
  Kalendermonat der Erwerbstätigkeit im Durchschnitt entfallenden Einkünfte aus einer oder mehreren
  Erwerbstätigkeiten, die der Pflichtversicherung nach diesem Bundesgesetz, unbeschadet einer Ausnahme gemäß
  § 4 Abs. 1 Z 5, unterliegen, heranzuziehen; als Einkünfte gelten die Einkünfte im Sinne des
  Einkommensteuergesetzes 1988.“
* **§ 25 Abs 2 Z 2 GSVG:** „zuzüglich der vom Versicherungsträger im Beitragsjahr im Durchschnitt der Monate
  der Erwerbstätigkeit vorgeschriebenen Beiträge zur Kranken-, Arbeitslosen- und Pensionsversicherung nach
  diesem oder einem anderen Bundesgesetz; letztere nur soweit sie als Betriebsausgaben im Sinne des § 4
  Abs. 4 Z 1 lit. a EStG 1988 gelten;“ Z 3: „vermindert um die auf einen Sanierungsgewinn oder auf
  Veräußerungsgewinne nach den Vorschriften des EStG 1988 entfallenden Beträge im Durchschnitt der Monate der
  Erwerbstätigkeit; diese Minderung tritt jedoch nur dann ein, wenn der Versicherte es beantragt“ (Rest von
  Z 3 nicht zitiert).
* **§ 25 Abs 3 GSVG:** „Hat der Pflichtversicherte Einkünfte aus mehreren die Pflichtversicherung nach
  diesem Bundesgesetz begründenden Erwerbstätigkeiten, so ist die Summe der Einkünfte aus diesen
  Erwerbstätigkeiten für die Ermittlung der Beitragsgrundlage heranzuziehen.“
* **§ 25 Abs 4 und 5 GSVG:** „Die Beitragsgrundlage nach Abs. 2 beträgt für jeden Beitragsmonat mindestens
  den für das jeweilige Beitragsjahr geltenden Betrag nach § 5 Abs. 2 ASVG (Mindestbeitragsgrundlage).“ Und:
  „Die Beitragsgrundlage darf die Höchstbeitragsgrundlage nicht überschreiten. Höchstbeitragsgrundlage für
  den Beitragsmonat ist der gemäß § 48 jeweils festgesetzte Betrag.“
* **§ 25 Abs 6 GSVG:** „Die endgültige Beitragsgrundlage tritt an die Stelle der vorläufigen
  Beitragsgrundlage, sobald die hiefür notwendigen Nachweise vorliegen.“
* **§ 25 Abs 6a Satz 1 GSVG:** „Auf Antrag sind die Beitragsgrundlagen in der Pensionsversicherung im
  Kalenderjahr des erstmaligen Eintrittes einer Pflichtversicherung nach § 2 Abs. 1 Z 1 bis 4 und den darauf
  folgenden zwei Kalenderjahren auf die für diese Kalenderjahre geltenden Höchstbeitragsgrundlagen zu erhöhen
  (Höchstbeitragsgrundlagen aus Anlass von Betriebsgründungsinvestitionen).“
* **§ 25a Abs 1 Z 1 und Z 2 Satz 1 und 2 GSVG:** „wenn eine Pflichtversicherung nach diesem Bundesgesetz im
  drittvorangegangenen Kalenderjahr nicht bestanden hat, die monatliche Beitragsgrundlage nach § 25 Abs. 4.“
  Und: „in allen anderen Fällen die Summe der gemäß § 25 Abs. 2 für das drittvorangegangene Kalenderjahr
  festgestellten Beitragsgrundlagen, geteilt durch die Zahl der Beitragsmonate der Pflichtversicherung in
  diesem Kalenderjahr, vervielfacht mit dem Produkt aus der Aufwertungszahl (§ 47) des Kalenderjahres, in das
  der Beitragsmonat (§ 25 Abs. 10) fällt, und aus den Aufwertungszahlen der beiden vorangegangenen
  Kalenderjahre. Dieser Betrag ist auf Cent zu runden.“ Letzter Satz des Abs 1: „Die vorläufige
  Beitragsgrundlage darf die in § 25 Abs. 4 und 5 genannten Beträge nicht unter- oder überschreiten.“
* **§ 25a Abs 4 GSVG:** „Für die ersten beiden Kalenderjahre einer Pflichtversicherung in der
  Krankenversicherung nach § 2 Abs. 1 Z 1 bis 3 gilt der Betrag nach § 25 Abs. 4 als vorläufige und
  endgültige Beitragsgrundlage (Neuzugangsgrundlage in der Krankenversicherung), wenn innerhalb der letzten
  120 Kalendermonate vor Beginn dieser Pflichtversicherung keine solche in der Pensions- und/oder
  Krankenversicherung nach diesem Bundesgesetz bestanden hat. § 25 Abs. 6 ist nicht anzuwenden.“
* **§ 25a Abs 5 Satz 1, 3 und 4 GSVG:** „Die vorläufige Beitragsgrundlage ist auf Antrag der versicherten
  Person zu ändern (Herab- oder Hinaufsetzung), wenn sie glaubhaft macht, dass ihre Einkünfte im laufenden
  Kalenderjahr wesentlich von den Einkünften im drittvorangegangenen Kalenderjahr abweichen.“ Und: „Die
  herabgesetzte Beitragsgrundlage darf die jeweils anzuwendende Mindestbeitragsgrundlage nach den §§ 25
  Abs. 4 und 359 Abs. 3a nicht unterschreiten, die hinaufgesetzte Beitragsgrundlage darf die
  Höchstbeitragsgrundlage nach § 48 nicht überschreiten. Der Antrag auf Änderung der vorläufigen
  Beitragsgrundlage kann bis zum Ablauf des jeweiligen Beitragsjahres gestellt werden.“
* **§ 48 GSVG:** „Höchstbeitragsgrundlage für die Beitragsmonate eines Kalenderjahres ist der 35fache Betrag
  der jeweils für dieses Kalenderjahr kundgemachten Höchstbeitragsgrundlage (Anm. 1) gemäß § 108 Abs. 3 des
  Allgemeinen Sozialversicherungsgesetzes.“ Die Anmerkung nennt: „gemäß BGBl. II Nr. 263/2025 für 2026:
  8 085,00 €“.
* **Art. 1 § 3 der Verordnung BGBl. II Nr. 263/2025:** „Für das Kalenderjahr 2026 wurde die
  Höchstbeitragsgrundlage nach § 48 GSVG mit 8 085,00 € ermittelt.“
* **§ 108a Abs 1 ASVG Anm 1 (Aufwertungszahlen):** „gemäß BGBl. II Nr. 407/2023 für 2024: 1,035 gemäß
  BGBl. II Nr. 417/2024 für 2025: 1,063 gemäß BGBl. II Nr. 263/2025 für 2026: 1,073“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "GSVG §25" --gericht Vwgh --text` (221 Treffer, die ersten zehn gesehen):
VwGH 3. 9. 2026, Ra 2025/08/0025 (ECLI:AT:VWGH:2026:RA2025080025.L01), wörtlich: »Mit dem rechtskräftigen Einkommensteuerbescheid steht für die Behörde, die über die Beitragsgrundlage nach § 25 bzw. § 25a GSVG zu entscheiden hat, (nur) bindend fest, dass der Versicherte die in diesem Bescheid ausgewiesenen Einkünfte erzielt hat«. Dasselbe Erkenntnis (Rechtssatz `…L01`): »Einkünfte, die aus einer selbständigen
Erwerbstätigkeit herrühren, welche keine Versicherungspflicht nach dem GSVG begründet, sind somit zur
Bemessung der Beitragsgrundlage nicht heranzuziehen«. Das Modell nimmt die Einkünfte aus der
versicherungspflichtigen Tätigkeit als Eingabewert (`Jahr.einkuenfte`); welche Einkünfte dazugehören, ist
nicht modelliert. Aus VwGH 23. 4. 2026, Ra 2025/08/0015 (ECLI:AT:VWGH:2026:RA2025080015.L01), Stammrechtssatz: »Für die Feststellung der Beitragsgrundlagen nach § 25 GSVG ist eine Bindung an das Einkommensteuerrecht in
der Weise normiert, dass die für die Bemessung der Einkommensteuer maßgeblichen Einkünfte des
Pflichtversicherten heranzuziehen sind.« Aus VwGH 30. 6. 2025, Ra 2022/08/0133
(ECLI:AT:VWGH:2025:RA2022080133.L06), Stammrechtssatz (Abfrage `ris.py judikatur "GSVG §27"`): Dass eine Person nicht während des ganzen Beitragsjahres pflichtversichert ist, sei »zwar nach Maßgabe des § 27 GSVG für ihre Beitragspflicht, nicht aber für die
Ermittlung der bei dieser Beitragsbemessung zu berücksichtigenden Beitragsgrundlage nach § 25 Abs. 1 GSVG von Bedeutung, sofern nur
eine Beitragsgrundlage nach dieser Bestimmung festgestellt werden kann« (Wortlaut „§ 25 Abs 1 GSVG“ im Original ohne Punkt). Das Modell
rechnet die Beitragsgrundlage je Monat der Erwerbstätigkeit (`Jahr.monate`), nicht je Kalendermonat.

## Spannungen

Keine: Wortlaut und gelesene Rechtsprechung stimmen überein (Bindung an den Einkommensteuerbescheid nur für die
Höhe der Einkünfte, nicht für die Frage der Versicherungspflicht).

## Befunde

* **Die Höchstbeitragsgrundlage der Selbständigen ist das 35fache der täglichen (`hbgMonat2026_wert`):**
  8 085 Euro im Monat (2026) gegenüber 6 930 Euro (das 30fache) bei Dienstnehmern (`hbg_hoeher_als_dienstnehmer`).
  Die Mindestbeitragsgrundlage ist der Betrag nach § 5 Abs 2 ASVG, 551,10 Euro im Monat (2026 und 2027,
  `ASVG.Pflichtversicherung.grenze2027_wert`; `mindest_ist_asvg`).
* **Die Beitragsgrundlage liegt immer zwischen Mindest- und Höchstbeitragsgrundlage
  (`endgueltig_zwischen`, `vorlaeufig_zwischen`, `aenderung_zwischen`):** Ein Verlust führt zur
  Mindestbeitragsgrundlage (`verlust_mindest`), hohe Einkünfte werden gedeckelt (`klemme_deckel`).
* **Erst über 6 613,20 Euro Jahreseinkünften besteht Pflichtversicherung als Neuer Selbständiger
  (`jahresgrenze_wert`, `neuer_selbstaendiger_erklaerung`):** Das Zwölffache der Mindestbeitragsgrundlage; wer erklärt, darüber zu liegen, ist
  schon vorher versichert (`neuer_selbstaendiger_erklaerung`). Kammermitglieder sind unabhängig davon
  pflichtversichert (`kammer_immer`).
* **Die vorläufige Beitragsgrundlage 2026 aus den Beitragsgrundlagen 2023 (`vorlaeufig_beispiel`):** Aus
  36 000 Euro in zwölf Monaten (3 000 Euro im Monat) wird mit dem Produkt der Aufwertungszahlen 1,035, 1,063
  und 1,073 (`produkt2026`, 1,180519965) eine monatliche Grundlage von 3 541,56 Euro. Ohne
  Pflichtversicherung im drittvorangegangenen Jahr gilt die Mindestbeitragsgrundlage
  (`vorlaeufig_ohne_vorjahre`).
* **Neuzugangsgrundlage (`neuzugang_nur_erste_zwei_jahre`):** In den ersten zwei Kalenderjahren ohne
  Vorversicherung in den letzten 120 Kalendermonaten gilt die Mindestbeitragsgrundlage als vorläufige und
  endgültige Grundlage in der Krankenversicherung; im dritten Jahr oder mit Vorversicherung nicht. Das Gesetz
  nennt nur die Pflichtversicherung nach § 2 Abs 1 Z 1 bis 3 (Kammermitglieder), nicht die Neuen Selbständigen
  der Z 4; `neuzugang` prüft die Gruppe nicht (Eingabe, siehe die Annahmen).
* **Betriebsgründungsinvestition (`gruendung_erhoeht`):** Auf Antrag steigt die Pensionsversicherungsgrundlage im
  Gründungsjahr und in den zwei folgenden Jahren auf die Höchstbeitragsgrundlage, nie darunter; vom vierten
  Jahr an nicht.
* **Ab 2027 ändert sich die Höchstbeitragsgrundlage über die des ASVG (`hbgMonat2027_mindestens`):** 35mal die
  tägliche (231 Euro mal Aufwertungszahl 2027 plus 5 Euro); bei einer Aufwertungszahl von mindestens 1,000
  sind das mindestens 8 260 Euro. Die Aufwertungszahl 2027 steht am 7. Dezember 2026 in keiner Kundmachung,
  sie ist Parameter.

**Annahmen:** (1) Beträge in Cent, Aufwertungszahlen in Tausendsteln, Einkünfte als ganze Zahl (Verluste
negativ). (2) Der Durchschnitt je Monat der Erwerbstätigkeit (§ 25 Abs 1) wird als Division der Summe
(Einkünfte plus vorgeschriebene Beiträge minus Gewinnabzug) durch die Zahl der Monate auf Cent abgerundet
gerechnet; das Gesetz regelt die Rundung der endgültigen Beitragsgrundlage nicht (Annahme). (3) Die
vorläufige Beitragsgrundlage wird einmal kaufmännisch auf Cent gerundet („Dieser Betrag ist auf Cent zu
runden“, die Art der Rundung steht nicht im Text, Annahme); gerechnet wird mit dem exakten Quotienten aus
Summe und Monaten. (4) Die Höchstbeitragsgrundlage 2027 ist 35mal der gemäß § 108 Abs 3 ASVG ab 1. Jänner 2027
errechneten täglichen (`ASVG.Beitragsgrundlage.hbg2027Euro`), mit Parameter Aufwertungszahl. (5) Ob
Pflichtversicherung nach § 2 Abs 1 Z 1 bis 3 besteht, ist Eingabe (Kammermitgliedschaft); die Ausnahmen des § 4
außer Z 5 sind nicht modelliert; die Neuzugangsgrundlage (§ 25a Abs 4) gilt nur für Z 1 bis 3, `neuzugang` nimmt
die Gruppe nicht entgegen.

## Nicht modelliert

* Die Ausnahmen von der Pflichtversicherung außer § 4 Abs 1 Z 5 (Ruhen, Pächter, Antragsausnahme Z 7 mit
  Umsatzgrenze, Pensionisten, Z 8 bis 11), die Pflichtversicherung nach § 2 Abs 3 und der Eintritt der
  Pflichtversicherung durch nachträgliche Feststellung.
* § 25 Abs 2 Z 3 Voraussetzungen (Zuführung zum Sachanlagevermögen, Antragsfrist), Abs 6a Aufwertung der
  Beiträge nach § 108c ASVG und Antragsfrist, Abs 7 (nicht nachbemessene vorläufige Grundlagen am Stichtag),
  Abs 9 (Grundlage der nach § 3 Abs 2 und 5 Pflichtversicherten), Mindestbeitragsgrundlage bei Pflichtversicherung
  nach mehreren Gesetzen (§ 359 Abs 3a), Einkünfte als Geschäftsführer (Abs 1 Satz 2).
* § 25a Abs 1 Z 2 Satz 3 (wenn der Einkommensteuerbescheid des drittvorangegangenen Jahres noch fehlt, wird das Jahr
  der Beitragsbemessung herangezogen), die Wirkung der Herabsetzung auf Antrag nach den wirtschaftlichen
  Verhältnissen.
* Beiträge und Nachbemessung: `GSVG.Beitrag`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 4, 25, 25a, 47, 48 GSVG, § 108a ASVG, Verordnung BGBl. II Nr. 263/2025 (Mindest- und Höchstbeitragsgrundlage, endgültige und vorläufige Beitragsgrundlage mit Aufwertung, Neuzugangs- und Gründungsgrundlage, Neue Selbständige), VwGH Ra 2025/08/0025, Ra 2025/08/0015 | `hbgMonat2026_wert`, `klemme_zwischen`, `vorlaeufig_beispiel`, `vorlaeufig_zwischen`, `aenderung_zwischen`, `neuer_selbstaendiger_erklaerung`, `gruendung_erhoeht`, `kammer_immer`, `verlust_mindest`

namespace AustrianLawLean.GSVG.Beitragsgrundlage

open AustrianLawLean.ASVG

/-- Die Mindestbeitragsgrundlage je Beitragsmonat 2026 in Cent (§ 25 Abs 4 GSVG: der Betrag nach § 5 Abs 2
    ASVG), 551,10 Euro (nicht aufgewertet, siehe `ASVG.Pflichtversicherung.grenze2026`). -/
def mindest2026 : Nat := Pflichtversicherung.grenze2026

/-- Die Mindestbeitragsgrundlage je Beitragsmonat 2027 in Cent (`ASVG.Pflichtversicherung.grenze2027`). -/
def mindest2027 : Nat := Pflichtversicherung.grenze2027

/-- Die Höchstbeitragsgrundlage je Beitragsmonat in Cent (§ 48 GSVG): das 35fache der kundgemachten täglichen
    Höchstbeitragsgrundlage nach § 108 Abs 3 ASVG (`hbgTag` in Cent). -/
def hbgMonat (hbgTag : Nat) : Nat := 35 * hbgTag

/-- Die Höchstbeitragsgrundlage 2026 je Beitragsmonat in Cent: das 35fache von 231,00 Euro. -/
def hbgMonat2026 : Nat := hbgMonat ASVG.Beitragsgrundlage.hbgTag2026

/-- Die Höchstbeitragsgrundlage 2027 je Beitragsmonat in Cent: das 35fache der täglichen nach § 108 Abs 3
    ASVG ab 1. Jänner 2027 (`az`: Aufwertungszahl 2027 in Tausendsteln, Parameter; kundgemacht seit BGBl. II Nr. 386/2026:
    1,046, Höchstbeitragsgrundlage 8 645 Euro). -/
def hbgMonat2027 (az : Nat) : Nat := hbgMonat (100 * ASVG.Beitragsgrundlage.hbg2027Euro az)

/-- Klemmt einen Monatsbetrag in Cent zwischen Mindest- und Höchstbeitragsgrundlage (§ 25 Abs 4 und 5
    GSVG): nicht unter `mind`, nicht über `hoechst`. -/
def klemme (mind hoechst : Nat) (x : Int) : Nat := (max (mind : Int) (min x (hoechst : Int))).toNat

/-- Die Daten eines Beitragsjahres für die endgültige Beitragsgrundlage (§ 25 Abs 1 bis 3 GSVG). -/
structure Jahr where
  /-- Einkünfte im Sinne des EStG 1988 aus allen die Pflichtversicherung begründenden Erwerbstätigkeiten
      (Summe nach Abs 3), in Cent; ein Verlust ist negativ. -/
  einkuenfte : Int
  /-- Monate der Erwerbstätigkeit (Beitragsmonate) im Kalenderjahr. -/
  monate : Nat
  /-- Summe der im Beitragsjahr vorgeschriebenen Beiträge zur Kranken-, Arbeitslosen- und
      Pensionsversicherung, soweit Betriebsausgabe (Abs 2 Z 2), in Cent. -/
  beitraege : Nat
  /-- Auf Antrag abzuziehende Sanierungs- und Veräußerungsgewinne (Abs 2 Z 3), in Cent. -/
  gewinnAbzug : Nat := 0
  deriving DecidableEq, Repr

/-- Die endgültige monatliche Beitragsgrundlage (§ 25 Abs 2, 4 und 5 GSVG): Einkünfte zuzüglich der
    vorgeschriebenen Beiträge, abzüglich des beantragten Gewinnabzugs, je Monat der Erwerbstätigkeit
    (abgerundet auf Cent, Annahme), mindestens `mind`, höchstens `hoechst`. -/
def endgueltig (mind hoechst : Nat) (j : Jahr) : Nat :=
  klemme mind hoechst ((j.einkuenfte + j.beitraege - j.gewinnAbzug) / (j.monate : Int))

/-- Die festgestellten Beitragsgrundlagen des drittvorangegangenen Kalenderjahres (§ 25a Abs 1 Z 2): Summe
    der Beitragsgrundlagen nach § 25 Abs 2 in Cent und Zahl der Beitragsmonate. -/
structure Drittvorjahr where
  /-- Summe der festgestellten Beitragsgrundlagen des Jahres, in Cent. -/
  summe : Nat
  /-- Beitragsmonate der Pflichtversicherung in diesem Jahr. -/
  monate : Nat
  deriving DecidableEq, Repr

/-- Das Produkt dreier Aufwertungszahlen (Tausendstel) in Milliardstel: Kalenderjahr des Beitragsmonats und
    die beiden vorangegangenen (§ 25a Abs 1 Z 2). -/
def produkt (a1 a2 a3 : Nat) : Nat := a1 * a2 * a3

/-- Das Produkt der Aufwertungszahlen für 2026 (2024: 1,035; 2025: 1,063; 2026: 1,073), in Milliardsteln. -/
def produkt2026 : Nat := produkt 1035 1063 1073

/-- Kaufmännisch gerundeter Quotient `z / n` für `n > 0`. -/
def rund (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-- Die vorläufige monatliche Beitragsgrundlage (§ 25a Abs 1 GSVG): ohne Pflichtversicherung im
    drittvorangegangenen Kalenderjahr (`none`) die Mindestbeitragsgrundlage (Z 1); sonst die Summe der
    Beitragsgrundlagen geteilt durch die Beitragsmonate mal Produkt der Aufwertungszahlen (`p`, in
    Milliardsteln), auf Cent gerundet und zwischen Mindest- und Höchstbeitragsgrundlage (Z 2, letzter Satz). -/
def vorlaeufig (mind hoechst : Nat) (v : Option Drittvorjahr) (p : Nat) : Nat :=
  match v with
  | none => mind
  | some d =>
    if d.monate = 0 then mind
    else min hoechst (max mind (rund (d.summe * p) (d.monate * 1000000000)))

/-- Antrag auf Änderung der vorläufigen Beitragsgrundlage (§ 25a Abs 5): die beantragte Grundlage in Cent,
    nicht unter der Mindest-, nicht über der Höchstbeitragsgrundlage. Ob die Herabsetzung nach den
    wirtschaftlichen Verhältnissen gerechtfertigt ist, ist nicht modelliert. -/
def aenderung (mind hoechst antrag : Nat) : Nat := min hoechst (max mind antrag)

/-- Neuzugangsgrundlage in der Krankenversicherung (§ 25a Abs 4): `jahrNr` ist die Nummer des Kalenderjahres
    der Pflichtversicherung (1 für das Jahr des Beginns), `vorversichert`: in den letzten 120 Kalendermonaten
    vor Beginn bestand Kranken- oder Pensionsversicherung nach dem GSVG. Das Gesetz gilt nur für die
    Pflichtversicherung nach § 2 Abs 1 Z 1 bis 3; die Gruppe ist nicht Parameter, der Aufrufer darf `neuzugang` nur
    dafür verwenden (Annahme). -/
def neuzugang (jahrNr : Nat) (vorversichert : Bool) : Bool := decide (jahrNr ≤ 2) && !vorversichert

/-- Pensionsversicherungsgrundlage bei Betriebsgründungsinvestition (§ 25 Abs 6a): Auf Antrag im Kalenderjahr
    des Eintritts (`jahrNr = 1`) und den zwei folgenden die Höchstbeitragsgrundlage, sonst `bgl`. -/
def gruendung (antrag : Bool) (jahrNr hoechst bgl : Nat) : Nat :=
  if antrag && decide (1 ≤ jahrNr) && decide (jahrNr ≤ 3) then hoechst else bgl

/-- Wer gehört zur Pflichtversicherung: Mitglied der Kammern der gewerblichen Wirtschaft (§ 2 Abs 1 Z 1 bis 3)
    oder Neuer Selbständiger (Z 4). -/
inductive Gruppe where
  /-- § 2 Abs 1 Z 1 bis 3. -/
  | kammer
  /-- § 2 Abs 1 Z 4. -/
  | neuSelbstaendig
  deriving DecidableEq, Repr

/-- Die Versicherungsgrenze je Kalenderjahr in Cent (§ 4 Abs 1 Z 5): das Zwölffache der
    Mindestbeitragsgrundlage. -/
def jahresgrenze (mind : Nat) : Nat := 12 * mind

/-- Pflichtversicherung in der Krankenversicherung nach § 2 Abs 1 und § 4 Abs 1 Z 5 GSVG (Ausnahmen sonst nicht
    modelliert): Kammermitglieder immer; Neue Selbständige, wenn die Jahreseinkünfte (Cent) die
    Versicherungsgrenze übersteigen oder sie erklärt haben, dass sie sie übersteigen werden. -/
def pflichtversichert (g : Gruppe) (mind : Nat) (einkuenfteJahr : Int) (erklaert : Bool) : Bool :=
  match g with
  | .kammer => true
  | .neuSelbstaendig => erklaert || decide ((jahresgrenze mind : Int) < einkuenfteJahr)

/-- Pflichtversicherung in der Pensionsversicherung nur ab dem vollendeten 15. Lebensjahr (§ 2 Abs 2). -/
def pvPflicht (alter : Nat) : Bool := decide (15 ≤ alter)

/-- Befund: Die Mindestbeitragsgrundlage ist der Betrag nach § 5 Abs 2 ASVG: 551,10 Euro in beiden Jahren. -/
theorem mindest_ist_asvg : mindest2026 = 55110 ∧ mindest2027 = 55110 ∧ mindest2027 = mindest2026 := by
  decide

/-- Befund: Die Höchstbeitragsgrundlage 2026 je Beitragsmonat beträgt 8 085,00 Euro (Art. 1 § 3 der
    Verordnung BGBl. II Nr. 263/2025). -/
theorem hbgMonat2026_wert : hbgMonat2026 = 808500 := by
  decide

/-- Befund: Die Höchstbeitragsgrundlage der Selbständigen (35fach) liegt über der der Dienstnehmer (30fach, 6 930
    Euro im Monat): 1 155 Euro mehr. -/
theorem hbg_hoeher_als_dienstnehmer :
    30 * ASVG.Beitragsgrundlage.hbgTag2026 < hbgMonat2026 ∧ hbgMonat2026 - 30 * ASVG.Beitragsgrundlage.hbgTag2026 = 115500 := by
  decide

/-- Befund: Bei einer Aufwertungszahl 2027 von mindestens 1,000 beträgt die Höchstbeitragsgrundlage 2027 je
    Beitragsmonat mindestens 8 260 Euro (35 mal 236 Euro), und sie sinkt nie, wenn die Aufwertungszahl steigt. -/
theorem hbgMonat2027_mindestens (az az' : Nat) (h : 1000 ≤ az) (h' : az ≤ az') :
    826000 ≤ hbgMonat2027 az ∧ hbgMonat2027 az ≤ hbgMonat2027 az' := by
  simp only [hbgMonat2027, hbgMonat, ASVG.Beitragsgrundlage.hbg2027Euro]
  omega

/-- Befund: Die geklemmte Grundlage liegt zwischen Mindest- und Höchstbeitragsgrundlage (wenn `mind ≤ hoechst`). -/
theorem klemme_zwischen (mind hoechst : Nat) (x : Int) (h : mind ≤ hoechst) :
    mind ≤ klemme mind hoechst x ∧ klemme mind hoechst x ≤ hoechst := by
  simp only [klemme]
  omega

/-- Befund: Wer höchstens die Mindestbeitragsgrundlage hat (auch ein Verlust), zahlt auf der
    Mindestbeitragsgrundlage. -/
theorem klemme_boden (mind hoechst : Nat) (x : Int) (h : x ≤ mind) :
    klemme mind hoechst x = mind := by
  simp only [klemme]
  omega

/-- Befund: Wer mindestens die Höchstbeitragsgrundlage hat, zahlt auf der Höchstbeitragsgrundlage. -/
theorem klemme_deckel (mind hoechst : Nat) (x : Int) (h : hoechst ≤ x) (h' : mind ≤ hoechst) :
    klemme mind hoechst x = hoechst := by
  simp only [klemme]
  omega

/-- Befund: Die geklemmte Grundlage steigt nie, wenn der Betrag sinkt (Monotonie). -/
theorem klemme_monoton (mind hoechst : Nat) (x y : Int) (h : x ≤ y) :
    klemme mind hoechst x ≤ klemme mind hoechst y := by
  simp only [klemme]
  omega

/-- Befund: Die endgültige Beitragsgrundlage liegt zwischen Mindest- und Höchstbeitragsgrundlage. -/
theorem endgueltig_zwischen (mind hoechst : Nat) (j : Jahr) (h : mind ≤ hoechst) :
    mind ≤ endgueltig mind hoechst j ∧ endgueltig mind hoechst j ≤ hoechst :=
  klemme_zwischen mind hoechst _ h

/-- Befund: Ein Verlust im Beitragsjahr (ohne vorgeschriebene Beiträge) führt zur Mindestbeitragsgrundlage:
    bei 20 000 Euro Verlust in zwölf Monaten gilt 2026 der Betrag von 551,10 Euro. -/
theorem verlust_mindest :
    endgueltig mindest2026 hbgMonat2026 { einkuenfte := -2000000, monate := 12, beitraege := 0 } = 55110 := by
  decide

/-- Befund: Die vorläufige Beitragsgrundlage liegt zwischen Mindest- und Höchstbeitragsgrundlage. -/
theorem vorlaeufig_zwischen (mind hoechst : Nat) (v : Option Drittvorjahr) (p : Nat) (h : mind ≤ hoechst) :
    mind ≤ vorlaeufig mind hoechst v p ∧ vorlaeufig mind hoechst v p ≤ hoechst := by
  unfold vorlaeufig
  split
  · omega
  · split <;> omega

/-- Befund: Die auf Antrag geänderte vorläufige Beitragsgrundlage liegt zwischen Mindest- und
    Höchstbeitragsgrundlage. -/
theorem aenderung_zwischen (mind hoechst antrag : Nat) (h : mind ≤ hoechst) :
    mind ≤ aenderung mind hoechst antrag ∧ aenderung mind hoechst antrag ≤ hoechst := by
  simp only [aenderung]
  omega

/-- Befund: Ohne Pflichtversicherung im drittvorangegangenen Kalenderjahr gilt die Mindestbeitragsgrundlage. -/
theorem vorlaeufig_ohne_vorjahre (mind hoechst p : Nat) : vorlaeufig mind hoechst none p = mind := by
  rfl

/-- Befund: Das Produkt der Aufwertungszahlen 2024, 2025 und 2026 ist 1,180519965 (in Milliardsteln). -/
theorem produkt2026_wert : produkt2026 = 1180519965 := by
  decide

/-- Befund: Aus 36 000 Euro Beitragsgrundlagen in zwölf Monaten 2023 (3 000 Euro im Monat) wird die
    vorläufige Beitragsgrundlage 2026 von 3 541,56 Euro im Monat (3 000 Euro mal 1,180519965, auf Cent
    gerundet). -/
theorem vorlaeufig_beispiel :
    vorlaeufig mindest2026 hbgMonat2026 (some ⟨3600000, 12⟩) produkt2026 = 354156 := by
  decide

/-- Befund: Die Neuzugangsgrundlage gilt nur in den ersten zwei Kalenderjahren und nur ohne Versicherung in den
    letzten 120 Kalendermonaten. -/
theorem neuzugang_nur_erste_zwei_jahre :
    neuzugang 1 false = true ∧ neuzugang 2 false = true ∧ neuzugang 3 false = false ∧
    neuzugang 1 true = false := by
  decide

/-- Befund: Mit Antrag steigt die Pensionsversicherungsgrundlage im Gründungsjahr und in den zwei folgenden
    Jahren auf die Höchstbeitragsgrundlage (nie darunter, wenn die Grundlage nicht höher war), vom vierten Jahr an
    nicht. -/
theorem gruendung_erhoeht (jahrNr hoechst bgl : Nat) (h : bgl ≤ hoechst) :
    bgl ≤ gruendung true jahrNr hoechst bgl ∧ gruendung false jahrNr hoechst bgl = bgl ∧
    (4 ≤ jahrNr → gruendung true jahrNr hoechst bgl = bgl) := by
  unfold gruendung
  refine ⟨?_, ?_, ?_⟩
  · split <;> simp_all
  · simp
  · intro h4
    have : ¬ (jahrNr ≤ 3) := by omega
    simp [this]

/-- Befund: Die Versicherungsgrenze für Neue Selbständige beträgt 6 613,20 Euro im Jahr (das Zwölffache von
    551,10 Euro) in 2026 und 2027. -/
theorem jahresgrenze_wert : jahresgrenze mindest2026 = 661320 ∧ jahresgrenze mindest2027 = 661320 := by
  decide

/-- Befund: Ein Neuer Selbständiger mit genau 6 613,20 Euro Jahreseinkünften ist nicht pflichtversichert, mit
    einem Cent mehr schon; mit Erklärung ist er auch darunter pflichtversichert. -/
theorem neuer_selbstaendiger_erklaerung :
    pflichtversichert .neuSelbstaendig mindest2026 661320 false = false ∧
    pflichtversichert .neuSelbstaendig mindest2026 661321 false = true ∧
    pflichtversichert .neuSelbstaendig mindest2026 100000 true = true := by
  decide

/-- Befund: Kammermitglieder (§ 2 Abs 1 Z 1 bis 3) sind unabhängig von den Einkünften pflichtversichert (die
    Ausnahmen des § 4 Abs 1 Z 5 betreffen nur die Neuen Selbständigen). -/
theorem kammer_immer (mind : Nat) (e : Int) (erklaert : Bool) :
    pflichtversichert .kammer mind e erklaert = true := by
  rfl

/-- Befund: Pensionsversicherung besteht erst ab 15 Jahren. -/
theorem pv_ab_15 : pvPflicht 14 = false ∧ pvPflicht 15 = true := by
  decide

/-- Beispiel (Nicht-Leerheit): Ein Neuer Selbständiger mit 60 000 Euro Jahreseinkünften, zwölf Monaten und
    10 000 Euro vorgeschriebenen Beiträgen: monatlich (6 000 000 + 1 000 000) / 12 = 583 333 Cent
    (5 833,33 Euro, abgerundet), also zwischen Mindest- und Höchstgrundlage. Ab 120 000 Euro im Jahr wird
    bei 8 085 Euro gedeckelt. -/
example :
    endgueltig mindest2026 hbgMonat2026 { einkuenfte := 6000000, monate := 12, beitraege := 1000000 } = 583333 ∧
    endgueltig mindest2026 hbgMonat2026 { einkuenfte := 12000000, monate := 12, beitraege := 0 } = 808500 := by
  decide

end AustrianLawLean.GSVG.Beitragsgrundlage
