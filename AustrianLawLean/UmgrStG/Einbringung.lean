import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.KStG.Koerperschaftsteuer

/-!
# Einbringung (Art III UmgrStG: §§ 12, 13, 14, 16, 18, 19, 20): Voraussetzungen, Neun-Monats-Frist, Buchwert gegen Verkehrswert

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Umgründungssteuergesetz (UmgrStG, BGBl. Nr. 699/1991): § 12 (`NOR40254340`), § 13 (`NOR40254341`),
§ 14 (`NOR40072168`), § 16 (`NOR40218442`), § 18 (`NOR40254343`), § 19 (`NOR40254344`), § 20 (`NOR40218444`). Alle sieben Bestimmungen lauten in der Fassung vom 1. Jänner 2030
gleich; eine kundgemachte künftige Fassung gibt es nicht. Die Neun-Monats-Frist rechnet nach § 108 BAO (`NOR12043881`, modelliert in `AustrianLawLean.BAO.Fristen`).

Zitate:
* **§ 12 Abs 1 UmgrStG:** „Eine Einbringung im Sinne dieses Bundesgesetzes liegt vor, wenn Vermögen (Abs. 2) auf Grundlage eines schriftlichen Einbringungsvertrages
  (Sacheinlagevertrages) und einer Einbringungsbilanz (§ 15) nach Maßgabe des § 19 einer übernehmenden Körperschaft (Abs. 3) tatsächlich übertragen wird. Voraussetzung ist,
  dass das Vermögen am Einbringungsstichtag, jedenfalls aber am Tag des Abschlusses des Einbringungsvertrages, für sich allein einen positiven Verkehrswert besitzt. Der Einbringende
  hat im Zweifel die Höhe des positiven Verkehrswertes durch ein begründetes Gutachten eines Sachverständigen nachzuweisen.“
* **§ 12 Abs 2 Z 1 UmgrStG:** „Zum Vermögen zählen nur 1. Betriebe und Teilbetriebe, die der Einkunftserzielung gemäß § 2 Abs. 3 Z 1 bis 3 des Einkommensteuergesetzes 1988 dienen,
  wenn sie zu einem Stichtag eingebracht werden, zu dem eine Bilanz (§ 4 Abs. 1 des Einkommensteuergesetzes 1988) für den gesamten Betrieb des Einbringenden vorliegt“.
* **§ 12 Abs 2 Z 3 UmgrStG:** „Kapitalanteile, das sind Anteile an inländischen und vergleichbaren ausländischen Kapitalgesellschaften sowie Erwerbs- und Wirtschaftsgenossenschaften,
  […] – wenn sie mindestens ein Viertel des gesamten Nennkapitals oder des rechnerischen Wertes der Gesamtanteile umfassen oder – wenn die eingebrachten Anteile der übernehmenden
  Gesellschaft für sich oder gemeinsam mit ihr bereits vor der Einbringung gehörenden Anteilen unmittelbar die Mehrheit der Stimmrechte an der Gesellschaft, deren Anteile eingebracht
  werden, vermitteln oder erweitern.“
* **§ 13 Abs 1 Satz 1 bis 3 UmgrStG:** „Einbringungsstichtag ist der Tag, zu dem das Vermögen mit steuerlicher Wirkung auf die übernehmende Körperschaft übergehen soll. Der Stichtag kann
  auch auf einen Zeitpunkt vor Unterfertigung des Einbringungsvertrages rückbezogen werden. In jedem Fall ist innerhalb einer Frist von neun Monaten nach Ablauf des Einbringungsstichtages
  (§ 108 der Bundesabgabenordnung) – die Anmeldung der Einbringung im Wege der Sachgründung bzw. einer Kapitalerhöhung zur Eintragung in das Firmenbuch und – in den übrigen Fällen die Meldung
  der Einbringung bei dem für die Erhebung der Körperschaftsteuer der übernehmenden Körperschaft zuständigen Finanzamt vorzunehmen.“
* **§ 13 Abs 1 Satz 5 UmgrStG:** „Erfolgt die Anmeldung oder Meldung nach Ablauf der genannten Frist, gilt als Einbringungsstichtag der Tag des Abschlusses des Einbringungsvertrages, wenn dies
  innerhalb einer Frist von neun Monaten nach Ablauf des Ersatzstichtages (§ 108 BAO) dem für die Erhebung der Körperschaftsteuer der übernehmenden Körperschaft zuständigen Finanzamt
  gemeldet wird und die in § 12 Abs. 1 genannten Voraussetzungen auf den Ersatzstichtag vorliegen.“
* **§ 13 Abs 2 Satz 1 UmgrStG:** „Einbringungsstichtag kann nur ein Tag sein, zu dem das einzubringende Vermögen dem Einbringenden zuzurechnen war.“
* **§ 14 Abs 1 Satz 1 und 2 UmgrStG:** „Bei der Einbringung von Betrieben und Teilbetrieben endet für das eingebrachte Vermögen das Wirtschaftsjahr des Einbringenden mit dem Einbringungsstichtag.
  Dabei ist das Betriebsvermögen mit dem Wert anzusetzen, der sich nach den steuerrechtlichen Vorschriften über die Gewinnermittlung ergibt.“
