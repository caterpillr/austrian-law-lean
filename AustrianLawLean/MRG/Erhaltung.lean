import AustrianLawLean.Grundlagen.Wertung

/-!
# Wer muss reparieren? Erhaltung im Mietrechtsgesetz (§§ 3, 8 MRG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, Mietrechtsgesetz (Gesetzesnummer `10002531`): § 3 (`NOR40167127`), § 8 (`NOR40167128`).

Zitate:
* **§ 3 Abs 1 MRG:** „Der Vermieter hat nach Maßgabe der rechtlichen, wirtschaftlichen und technischen Gegebenheiten und Möglichkeiten dafür zu sorgen, dass das Haus, die Mietgegenstände und die der gemeinsamen Benützung der Bewohner des Hauses dienenden Anlagen im jeweils ortsüblichen Standard erhalten und erhebliche Gefahren für die Gesundheit der Bewohner beseitigt werden. Im übrigen bleibt § 1096 des allgemeinen bürgerlichen Gesetzbuchs unberührt.“
* **§ 3 Abs 2 Z 1, 2 und 2a MRG:** „die Arbeiten, die zur Erhaltung der allgemeinen Teile des Hauses erforderlich sind;“ „die Arbeiten, die zur Erhaltung der Mietgegenstände des Hauses erforderlich sind; diese Arbeiten jedoch nur dann, wenn es sich um die Behebung von ernsten Schäden des Hauses oder um die Beseitigung einer vom Mietgegenstand ausgehenden erheblichen Gesundheitsgefährdung handelt oder wenn sie erforderlich sind, um einen zu vermietenden Mietgegenstand in brauchbarem Zustand zu übergeben;“ „die Arbeiten, die zur Erhaltung von mitvermieteten Heizthermen, mitvermieteten Warmwasserboilern und sonstigen mitvermieteten Wärmebereitungsgeräten in den Mietgegenständen des Hauses erforderlich sind;“
* **§ 3 Abs 2 Z 3 MRG (Auszug):** „die Arbeiten, die zur Aufrechterhaltung des Betriebes von bestehenden, der gemeinsamen Benützung der Bewohner dienenden Anlagen, wie im besonderen von zentralen Wärmeversorgungsanlagen, Personenaufzügen oder zentralen Waschküchen erforderlich sind, es sei denn, daß alle Mieter des Hauses für die gesamte Dauer ihres Mietvertrages auf die Benützung der Anlage verzichten“
* **§ 8 Abs 1 Satz 2 und 3 MRG:** „Er hat den Mietgegenstand und die für den Mietgegenstand bestimmten Einrichtungen, wie im besonderen die Lichtleitungs-, Gasleitungs-, Wasserleitungs-, Beheizungs- (einschließlich von zentralen Wärmeversorgungsanlagen) und sanitären Anlagen so zu warten und, soweit es sich nicht um die Behebung von ernsten Schäden des Hauses oder um die Beseitigung einer erheblichen Gesundheitsgefährdung handelt, so instand zu halten, daß dem Vermieter und den anderen Mietern des Hauses kein Nachteil erwächst. Wird die Behebung von ernsten Schäden des Hauses nötig, so ist der Hauptmieter bei sonstigem Schadenersatz verpflichtet, dem Vermieter ohne Verzug Anzeige zu machen.“

## Rechtsprechung

Abgefragt am 29. 12. 2026: `ris.py judikatur "ABGB §1096" --gericht Justiz --text` (die ersten 50 Rechtssätze) und Volltextsuche zur Heiztherme.
* **RS0134743** (9 Ob 4/23p, 24. 1. 2024, Punkt 17.2; 3 Ob 195/21d, 26. 1. 2022, Rz 3: Zurückweisungsbeschluss zu einem Geschäftslokal; von beiden die Stelle zur Therme gelesen): Nach Art 4 § 1 WRN 2015 (BGBl I 2014/100) kann die Erhaltungspflicht des Vermieters für eine mitvermietete Therme, einen Boiler oder ein sonstiges Wärmebereitungsgerät in einer **Wohnung** auch im Teilanwendungsbereich nicht vertraglich ausgeschlossen werden (`thermeTeilzwingend`). Geschäftsräume sind nicht erfasst.
* **RS0124630:** Im Anwendungsbereich des § 3 MRG besteht kein Anspruch auf Austausch der Therme nach § 1097 (zur Fassung vor 2015), aber bei Heizungsausfall ohne eigenes Verschulden das Minderungsrecht des § 1096.

