import AustrianLawLean.Grundlagen.Datum

/-!
# Einlagensicherung: gedeckte Einlagen und Deckungsgrenze (§§ 7, 10, 11, 12, 13 ESAEG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Einlagensicherungs- und
Anlegerentschädigungsgesetz (ESAEG), Gesetzesnummer `20009251`: § 7 (`NOR40239154`), § 10 (`NOR40189910`),
§ 11 (`NOR40189911`), § 12 (`NOR40174307`), § 13 (`NOR40174308`). Eine kundgemachte künftige Fassung
(Abfrage mit `--datum 2029-06-01`) gibt es für diese fünf Paragraphen nicht (dieselben Dokumentnummern).

Zitate:
* **§ 7 Abs 1 Z 5 ESAEG:** „gedeckte Einlagen: erstattungsfähige Einlagen bis zu einer Höhe von
  100 000 Euro oder Gegenwert in fremder Währung pro Einleger bei einem Mitgliedsinstitut, sowie die zeitlich
  begrenzten gedeckten Einlagen gemäß § 12; für die Zwecke des 3. Hauptstücks gelten zeitlich begrenzte gedeckte
  Einlagen gemäß § 12 nicht als gedeckte Einlagen“.
* **§ 7 Abs 1 Z 6 ESAEG:** „Einleger: der Inhaber oder, im Falle eines Gemeinschaftskontos, jeder Inhaber einer
  Einlage“.
* **§ 7 Abs 2 ESAEG:** „Guthaben gelten nicht als Einlagen gemäß Abs. 1 Z 3, wenn 1. deren Existenz nur durch ein
  Finanzinstrument gemäß § 1 Z 7 WAG 2018 nachgewiesen werden kann, es sei denn, es handelt sich um ein Sparprodukt,
  das durch ein auf eine benannte Person lautendes Einlagenzertifikat verbrieft ist und das zum 2. Juli 2014
  bereits bestand oder 2. sie nicht zum Nennwert rückzahlbar sind oder 3. sie nur im Rahmen einer bestimmten, vom
  Kreditinstitut oder einem Dritten gestellten Garantie oder Vereinbarung rückzahlbar sind.“
* **§ 10 Abs 1 ESAEG:** „Einlagen sind erstattungsfähig, mit folgenden Ausnahmen: 1. Einlagen, die andere
  CRR-Kreditinstitute im eigenen Namen und auf eigene Rechnung innehaben; 2. Eigenmittel gemäß Art. 4 Abs. 1 Nr. 118
  der Verordnung (EU) Nr. 575/2013; 3. Einlagen, die im Zusammenhang mit Transaktionen entstanden sind, aufgrund
  deren Personen in einem in Österreich geführten Strafverfahren wegen Geldwäscherei (§ 165 des Strafgesetzbuches
  – StGB, BGBl. Nr. 60/1974) oder in sonstigen Strafverfahren wegen Geldwäsche gemäß Art. 1 Abs. 3 der Richtlinie
  (EU) 2015/849 rechtskräftig verurteilt worden sind; 4. Einlagen von Finanzinstituten […]; 5. Einlagen von
  Wertpapierfirmen […]; 6. Einlagen, bei denen bis zum Eintritt eines Sicherungsfalls die Identität ihres Inhabers
  niemals gemäß den Bestimmungen des Finanzmarkt-Geldwäschegesetzes – FM-GwG, BGBl. I Nr. 118/2016 festgestellt
  wurde, es sei denn, die Identifizierung gemäß den Bestimmungen des FM-GwG wird innerhalb von zwölf Monaten nach
  Eintritt des Sicherungsfalls nachgeholt; 7. Einlagen von Versicherungsunternehmen und von
  Rückversicherungsunternehmen […]; 8. Einlagen von Organismen für gemeinsame Anlagen; 9. Einlagen von
  Pensions- und Rentenfonds; 10. Einlagen von staatlichen Stellen, insbesondere Einlagen von Staaten, regionalen und örtlichen
  Gebietskörperschaften sowie Zentralverwaltungen und 11. Schuldverschreibungen eines Kreditinstituts und
  Verbindlichkeiten aus eigenen Akzepten und Solawechseln.“