* **§ 16 Abs 1 Satz 1 UmgrStG:** „Der Einbringende hat das in § 15 genannte Vermögen in der Einbringungsbilanz (oder im Einbringungsvertrag) und einzubringende Kapitalanteile im Einbringungsvertrag
  mit den in § 14 Abs. 1 genannten Werten anzusetzen (Buchwerteinbringung).“
* **§ 16 Abs 5 Z 2 UmgrStG:** „Neben der in Z 1 genannten Passivpost kann eine weitere Passivpost für vorbehaltene Entnahmen in folgender Weise gebildet werden: – Auszugehen ist vom positiven
  Verkehrswert am Einbringungsstichtag (§ 12 Abs. 1). – Sämtliche Veränderungen auf Grund der Inanspruchnahme der Z 1, Z 3 und Z 4 und der nicht nach Z 1 rückbezogenen Entnahmen sind zu berücksichtigen,
  sofern diese Veränderungen insgesamt zu einer Verminderung des Verkehrswertes führen. – Der sich danach ergebende Betrag ist höchstens in Höhe von 50% anzusetzen.“
* **§ 18 Abs 1 Z 1 Satz 1 und Z 4 UmgrStG:** „Sie hat das eingebrachte Vermögen mit den für den Einbringenden nach § 16 maßgebenden Werten anzusetzen. […] 4. Sie ist im Rahmen einer Buchwerteinbringung für Zwecke
  der Gewinnermittlung so zu behandeln, als ob sie Gesamtrechtsnachfolger wäre.“
* **§ 19 Abs 1 und Abs 2 Z 3 UmgrStG:** „Die Einbringung muß ausschließlich gegen Gewährung von neuen Anteilen an der übernehmenden Körperschaft erfolgen. (2) Die Gewährung von neuen Anteilen kann unterbleiben,
  […] 3. soweit die übernehmende Körperschaft zum Zweck der Rundung auf volle Beteiligungsprozentsätze bare Zuzahlungen leistet, sofern diese 10% des Gesamtnennbetrages der neuen Anteile nicht übersteigen“.
* **§ 20 Abs 1 Satz 1 und Abs 2 Z 1 und 3 UmgrStG:** „Neue Anteile gelten mit dem Beginn des dem Einbringungsstichtag folgenden Tages als angeschafft. […] (2) Für die Bewertung der Anteile und der sonstigen
  Gegenleistung im Sinne des Abs. 1 gilt Folgendes: 1. Im Falle der Gewährung von Anteilen im Sinne des § 19 Abs. 1 und Abs. 2 Z 1 und 2 gilt der nach den §§ 16 und 17 maßgebende Wert der Sacheinlage als deren
  Anschaffungskosten. […] 3. Zuzahlungen im Sinne des § 19 Abs. 2 Z 3 kürzen beim Empfänger die Anschaffungskosten oder Buchwerte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UmgrStG §13" --gericht Vwgh --text` (7 Treffer) und `"UmgrStG §12"` (39 Treffer, die ersten zehn gelesen).
* **VwGH Ro 2016/15/0032 (ECLI:AT:VWGH:2018:RO2016150032.J01):** „Bei der - dem Steuerrecht im Allgemeinen fremden - Rückwirkung (auf den Einbringungsstichtag nach § 13 UmgrStG) handelt es sich erst um die Rechtsfolge einer
  Umgründung nach UmgrStG. Erst wenn die für eine Umgründung nach UmgrStG erforderlichen Voraussetzungen vorliegen, kommt die im UmgrStG normierte Rückwirkungsfiktion zum Tragen oder - im Falle einer Umgründung, die sich
  nachträglich als missglückt erweist - auch nicht.“
* **VwGH 2009/13/0154 (ECLI:AT:VWGH:2014:2009130154.X01):** „Kommt Art. III UmgrStG nach Auffassung der Abgabenbehörde ("missglückte" Einbringung) nicht zur Anwendung, richtet sich die Beurteilung des Einbringungsvorgangs
  nach dem allgemeinen Steuerrecht. Nach § 6 Z 14 lit. b EStG 1988 stellt die Einbringung einen Tauschvorgang dar, der als Veräußerung und Anschaffung zu behandeln ist, sodass es zur Aufdeckung der im eingebrachten Vermögen
  enthaltenen stillen Reserven und damit zur Gewinnrealisierung kommt“. Das Modell rechnet die missglückte Einbringung deshalb als Aufdeckung (`aufdeckungsgewinn`).
