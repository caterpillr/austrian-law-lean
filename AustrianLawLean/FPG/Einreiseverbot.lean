import AustrianLawLean.AVG.Fristen

/-!
# Einreiseverbot: Dauer, Beginn und Verkürzung (§ 53, § 60 FPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Fremdenpolizeigesetz 2005 (FPG) § 53 (`NOR40278244`) und § 60 (`NOR40278249`). Eine Abfrage mit `--datum 2030-01-01` liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.
Die geltenden Fassungen stammen aus dem Asyl- und Migrationspakt-Anpassungsgesetz (BGBl. I Nr. 39/2026, in Kraft seit 12. Juni 2026); für den Stichtag gibt es nur diese Fassung.

Zitate (gekürzt):
* **§ 53 Abs 1 FPG:** „Auf Grund oder in Verbindung mit einer Rückkehrentscheidung kann vom Bundesamt mit Bescheid ein Einreiseverbot erlassen werden. Das Einreiseverbot ist die Anweisung an den Drittstaatsangehörigen, für einen festgelegten Zeitraum nicht in das Hoheitsgebiet der Mitgliedstaaten einzureisen und sich dort nicht aufzuhalten.“
* **§ 53 Abs 2 FPG:** „Ein Einreiseverbot gemäß Abs. 1 ist, vorbehaltlich des Abs. 3, für die Dauer von höchstens fünf Jahren zu erlassen. Bei der Bemessung der Dauer des Einreiseverbots hat das Bundesamt das bisherige Verhalten des Drittstaatsangehörigen mit einzubeziehen und zu berücksichtigen, inwieweit der Aufenthalt des Drittstaatsangehörigen die öffentliche Ordnung oder
  Sicherheit gefährdet oder anderen in Art. 8 Abs. 2 EMRK genannten öffentlichen Interessen zuwiderläuft. Dies ist insbesondere dann anzunehmen, wenn der Drittstaatsangehörige 1. […] 2. wegen einer Verwaltungsübertretung mit einer Geldstrafe von mindestens 1 000 Euro oder primären Freiheitsstrafe rechtskräftig bestraft wurde; 3. […]“
* **§ 53 Abs 3 FPG:** „Ein Einreiseverbot gemäß Abs. 1 ist für die Dauer von höchstens zehn Jahren, in den Fällen der Z 5 bis 9 auch unbefristet zu erlassen, wenn bestimmte Tatsachen die Annahme rechtfertigen, dass der Aufenthalt des Drittstaatsangehörigen eine schwerwiegende Gefahr für die öffentliche Ordnung oder Sicherheit darstellt. Als bestimmte Tatsache, die bei der Bemessung der Dauer des Einreiseverbotes
  neben den anderen in Art. 8 Abs. 2 EMRK genannten öffentlichen Interessen relevant ist, hat insbesondere zu gelten, wenn 1. ein Drittstaatsangehöriger von einem Gericht zu einer unbedingten Freiheitsstrafe von mindestens drei Monaten, zu einer bedingt oder teilbedingt nachgesehenen Freiheitsstrafe von mindestens sechs Monaten oder mindestens einmal wegen auf der gleichen schädlichen Neigung
  beruhenden strafbaren Handlungen rechtskräftig verurteilt worden ist; 2. ein Drittstaatsangehöriger von einem Gericht wegen einer innerhalb von drei Monaten nach der Einreise begangenen Vorsatztat rechtskräftig verurteilt worden ist; […] 5. ein Drittstaatsangehöriger von einem Gericht zu einer unbedingten Freiheitsstrafe von mehr als drei Jahren rechtskräftig verurteilt worden ist; 6. […] 9. […]“
