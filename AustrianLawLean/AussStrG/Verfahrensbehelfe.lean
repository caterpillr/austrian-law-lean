import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.VersaeumungWiedereinsetzung
import AustrianLawLean.ZPO.ZustellungZivilprozess
import AustrianLawLean.AussStrG.Geltung

/-!
# Wiedereinsetzung, Akten und Zustellung (§§ 21, 22, 24 AußStrG)

§ 21 verweist auf die ZPO-Wiedereinsetzung (`ZPO.VersaeumungWiedereinsetzung`, ohne § 154), § 22 auf Protokolle, Akten, Sitzungspolizei, Beleidigungen und Strafen (`ZPO.Verhandlungsprotokoll207`, `ZPO.Akten218`, `ZPO.Sitzungspolizei197`, `ZPO.SchriftsatzBeleidigung`, `ZPO.Strafen220`), § 24 auf Zustellung (`ZPO.ZustellungZivilprozess`).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 21 (`NOR40046649`), § 22 (`NOR40046650`), § 24 (`NOR40046652`).

Zitate:
* **§ 21 AußStrG:**
  * § 21: „Die Bestimmungen der Zivilprozessordnung über die Wiedereinsetzung in den vorigen Stand, ausgenommen § 154, sind sinngemäß anzuwenden, wenn der aus der Versäumung einer Frist oder Tagsatzung entstehende Rechtsnachteil nicht durch ein Rechtsmittel oder einen neuen Antrag abgewendet werden kann.“
* **§ 22 AußStrG:**
  * § 22: „Die Bestimmungen der Zivilprozessordnung über Protokolle, Akten sowie die Sitzungspolizei, Beleidigungen in Schriftsätzen und über Strafen sind sinngemäß anzuwenden.“
* **§ 24 AußStrG:**
  * § 24 Abs 1: „Soweit nichts anderes angeordnet ist, sind die Bestimmungen der Zivilprozessordnung über Zustellungen und das Zustellgesetz anzuwenden.“
  * § 24 Abs 2: „Soweit dies zweckmäßig ist, kann das Gericht anordnen, dass ein Geschäftsstück durch einen Gerichtsbediensteten seines Personalstandes in einem anderen Gerichtssprengel zuzustellen ist.“
  * § 24 Abs 3 Satz 1: „Durch öffentliche Bekanntmachung (§ 25 Zustellgesetz) ist zuzustellen, wenn das Gericht das Vorliegen der dafür erforderlichen Voraussetzungen für wahrscheinlich erachtet.“
  * § 24 Abs 3 Satz 2: „Edikte sind in der in § 117 Abs. 2 ZPO angeordneten Weise bekannt zu machen.“
  * § 24 Abs 3 Satz 3: „Darüber hinaus kann von Amts wegen oder auf Antrag eine ortsübliche Bekanntmachung angeordnet werden.“