* **VwGH 2009/13/0154 (ECLI:AT:VWGH:2014:2009130154.X02):** „Maßgeblich für die Zurechnung ist daher das wirtschaftliche Eigentum am einzubringenden Vermögen“ (zu § 13 Abs 2: die Zurechnung zum Einbringenden am Stichtag;
  im Modell der Parameter stichtag des Sachverhalts, nicht gerechnet).
* **VwGH Ra 2025/13/0080 (ECLI:AT:VWGH:2026:RA2025130080.L09, Hinweis auf Stammrechtssatz Ro 2018/15/0002):** „[…] ist aber auch der gemeine Wert eines Betriebs oder Teilbetriebs grundsätzlich als Fortführungswert unter Einschluss von
  Firmenwertkomponenten zu bestimmen, wobei der Zerschlagungs- oder Liquidationswert die Wertuntergrenze darstellt“ (zum Wert der Gegenleistung; der gemeine Wert ist im Modell ein Parameter).

## Befunde

* **Eine missglückte Einbringung deckt die stillen Reserven auf (`missglueckt_deckt_auf`):** Ist eine der Voraussetzungen nicht erfüllt (kein positiver Verkehrswert, nicht begünstigtes Vermögen, unzulässige Gegenleistung, Frist versäumt), gilt nach VwGH
  2009/13/0154 das allgemeine Steuerrecht: Tausch, Gewinnrealisierung. Im Beispiel (`beispiel_missglueckt_koest`) kostet das bei einer Körperschaft als Einbringender 138 000 Euro Körperschaftsteuer auf 600 000 Euro stille Reserven (Körperschaftsteuer 2026, übrige
  Einkünfte null), bei einer Buchwerteinbringung nichts.
* **Die stillen Reserven wandern in die Anteile (`reserven_wandern_in_die_anteile`):** Die Anschaffungskosten der neuen Anteile sind der Buchwert (§ 20 Abs 2 Z 1); der Verkehrswert der Anteile übersteigt sie um dieselben stillen Reserven, die bei der Einbringung nicht
  versteuert wurden.
* **Ein negativer oder fehlender Verkehrswert genügt nie (`anwendbar_verlangt_verkehrswert`):** Ohne positiven Verkehrswert am Stichtag und am Vertragstag ist eine Einbringung nie anwendbar.
* **Die Neun-Monats-Frist rechnet nach § 108 BAO (`beispiel_stichtag`):** Stichtag 31. Dezember 2025 gibt den 30. September 2026; Stichtag 20. Dezember 2025 den 20. September 2026, einen Sonntag, daher den 21. September 2026. Wer sie versäumt, kann mit Vertragsabschluss als Ersatzstichtag
  nur retten, was binnen neun Monaten danach gemeldet wird und am Ersatzstichtag alle Voraussetzungen erfüllt.
* **Rundungszuzahlung bis ein Zehntel (`zuzahlung_hoechstens_zehn_prozent`):** Bare Zuzahlungen sind nur zum Zweck der Rundung auf volle Beteiligungsprozentsätze und nur bis 10 Prozent des Gesamtnennbetrags der neuen Anteile unschädlich
  (§ 19 Abs 2 Z 3). Das Modell nimmt als Eingabe `neueAnteileMitRundungszuzahlung` an, dass der Zweck der Rundung vorliegt; jede andere Barzahlung ist `andere` (unzulässig).

**Annahmen:** Beträge sind ganze Cent. Überschreitet die Zuzahlung die zehn Prozent, wird die **ganze** Einbringung als nicht nach Art III begünstigt („missglückt“) behandelt (Lesart; der Wortlaut „soweit … sofern“ sagt nicht ausdrücklich, ob nur der Mehrbetrag schadet; im RIS keine Rechtsprechung dazu gefunden, VwGH Ra 2020/15/0005 sagt nur, dass die Ausnahmen des Abs 2 „taxativ aufgezählt“ sind). **Beleg (Erlass, keine Entscheidung):** Die Umgründungssteuerrichtlinien 2002 des BMF sagen in Rz 1055 (Abschnitt 3.6.4.4.4 „Verletzung der Anwendungsvoraussetzungen“): „Bare Zuzahlungen, die nicht neben der Gewährung neuer Anteile oder in einem das gesetzlich vorgegebene Ausmaß überschreitenden Ausmaß geleistet werden, stellen eine dem § 19 UmgrStG widersprechende Gegenleistung dar, sodass die Einbringung nicht unter Art. III UmgrStG fallen kann.“ Das deckt die Lesart der ganzen Einbringung. Der Wortlaut wurde über eine Wiedergabe der Richtlinien auf forum-media.at gelesen, nicht im Findok des BMF; welche Fassung der Richtlinien (zuletzt geändert durch Erlass vom 16. 12. 2025) gemeint ist, ist nicht geklärt. Ein Erlass bindet die Gerichte nicht; eine Entscheidung des VwGH oder BFG zur Rechtsfolge wurde nicht gefunden. Der gemeine Wert der Gegenleistung wird dem gemeinen Wert des Vermögens gleichgesetzt (die Gegenleistung ist ausgewogen). Die Frist von neun Monaten nach Ablauf des Stichtages wird mit dem Stichtag als maßgebendem Tag nach § 108 Abs 2 BAO gerechnet (Fristende
am entsprechenden Tag des neunten Monats, mit Klemmung am Monatsende), dazu die Verschiebung nach § 108 Abs 3 BAO (Lesart, so wird sie üblicherweise gelesen; keine Rechtsprechung im RIS gefunden). Als Kalender dient `AVG.Fristen.kalender2026`. Die
Körperschaftsteuer ist die auf das Kalenderjahr; der Gewinn aus der Aufdeckung ist das gesamte Einkommen.

