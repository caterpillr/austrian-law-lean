import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Krankenanstalten.Anstaltsart

/-!
# Salzburger Krankenanstaltengesetz 2000: wer zahlt, Gebührenrechnung, Verzugszinsen (§§ 65 bis 67 SKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Gesetzesnummer 20000045): § 65 (`LSB40007054`, ab 1. Jänner 2005),
§ 66 (`LSB40007055`, ab 1. Jänner 2005), § 67 (`LSB40019645`, ab 1. August 2017). Quelle: Rechtsinformationssystem des Bundes
(RIS), CC BY 4.0.

* **§ 65 Abs 1:** „Wenn weder der SAGES noch ein Sozialversicherungsträger noch eine Körperschaft öffentlichen Rechtes ganz oder
  teilweise für die Anstaltspflege eines Patienten aufkommt, hat der Patient die Pflegegebühren bzw LKF-Gebühren und
  Sondergebühren selbst zu bezahlen, wenn nicht nach Maßgabe des Abs 2 eine andere Person für ihn zur Zahlung verpflichtet ist.“
* **§ 66 Abs 1:** „Der Rechtsträger einer öffentlichen Krankenanstalt hat nach Beendigung des Pflegefalles den zur Zahlung der
  Pflegegebühren bzw LKF-Gebühren und Sondergebühren sowie des Kostenbeitrages Verpflichteten eine Gebührenrechnung
  (Behandlungsgebührenverrechnung) bzw Kostenbeitragsrechnung (§ 62) mit der Aufforderung zu übermitteln, den ausgewiesenen Betrag
  binnen zwei Wochen zu bezahlen.“ Satz 2: „Er kann jedoch bereits nach einer Anstaltspflege von 30 Tagen in der gleichen Weise
  eine Zwischenrechnung legen.“
* **§ 67 Abs 1:** „Rückständige Pflegegebühren bzw LKF-Gebühren und Sondergebühren einschließlich jener für Begleitpersonen von
  Patienten sowie Kostenbeiträge sind mit dem Tag der Vorschreibung durch die öffentliche Krankenanstalt fällig.“
* **§ 67 Abs 3:** „Ein Verwaltungsvollstreckungsverfahren kann durchgeführt werden, wenn dies der Rechtsträger der öffentlichen
  Krankenanstalt unter Vorlage eines Rückstandsausweises beantragt. Das Verwaltungsvollstreckungsverfahren ist einzustellen, wenn
  der Verpflichtete die behauptete Leistungspflicht dem Grund oder der Höhe nach bestreitet“
* **§ 67 Abs 4:** „Gesetzliche Verzugszinsen können nach Ablauf von sechs Wochen ab dem Fälligkeitstag verrechnet werden.“

**Öffentlich oder privat:** §§ 65 bis 67 stehen im Abschnitt über öffentliche Anstalten. Bis Ende 2012 übernahm § 80 SKAG für
alle privaten § 65 und § 67 Abs 1 und 4 sinngemäß (`LSB40007059`, `LSB40007364`, `LSB40012568`); seit 1. Jänner 2013 nur noch
§ 67 Abs 1 und 4 für gemeinnützige private (`LSB40014396`, `LSB40023179`: Abs 2). § 66 (Rechnung, Zahlungsfrist) und § 67
Abs 3 (Verwaltungsvollstreckung) stehen in keiner Fassung darin. Wo die Verweisnorm eine Vorschrift nicht nennt, gibt die Funktion
`offen`.

## Stichtage

Alle Funktionen dieser Datei rechnen die Fassung ab 1. Jänner 2005 und geben davor `offen`: der Tag der Rechnung, der Fälligkeit
oder der Entscheidung. Die zwei Wochen und die sechs Wochen stehen schon in den Fassungen vom 26. Februar 2000. Die Fassung von
§ 67 bis 31. Juli 2017 nennt in Abs 3 ‚§ 1 Abs 1 Z 3 VVG‘ statt ‚Z 4‘; an den gerechneten Fristen ändert das nichts.