* **§ 53 Abs 4 FPG:** „Gegen einen Drittstaatsangehörigen ist ein Einreiseverbot zu erlassen, wenn 1. ihm eine Frist für die freiwillige Ausreise gemäß § 55 Abs. 4 nicht eingeräumt oder deren Einräumung gemäß § 55 Abs. 5 widerrufen wurde oder 2. er seiner Ausreiseverpflichtung nicht freiwillig und fristgerecht nachkommt. Ein Einreiseverbot gemäß dem ersten Satz ist für die Dauer von höchstens drei Jahren zu erlassen, es sei denn, es liegen in den Fällen der Z 1 Tatsachen gemäß Abs. 2 oder 3 vor; diesfalls ist die Dauer gemäß Abs. 2 oder gegebenenfalls gemäß Abs. 3 zu bemessen.“
* **§ 53 Abs 5 FPG:** „Die Frist des Einreiseverbotes beginnt mit Ablauf des Tages der Ausreise des Drittstaatsangehörigen.“
* **§ 53 Abs 6 FPG:** „Eine gemäß Abs. 3 maßgebliche Verurteilung liegt nicht vor, wenn sie bereits getilgt ist. § 73 StGB gilt.“
* **§ 53 Abs 7 FPG:** „Einer Verurteilung nach Abs. 3 Z 1, 2 und 5 ist eine von einem Gericht veranlasste Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher gleichzuhalten, wenn die Tat unter Einfluss eines die Zurechnungsfähigkeit ausschließenden Zustandes begangen wurde, der auf einer geistigen oder seelischen Abartigkeit von höherem Grad beruht.“
* **§ 60 Abs 1 FPG:** „Das Bundesamt kann ein Einreiseverbot gemäß § 53 Abs. 2 auf Antrag des Drittstaatsangehörigen unter Berücksichtigung der für die Erlassung der seinerzeitigen Rückkehrentscheidung oder des seinerzeitigen Einreiseverbotes maßgeblichen Umstände verkürzen oder aufheben, wenn der Drittstaatsangehörige das Gebiet der Mitgliedstaaten fristgerecht verlassen hat.“
* **§ 60 Abs 2 FPG:** „Das Bundesamt kann ein Einreiseverbot gemäß § 53 Abs. 3 Z 1 bis 4 auf Antrag des Drittstaatsangehörigen […] verkürzen, wenn der Drittstaatsangehörige das Gebiet der Mitgliedstaaten fristgerecht verlassen hat und seither einen Zeitraum von mehr als die Hälfte des seinerzeitigen Einreiseverbotes im Ausland verbracht hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FPG 2005 §53" --gericht Vwgh --text` (die ersten zehn Rechtssätze).
* **VwGH Ra 2024/21/0236 (ECLI:AT:VWGH:2026:RA2024210236.L01, Stammrechtssatz):** „In Bezug auf die für ein Einreiseverbot zu treffende Gefährdungsprognose ist das Gesamtverhalten des Fremden in Betracht zu ziehen und auf Grund konkreter Feststellungen eine Beurteilung dahin vorzunehmen, ob und im Hinblick auf welche Umstände die jeweils anzuwendende Gefährdungsannahme […] gerechtfertigt ist“.
  Das Modell: Die Prognose ist Parameter (`schwerwiegendeGefahr`, `gefaehrdung`); die Ziffern des Gesetzes sind nur Indizien.
* **VwGH Ra 2024/21/0236 (ECLI:AT:VWGH:2026:RA2024210236.L02):** „Die Einbeziehung eines Verhaltens in die Gefährdungsprognose setzt weder eine gerichtliche oder verwaltungsgerichtliche Bestrafung noch eine Anklageerhebung voraus“.
* **VwGH Ra 2026/21/0123 (ECLI:AT:VWGH:2026:RA2026210123.L01, Stammrechtssatz):** „Das Fehlverhalten eines Fremden und die daraus abzuleitende Gefährlichkeit ist ausschließlich aus dem Blickwinkel des Fremdenrechts, also unabhängig von gerichtlichen Erwägungen über bedingte Strafnachsichten oder eine bedingte Entlassung aus dem Strafvollzug, zu beurteilen“.
* **VwGH Ra 2025/17/0075 (ECLI:AT:VWGH:2026:RA2025170075.L04, Stammrechtssatz):** „Wird eine Rückkehrentscheidung gegenstandslos, so erfasst das auch die damit im Zusammenhang stehenden Aussprüche. Das gilt auch für das an die Rückkehrentscheidung anknüpfende Einreiseverbot“. Das Modell trägt das als `einreiseverbotWirksam` ein.
* **VwGH Ra 2024/21/0191 (ECLI:AT:VWGH:2026:RA2024210191.L03, Stammrechtssatz):** „Reist der Drittstaatsangehörige nicht fristgerecht aus, ist eine auf Antrag gemäß § 60 Abs. 1 oder Abs. 2 FPG 2005 vorzunehmende Aufhebung oder Verkürzung eines Einreiseverbotes schon deshalb nicht vorzunehmen.“
* **VwGH Ra 2024/22/0050 (ECLI:AT:VWGH:2026:RA2024220050.L02, 16. 11. 2026, Stammrechtssatz):** „Die Tatbestände des § 53 Abs. 3 FPG, die per se nur das Vorliegen eines geringeren Gefährdungsmaßstabs (‚schwerwiegende Gefahr für die öffentliche Ordnung und Sicherheit‘) annehmen lassen, können auch eine Gefährdung im Sinn des § 52 Abs. 5 FPG indizieren. Es ist aber in jedem Einzelfall zu prüfen, ob tatsächlich eine ‚gegenwärtige, hinreichend schwere Gefahr für die öffentliche Ordnung oder Sicherheit‘ vorliegt“.
  Das Modell: Die Ziffern des Abs 3 sind Indizien (`abs3Indiz`), die Gefahr ist Parameter (`schwerwiegendeGefahr`). Der Maßstab des § 52 Abs 5 FPG (Rückkehrentscheidung gegen Daueraufenthaltsberechtigte, `FPG.Rueckkehr`) ist ein anderer, höherer; die beiden Wahrheitswerte sind nicht ineinander umrechenbar, die Ziffern führen nicht von selbst zur Gefahr nach § 52 Abs 5.