## Nicht modelliert

* Die Einbringungsbilanz (§ 15), Betriebe, die nicht der Einkunftserzielung dienen, die Anforderungen an Teilbetrieb und Mitunternehmeranteil im Einzelnen, Kapitalanteile aus dem Privatvermögen (§ 17: Anschaffungskosten nach § 27a Abs 3 Z 2 EStG), der Anteilstausch mit ausländischen Gesellschaften
  (§ 16 Abs 1a), die Einschränkung des Besteuerungsrechts (§ 16 Abs 2 bis 4), die Rückbeziehung von Entnahmen und Einlagen im Einzelnen (§ 16 Abs 5 Z 1, 3 bis 5), der Grund und Boden (§ 16 Abs 6), die Ausschüttungsfiktion (§ 18 Abs 2), Entgeltvereinbarungen (§ 18 Abs 3), internationale
  Schachtelbeteiligungen, Verlustabzug (§ 21), die Gegenleistungen nach § 19 Abs 2 Z 1, 2, 4 bis 6 im Einzelnen (nur als Auswahl der Ziffer), die weiteren Rechtsfolgen (§ 22; die Grunderwerbsteuer: `AustrianLawLean.UmgrStG.Grunderwerbsteuer`) und die Gebührenbefreiung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UmgrStG.Einbringung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum

/-! ## Begünstigtes Vermögen (§ 12 Abs 2) -/

/-- Das einzubringende Vermögen im Sinn des § 12 Abs 2 (Auswahl). -/
inductive Vermoegen where
  /-- Z 1: Betrieb oder Teilbetrieb; `bilanzFuerGesamtbetrieb`: zum Stichtag liegt eine Bilanz für den gesamten Betrieb des Einbringenden vor. -/
  | betriebOderTeilbetrieb (bilanzFuerGesamtbetrieb : Bool)
  /-- Z 2: Mitunternehmeranteil; `bilanzDerMitunternehmerschaft`: zum Stichtag liegt eine Bilanz der Mitunternehmerschaft vor. -/
  | mitunternehmeranteil (bilanzDerMitunternehmerschaft : Bool)
  /-- Z 3: Kapitalanteil; `anteilPromille`: Anteil am gesamten Nennkapital in Promille; `mehrheitDerStimmrechte`: Die eingebrachten Anteile (gemeinsam mit bereits
      gehaltenen der übernehmenden Gesellschaft) vermitteln oder erweitern unmittelbar die Mehrheit der Stimmrechte. -/
  | kapitalanteil (anteilPromille : Nat) (mehrheitDerStimmrechte : Bool)
  /-- Anderes Vermögen (etwa einzelne Wirtschaftsgüter): zählt nicht zum Vermögen (§ 12 Abs 2: „nur“). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 12 Abs 2: Zählt das Vermögen zum begünstigten Vermögen? Kapitalanteile mit mindestens einem Viertel (250 Promille) oder mit Stimmenmehrheit. -/
def beguenstigt : Vermoegen → Bool
  | .betriebOderTeilbetrieb b => b
  | .mitunternehmeranteil b => b
  | .kapitalanteil p m => decide (250 ≤ p) || m
  | .sonstiges => false

/-! ## Gegenleistung (§ 19) -/

/-- Die Gegenleistung für die Einbringung (§ 19). -/
inductive Gegenleistung where
  /-- Abs 1: ausschließlich neue Anteile an der übernehmenden Körperschaft. -/
  | neueAnteile
  /-- Abs 2 Z 3: neue Anteile und bare Zuzahlung zur Rundung auf volle Beteiligungsprozentsätze; Zuzahlung und Gesamtnennbetrag der neuen Anteile in Cent. -/
  | neueAnteileMitRundungszuzahlung (zuzahlung gesamtnennbetrag : Nat)
  /-- Abs 2: die Gewährung neuer Anteile unterbleibt aus dem Grund der Ziffer `ziffer` (1, 2, 4, 5 oder 6; Z 3 ist die Rundungszuzahlung). -/
  | gewaehrungUnterbleibt (ziffer : Nat)
  /-- Jede andere Gegenleistung (Barzahlung, Darlehen, Sonstiges): nicht zulässig. -/
  | andere
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und 2: Ist die Gegenleistung zulässig? Die Zuzahlung darf 10 Prozent des Gesamtnennbetrags der neuen Anteile nicht übersteigen
    (`zuzahlung * 10 ≤ nennbetrag`). -/