## Rechtsprechung

Keine Entscheidung zu §§ 65 bis 67 SKAG gefunden (RIS am 25. Dezember 2026): Abfrage nach der Norm ‚SKAG § 67‘ (Justiz, VwGH,
LVwG) ohne Treffer, Suchworte ‚Pflegegebühren Verzugszinsen Salzburg‘ (Justiz, VwGH) ohne Treffer. Die Treffer zu ‚Krankenanstalt‘,
‚Gebührenrechnung‘ und ‚Einspruch‘ betreffen die Steiermark und Niederösterreich (`StKAG/Gebuehren.lean`). Ein Stand der Suche,
kein Beweis, dass es keine gibt.

## Befunde

* **Ein Zuschuss genügt** (aus dem Wortlaut, im Modell als Eingabe geführt): Schon wenn der SAGES, ein Sozialversicherungsträger oder eine Körperschaft
  öffentlichen Rechtes ‚teilweise‘ aufkommt, greift die Zahlungspflicht nach § 65 Abs 1 nicht; § 65 sagt dann nichts über den Rest.
* **Verzugszinsen erst nach sechs Wochen, und nur als Befugnis (`verzugszinsen_grenze_sbg`):** Salzburg sagt ‚können‘, die Steiermark
  in § 85 Abs 1 StKAG ‚sind zu verrechnen‘ (siehe `StKAG/Gebuehren.lean`). Den Unterschied zwischen
  Befugnis und Pflicht tragen nur die Funktionsnamen und der Wortlaut; der Satz prüft den Grenztag.

**Lücke Frühjahr 2020:** Nicht geprüft, ob die COVID-19-Fristengesetze die Zahlungsfrist oder die Verzugszinsen in der Zeit
vom 22. März bis 30. April 2020 gehemmt oder unterbrochen haben; die Antworten für Fristen, die in diese Zeit fallen, sind insoweit
nicht gesichert.

**Annahmen (Lesarten):** (1) Die zwei Wochen laufen ab dem Tag der Übermittlung; der Tag selbst zählt nicht (§ 902 Abs 1 ABGB).
Ob das Ende auf einen Samstag, Sonntag oder Feiertag verschoben wird, sagt § 66 nicht; `rahmen` wählt die Regel, `none` lässt
zwischen dem rechnerischen und dem verschobenen Tag `offen`. (2) ‚Nach Ablauf von sechs Wochen‘ heißt ab dem 43. Tag nach dem
Fälligkeitstag; an diesem Ende hängt keine Handlung, es wird nicht verschoben.

## Geltungsbeginn

Siehe ‚Stichtage‘.

## Nicht modelliert

Die Fürsorge bei Hilfsbedürftigkeit (§ 65 Abs 3), das Verbot eines anderen Entgelts (§ 65 Abs 4), die längere Zahlungsfrist und
Teilbeträge in berücksichtigungswürdigen Fällen (§ 66 Abs 2), die Geltendmachung im Gerichtsweg und das Arzthonorar
(§ 67 Abs 2 und 5), die Kostenbeiträge selbst (§ 62, `SKAG/Kostenbeitrag.lean`).

@nicht-modelliert 20000045/p65/abs3: Kostentragung bei Hilfsbedürftigkeit nach Fürsorgerecht.
@nicht-modelliert 20000045/p65/abs4: Verbot anderer Entgelte, Höhe der Entgelte nicht Gegenstand.
@nicht-modelliert 20000045/p66/abs2: längere Zahlungsfrist in berücksichtigungswürdigen Fällen, Ermessen; `bezahltInRegelfrist` rechnet nur die zweiwöchige Frist, wie der Name sagt.
@nicht-modelliert 20000045/p67/abs2: Geltendmachung im Gerichtsweg als Grundregel, Zuständigkeit.
@nicht-modelliert 20000045/p67/abs5: Stellung der Rechnung hinsichtlich des Arzthonorars.
-/