* **§ 11 Abs 1 ESAEG:** „Bei Gemeinschaftskonten ist für die Berechnung der erstattungsfähigen Einlagen der
  einzelnen Einleger der auf jeden Einleger entfallende Anteil an den Einlagen des Gemeinschaftskontos zu
  berücksichtigen, wenn die Einleger des Gemeinschaftskontos dem Mitgliedsinstitut besondere Regelungen für die
  Aufteilung der Einlagen schriftlich übermittelt haben. Haben es die Einleger unterlassen, Regelungen für die
  Aufteilung der Einlagen auf dem Gemeinschaftskonto an das Mitgliedsinstitut schriftlich zu übermitteln, so sind
  die Einlagen des Gemeinschaftskontos zu gleichen Teilen auf die Einleger zu verteilen.“
* **§ 11 Abs 3 ESAEG:** „Einlagen auf einem Konto, über das zwei oder mehr Personen als Gesellschafter einer offenen
  Gesellschaft, einer Kommanditgesellschaft, einer Gesellschaft bürgerlichen Rechts oder einer diesen
  Gesellschaftsformen entsprechenden Gesellschaft nach dem Recht eines Mitgliedstaats oder eines Drittlands
  verfügen können, werden bei der Berechnung der erstattungsfähigen und gedeckten Einlagen zusammengefasst und als
  Einlage eines Einlegers behandelt.“
* **§ 11 Abs 4 ESAEG:** „Bei der Berechnung der gedeckten Einlagen sind erstattungsfähige Einlagen nicht zu
  berücksichtigen, soweit ihnen Verbindlichkeiten des Einlegers gegenüber dem Mitgliedsinstitut gegenüberstehen,
  die gemäß gesetzlichen oder vertraglichen Bestimmungen aufrechenbar sind und die vor oder spätestens zum
  Zeitpunkt des Eintritts des Sicherungsfalls fällig wurden; damit diese Einlagen als nicht gedeckt gelten, hat das
  Mitgliedsinstitut den Einleger vor Vertragsabschluss darüber zu informieren, dass Verbindlichkeiten gegenüber dem
  Mitgliedsinstitut bei der Berechnung der gedeckten Einlagen berücksichtigt werden.“
* **§ 12 ESAEG:** „Erstattungsfähige Einlagen über einer Höhe von 100 000 Euro bis zu einer Höhe von 500 000 Euro
  gelten als gedeckte Einlagen, wenn die folgenden Voraussetzungen vorliegen: 1. Die Einlagen a) resultieren aus
  Immobilientransaktionen im Zusammenhang mit privat genutzten Wohnimmobilien oder b) erfüllen gesetzlich
  vorgesehene soziale Zwecke und knüpfen an bestimmte Lebensereignisse des Einlegers, wie etwa Heirat, Scheidung,
  Pensionsantritt, Kündigung, Entlassung, Invalidität oder Tod oder c) beruhen auf der Auszahlung von
  Versicherungsleistungen oder Entschädigungszahlungen für aus Straftaten herrührende Körperschäden oder falscher
  strafrechtlicher Verurteilung und 2. der Sicherungsfall tritt innerhalb von zwölf Monaten nach Gutschrift des
  Betrags oder nach dem Zeitpunkt, ab dem diese Einlagen auf rechtlich zulässige Weise übertragen werden können,
  ein.“
* **§ 13 Abs 1 Satz 2 ESAEG:** „Einlagenzinsen, die bis zu dem Tag, an dem der Sicherungsfall eingetreten ist,
  aufgelaufen sind, zu diesem Tag aber noch nicht gutgeschrieben waren, sind von der Sicherungseinrichtung ebenfalls zu
  erstatten, soweit dadurch eine Auszahlungssumme von insgesamt 100 000 Euro, in Fällen des § 12 von insgesamt
  500 000 Euro pro Einleger und Mitgliedsinstitut nicht überschritten wird.“