def gegenleistungZulaessig : Gegenleistung → Bool
  | .neueAnteile => true
  | .neueAnteileMitRundungszuzahlung z n => decide (z * 10 ≤ n)
  | .gewaehrungUnterbleibt z => z == 1 || z == 2 || z == 4 || z == 5 || z == 6
  | .andere => false

/-- Befund (§ 19 Abs 2 Z 3): Die Rundungszuzahlung ist genau dann zulässig, wenn sie höchstens ein Zehntel des Gesamtnennbetrags ist (ausgewiesen: entfaltet die Definition). -/
theorem zuzahlung_hoechstens_zehn_prozent (z n : Nat) :
    gegenleistungZulaessig (.neueAnteileMitRundungszuzahlung z n) = true ↔ z * 10 ≤ n := by
  simp [gegenleistungZulaessig]

/-- Beispiel: Gesamtnennbetrag 1 000 000 Euro (100 000 000 Cent): Zuzahlung 100 000 Euro (genau zehn Prozent) zulässig, 100 000,01 Euro nicht; eine Barzahlung ist unzulässig. -/
theorem beispiel_zuzahlung :
    gegenleistungZulaessig (.neueAnteileMitRundungszuzahlung 10000000 100000000) = true ∧
    gegenleistungZulaessig (.neueAnteileMitRundungszuzahlung 10000001 100000000) = false ∧
    gegenleistungZulaessig .andere = false ∧ gegenleistungZulaessig .neueAnteile = true ∧
    gegenleistungZulaessig (.gewaehrungUnterbleibt 5) = true ∧
    gegenleistungZulaessig (.gewaehrungUnterbleibt 3) = false := by
  decide

/-! ## Einbringungsstichtag und Neun-Monats-Frist (§ 13 Abs 1) -/

/-- Wie sich der Einbringungsstichtag nach § 13 Abs 1 ergibt. -/
inductive Stichtag where
  /-- Anmeldung oder Meldung binnen neun Monaten nach Ablauf des Stichtages: Der vereinbarte Stichtag gilt. -/
  | gilt
  /-- Fristversäumnis, aber Meldung binnen neun Monaten nach Ablauf des Ersatzstichtages: der Tag des Vertragsabschlusses gilt als Einbringungsstichtag. -/
  | ersatzstichtag
  /-- Weder Stichtag noch Ersatzstichtag erreichbar: keine Rückwirkung; die Einbringung ist nicht nach Art III begünstigt. -/
  | versaeumt
  deriving DecidableEq, Repr

/-- § 13 Abs 1 Satz 3 (Lesart): Das Ende der Frist von neun Monaten nach Ablauf des Stichtages: nach § 108 BAO (`BAO.Fristen.fristEnde`) mit dem Stichtag als maßgebendem Tag. -/
def fristEnde (k : AVG.Fristen.Kalender) (stichtag : Datum) : AVG.Fristen.Tag :=
  BAO.Fristen.fristEnde k (.monate 9) stichtag

/-- § 13 Abs 1 Satz 3 bis 5: Ob der Stichtag gilt, der Vertragsabschluss als Ersatzstichtag gilt oder keines von beiden. `anmeldung`: Tag der Anmeldung zum Firmenbuch oder der
    Meldung beim Finanzamt; `ersatzMeldung`: Tag der Meldung des Ersatzstichtages beim Finanzamt, falls sie erfolgt; `voraussetzungenAmErsatzstichtag`: die Voraussetzungen des § 12 Abs 1
    liegen am Vertragstag vor. -/
def stichtagsregel (k : AVG.Fristen.Kalender) (stichtag vertrag anmeldung : Datum) (ersatzMeldung : Option Datum)
    (voraussetzungenAmErsatzstichtag : Bool) : Stichtag :=
  if anmeldung.toTag ≤ fristEnde k stichtag then .gilt
  else
    match ersatzMeldung with
    | some m => if m.toTag ≤ fristEnde k vertrag && voraussetzungenAmErsatzstichtag then .ersatzstichtag else .versaeumt
    | none => .versaeumt

/-- Befund (§ 13 Abs 1): Alle drei Ausgänge an einem Beispiel mit Stichtag 31. Dezember 2025 und Vertragsabschluss 15. September 2026: Anmeldung am 30. September 2026 wahrt die Frist; am
    1. Oktober 2026 ist sie versäumt, mit Ersatzmeldung am 15. Juni 2027 (der Tag neun Monate nach dem Vertragstag) gilt der Ersatzstichtag, einen Tag später nicht; ohne die Voraussetzungen am Ersatzstichtag
    nicht. Stichtag 20. Dezember 2025: Das Fristende ist ein Sonntag (20. September 2026) und verschiebt sich auf den Montag, 21. September 2026. -/