-- Modultabelle: §§ 65 bis 67 SKAG (wer zahlt, Gebührenrechnung, Verzugszinsen, Vollstreckung) | `verzugszinsen_grenze_sbg`

namespace AustrianLawLean.SKAG.Gebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Krankenanstalten

/-! ## Wer zahlt (§ 65) -/

/-- Wer die Pflege- und Sondergebühren zu zahlen hat. -/
inductive Zahler where
  | patient
  /-- eine Person nach § 65 Abs 2 an seiner Stelle. -/
  | anderePerson
  /-- § 65 Abs 1 greift nicht, weil ein öffentlicher Träger (ganz oder teilweise) aufkommt. -/
  | nichtNachAbs1
  | offen
  deriving DecidableEq, Repr

/-- § 65 Abs 1 und 2. `traegerKommtAuf`: SAGES, Sozialversicherungsträger oder Körperschaft öffentlichen Rechts, ganz oder teilweise;
`andereVerpflichtet`: Unterhaltspflichtige, vertraglich Verpflichtete, Verlassenschaft oder Konkursmasse; `hilfsbeduerftig`: bei
Hilfsbedürftigkeit kann die Fürsorge die Gebühren tragen (§ 65 Abs 3, nicht modelliert), dann `offen`.
@key 20000045/p65/abs1
@key 20000045/p65/abs2 -/
def zahler (stichtag : Datum) (art : Anstaltsart) (traegerKommtAuf andereVerpflichtet : Bool) (hilfsbeduerftig : Wertung) :
    Zahler :=
  if Datum.lt stichtag ⟨2005, 1, 1⟩ then .offen
  else if art != .oeffentlich && !Datum.lt stichtag ⟨2013, 1, 1⟩ then .offen
  else if traegerKommtAuf then .nichtNachAbs1
  else if hilfsbeduerftig != .nein then .offen
  else if andereVerpflichtet then .anderePerson else .patient

/-- Ausgewiesen: folgt unmittelbar aus der Eingabe. -/
theorem teilweise_nicht_selbst (s : Datum) (h : Datum.lt s ⟨2005, 1, 1⟩ = false) (a : Bool) (w : Wertung) :
    zahler s .oeffentlich true a w = .nichtNachAbs1 := by
  have hb : (Anstaltsart.oeffentlich != Anstaltsart.oeffentlich) = false := by decide
  simp [zahler, h]

theorem zahler_faelle :
    zahler ⟨2026, 1, 7⟩ .oeffentlich false false .nein = .patient ∧
      zahler ⟨2026, 1, 7⟩ .oeffentlich false true .nein = .anderePerson ∧
      zahler ⟨2026, 1, 7⟩ .oeffentlich false false .offen = .offen ∧
      zahler ⟨2004, 12, 31⟩ .oeffentlich false false .nein = .offen ∧
      zahler ⟨2012, 12, 31⟩ .privat false false .nein = .patient ∧
      zahler ⟨2013, 1, 1⟩ .privat false false .nein = .offen ∧
      zahler ⟨2026, 1, 7⟩ .privatGemeinnuetzig false false .nein = .offen := by
  decide +kernel

/-! ## Fristen bis zu einer Handlung -/

/-- Rechtzeitig am `tag`, wenn die Frist rechnerisch am `ende` endet. `rahmen`: die Regel zur Verschiebung, `none`: offen zwischen
dem rechnerischen Tag und dem nach § 33 Abs 2 AVG bzw. Art 5 EuFrÜb verschobenen. -/
def handlungRechtzeitig (ende tag : Datum) (rahmen : Option Regel) (k : Fristkalender) : Wertung :=
  if Datum.lt ende ⟨2000, 1, 1⟩ || Datum.lt tag ⟨2000, 1, 1⟩ then .offen else
  match rahmen with
  | some r => (r.ende k ende.toTag).rechtzeitig tag.toTag
  | none => (Ende.aus ende.toTag (Nat.max (Regel.ende .avg33 k ende.toTag).spaet (Regel.ende .art5 k ende.toTag).spaet)).rechtzeitig
      tag.toTag