* **§ 13 Abs 4 ESAEG:** „Stichtag für die Berechnung der Höhe der gedeckten Einlagen ist der Tag, an dem der
  Sicherungsfall eingetreten ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ESAEG §13" --gericht Justiz --text` (0 Treffer) und `"ESAEG §7"` (1 Treffer).
* **OGH 11 Os 74/22z, RS0134239 (ECLI:AT:OGH0002:2022:RS0134239):** „Anspruch auf Erstattung der gedeckten
  Spareinlage (§§ 7 Abs 1 Z 5, 10, 13 ESAEG) durch die Sicherungseinrichtung (§ 1 ESAEG) hat derjenige, der im
  Zeitpunkt des Eintritts des Sicherungsfalls ein vom betroffenen Kreditinstitut ausgegebenes Kleinbetragssparbuch
  iSd § 32 Abs 4 Z 1 BWG nach Eigentumsübertragung innehat und das Losungswort kennt.“ Wer wirklich Inhaber ist,
  sagt das Modell nicht: Das Guthaben je Einleger ist die Angabe des Aufrufers (Parameter).
* Zur Berechnung der Deckungsgrenze selbst (100 000 Euro je Einleger und Institut) fand sich keine Entscheidung; die
  Rechnung folgt dem Wortlaut.

## Befunde

* **Deckungsgrenze je Einleger und Institut (`gedeckt_le_grenze`, `gedeckt_le_erstattungsfaehig`):** Die gedeckte
  Einlage ist nie höher als 100 000 Euro und nie höher als die erstattungsfähige Einlage.
* **Aufteilen auf zwei Institute deckt nie weniger (`zwei_institute_nie_weniger`):** Wer seine Einlage auf zwei
  Mitgliedsinstitute verteilt, hat zusammen mindestens so viel gedeckt wie bei einem Institut; die Grenze gilt
  „pro Einleger bei einem Mitgliedsinstitut“ (§ 7 Abs 1 Z 5). Beispiel: 150 000 Euro bei einem Institut sind mit
  100 000 Euro gedeckt, je 75 000 Euro bei zwei Instituten mit 150 000 Euro (`beispiel_aufteilen`). Das gilt im
  Modell für die Grundregel ohne § 12; zwei Konzernbanken derselben Sicherungseinrichtung sind zwei Mitgliedsinstitute,
  ob sie dasselbe „Mitgliedsinstitut“ sind, entscheidet das Modell nicht (Parameter).
* **Gemeinschaftskonto (`gemeinschaftskonto_gleiche_teile`):** Ohne schriftliche Aufteilung gilt ein Konto mit
  200 000 Euro und zwei Inhabern als zwei Einlagen zu je 100 000 Euro, beide voll gedeckt
  (`beispiel_gemeinschaftskonto`). Ein Konto von Gesellschaftern einer OG, KG oder GesbR gilt dagegen als eine
  Einlage (`gesellschaftskonto_zusammengefasst`).
* **Aufrechnung nur nach Information (`aufrechnung_ohne_information_wirkungslos`):** Fällige aufrechenbare
  Verbindlichkeiten vermindern die gedeckte Einlage nur, wenn das Institut den Einleger vor Vertragsabschluss
  informiert hat.
* **Zeitlich begrenzte Deckung bis 500 000 Euro (`zeitlich_begrenzt_nie_ueber_500000`,
  `beispiel_wohnungsverkauf`):** Wer eine privat genutzte Wohnung um 350 000 Euro verkauft hat und den Kaufpreis höchstens zwölf
  Monate vor dem Sicherungsfall auf dem Konto hat, hat 350 000 Euro gedeckt; danach nur noch 100 000 Euro
  (`beispiel_wohnungsverkauf_zu_spaet`).