theorem beispiel_stichtag :
    stichtagsregel AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 9, 15⟩ ⟨2026, 9, 30⟩ none true = .gilt ∧
    stichtagsregel AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ (some ⟨2027, 6, 15⟩) true = .ersatzstichtag ∧
    stichtagsregel AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ (some ⟨2027, 6, 16⟩) true = .versaeumt ∧
    stichtagsregel AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ (some ⟨2027, 6, 15⟩) false = .versaeumt ∧
    stichtagsregel AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩ ⟨2026, 9, 15⟩ ⟨2026, 10, 1⟩ none true = .versaeumt ∧
    fristEnde AVG.Fristen.kalender2026 ⟨2025, 12, 20⟩ = Datum.toTag ⟨2026, 9, 21⟩ ∧
    stichtagsregel AVG.Fristen.kalender2026 ⟨2025, 12, 20⟩ ⟨2026, 9, 15⟩ ⟨2026, 9, 21⟩ none true = .gilt ∧
    stichtagsregel AVG.Fristen.kalender2026 ⟨2025, 12, 20⟩ ⟨2026, 9, 15⟩ ⟨2026, 9, 22⟩ none true = .versaeumt := by
  decide

/-- Befund (§ 13 Abs 1 Satz 5): Ein Ersatzstichtag gibt es nur, wenn die Voraussetzungen des § 12 Abs 1 am Vertragstag vorliegen: ohne sie ist das Ergebnis höchstens „gilt“ (dann ohne
    Fristversäumnis) oder „versäumt“, nie der Ersatzstichtag. -/
theorem ersatzstichtag_nur_mit_voraussetzungen (k : AVG.Fristen.Kalender) (s v a : Datum) (m : Option Datum) :
    stichtagsregel k s v a m false ≠ .ersatzstichtag := by
  unfold stichtagsregel
  split
  · simp
  · split <;> simp

/-! ## Voraussetzungen und Ergebnis (§ 12) -/

/-- Warum eine Einbringung nicht unter Art III fällt. -/
inductive Grund where
  /-- Kein schriftlicher Einbringungsvertrag (§ 12 Abs 1). -/
  | keinSchriftlicherVertrag
  /-- Das Vermögen wird nicht tatsächlich übertragen (§ 12 Abs 1). -/
  | nichtTatsaechlichUebertragen
  /-- Das Vermögen hat am Stichtag oder am Vertragstag keinen positiven Verkehrswert (§ 12 Abs 1 Satz 2). -/
  | keinPositiverVerkehrswert
  /-- Das Vermögen zählt nicht zum begünstigten Vermögen (§ 12 Abs 2). -/
  | vermoegenNichtBeguenstigt
  /-- Die Gegenleistung ist nach § 19 nicht zulässig. -/
  | gegenleistungUnzulaessig
  /-- Die Frist des § 13 Abs 1 ist versäumt und auch der Ersatzstichtag nicht gewahrt. -/
  | stichtagVersaeumt
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Voraussetzungen der Einbringung. -/
inductive Ergebnis where
  /-- Art III ist anzuwenden; bei Buchwerteinbringung werden keine stillen Reserven aufgedeckt (§ 16 Abs 1). -/
  | anwendbar
  /-- „Missglückte“ Einbringung: Art III ist nicht anzuwenden, es gilt das allgemeine Steuerrecht (VwGH 2009/13/0154). -/
  | missglueckt (grund : Grund)
  deriving DecidableEq, Repr

/-- Sachverhalt einer Einbringung. -/
structure Sachverhalt where
  /-- Das Vermögen. -/
  vermoegen : Vermoegen
  /-- Es gibt einen schriftlichen Einbringungsvertrag. -/
  schriftlicherVertrag : Bool
  /-- Das Vermögen wird tatsächlich übertragen. -/
  tatsaechlichUebertragen : Bool
  /-- Verkehrswert des Vermögens am Einbringungsstichtag (Cent). -/
  verkehrswertStichtag : Int
  /-- Verkehrswert am Tag des Abschlusses des Einbringungsvertrages (Cent). -/
  verkehrswertVertrag : Int
  /-- Die Gegenleistung. -/
  gegenleistung : Gegenleistung
  /-- Ob der Stichtag oder der Ersatzstichtag gilt (aus `stichtagsregel`). -/
  stichtag : Stichtag

/-- § 12 Abs 1 Satz 2: Das Vermögen hat am Einbringungsstichtag und am Tag des Vertragsabschlusses einen positiven Verkehrswert. -/
def verkehrswertPositiv (s : Sachverhalt) : Bool := decide (0 < s.verkehrswertStichtag) && decide (0 < s.verkehrswertVertrag)