## Modellannahmen (Lesart)

* **Gefahr und Gefährdung sind Parameter, die Ziffern Indizien.** Abs 2 Satz 3 („insbesondere dann anzunehmen“) macht die Ziffern 1 bis 8 zu einer hinreichenden Annahme der Gefährdung; Abs 3 Satz 2 spricht nur von „relevant“ und „insbesondere zu gelten“ bei der Bemessung. Das Modell nimmt deshalb für Abs 2 die Ziffern als hinreichend (`gefaehrdungAbs2`), für Abs 3 die Gefahr (`schwerwiegendeGefahr`) als Parameter und die
  Ziffern nur als Indiz (`abs3Indiz`); nur die Ziffern 5 bis 9 eröffnen den unbefristeten Zeitraum (`unbefristetMoeglich`).
* **Das Höchstmaß ist das größte der anwendbaren Grundlagen.** Abs 2 (fünf Jahre), Abs 3 (zehn Jahre oder unbefristet), Abs 4 (drei Jahre) gelten je für sich; das Modell nimmt das Maximum (`hoechstdauer`) und die Pflicht (`muss`) nur bei Abs 4, sonst die Möglichkeit (`kann`, Abs 1 „kann“). Dass Abs 4 Satz 2 nur für die Z 1 Tatsachen der Abs 2 und 3 für die Dauer maßgeblich macht, ändert am Maximum nichts: Liegen Tatsachen des Abs 2 oder 3 vor,
  ist die Grundlage des Abs 2 oder 3 ohnehin gegeben (Lesart). Treffen Abs 4 und Abs 2 oder 3 zusammen (etwa nicht fristgerechte Ausreise und eine Geldstrafe über 1 000 Euro), liefert das Modell `muss (jahre 5)`: Die Pflicht stammt aus Abs 4 und gilt nach dem Wortlaut nur für das Verbot dem Grunde nach; die fünf Jahre sind die Grenze der weitesten Grundlage (Abs 2), die „kann“-Bestimmung. Eine Pflicht zu mehr als drei Jahren liest das Modell nicht hinein, ist aber in `muss h` nicht getrennt ausgewiesen (Lesart, Issue-Kandidat).
* **Strafdauer ohne Umrechnung.** Freiheitsstrafen vergleicht das Modell in Monaten und Tagen lexikographisch (`Strafdauer`): „mindestens drei Monate“ heißt `⟨3, 0⟩ ≤ dauer`, „mehr als drei Jahre“ heißt `⟨36, 0⟩ < dauer`. Eine Umrechnung von Monaten in Tage gibt es nicht; das Aufrufende gibt die Dauer normalisiert an (Tage unter 30): `⟨2, 40⟩` hielte das Modell für kürzer als `⟨3, 0⟩`.
* **Drei Monate nach der Einreise (Abs 3 Z 2)** rechnet das Modell mit `Grundlagen.Datum.plusMonate` ab dem Einreisetag (Klemmregel), der Tag des Endes zählt noch (Lesart).
* **Beginn und Ende (Abs 5).** „Beginnt mit Ablauf des Tages der Ausreise“ heißt: Der Ausreisetag selbst zählt nicht, der erste Tag des Verbots ist der Tag danach. Das Ende nach `n` Jahren ist der Tag, der durch Zahl dem Ausreisetag entspricht (Klemmregel am 29. Februar), und der erste Tag ohne Verbot ist der Tag danach; eine Verschiebung auf einen Werktag nimmt das Modell nicht vor (Lesart).
* **Verkürzung (§ 60).** Abs 1 nennt nur Einreiseverbote nach § 53 Abs 2, Abs 2 nur solche nach § 53 Abs 3 Z 1 bis 4 (und nur verkürzen, nicht aufheben); für Einreiseverbote nach § 53 Abs 3 Z 5 bis 9 und nach § 53 Abs 4 sieht § 60 keine Verkürzung vor. „Mehr als die Hälfte“ wird ohne Division geprüft: `2 · Auslandstage > Gesamttage`.
  Die Voraussetzung „fristgerecht“ ist Parameter (siehe `FPG.Ausreisefrist`).