@nicht-modelliert p22/t1: reine Verweisung auf die ZPO-Module Verhandlungsprotokoll207, Akten218, Sitzungspolizei197, SchriftsatzBeleidigung, Strafen220.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz und VfGH, mit Text, je Paragraf die ersten 50 Treffer (Justiz) bzw. 20 (VfGH). Die Trefferlisten sind nicht vollständig gelesen, wo mehr als 50 Treffer bestehen. Rechtssätze im Wortlaut (Anfang):
* § 21, OGH **RS0120657** (`ECLI:AT:OGH0002:2006:RS0120657`, 9Ob36/06v; 3Ob43/07f; 6Ob224/11a; 2025-12-17): »Die Säumnisvorschrift des § 17 AußStrG gilt zwar nun allgemein im Bereich des Außerstreitgesetzes, entspricht sonst jedoch unverändert § 185 Abs 3 AußStrG aF, sodass auch die dazu ergangene Rechtsprechung fortzuschreiben ist.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Verfahrensbehelfe.wiedereinsetzung`.
* § 22, OGH **RS0128538** (`ECLI:AT:OGH0002:2012:RS0128538`, 1Ob208/12p; 16Ok9/14f; 16Ok10/14b; 2025-04-29): »Dritten Personen steht das Recht auf Akteneinsicht grundsätzlich nur unter den Voraussetzungen des § 22 AußStrG iVm § 219 Abs 2 ZPO zu. Diese Bestimmungen enthalten nicht nur bloße Dienstanweisungen an die Gerichtsbediensteten, sondern haben auch den Zweck, Personen, deren Daten von der rechtswidrigen Verletzung des Amtsgeheimnisses und der amtlichen Akteneinsicht betroffen sind, vor Vermögensnachteilen zu schützen.« Einordnung: nicht modelliert: Akteneinsicht Dritter (§ 219 ZPO).
* § 22, OGH **RS0079198** (`ECLI:AT:OGH0002:1995:RS0079198`, 4Ob553/95; 9Ob237/98p; 7Ob48/03i; 2025-04-29): »Einem Dritten kann Einsichtnahme und Abschriftnahme von Prozessakten gestattet werden, wenn er ein rechtliches Interesse glaubhaft macht, wobei ein allgemeines öffentliches Interesse an Information sowie ein reines Informationsbedürfnis des Einsichtbegehrenden selbst nicht ausreicht.« Einordnung: nicht modelliert: rechtliches Interesse an der Akteneinsicht.
* § 22, OGH **RS0121603** (`ECLI:AT:OGH0002:2006:RS0121603`, 9Ob136/06z; 6Ob229/07f; 10Ob110/07k; 2026-01-27): »Verhängt das Rekursgericht im Außerstreitverfahren eine Ordnungsstrafe, so ist dagegen der Rekurs an den Obersten Gerichtshof, unabhängig von der Höhe der Ordnungsstrafe oder vom Vorliegen einer erheblichen Rechtsfrage, zulässig. Es besteht keine absolute Anwaltspflicht.« Einordnung: nicht modelliert: Rekurs gegen Ordnungsstrafe.
* § 22, OGH **RS0124331** (`ECLI:AT:OGH0002:2008:RS0124331`, 3Ob228/08p; 3Ob19/11g (3Ob37/11d); 10Ob74/11x; 2025-12-18): »Der Verweis auf die Bestimmungen der ZPO in § 22 AußStrG erfasst in Ansehung der für Beleidigungen in Schriftsätzen verhängten Strafen auch § 528 Abs 2 Z 2 ZPO.« Einordnung: nicht modelliert: Rechtsmittel gegen Strafen.
* § 21, OGH 5 Ob 185/15i (`ECLI:AT:OGH0002:2015:0050OB00185.15I.0925.000`): Wo das AußStrG nicht auf die ZPO verweist, ist ein Rückgriff auf sie auch im Weg der Analogie ausgeschlossen. Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Verfahrensbehelfe.wiedereinsetzung`.
* § 24, OGH **RS0006023** (`ECLI:AT:OGH0002:1951:RS0006023`, 1Ob805/51; 3Ob150/59; 1Ob495/50; 2025-05-28): »Auch im Außerstreitverfahren haben Zustellungen, wenn eine Partei eine Bevollmächtigten bestellt hat, an diesen zu erfolgen. Eine daneben auch an die Partei selbst erfolgte Zustellung ist für den Lauf der Rechtsmittelfrist bedeutungslos.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Verfahrensbehelfe.zustellungsempfaenger`.
* § 24, OGH **RS0102501** (`ECLI:AT:OGH0002:1996:RS0102501`, 7Ob645/95; 6Ob286/05k; 10Ob5/13b; 2025-05-28): »§ 93 ZPO gilt auch für das Außerstreitverfahren.« Einordnung: nicht anders modelliert: § 93 ZPO wie im Zivilprozess.

## Befunde

* **Wiedereinsetzung nur, wenn kein anderer Weg hilft (`wiedereinsetzung_nur_ohne_abwendung`); dann gilt die ZPO (`wiedereinsetzung_folgt_zpo`).**

## Annahmen

* Ob ein Rechtsmittel oder neuer Antrag den Nachteil abwendet, ist Eingabe.
* Die Analogie zur ZPO ist mit OGH 5 Ob 185/15i (wohnrechtliche Außerstreitsache) ausgeschlossen; die Entscheidung RS0116275 zu § 190 ZPO und dem VfGH-Verfahren ist zum AußStrG 1854 ergangen.

## Nicht modelliert

* **§ 22:** reine Verweisung.
* **§ 25 Zustellgesetz und § 117 Abs 2 ZPO** als eigene Regeln.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 22, 24 AußStrG, OGH RS0006023, RS0120657 (Wiedereinsetzung, Verweisungen, Zustellung) | `wiedereinsetzung_folgt_zpo`, `rechtzeitig_folgt_zpo`

namespace AustrianLawLean.AussStrG.Verfahrensbehelfe

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.VersaeumungWiedereinsetzung (Wiedereinsetzungsantrag wiedereinsetzungPflicht antragRechtzeitig Einlangen)
open AustrianLawLean.ZPO.ZustellungZivilprozess (Vollmachtsstand Empfaenger zustellungAnNachRechtsprechung)

/-- **§ 21:** Kann die Wiedereinsetzung nach der ZPO (ohne § 154) bewilligt werden? Nur wenn der Rechtsnachteil nicht durch ein Rechtsmittel oder einen neuen Antrag
    abwendbar ist; sonst `ausgeschlossen`: Ohne Verweis des AußStrG gilt die ZPO nicht, auch nicht im Weg der Analogie (OGH 5 Ob 185/15i). Sonst die ZPO (`ZPO.VersaeumungWiedereinsetzung.wiedereinsetzungPflicht`).
    * @key 20003047/p21/t1 -/
def wiedereinsetzung (durchRechtsmittelOderNeuenAntragAbwendbar : Bool) (a : Wiedereinsetzungsantrag) : Ausgang :=
  if durchRechtsmittelOderNeuenAntragAbwendbar then .ausgeschlossen else wiedereinsetzungPflicht a

/-- **§ 21 mit § 148 ZPO:** Ist der Antrag rechtzeitig (14 Tage ab Wegfall des Hindernisses)? Nur im Anwendungsfall des § 21.
    * @key 20003047/p21/t1 -/
def wiedereinsetzungRechtzeitig (durchRechtsmittelOderNeuenAntragAbwendbar : Bool) (k : Fristkalender) (wegfall : Tag)
    (gesetzBestimmtAndereFrist : Bool) (e : Einlangen) : Ausgang :=
  if durchRechtsmittelOderNeuenAntragAbwendbar then .ausgeschlossen else antragRechtzeitig k wegfall gesetzBestimmtAndereFrist e

/-- **§ 24 Abs 1:** Gelten die Zustellvorschriften der ZPO und das Zustellgesetz? Ja, soweit nichts anderes angeordnet ist.
    * @key 20003047/p24/abs1 -/
def zustellrechtAnwendbar (anderesAngeordnet : Bool) : Ausgang :=
  if anderesAngeordnet then .ausgeschlossen else .besteht

/-- **§ 24 Abs 2:** Darf das Gericht die Zustellung durch einen eigenen Bediensteten in einem anderen Sprengel anordnen? Soweit zweckmäßig (Wertung).
    * @key 20003047/p24/abs2 -/
def zustellungDurchBediensteten (zweckmaessig : Wertung) : Ausgang := Ausgang.ausWertung zweckmaessig

/-- **§ 24 Abs 3 Satz 1** (§ 203 Abs 4: bei Entscheidungen nach dem 31. Dezember 2004): Ist durch öffentliche Bekanntmachung (§ 25 ZustG) zuzustellen? Wenn das Gericht
    die Voraussetzungen für wahrscheinlich erachtet.
    * @key 20003047/p24/abs3/satz1 -/
def oeffentlicheBekanntmachung (datumEntscheidung : Datum) (voraussetzungenWahrscheinlich : Wertung) : Option Ausgang :=
  Geltung.nurGeltend 24 3 datumEntscheidung (Ausgang.ausWertung voraussetzungenWahrscheinlich)

/-- Die Bekanntmachungsart. -/
inductive Bekanntmachung where
  /-- Edikt nach § 117 Abs 2 ZPO (Ediktsdatei). -/
  | ediktNach117
  /-- Zusätzliche ortsübliche Bekanntmachung. -/
  | ortsueblich
  deriving DecidableEq, Repr

/-- **§ 24 Abs 3 Satz 2 und 3:** Ist diese Bekanntmachung vorzunehmen? Edikte nach § 117 Abs 2 ZPO; die ortsübliche kann (von Amts wegen oder auf Antrag) angeordnet werden.
    * @key 20003047/p24/abs3/satz2
    * @key 20003047/p24/abs3/satz3 -/
def bekanntmachen (angeordnet : Bool) : Bekanntmachung → Ausgang
  | .ediktNach117 => .besteht
  | .ortsueblich => if angeordnet then .besteht else .nichtGeregelt

/-- **§ 24 Abs 1:** An wen ist zuzustellen, wenn die Partei vertreten ist? Wie im Zivilprozess (`ZPO.ZustellungZivilprozess.zustellungAnNachRechtsprechung`;
    im Außerstreit RS0006023, RS0102501).
    * @key 20003047/p24/abs1 -/
def zustellungsempfaenger (v : Vollmachtsstand) (e : Empfaenger) : Ausgang := zustellungAnNachRechtsprechung v e

theorem wiedereinsetzung_nur_ohne_abwendung (a : Wiedereinsetzungsantrag) : wiedereinsetzung true a = .ausgeschlossen := rfl

theorem wiedereinsetzung_folgt_zpo (a : Wiedereinsetzungsantrag) : wiedereinsetzung false a = wiedereinsetzungPflicht a := rfl

theorem rechtzeitig_folgt_zpo (k : Fristkalender) (w : Tag) (g : Bool) (e : Einlangen) :
    wiedereinsetzungRechtzeitig false k w g e = antragRechtzeitig k w g e ∧ wiedereinsetzungRechtzeitig true k w g e = .ausgeschlossen := ⟨rfl, rfl⟩

theorem zustellung_ausstrg_beispiele :
    zustellrechtAnwendbar false = .besteht ∧ zustellrechtAnwendbar true = .ausgeschlossen ∧
    zustellungDurchBediensteten .ja = .besteht ∧ zustellungDurchBediensteten .nein = .nichtGeregelt ∧
    zustellungDurchBediensteten .offen = .offen ∧ bekanntmachen false .ediktNach117 = .besteht ∧
    bekanntmachen true .ortsueblich = .besteht ∧ bekanntmachen false .ortsueblich = .nichtGeregelt := by decide

theorem bekanntmachung_ausstrg_beispiele :
    oeffentlicheBekanntmachung ⟨2026, 3, 1⟩ .ja = some .besteht ∧ oeffentlicheBekanntmachung ⟨2026, 3, 1⟩ .offen = some .offen ∧
    oeffentlicheBekanntmachung ⟨2004, 12, 31⟩ .ja = none := by decide

theorem bekanntmachung_ab_2005 : oeffentlicheBekanntmachung ⟨2005, 1, 1⟩ .ja = some .besteht := by decide

end AustrianLawLean.AussStrG.Verfahrensbehelfe