/-- § 12 Abs 1 und 2, § 13 Abs 1, § 19: Die Voraussetzungen der Einbringung, in der Reihenfolge des Gesetzes; der erste fehlende Punkt gibt den Grund. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  if s.schriftlicherVertrag = false then .missglueckt .keinSchriftlicherVertrag
  else if s.tatsaechlichUebertragen = false then .missglueckt .nichtTatsaechlichUebertragen
  else if verkehrswertPositiv s = false then .missglueckt .keinPositiverVerkehrswert
  else if beguenstigt s.vermoegen = false then .missglueckt .vermoegenNichtBeguenstigt
  else if gegenleistungZulaessig s.gegenleistung = false then .missglueckt .gegenleistungUnzulaessig
  else if s.stichtag = .versaeumt then .missglueckt .stichtagVersaeumt
  else .anwendbar

/-- Hauptsatz (Gleichwertigkeit): Die Einbringung ist genau dann anwendbar, wenn alle sieben Voraussetzungen erfüllt sind: schriftlicher Vertrag, tatsächliche Übertragung, positiver
    Verkehrswert am Stichtag und am Vertragstag, begünstigtes Vermögen, zulässige Gegenleistung, nicht versäumter Stichtag. -/
theorem pruefe_anwendbar_iff (s : Sachverhalt) :
    pruefe s = .anwendbar ↔
      (s.schriftlicherVertrag = true ∧ s.tatsaechlichUebertragen = true ∧
        verkehrswertPositiv s = true ∧
        beguenstigt s.vermoegen = true ∧ gegenleistungZulaessig s.gegenleistung = true ∧ s.stichtag ≠ .versaeumt) := by
  unfold pruefe
  by_cases a : s.schriftlicherVertrag = true <;> by_cases b : s.tatsaechlichUebertragen = true <;>
    by_cases c : verkehrswertPositiv s = true <;>
    by_cases d : beguenstigt s.vermoegen = true <;> by_cases e : gegenleistungZulaessig s.gegenleistung = true <;>
    by_cases f : s.stichtag = .versaeumt <;> simp_all

/-- Hauptsatz: Eine anwendbare Einbringung hat einen positiven Verkehrswert am Stichtag und am Vertragstag (§ 12 Abs 1 Satz 2). -/
theorem anwendbar_verlangt_verkehrswert (s : Sachverhalt) (h : pruefe s = .anwendbar) :
    0 < s.verkehrswertStichtag ∧ 0 < s.verkehrswertVertrag := by
  have := ((pruefe_anwendbar_iff s).1 h).2.2.1
  simpa [verkehrswertPositiv] using this

/-- Hauptsatz: Eine anwendbare Einbringung hat begünstigtes Vermögen und eine zulässige Gegenleistung. -/
theorem anwendbar_verlangt_vermoegen_und_gegenleistung (s : Sachverhalt) (h : pruefe s = .anwendbar) :
    beguenstigt s.vermoegen = true ∧ gegenleistungZulaessig s.gegenleistung = true :=
  let ⟨_, _, _, h4, h5, _⟩ := (pruefe_anwendbar_iff s).1 h
  ⟨h4, h5⟩

/-- Befund (Kapitalanteil): Ein Kapitalanteil zählt mit 250 Promille (ein Viertel) oder mit Stimmenmehrheit, mit 249 Promille ohne Mehrheit nicht. -/
theorem kapitalanteil_ein_viertel :
    beguenstigt (.kapitalanteil 250 false) = true ∧ beguenstigt (.kapitalanteil 249 false) = false ∧
    beguenstigt (.kapitalanteil 249 true) = true ∧ beguenstigt .sonstiges = false := by
  decide

/-! ## Buchwert gegen Verkehrswert -/

/-- Der Gewinn aus der Aufdeckung der stillen Reserven (Cent): null bei anwendbarer Einbringung zu Buchwerten; bei missglückter Einbringung (Tausch, § 6 Z 14 lit b EStG,
    VwGH 2009/13/0154) der gemeine Wert abzüglich des Buchwerts (Annahme: der gemeine Wert der Gegenleistung ist der des Vermögens). -/
def aufdeckungsgewinn (e : Ergebnis) (buchwert gemeinerWert : Int) : Int :=
  match e with
  | .anwendbar => 0
  | .missglueckt _ => gemeinerWert - buchwert

/-- Befund: Anwendbar: keine Aufdeckung, gleich wie hoch die stillen Reserven sind; missglückt: die stillen Reserven in voller Höhe. -/
theorem missglueckt_deckt_auf (g : Grund) (b w : Int) :
    aufdeckungsgewinn .anwendbar b w = 0 ∧ aufdeckungsgewinn (.missglueckt g) b w = w - b := by
  simp [aufdeckungsgewinn]

/-- Die Körperschaftsteuer des Jahres `jahr` auf den Aufdeckungsgewinn bei einer Körperschaft als Einbringender, wenn es keine anderen Einkünfte gibt (`none` vor 2023). -/
def koestAufdeckung (jahr : Nat) (gewinn : Int) : Option Nat :=
  KStG.Koerperschaftsteuer.steuerJahr jahr gewinn