## Befunde

* **Das Einreiseverbot kann nie länger als zehn Jahre befristet sein, und unbefristet nur in Z 5 bis 9 (`ohne_gefahr_hoechstens_fuenf`, `zehn_jahre_ohne_z5bis9`).** Ohne die Annahme einer schwerwiegenden Gefahr (Abs 3) sind es höchstens fünf Jahre (Abs 2) oder, nur wegen Verletzung der Ausreisepflicht, höchstens drei Jahre (Abs 4; `nur_abs4_drei_jahre`).
* **Fremdenrechtliche Mindeststrafen (`unbedingt_drei_monate`, `bedingt_sechs_monate`, `getilgt_zaehlt_nicht`):** Eine unbedingte Freiheitsstrafe von drei Monaten genügt für Abs 3 Z 1, eine bedingte erst ab sechs Monaten; eine getilgte Verurteilung zählt nicht (Abs 6).
* **Drei Jahre und ein Tag (`ueber_drei_jahre_erst_mit_tag`):** Z 5 verlangt „mehr als drei Jahre“; 36 Monate genügen nicht, 36 Monate und ein Tag schon.
* **Die Geldstrafe von 1 000 Euro (`geldstrafe_grenze`):** 100 000 Cent genügen für Abs 2 Z 2, 99 999 Cent nicht.
* **Ende des Verbots (`ende_nach_einem_jahr`, `ende_klemmt_am_29_februar`):** Wer am 31. Jänner ausreist, für den endet ein einjähriges Verbot am 31. Jänner des Folgejahres; wer am 29. Februar 2028 ausreist, für den am 28. Februar 2029.
* **Verkürzung (`z5bis9_nie_verkuerzbar`, `abs4_nie_verkuerzbar`, `halbe_zeit_nicht_genug`):** Die Hälfte der Zeit genügt nicht, sie muss überschritten sein; Einreiseverbote nach Abs 3 Z 5 bis 9 und Abs 4 sind nach dem Wortlaut des § 60 nicht verkürzbar.
* **Gegenstandslose Rückkehrentscheidung (`gegenstandslos_beendet_verbot`):** mit der Rückkehrentscheidung wird auch das Einreiseverbot gegenstandslos.

## Nicht modelliert

* Der Katalog des Abs 2 Z 1 und Z 3 bis 8 (Verwaltungsübertretungen, Scheinehe, Scheinadoption: `abs2Sonstige`), der Katalog des Abs 3 Z 3, 4, 6 bis 9 im Einzelnen, die Gesamtbewertung bei der Bemessung der Dauer (Art 8 Abs 2 EMRK, Verhalten im Verfahren), die Tilgung nach § 73 StGB im Einzelnen (das Aufrufende gibt `getilgt` an), der Antrag nach § 60 (Verfahren), die Aufhebung nach § 60 Abs 1 im Einzelnen,
  die Wirkung des Verbots (Einreise- und Aufenthaltsverbot, § 53 Abs 1 Satz 2), die Erlassung ohne neue Rückkehrentscheidung (Abs 1 Satz 3), das Konsultationsverfahren.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FPG.Einreiseverbot

open AustrianLawLean.AVG.Fristen

/-- Dauer einer Freiheitsstrafe in Monaten und Tagen (ohne Umrechnung). -/
structure Strafdauer where
  monate : Nat
  tage : Nat
  deriving DecidableEq, Repr

/-- `a ≤ b`: lexikographisch (zuerst Monate, dann Tage). -/
def Strafdauer.le (a b : Strafdauer) : Bool := decide (a.monate < b.monate ∨ (a.monate = b.monate ∧ a.tage ≤ b.tage))

/-- `a < b`: lexikographisch. -/
def Strafdauer.lt (a b : Strafdauer) : Bool := decide (a.monate < b.monate ∨ (a.monate = b.monate ∧ a.tage < b.tage))