/-! ## Rechnung (§ 66) -/

/-- § 66 Abs 1 Satz 2: eine Zwischenrechnung kann ab 30 Tagen Anstaltspflege gelegt werden.
@key 20000045/p66/abs1/satz2 -/
def zwischenrechnungZulaessig (stichtag : Datum) (art : Anstaltsart) (pflegetage : Nat) : Wertung :=
  if Datum.lt stichtag ⟨2005, 1, 1⟩ then .offen
  else if art != .oeffentlich then .offen else .ofBool (30 ≤ pflegetage)

theorem zwischenrechnung_grenze :
    zwischenrechnungZulaessig ⟨2026, 1, 7⟩ .oeffentlich 29 = .nein ∧ zwischenrechnungZulaessig ⟨2026, 1, 7⟩ .oeffentlich 30 = .ja ∧
      zwischenrechnungZulaessig ⟨2004, 1, 7⟩ .oeffentlich 30 = .offen ∧
      zwischenrechnungZulaessig ⟨2026, 1, 7⟩ .privatGemeinnuetzig 30 = .offen := by
  decide +kernel

/-- § 66 Abs 1 Satz 1: bezahlt am `tag`, noch innerhalb der zwei Wochen ab der Übermittlung? Nur die Regelfrist: eine längere
Frist oder Teilbeträge (§ 66 Abs 2) sind nicht berücksichtigt.
@key 20000045/p66/abs1/satz1 -/
def bezahltInRegelfrist (uebermittlung : Datum) (art : Anstaltsart) (tag : Datum) (rahmen : Option Regel) (k : Fristkalender) :
    Wertung :=
  if Datum.lt uebermittlung ⟨2005, 1, 1⟩ then .offen
  else if art != .oeffentlich then .offen
  else handlungRechtzeitig (Datum.plusTage uebermittlung 14) tag rahmen k

/-- Übermittelt am Montag, 4. Mai 2026: der 18. Mai ist rechtzeitig, der 19. nicht. -/
theorem bezahlt_grenze :
    bezahltInRegelfrist ⟨2026, 5, 4⟩ .oeffentlich ⟨2026, 5, 18⟩ none argKalender = .ja ∧
      bezahltInRegelfrist ⟨2026, 5, 4⟩ .oeffentlich ⟨2026, 5, 19⟩ none argKalender = .nein := by
  decide +kernel

/-- Übermittelt am Samstag, 9. Mai 2026: das rechnerische Ende (23. Mai) ist ein Samstag, der 25. Mai der Pfingstmontag; der
26. Mai ist ohne Rahmen `offen`, mit `keine` zu spät. -/
theorem bezahlt_wochenende :
    bezahltInRegelfrist ⟨2026, 5, 9⟩ .oeffentlich ⟨2026, 5, 23⟩ none argKalender = .ja ∧
      bezahltInRegelfrist ⟨2026, 5, 9⟩ .oeffentlich ⟨2026, 5, 26⟩ none argKalender = .offen ∧
      bezahltInRegelfrist ⟨2026, 5, 9⟩ .oeffentlich ⟨2026, 5, 26⟩ (some .keine) argKalender = .nein ∧
      bezahltInRegelfrist ⟨2026, 5, 9⟩ .oeffentlich ⟨2026, 5, 27⟩ none argKalender = .nein ∧
      bezahltInRegelfrist ⟨2026, 5, 9⟩ .privat ⟨2026, 5, 23⟩ none argKalender = .offen := by
  decide +kernel

/-! ## Verzugszinsen und Vollstreckung (§ 67) -/

/-- § 67 Abs 4: dürfen am `tag` Verzugszinsen verrechnet werden? (Befugnis, keine Pflicht.) Für private ohne Gemeinnützigkeit gilt die
Vorschrift nur für Fälligkeiten vor 2013.
@key 20000045/p67/abs4
@key 20000045/p67/abs1 -/
def verzugszinsenZulaessig (faellig : Datum) (art : Anstaltsart) (tag : Datum) : Wertung :=
  if Datum.lt faellig ⟨2005, 1, 1⟩ then .offen
  else if art == .privat && !Datum.lt faellig ⟨2013, 1, 1⟩ then .offen
  else .ofBool (Datum.lt (Datum.plusTage faellig 42) tag)