/-- Beispiel: Das Vermögen hat einen Buchwert von 400 000 Euro und einen gemeinen Wert von 1 000 000 Euro. Bei anwendbarer Einbringung fällt keine Körperschaftsteuer an; ist sie missglückt (hier: nicht
    zulässige Barzahlung), werden 600 000 Euro aufgedeckt und mit 23 Prozent Körperschaftsteuer 2026 versteuert: 138 000 Euro. -/
theorem beispiel_missglueckt_koest :
    koestAufdeckung 2026 (aufdeckungsgewinn .anwendbar 40000000 100000000) = some 0 ∧
    koestAufdeckung 2026 (aufdeckungsgewinn (.missglueckt .gegenleistungUnzulaessig) 40000000 100000000) = some 13800000 := by
  decide

/-- § 20 Abs 2 Z 1 und 3: Anschaffungskosten der neuen Anteile: der Buchwert der Sacheinlage (§§ 16, 17), gekürzt um eine Rundungszuzahlung (Cent). -/
def anschaffungskosten (buchwert zuzahlung : Int) : Int := buchwert - zuzahlung

/-- Befund: Bei Buchwerteinbringung ohne Zuzahlung bleibt der Unterschied zwischen dem Verkehrswert der neuen Anteile (gleich dem gemeinen Wert des Vermögens) und ihren Anschaffungskosten genau
    die stillen Reserven des eingebrachten Vermögens: Sie sind „verstrickt“ in den Anteilen und werden bei deren Veräußerung besteuert. -/
theorem reserven_wandern_in_die_anteile (buchwert gemeinerWert : Int) :
    gemeinerWert - anschaffungskosten buchwert 0 = gemeinerWert - buchwert := by
  unfold anschaffungskosten; omega

/-- Beispiel: Buchwert 400 000 Euro, Zuzahlung 20 000 Euro: Die Anschaffungskosten der neuen Anteile betragen 380 000 Euro. -/
theorem beispiel_anschaffungskosten :
    anschaffungskosten 40000000 2000000 = 38000000 := by
  decide

/-! ## Vorbehaltene Entnahmen (§ 16 Abs 5 Z 2) -/

/-- § 16 Abs 5 Z 2: Die höchstens zulässige Passivpost für vorbehaltene Entnahmen (Cent): 50 Prozent des Verkehrswerts am Einbringungsstichtag, vermindert um die Veränderungen nach Z 1, 3 und 4 und die nicht
    rückbezogenen Entnahmen, sofern diese zu einer Verminderung führen (`veraenderung` negativ; eine Erhöhung bleibt unberücksichtigt), abgerundet. -/
def vorbehalteneEntnahmeMax (verkehrswert : Nat) (veraenderung : Int) : Nat :=
  (((verkehrswert : Int) + min veraenderung 0).toNat) * 50 / 100

/-- Befund: Die Passivpost beträgt nie mehr als die Hälfte des Verkehrswerts. -/
theorem vorbehaltene_entnahme_hoechstens_haelfte (v : Nat) (d : Int) :
    vorbehalteneEntnahmeMax v d ≤ v * 50 / 100 := by
  unfold vorbehalteneEntnahmeMax
  omega

/-- Beispiel: Verkehrswert 1 000 000 Euro, die Veränderungen vermindern ihn um 200 000 Euro: höchstens 400 000 Euro. Eine Erhöhung um 100 000 Euro ändert nichts (500 000 Euro). -/
theorem beispiel_vorbehaltene_entnahme :
    vorbehalteneEntnahmeMax 100000000 (-20000000) = 40000000 ∧
    vorbehalteneEntnahmeMax 100000000 10000000 = 50000000 := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Ein Teilbetrieb mit Bilanz, positivem Verkehrswert an beiden Tagen, neuen Anteilen als Gegenleistung und rechtzeitiger Anmeldung ist anwendbar; jeder der fünf anderen Gründe
    wird erreicht. -/
theorem beispiel_pruefe :
    let g : Sachverhalt :=
      ⟨.betriebOderTeilbetrieb true, true, true, 100000000, 100000000, .neueAnteile, .gilt⟩
    pruefe g = .anwendbar ∧
    pruefe { g with schriftlicherVertrag := false } = .missglueckt .keinSchriftlicherVertrag ∧
    pruefe { g with tatsaechlichUebertragen := false } = .missglueckt .nichtTatsaechlichUebertragen ∧
    pruefe { g with verkehrswertVertrag := -1 } = .missglueckt .keinPositiverVerkehrswert ∧
    pruefe { g with vermoegen := .betriebOderTeilbetrieb false } = .missglueckt .vermoegenNichtBeguenstigt ∧
    pruefe { g with gegenleistung := .andere } = .missglueckt .gegenleistungUnzulaessig ∧
    pruefe { g with stichtag := .versaeumt } = .missglueckt .stichtagVersaeumt ∧
    pruefe { g with stichtag := .ersatzstichtag } = .anwendbar := by
  decide

end AustrianLawLean.UmgrStG.Einbringung