/-- Art des Strafausspruchs. -/
inductive Art where
  | unbedingt
  | bedingt
  | teilbedingt
  deriving DecidableEq, Repr

/-- Eine gerichtliche Verurteilung im Sinn des Abs 3. -/
structure Verurteilung where
  art : Art
  dauer : Strafdauer
  /-- Abs 6: schon getilgt (§ 73 StGB). -/
  getilgt : Bool
  /-- Abs 3 Z 1: mindestens einmal wegen auf der gleichen schädlichen Neigung beruhender strafbarer Handlungen verurteilt. -/
  gleicheSchaedlicheNeigung : Bool
  /-- Abs 7: Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher (Tat im Zustand der Zurechnungsunfähigkeit), gleichgehalten. -/
  unterbringung : Bool
  deriving DecidableEq, Repr

/-- Abs 3 Z 1 (mit Abs 6 und 7): unbedingt mindestens drei Monate, bedingt oder teilbedingt mindestens sechs Monate, oder gleiche schädliche Neigung. -/
def abs3Z1 (v : Verurteilung) : Bool :=
  !v.getilgt && (v.unterbringung || v.gleicheSchaedlicheNeigung
    || (v.art = .unbedingt && Strafdauer.le ⟨3, 0⟩ v.dauer)
    || (v.art ≠ .unbedingt && Strafdauer.le ⟨6, 0⟩ v.dauer))

/-- Abs 3 Z 5 (mit Abs 6 und 7): unbedingte Freiheitsstrafe von mehr als drei Jahren. -/
def abs3Z5 (v : Verurteilung) : Bool :=
  !v.getilgt && (v.unterbringung || (v.art = .unbedingt && Strafdauer.lt ⟨36, 0⟩ v.dauer))

/-- Abs 3 Z 2 (mit Abs 6 und 7): Vorsatztat innerhalb von drei Monaten nach der Einreise (Das Datum der Tat nicht nach dem Ende der Dreimonatsfrist), rechtskräftig verurteilt. -/
def abs3Z2 (einreise tat : Datum) (vorsatzVerurteilt getilgt unterbringung : Bool) : Bool :=
  !getilgt && (unterbringung || (vorsatzVerurteilt && Grundlagen.Datum.le tat (plusMonate einreise 3)))

/-- Abs 2 Z 2: Geldstrafe von mindestens 1 000 Euro (100 000 Cent) oder primäre Freiheitsstrafe. -/
def abs2Z2 (geldstrafeCent : Nat) (primaereFreiheitsstrafe : Bool) : Bool :=
  decide (100000 ≤ geldstrafeCent) || primaereFreiheitsstrafe

/-- Der Sachverhalt für das Höchstmaß. -/
structure Sachverhalt where
  /-- Abs 2 Satz 2: Der Aufenthalt gefährdet die öffentliche Ordnung oder Sicherheit oder läuft den anderen in Art 8 Abs 2 EMRK genannten Interessen zuwider (Prognose, Parameter). -/
  gefaehrdung : Bool
  /-- Abs 2 Z 2: Geldstrafe in Cent. -/
  geldstrafeCent : Nat
  /-- Abs 2 Z 2: primäre Freiheitsstrafe. -/
  primaereFreiheitsstrafe : Bool
  /-- Abs 2 Z 1 und Z 3 bis 8: übrige Fälle zusammengefasst. -/
  abs2Sonstige : Bool
  /-- Abs 3 Satz 1: Bestimmte Tatsachen rechtfertigen die Annahme einer schwerwiegenden Gefahr für die öffentliche Ordnung oder Sicherheit (Prognose, Parameter). -/
  schwerwiegendeGefahr : Bool
  /-- Eine Verurteilung (Abs 3 Z 1 und Z 5). -/
  verurteilung : Verurteilung
  /-- Abs 3 Z 6 bis 9 (kriminelle oder terroristische Vereinigung, Gefährdung der nationalen Sicherheit, Billigung von Verbrechen, extremistisches Naheverhältnis), zusammengefasst. -/
  z6bis9 : Bool
  /-- Abs 4 Z 1: Frist für die freiwillige Ausreise nicht eingeräumt oder widerrufen. -/
  keineFristOderWiderruf : Bool
  /-- Abs 4 Z 2: Ausreiseverpflichtung nicht freiwillig und fristgerecht erfüllt. -/
  ausreiseNichtFristgerecht : Bool