## Befunde

* **§ 3: Im Mietgegenstand muss der Vermieter nur bei ernsten Schäden des Hauses, erheblicher Gesundheitsgefahr, Übergabe oder mitvermietetem Wärmegerät reparieren (`vermieterMuss_ohne_grund`, `therme_genuegt`).**
* **§ 8 Abs 1: Kleine Schäden ohne ernsten Schaden des Hauses und ohne Gesundheitsgefahr hat der Mieter selbst instand zu halten, soweit sonst den anderen ein Nachteil entsteht (`mieter_nie_bei_gesundheit`).**

**Annahmen:** (1) Alle Merkmale sind Wertungen. (2) `massgabe`: die Arbeit ist nach den rechtlichen, wirtschaftlichen und technischen Gegebenheiten möglich (Abs 1).

## Nicht modelliert

* @nicht-modelliert p3/abs1/satz2: Vorbehalt für § 1096 ABGB, siehe `ABGB.BestandErhaltungZinsbefreiung`
* @nicht-modelliert p3/abs2/z4: Neueinführungen kraft öffentlich-rechtlicher Verpflichtung: keine Frage bei einem Schaden
* @nicht-modelliert p3/abs2/z5: Energiesparende Gemeinschaftseinrichtungen mit Wirtschaftlichkeitsabwägung: keine Reparatur eines Schadens
* @nicht-modelliert p3/abs2/z6: Messvorrichtungen nach einer Vereinbarung nach § 17 Abs 1a
* @nicht-modelliert p3/abs3: Deckung der Kosten aus Mietzinsreserven und erhöhtem Zins und Reihung nach Dringlichkeit (§§ 6, 18 MRG)
* @nicht-modelliert p8/abs1/satz3: Anzeigepflicht bei ernsten Schäden „ohne Verzug“: keine Frist in Tagen, keine Betragsregel (das Bild rät dazu)
* Durchsetzung bei der Schlichtungsstelle oder beim Gericht (§ 6), Gemeinnützige (§ 14a WGG: `WGG.ErhaltungVerbesserung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 8 MRG (Erhaltung), OGH RS0134743, RS0124630 | `vermieterMuss_ohne_grund`, `therme_genuegt`, `mieter_nie_bei_gesundheit`

set_option autoImplicit false

namespace AustrianLawLean.MRG.Erhaltung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Was an der Sache zu tun ist. -/
structure Arbeit where
  /-- Z 1: an den allgemeinen Teilen des Hauses. -/
  allgemeinerTeil : Wertung := .offen
  /-- Z 2: ernster Schaden des Hauses. -/
  ernsterSchaden : Wertung := .offen
  /-- Z 2: vom Mietgegenstand ausgehende erhebliche Gesundheitsgefährdung. -/
  gesundheit : Wertung := .offen
  /-- Z 2: Übergabe eines zu vermietenden Mietgegenstands in brauchbarem Zustand. -/
  uebergabe : Wertung := .offen
  /-- Z 2a: mitvermietete Therme, Boiler oder sonstiges Wärmebereitungsgerät. -/
  therme : Wertung := .offen
  /-- Z 3: Betrieb einer gemeinsamen Anlage (etwa Zentralheizung, Aufzug), auf die nicht alle Mieter verzichtet haben. -/
  gemeinsameAnlage : Wertung := .offen

/-- § 3 Abs 1 und Abs 2 Z 1 bis 3 MRG: Muss der Vermieter die Arbeit machen? Nur „nach Maßgabe“ der Gegebenheiten
    (`massgabe`) und wenn ein Fall der Z 1 bis 3 vorliegt. `nein` heißt nur: § 3 verlangt sie nicht.
    * @key p3/abs1/satz1
    * @key p3/abs2/satz1
    * @key p3/abs2/z1
    * @key p3/abs2/z2
    * @key p3/abs2/z2a
    * @key p3/abs2/z3 -/
def vermieterMuss (massgabe : Wertung) (a : Arbeit) : Wertung :=
  massgabe.und
    (a.allgemeinerTeil.oder (a.ernsterSchaden.oder (a.gesundheit.oder (a.uebergabe.oder (a.therme.oder a.gemeinsameAnlage)))))

/-- **Satz:** Ohne einen der Fälle verlangt § 3 nichts, auch wenn die Maßgabe offen ist. -/
theorem vermieterMuss_ohne_grund (m : Wertung) :
    vermieterMuss m ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ = .nein := by cases m <;> decide

/-- **Satz:** Die mitvermietete Therme genügt, auch wenn alles andere verneint ist; ein ernster Schaden ebenso. -/
theorem therme_genuegt :
    vermieterMuss .ja ⟨.nein, .nein, .nein, .nein, .ja, .nein⟩ = .ja ∧
    vermieterMuss .ja ⟨.nein, .ja, .nein, .nein, .nein, .nein⟩ = .ja ∧
    vermieterMuss .offen ⟨.nein, .nein, .nein, .nein, .ja, .nein⟩ = .offen ∧
    vermieterMuss .nein ⟨.nein, .nein, .nein, .nein, .ja, .nein⟩ = .nein := by decide

/-- § 8 Abs 1 Satz 2 MRG: Hat der Mieter selbst instand zu halten? Ja, wenn sonst den anderen ein Nachteil entsteht und
    es weder um einen ernsten Schaden des Hauses noch um eine erhebliche Gesundheitsgefahr geht. `nein` heißt nur: Der Satz
    verlangt es nicht.
    * @key p8/abs1/satz2 -/
def mieterHaeltInstand (nachteilDroht ernsterSchaden gesundheit : Wertung) : Wertung :=
  nachteilDroht.und (ernsterSchaden.nicht.und gesundheit.nicht)

/-- **Satz:** Bei erheblicher Gesundheitsgefahr oder ernstem Schaden trifft den Mieter die Instandhaltung nach § 8 Abs 1
    nicht; ohne beides und mit drohendem Nachteil schon. -/
theorem mieter_nie_bei_gesundheit (n s : Wertung) :
    mieterHaeltInstand n s .ja = .nein ∧ mieterHaeltInstand n .ja s = .nein ∧ mieterHaeltInstand .ja .nein .nein = .ja ∧
    mieterHaeltInstand .nein .nein .nein = .nein := by cases n <;> cases s <;> decide

/-- Art 4 § 1 WRN 2015 nach RS0134743: Ist die Erhaltung einer mitvermieteten Therme in einer Wohnung im
    Teilanwendungsbereich zwingend Sache des Vermieters? `none`: Die Regel erfasst den Fall nicht (keine Wohnung oder kein
    mitvermietetes Gerät); dann gilt der Vertrag. -/
def thermeTeilzwingend (wohnung mitvermietet : Bool) : Option Bool :=
  if wohnung && mitvermietet then some true else none

/-- **Satz:** Nur die Wohnung mit mitvermietetem Gerät ist erfasst. -/
theorem thermeTeil_nur_wohnung (w m : Bool) : thermeTeilzwingend w m = some true ↔ w = true ∧ m = true := by
  cases w <;> cases m <;> decide

/-- **Satz:** Sonst sagt die Rechtsprechung nichts: nicht einmal „nicht zwingend“. -/
theorem thermeTeil_sonst_keine_aussage : thermeTeilzwingend true false = none ∧ thermeTeilzwingend false true = none := by decide

end AustrianLawLean.MRG.Erhaltung