* **Zinsen (`erstattung_le_grenze`, `erstattung_le_grenze_ohne_sonder`):** Aufgelaufene, noch nicht gutgeschriebene Zinsen werden nur erstattet, soweit
  die Auszahlungssumme 100 000 Euro (in Fällen des § 12: 500 000 Euro) nicht übersteigt.

* **Ausgewiesen:** `gemeinschaftskonto_gleiche_teile`, `gemeinschaftskonto_regelung`, `aufrechnung_ohne_information_wirkungslos`, `aufrechnung_mit_information`,
  `nicht_erstattungsfaehig_zaehlt_nicht`, `erstattungsfaehiges_konto_zaehlt` und `zu_spaet_nur_grundregel` entfalten die Definitionen; die Aussage steckt in der Übersetzung des Wortlauts.

**Annahmen:** Beträge sind Euro in Cent, Fremdwährung ist schon zum Devisenmittelkurs des Stichtags (§ 13 Abs 2)
umgerechnet. Die Aufteilung gleicher Teile bei Gemeinschaftskonten rundet auf ganze Cent ab (das Gesetz sagt nichts zu
Cent-Resten). Beim § 12 deckt die Grundregel zuerst die ersten 100 000 Euro; das Sonderguthaben zählt nur, soweit
es über 100 000 Euro liegt (Modell). „Innerhalb von zwölf Monaten“ ist wie eine Monatsfrist mit
`Grundlagen.Datum.plusMonate` gerechnet (Fristende am Tag gleicher Zahl, Klemmregel); das ESAEG ordnet für diese Frist keine Fristregel an, das ist
eine Lesart des Modells.

## Nicht modelliert

* Was eine „Einlage“ nach § 7 Abs 1 Z 3 und Abs 2 ist (der Aufrufer gibt das Guthaben als Einlage an) und wer
  Einleger ist (Hinweis: Einlagen von Unternehmern und juristischen Personen sind erstattungsfähig, soweit § 10 Abs 1
  sie nicht ausnimmt).
* Die Ausnahmen des § 10 Abs 1 im Einzelnen (Z 1, 2, 4, 5, 7 bis 11 als ein Merkmal des Kontos, Z 3 als Merkmal
  des Verfahrens), offengelegte Treuhandkonten (§ 11 Abs 2, Treugeber gelten als Einleger), die Kennzeichnung nach
  § 10 Abs 2, die Währungsumrechnung (§ 13 Abs 2), Zinsen als Rechnung (nur die Obergrenze) und Zweigstellen
  (§§ 36, 37).