/-- Abs 2: Gefährdung ist festzustellen oder aus den Ziffern 1 bis 8 anzunehmen. -/
def gefaehrdungAbs2 (s : Sachverhalt) : Bool := s.gefaehrdung || abs2Z2 s.geldstrafeCent s.primaereFreiheitsstrafe || s.abs2Sonstige

/-- Abs 3: Indizien nach Z 1 oder Z 5 oder Z 6 bis 9; nicht hinreichend für die Gefahr. -/
def abs3Indiz (s : Sachverhalt) : Bool := abs3Z1 s.verurteilung || abs3Z5 s.verurteilung || s.z6bis9

/-- Abs 3: Der unbefristete Zeitraum ist nur in den Fällen der Z 5 bis 9 möglich. -/
def unbefristetMoeglich (s : Sachverhalt) : Bool := abs3Z5 s.verurteilung || s.z6bis9

/-- Abs 4: Ein Grund für das Einreiseverbot aus der Verletzung der Ausreisepflicht. -/
def abs4 (s : Sachverhalt) : Bool := s.keineFristOderWiderruf || s.ausreiseNichtFristgerecht

/-- Das Höchstmaß der Dauer. -/
inductive Hoechst where
  | keines
  | jahre (n : Nat)
  | unbefristet
  deriving DecidableEq, Repr

/-- Das Höchstmaß der Dauer: Abs 3 (Gefahr): zehn Jahre oder unbefristet (Z 5 bis 9); sonst Abs 2: fünf Jahre; sonst Abs 4: drei Jahre. -/
def hoechstdauer (s : Sachverhalt) : Hoechst :=
  if s.schwerwiegendeGefahr then (if unbefristetMoeglich s then .unbefristet else .jahre 10)
  else if gefaehrdungAbs2 s then .jahre 5
  else if abs4 s then .jahre 3
  else .keines

/-- Rechtsfolge: nicht zulässig, kann erlassen werden (Abs 1, 2, 3), oder ist zu erlassen (Abs 4). -/
inductive Ergebnis where
  | unzulaessig
  | kann (hoechst : Hoechst)
  | muss (hoechst : Hoechst)
  deriving DecidableEq, Repr

/-- Abs 1 bis 4 zusammen. -/
def ergebnis (s : Sachverhalt) : Ergebnis :=
  match hoechstdauer s with
  | .keines => .unzulaessig
  | h => if abs4 s then .muss h else .kann h

/-- Ohne Gefahr nach Abs 3 gibt es kein Einreiseverbot über fünf Jahre. -/
theorem ohne_gefahr_hoechstens_fuenf (s : Sachverhalt) (h : s.schwerwiegendeGefahr = false) :
    hoechstdauer s = .keines ∨ hoechstdauer s = .jahre 5 ∨ hoechstdauer s = .jahre 3 := by
  unfold hoechstdauer
  cases gefaehrdungAbs2 s <;> cases abs4 s <;> simp [h]

/-- Zehn Jahre, wenn die Gefahr besteht und keine der Ziffern 5 bis 9 vorliegt. -/
theorem zehn_jahre_ohne_z5bis9 (s : Sachverhalt) (h : s.schwerwiegendeGefahr = true) (hu : unbefristetMoeglich s = false) :
    hoechstdauer s = .jahre 10 := by
  simp [hoechstdauer, h, hu]

/-- Unbefristet geht nur mit Gefahr und einer der Ziffern 5 bis 9. -/
theorem unbefristet_nur_mit_z5bis9 (s : Sachverhalt) (h : hoechstdauer s = .unbefristet) :
    s.schwerwiegendeGefahr = true ∧ unbefristetMoeglich s = true := by
  unfold hoechstdauer at h
  cases a : s.schwerwiegendeGefahr <;> cases u : unbefristetMoeglich s <;> cases b : gefaehrdungAbs2 s <;> cases c : abs4 s <;>
    simp_all

/-- Nur wegen der Verletzung der Ausreisepflicht: höchstens drei Jahre. -/
theorem nur_abs4_drei_jahre (s : Sachverhalt) (h : s.schwerwiegendeGefahr = false) (hg : gefaehrdungAbs2 s = false) (h4 : abs4 s = true) :
    hoechstdauer s = .jahre 3 := by
  simp [hoechstdauer, h, hg, h4]