theorem verzugszinsen_grenze_sbg :
    verzugszinsenZulaessig ⟨2026, 3, 2⟩ .oeffentlich ⟨2026, 4, 13⟩ = .nein ∧
      verzugszinsenZulaessig ⟨2026, 3, 2⟩ .oeffentlich ⟨2026, 4, 14⟩ = .ja ∧
      verzugszinsenZulaessig ⟨2004, 3, 2⟩ .oeffentlich ⟨2026, 4, 14⟩ = .offen ∧
      verzugszinsenZulaessig ⟨2026, 3, 2⟩ .privatGemeinnuetzig ⟨2026, 4, 14⟩ = .ja ∧
      verzugszinsenZulaessig ⟨2026, 3, 2⟩ .privat ⟨2026, 4, 14⟩ = .offen ∧
      verzugszinsenZulaessig ⟨2012, 3, 2⟩ .privat ⟨2012, 4, 14⟩ = .ja := by
  decide +kernel

/-- § 67 Abs 3: Verwaltungsvollstreckung im Antragsverfahren. -/
inductive Vollstreckung where
  | zulaessig
  /-- ohne Antrag mit Rückstandsausweis. -/
  | keinAntrag
  /-- bei Bestreitung dem Grund oder der Höhe nach einzustellen; der Gerichtsweg bleibt. -/
  | einzustellen
  | offen
  deriving DecidableEq, Repr

/-- § 67 Abs 3; private Anstalten: `offen`.
@key 20000045/p67/abs3 -/
def vollstreckung (stichtag : Datum) (art : Anstaltsart) (antragMitRueckstandsausweis bestritten : Bool) : Vollstreckung :=
  if Datum.lt stichtag ⟨2005, 1, 1⟩ then .offen
  else if art != .oeffentlich then .offen
  else if bestritten then .einzustellen
  else if antragMitRueckstandsausweis then .zulaessig else .keinAntrag

/-- Wer bestreitet, beendet das Verwaltungsvollstreckungsverfahren, auch mit Antrag und Rückstandsausweis. -/
theorem bestritten_einstellen (s : Datum) (h : Datum.lt s ⟨2005, 1, 1⟩ = false) (a : Bool) :
    vollstreckung s .oeffentlich a true = .einzustellen := by
  have hb : (Anstaltsart.oeffentlich != Anstaltsart.oeffentlich) = false := by decide
  simp [vollstreckung, h]

theorem vollstreckung_faelle :
    vollstreckung ⟨2026, 1, 7⟩ .oeffentlich true false = .zulaessig ∧
      vollstreckung ⟨2026, 1, 7⟩ .oeffentlich false false = .keinAntrag ∧
      vollstreckung ⟨2004, 1, 7⟩ .oeffentlich true false = .offen ∧
      vollstreckung ⟨2026, 1, 7⟩ .privatGemeinnuetzig true false = .offen := by
  decide +kernel

example : zahler ⟨2026, 1, 7⟩ .oeffentlich true true .nein = .nichtNachAbs1 :=
  teilweise_nicht_selbst ⟨2026, 1, 7⟩ (by decide +kernel) true _
example : vollstreckung ⟨2026, 1, 7⟩ .oeffentlich true true = .einzustellen :=
  bestritten_einstellen ⟨2026, 1, 7⟩ (by decide +kernel) true
/-- Private ohne Gemeinnützigkeit: die Grenze 1. Jänner 2013 beidseitig. -/
example : verzugszinsenZulaessig ⟨2012, 12, 31⟩ .privat ⟨2013, 3, 1⟩ = .ja ∧
    verzugszinsenZulaessig ⟨2013, 1, 1⟩ .privat ⟨2013, 3, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.SKAG.Gebuehren