* Die Zielausstattung und die Beiträge der Mitgliedsinstitute (§§ 18 bis 22), die Sicherungsfälle (siehe
  `ESAEG.Erstattung`) und die Anlegerentschädigung (siehe `ESAEG.Anlegerentschaedigung`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ESAEG.Deckung

open Grundlagen
open Grundlagen.Datum

/-- Deckungsgrenze nach § 7 Abs 1 Z 5 ESAEG: 100 000 Euro je Einleger und Mitgliedsinstitut, in Cent. -/
def deckungsgrenzeCent : Nat := 10000000

/-- Obergrenze der zeitlich begrenzt gedeckten Einlagen nach § 12 ESAEG: 500 000 Euro, in Cent. -/
def obergrenzeParagraph12Cent : Nat := 50000000

/-- Ein Konto eines Einlegers bei einem Mitgliedsinstitut zum Stichtag des Sicherungsfalls
    (§ 13 Abs 4 ESAEG). Alle Felder sind Angaben des Aufrufers. -/
structure Konto where
  /-- Guthaben des Kontos zum Stichtag, in Cent (Einlage im Sinne des § 7 Abs 1 Z 3). -/
  guthabenCent : Nat
  /-- Die Einlage ist erstattungsfähig: keiner der Ausnahmegründe des § 10 Abs 1 liegt vor. -/
  erstattungsfaehig : Bool
  deriving DecidableEq, Repr

/-- Der Anteil eines Einlegers am Guthaben eines Gemeinschaftskontos (§ 11 Abs 1 ESAEG): Haben die Einleger dem
    Mitgliedsinstitut besondere Regelungen für die Aufteilung schriftlich übermittelt, gilt der Anteil laut Regelung
    (`regelungCent`), sonst zu gleichen Teilen (abgerundet auf ganze Cent). Bei null Einlegern gilt 0. -/
def gemeinschaftsanteilCent (guthabenCent anzahlEinleger : Nat) (regelungCent : Option Nat) : Nat :=
  match regelungCent with
  | some a => a
  | none => guthabenCent / anzahlEinleger

/-- Die Einlage eines Einlegers aus Konten von Gesellschaftern (§ 11 Abs 3 ESAEG): Alle Konten, über die zwei oder mehr
    Personen als Gesellschafter einer OG, KG, GesbR oder gleichartigen Gesellschaft verfügen können, werden
    zusammengefasst und als Einlage eines Einlegers behandelt; das ist die Summe der Guthaben. -/
def gesellschaftsEinlageCent (guthaben : List Nat) : Nat := guthaben.foldl (· + ·) 0

/-- Summe der erstattungsfähigen Einlagen eines Einlegers bei einem Mitgliedsinstitut (§ 7 Abs 1 Z 4 ESAEG): nur
    Konten, die erstattungsfähig sind (§ 10 Abs 1). -/
def erstattungsfaehigCent (konten : List Konto) : Nat :=
  (konten.map fun k => if k.erstattungsfaehig then k.guthabenCent else 0).foldl (· + ·) 0

/-- Der Abzug aufrechenbarer, fälliger Verbindlichkeiten nach § 11 Abs 4 ESAEG: nicht berücksichtigt wird die
    erstattungsfähige Einlage, soweit ihr Verbindlichkeiten gegenüberstehen, die vor oder zum Sicherungsfall fällig
    wurden; das gilt nur, wenn das Mitgliedsinstitut den Einleger vor Vertragsabschluss informiert hat. -/
def aufrechnungCent (erstattungsfaehig verbindlichkeit : Nat) (informiert : Bool) : Nat :=
  if informiert then min erstattungsfaehig verbindlichkeit else 0

/-- Die Einlage, die für die Grundregel des § 7 Abs 1 Z 5 ESAEG zählt: erstattungsfähige Einlagen minus
    aufgerechnete Verbindlichkeiten (§ 11 Abs 4). -/
def zaehlendCent (erstattungsfaehig verbindlichkeit : Nat) (informiert : Bool) : Nat :=
  erstattungsfaehig - aufrechnungCent erstattungsfaehig verbindlichkeit informiert

/-- Gedeckte Einlage nach der Grundregel, § 7 Abs 1 Z 5 erster Teil ESAEG: die zählende Einlage bis zu 100 000 Euro. -/
def gedeckt (zaehlend : Nat) : Nat := min zaehlend deckungsgrenzeCent

/-- Die Voraussetzung des § 12 Z 2 ESAEG: Der Sicherungsfall tritt innerhalb von zwölf Monaten nach der Gutschrift des
    Betrags ein (Fristende nach `Datum.plusMonate`). Der Zeitpunkt der Übertragbarkeit (zweite Alternative) ist
    nicht modelliert; der Aufrufer gibt in diesem Fall den Zeitpunkt als `gutschrift` an. -/
def innerhalbZwoelfMonaten (gutschrift sicherungsfall : Datum) : Bool :=
  Datum.le sicherungsfall (Datum.plusMonate gutschrift 12)

/-- Zeitlich begrenzt gedeckter Teil nach § 12 ESAEG: Von den Einlagen über 100 000 Euro bis zu 500 000 Euro gelten
    die als gedeckt, die aus einem der Anlässe der Z 1 stammen (`sonderCent`, Angabe des Aufrufers), wenn die Zeit der
    Z 2 gewahrt ist (`rechtzeitig`). Gedeckt ist höchstens der Teil über der Grundregel, der Gesamtbetrag nie über
    500 000 Euro. -/
def zeitlichBegrenztCent (zaehlend sonderCent : Nat) (rechtzeitig : Bool) : Nat :=
  if rechtzeitig then min (min sonderCent (zaehlend - gedeckt zaehlend)) (obergrenzeParagraph12Cent - deckungsgrenzeCent)
  else 0

/-- Die gedeckten Einlagen insgesamt, § 7 Abs 1 Z 5 ESAEG: Grundregel plus zeitlich begrenzt gedeckte Einlagen. -/
def gedecktInsgesamt (zaehlend sonderCent : Nat) (rechtzeitig : Bool) : Nat :=
  gedeckt zaehlend + zeitlichBegrenztCent zaehlend sonderCent rechtzeitig

/-- Der Betrag, den die Sicherungseinrichtung erstattet, § 13 Abs 1 ESAEG: die gedeckten Einlagen und die
    aufgelaufenen, aber noch nicht gutgeschriebenen Zinsen, zusammen höchstens 100 000 Euro, in Fällen des § 12
    (soweit ein zeitlich begrenzter Teil vorliegt) höchstens 500 000 Euro. -/
def erstattungCent (zaehlend sonderCent : Nat) (rechtzeitig : Bool) (zinsenCent : Nat) : Nat :=
  let zb := zeitlichBegrenztCent zaehlend sonderCent rechtzeitig
  let grenze := if 0 < zb then obergrenzeParagraph12Cent else deckungsgrenzeCent
  min (gedeckt zaehlend + zb + zinsenCent) grenze

/-! ## Sätze zur Grundregel -/

/-- Die gedeckte Einlage ist nie höher als 100 000 Euro (§ 7 Abs 1 Z 5). -/
theorem gedeckt_le_grenze (z : Nat) : gedeckt z ≤ 10000000 := by
  unfold gedeckt deckungsgrenzeCent
  omega

/-- Die gedeckte Einlage ist nie höher als die zählende Einlage. -/
theorem gedeckt_le_erstattungsfaehig (z : Nat) : gedeckt z ≤ z := by
  unfold gedeckt
  omega

/-- Mehr Guthaben deckt nie weniger (schwache Monotonie, Treppe mit Deckel bei 100 000 Euro). -/
theorem gedeckt_mono (a b : Nat) (h : a ≤ b) : gedeckt a ≤ gedeckt b := by
  unfold gedeckt
  omega

/-- Bis zur Grenze ist alles gedeckt: Wer höchstens 100 000 Euro auf dem Konto hat, hat alles gedeckt. -/
theorem bis_zur_grenze_alles_gedeckt (z : Nat) (h : z ≤ 10000000) : gedeckt z = z := by
  unfold gedeckt deckungsgrenzeCent
  omega

/-- **Aufteilen deckt nie weniger.** Wer sein Guthaben auf zwei Mitgliedsinstitute verteilt, hat zusammen mindestens
    so viel gedeckt wie bei einem Institut, denn die Grenze gilt „pro Einleger bei einem Mitgliedsinstitut“
    (Grundregel ohne § 12). -/
theorem zwei_institute_nie_weniger (a b : Nat) : gedeckt (a + b) ≤ gedeckt a + gedeckt b := by
  unfold gedeckt deckungsgrenzeCent
  omega

/-- Aufteilen deckt manchmal mehr: 150 000 Euro bei einem Institut sind mit 100 000 Euro gedeckt, je 75 000 Euro bei
    zwei Instituten mit 150 000 Euro. -/
theorem beispiel_aufteilen :
    gedeckt 15000000 = 10000000 ∧ gedeckt 7500000 + gedeckt 7500000 = 15000000 := by
  decide

/-- Ohne die Information vor Vertragsabschluss ändert eine fällige aufrechenbare Verbindlichkeit die gedeckte Einlage
    nicht (§ 11 Abs 4: nur nach Information gelten die Einlagen als nicht gedeckt); ausgewiesen: Der Satz entfaltet `zaehlendCent`. -/
theorem aufrechnung_ohne_information_wirkungslos (e v : Nat) :
    zaehlendCent e v false = e := by
  unfold zaehlendCent aufrechnungCent
  simp

/-- Mit Information vermindert die Aufrechnung die zählende Einlage um den kleineren der beiden Beträge. -/
theorem aufrechnung_mit_information (e v : Nat) :
    zaehlendCent e v true = e - min e v := by
  unfold zaehlendCent aufrechnungCent
  simp

/-- Die Aufrechnung deckt nie mehr: Mit Information ist die zählende Einlage höchstens so hoch wie ohne. -/
theorem aufrechnung_nie_mehr (e v : Nat) (i : Bool) : zaehlendCent e v i ≤ e := by
  unfold zaehlendCent aufrechnungCent
  split <;> omega

/-! ## Gemeinschaftskonto und Gesellschaftskonto -/

/-- Ohne schriftliche Aufteilung entfällt auf jeden Einleger ein gleicher Teil (§ 11 Abs 1 Satz 2); ausgewiesen: Der Satz entfaltet `gemeinschaftsanteilCent`. -/
theorem gemeinschaftskonto_gleiche_teile (g n : Nat) :
    gemeinschaftsanteilCent g n none = g / n := rfl

/-- Mit schriftlicher Regelung gilt der Anteil laut Regelung (§ 11 Abs 1 Satz 1). -/
theorem gemeinschaftskonto_regelung (g n a : Nat) :
    gemeinschaftsanteilCent g n (some a) = a := rfl

/-- 200 000 Euro auf einem Konto mit zwei Inhabern und ohne Regelung: beide haben 100 000 Euro erstattungsfähig, beide
    voll gedeckt. -/
theorem beispiel_gemeinschaftskonto :
    gemeinschaftsanteilCent 20000000 2 none = 10000000 ∧
    gedeckt (gemeinschaftsanteilCent 20000000 2 none) = 10000000 := by
  decide

/-- Zwei Gesellschafter einer OG mit zwei Konten zu je 80 000 Euro: eine Einlage von 160 000 Euro (§ 11 Abs 3), gedeckt
    sind nur 100 000 Euro, nicht 160 000 Euro. -/
theorem gesellschaftskonto_zusammengefasst :
    gesellschaftsEinlageCent [8000000, 8000000] = 16000000 ∧
    gedeckt (gesellschaftsEinlageCent [8000000, 8000000]) = 10000000 := by
  decide

/-! ## Erstattungsfähigkeit -/

/-- Nur erstattungsfähige Konten zählen (§ 10 Abs 1): Ein Konto eines Finanzinstituts (nicht erstattungsfähig) trägt
    nichts bei. -/
theorem nicht_erstattungsfaehig_zaehlt_nicht (g : Nat) :
    erstattungsfaehigCent [{ guthabenCent := g, erstattungsfaehig := false }] = 0 := by
  unfold erstattungsfaehigCent
  simp

/-- Ein erstattungsfähiges Konto zählt mit seinem Guthaben. -/
theorem erstattungsfaehiges_konto_zaehlt (g : Nat) :
    erstattungsfaehigCent [{ guthabenCent := g, erstattungsfaehig := true }] = g := by
  unfold erstattungsfaehigCent
  simp

/-! ## Zeitlich begrenzte Deckung (§ 12) -/

/-- Die zeitlich begrenzt gedeckten Einlagen liegen nie über 500 000 Euro minus der Grundregel; die gedeckten
    Einlagen insgesamt sind nie höher als 500 000 Euro. -/
theorem zeitlich_begrenzt_nie_ueber_500000 (z s : Nat) (r : Bool) :
    gedecktInsgesamt z s r ≤ 50000000 := by
  unfold gedecktInsgesamt zeitlichBegrenztCent gedeckt obergrenzeParagraph12Cent deckungsgrenzeCent
  split <;> omega

/-- Ohne rechtzeitigen Sicherungsfall (mehr als zwölf Monate nach der Gutschrift) bleibt es bei der Grundregel. -/
theorem zu_spaet_nur_grundregel (z s : Nat) : gedecktInsgesamt z s false = gedeckt z := by
  unfold gedecktInsgesamt zeitlichBegrenztCent
  simp

/-- Wer 350 000 Euro auf dem Konto hat, die aus dem Verkauf einer privat genutzten Wohnung stammen (Gutschrift am
    1. Oktober 2026), hat bei einem Sicherungsfall am 15. Dezember 2026 alle 350 000 Euro gedeckt. -/
theorem beispiel_wohnungsverkauf :
    innerhalbZwoelfMonaten ⟨2026, 10, 1⟩ ⟨2026, 12, 15⟩ = true ∧
    gedecktInsgesamt 35000000 35000000 (innerhalbZwoelfMonaten ⟨2026, 10, 1⟩ ⟨2026, 12, 15⟩) = 35000000 := by
  decide

/-- Fiel der Sicherungsfall erst am 2. Oktober 2027 (mehr als zwölf Monate nach der Gutschrift am 1. Oktober 2026), sind
    nur 100 000 Euro gedeckt. -/
theorem beispiel_wohnungsverkauf_zu_spaet :
    innerhalbZwoelfMonaten ⟨2026, 10, 1⟩ ⟨2027, 10, 2⟩ = false ∧
    gedecktInsgesamt 35000000 35000000 (innerhalbZwoelfMonaten ⟨2026, 10, 1⟩ ⟨2027, 10, 2⟩) = 10000000 := by
  decide

/-- Letzter Tag der Zwölfmonatsfrist: Gutschrift 1. Oktober 2026, Sicherungsfall am 1. Oktober 2027 ist noch
    rechtzeitig (Annahme: Fristende am Tag gleicher Zahl). -/
theorem beispiel_letzter_tag :
    innerhalbZwoelfMonaten ⟨2026, 10, 1⟩ ⟨2027, 10, 1⟩ = true := by
  decide

/-- Ein Sonderguthaben unter 100 000 Euro bringt keine zusätzliche Deckung: Wer 90 000 Euro aus einer
    Lebensversicherung hat, hat ohnehin alles gedeckt, § 12 ändert nichts. -/
theorem sonderguthaben_unter_grenze_ohne_wirkung :
    gedecktInsgesamt 9000000 9000000 true = 9000000 := by
  decide

/-! ## Erstattung mit Zinsen (§ 13 Abs 1) -/

/-- Die Erstattung (gedeckte Einlage und Zinsen) ist nie höher als 500 000 Euro; ohne zeitlich begrenzt gedeckten Teil
    ist sie nie höher als 100 000 Euro (`erstattung_le_grenze_ohne_sonder`). -/
theorem erstattung_le_grenze (z s : Nat) (r : Bool) (zi : Nat) :
    erstattungCent z s r zi ≤ 50000000 := by
  unfold erstattungCent obergrenzeParagraph12Cent deckungsgrenzeCent
  dsimp only
  refine Nat.le_trans (Nat.min_le_right _ _) ?_
  split <;> omega

/-- Ohne § 12 ist die Erstattung höchstens 100 000 Euro. -/
theorem erstattung_le_grenze_ohne_sonder (z : Nat) (zi : Nat) :
    erstattungCent z 0 false zi ≤ 10000000 := by
  unfold erstattungCent zeitlichBegrenztCent gedeckt obergrenzeParagraph12Cent deckungsgrenzeCent
  dsimp only
  simp
  omega

/-- 99 000 Euro Einlage und 400 Euro aufgelaufene Zinsen: es werden 99 400 Euro erstattet; bei 99 900 Euro Einlage und
    400 Euro Zinsen nur 100 000 Euro (die Zinsen nur soweit die Grenze reicht). -/
theorem beispiel_zinsen :
    erstattungCent 9900000 0 false 40000 = 9940000 ∧
    erstattungCent 9990000 0 false 40000 = 10000000 := by
  decide

end AustrianLawLean.ESAEG.Deckung