/-- Abs 4 ist eine Pflicht (`muss`), Abs 2 und 3 allein eine Möglichkeit (`kann`). -/
theorem abs4_ist_pflicht (s : Sachverhalt) (h : abs4 s = true) (h0 : hoechstdauer s ≠ .keines) : ∃ x, ergebnis s = .muss x := by
  refine ⟨hoechstdauer s, ?_⟩
  unfold ergebnis
  cases hh : hoechstdauer s <;> simp_all

/-- Mit keinem Grund ist das Einreiseverbot unzulässig. -/
theorem kein_grund_unzulaessig (s : Sachverhalt) (h : hoechstdauer s = .keines) : ergebnis s = .unzulaessig := by
  unfold ergebnis
  rw [h]

/-! ## Die Ziffern (Z 1, Z 5, Geldstrafe, Tilgung) -/

/-- Eine unbedingte Freiheitsstrafe von drei Monaten genügt für Abs 3 Z 1. -/
theorem unbedingt_drei_monate : abs3Z1 ⟨.unbedingt, ⟨3, 0⟩, false, false, false⟩ = true := by decide

/-- Eine bedingte Freiheitsstrafe von fünf Monaten und 29 Tagen genügt nicht, von sechs Monaten schon. -/
theorem bedingt_sechs_monate :
    abs3Z1 ⟨.bedingt, ⟨5, 29⟩, false, false, false⟩ = false ∧ abs3Z1 ⟨.bedingt, ⟨6, 0⟩, false, false, false⟩ = true := by decide

/-- Eine getilgte Verurteilung zählt nicht (Abs 6), auch nicht mit Unterbringung. -/
theorem getilgt_zaehlt_nicht (v : Verurteilung) (h : v.getilgt = true) : abs3Z1 v = false ∧ abs3Z5 v = false := by
  simp [abs3Z1, abs3Z5, h]

/-- Z 5: 36 Monate genügen nicht („mehr als drei Jahre“), 36 Monate und ein Tag schon. -/
theorem ueber_drei_jahre_erst_mit_tag :
    abs3Z5 ⟨.unbedingt, ⟨36, 0⟩, false, false, false⟩ = false ∧ abs3Z5 ⟨.unbedingt, ⟨36, 1⟩, false, false, false⟩ = true := by decide

/-- Z 5 verlangt eine unbedingte Strafe: Eine bedingte von fünf Jahren genügt nicht. -/
theorem bedingt_nicht_z5 : abs3Z5 ⟨.bedingt, ⟨60, 0⟩, false, false, false⟩ = false := by decide

/-- Abs 2 Z 2: 1 000 Euro genügen, 999,99 Euro nicht. -/
theorem geldstrafe_grenze : abs2Z2 100000 false = true ∧ abs2Z2 99999 false = false := by decide

/-- Abs 3 Z 2: Tat am letzten Tag der Dreimonatsfrist (Einreise 31. Oktober 2026, Tat 31. Jänner 2027) zählt, einen Tag später nicht. -/
theorem drei_monate_nach_einreise :
    abs3Z2 ⟨2026, 10, 31⟩ ⟨2027, 1, 31⟩ true false false = true ∧ abs3Z2 ⟨2026, 10, 31⟩ ⟨2027, 2, 1⟩ true false false = false := by decide

/-! ## Beginn und Ende (Abs 5) -/

/-- Das Ende eines Einreiseverbots von `n` Jahren: der Tag, der dem Ausreisetag nach Zahl entspricht (Klemmregel), Lesart. -/
def verbotEnde (ausreise : Datum) (n : Nat) : Datum := plusJahre ausreise n

/-- Der erste Tag des Verbots: der Tag nach dem Ausreisetag (Abs 5). -/
def verbotBeginn (ausreise : Datum) : Tag := ausreise.toTag + 1

/-- Der erste Tag, an dem das Verbot nicht mehr gilt: der Tag nach dem Ende. -/
def ersterFreierTag (ausreise : Datum) (n : Nat) : Tag := (verbotEnde ausreise n).toTag + 1

theorem ende_nach_einem_jahr : verbotEnde ⟨2027, 1, 31⟩ 1 = ⟨2028, 1, 31⟩ := by decide

theorem ende_klemmt_am_29_februar : verbotEnde ⟨2028, 2, 29⟩ 1 = ⟨2029, 2, 28⟩ := by decide

/-- Das Verbot beginnt nach der Ausreise. -/
theorem beginn_nach_ausreise (d : Datum) : verbotBeginn d = d.toTag + 1 := rfl

/-! ## Verkürzung und Gegenstandslosigkeit (§ 60) -/

/-- Auf welcher Grundlage das Einreiseverbot ergangen ist. -/
inductive Grundlage where
  | abs2
  | abs3Z1bis4
  | abs3Z5bis9
  | abs4
  deriving DecidableEq, Repr

/-- Was § 60 zulässt. -/
inductive Moeglichkeit where
  | keine
  | verkuerzen
  | verkuerzenOderAufheben
  deriving DecidableEq, Repr

/-- Mehr als die Hälfte der Dauer des Verbots im Ausland: `2 · auslandstage > gesamttage` (ohne Division). -/
def mehrAlsHaelfte (auslandstage gesamttage : Nat) : Bool := decide (gesamttage < 2 * auslandstage)

/-- § 60 Abs 1 und 2: Nach dem Wortlaut. Voraussetzung ist immer die fristgerechte Ausreise (nachgewiesen); Abs 2 verlangt zudem mehr als die Hälfte der Zeit im Ausland. -/
def verkuerzung (g : Grundlage) (fristgerecht : Bool) (auslandstage gesamttage : Nat) : Moeglichkeit :=
  match g with
  | .abs2 => if fristgerecht then .verkuerzenOderAufheben else .keine
  | .abs3Z1bis4 => if fristgerecht && mehrAlsHaelfte auslandstage gesamttage then .verkuerzen else .keine
  | .abs3Z5bis9 => .keine
  | .abs4 => .keine

/-- Z 5 bis 9 des Abs 3 sind nach dem Wortlaut des § 60 nie verkürzbar. -/
theorem z5bis9_nie_verkuerzbar (f : Bool) (a g : Nat) : verkuerzung .abs3Z5bis9 f a g = .keine := rfl

/-- Das Einreiseverbot nach Abs 4 sieht § 60 nicht vor. -/
theorem abs4_nie_verkuerzbar (f : Bool) (a g : Nat) : verkuerzung .abs4 f a g = .keine := rfl

/-- Genau die Hälfte genügt nicht: Gesamttage 1000, Ausland 500 Tage. -/
theorem halbe_zeit_nicht_genug : mehrAlsHaelfte 500 1000 = false ∧ mehrAlsHaelfte 501 1000 = true := by decide

/-- Ohne fristgerechte Ausreise keine Verkürzung (Rechtsprechung Ra 2024/21/0191). -/
theorem nicht_fristgerecht_keine (g : Grundlage) (a t : Nat) : verkuerzung g false a t = .keine := by
  cases g <;> simp [verkuerzung]

/-- Abs 2 verkürzt nur, aufheben kann nur Abs 1. -/
theorem abs3_nie_aufheben (f : Bool) (a g : Nat) : verkuerzung .abs3Z1bis4 f a g ≠ .verkuerzenOderAufheben := by
  unfold verkuerzung
  cases f <;> cases mehrAlsHaelfte a g <;> simp

/-- Ein Einreiseverbot ist nur wirksam, solange die Rückkehrentscheidung nicht gegenstandslos ist (VwGH Ra 2025/17/0075). -/
def einreiseverbotWirksam (rueckkehrGegenstandslos : Bool) : Bool := !rueckkehrGegenstandslos

theorem gegenstandslos_beendet_verbot : einreiseverbotWirksam true = false := rfl

/-! ## Beispiele (Nicht-Leerheit: jeder Ausgang kommt vor) -/

/-- Eine Verurteilung, die nichts auslöst. -/
def keineV : Verurteilung := ⟨.unbedingt, ⟨0, 0⟩, false, false, false⟩

def leer : Sachverhalt := ⟨false, 0, false, false, false, keineV, false, false, false⟩

example : ergebnis leer = .unzulaessig := by decide
example : ergebnis { leer with gefaehrdung := true } = .kann (.jahre 5) := by decide
example : ergebnis { leer with ausreiseNichtFristgerecht := true } = .muss (.jahre 3) := by decide
example : ergebnis { leer with schwerwiegendeGefahr := true } = .kann (.jahre 10) := by decide
example : ergebnis { leer with schwerwiegendeGefahr := true, verurteilung := ⟨.unbedingt, ⟨37, 0⟩, false, false, false⟩ } = .kann .unbefristet := by decide
example : ergebnis { leer with keineFristOderWiderruf := true, gefaehrdung := true } = .muss (.jahre 5) := by decide
example : verkuerzung .abs2 true 0 0 = .verkuerzenOderAufheben ∧ verkuerzung .abs3Z1bis4 true 600 1000 = .verkuerzen := by decide

end AustrianLawLean.FPG.Einreiseverbot
