import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Liegenschaften und Immobilienprojekte der Universitäten (§§ 117 bis 118a UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 117 (`NOR40034011`), § 118 (`NOR40232392`), § 118a (`NOR40261585`). Universitäten-Immobilienverordnung (Gesetzesnummer `20010147`): § 3 (`NOR40200410`).

Zitate:
* **§ 117 UG:**
  * § 117: „Die Universitäten sind insbesondere im Rahmen ihrer Mietrechte verpflichtet, für eine optimale Raumnutzung zu universitären Zwecken zu sorgen.“
* **§ 118 UG:**
  * § 118: „Von der BIG oder von anderen Dritten angemietete Liegenschaften, Bauwerke und Räumlichkeiten, die kurzfristig nicht zu universitären Zwecken benötigt werden, dürfen an Dritte weitergegeben werden, soweit dies auf Grund des Mietvertrags und des Mietrechtsgesetzes – MRG, BGBl. Nr. 520/1981 zulässig ist.“
* **§ 118a UG:**
  * § 118a Abs 1 Satz 1: „Die Realisierung bzw. Finanzierung sämtlicher universitärer Immobilienprojekte ist zwischen der Bundesministerin oder dem Bundesminister und der betreffenden Universität zu vereinbaren.“
  * § 118a Abs 1 Satz 2: „Immobilienprojekte sind insbesondere Neubauten, Umbauten, (General-)Sanierungen, Adaptierungen und Anmietungen sowie der Erwerb von Immobilien, die von einer Universität genutzt werden, und die von der Universität oder von Dritten für die Universität durchgeführt werden.“
  * § 118a Abs 2 Satz 1: „Die Bundesministerin oder der Bundesminister hat regionale Bauleitpläne, die in drei getrennte Planungsregionen gegliedert sind, als Planungsinstrument für die Realisierung universitärer Immobilienprojekte zu führen, die den gemeinsamen Vorschlag der in einer Planungsregion zusammengefassten Universitäten darstellen und alle vom Bund teilweise oder zur Gänze zu finanzierenden Immobilienprojekte der jeweiligen Planungsregion in einer Prioritätenreihung umfasst.“
  * § 118a Abs 2 Satz 2: „Die regionalen Bauleitpläne sind zu veröffentlichen.“
  * § 118a Abs 3 Satz 1: „Die Universitäten haben ihre geplanten Immobilienprojekte, die teilweise oder zur Gänze vom Bund zu finanzieren sind, der Bundesministerin oder dem Bundesminister im Wege der regionalen Bauleitpläne bekanntzugeben.“
  * § 118a Abs 3 Satz 2: „Die Immobilienprojekte sind unter Berücksichtigung hochschulpolitischer Schwerpunktsetzungen und der Bedarfe der Universitäten, nach Priorität zu reihen.“
  * § 118a Abs 3 Satz 3: „Hierzu hat die Bundesministerin oder der Bundesminister die Universitäten einer Planungsregion einzuladen, gemeinsam einen entsprechenden Vorschlag zu erstellen.“
  * § 118a Abs 3 Satz 4: „Diese Prioritätenreihung ist regelmäßig, wenigstens im Abstand von drei Jahren, zu aktualisieren.“
  * § 118a Abs 4: „Die Bundesministerin oder der Bundesminister kann nach Maßgabe des aktuellen budgetären Handlungsspielraumes, der Prioritätenreihung der regionalen Bauleitpläne, der Angemessenheit der finanziellen Bewertungen, der hochschulpolitischen Schwerpunktsetzung sowie der allgemeinen volkswirtschaftlichen Lage die Freigaben für einzelne Projekte erteilen.“
  * § 118a Abs 5: „Für vom Bund teilweise oder zur Gänze zu finanzierende Immobilienprojekte, deren Einmalkosten die Betragsgrenze von 10 Millionen Euro (brutto) bzw. deren laufende Mietkosten 600 000 Euro (netto) pro Jahr übersteigen, ist vor Erteilung der Freigabe das Einvernehmen mit der Bundesministerin oder dem Bundesminister für Finanzen herzustellen.“
  * § 118a Abs 6 Satz 1: „Nach Freigabe eines Immobilienprojekts durch die Bundesministerin oder den Bundesminister erfolgt die Aufnahme in den gesamtösterreichischen Bauleitplan.“
  * § 118a Abs 6 Satz 2: „Der gesamtösterreichische Bauleitplan enthält alle seitens der Bundesministerin oder des Bundesministers geprüften und freigegebenen Immobilienprojekte der Universitäten, jeweils mit den entsprechenden Einmalkosten sowie laufenden Kosten.“
  * § 118a Abs 7: „Ebenfalls in den gesamtösterreichischen Bauleitplan aufzunehmen sind gemäß Abs. 1 vereinbarte Immobilienprojekte, die von der Universität zur Gänze eigenfinanziert werden.“
  * § 118a Abs 8 Satz 1: „Nicht in den gesamtösterreichischen Bauleitplan aufzunehmen sind Projekte, die in Hinblick auf die wirtschaftliche Leistungsfähigkeit der jeweiligen Universität von geringer wirtschaftlicher Bedeutung sind.“
  * § 118a Abs 8 Satz 2: „Für diese Projekte ist zwischen der Bundesministerin oder dem Bundesminister und der betreffenden Universität eine pauschale Obergrenze im Rahmen der Leistungsvereinbarung festzulegen.“
  * § 118a Abs 8 Satz 3: „Diese Projekte sind jedenfalls von der Universität aus dem laufenden Globalbudget einschließlich der Drittmittel zu bedecken.“
  * § 118a Abs 9 Satz 1: „Die Bundesministerin oder der Bundesminister kann das Verfahren für universitäre Immobilienprojekte im Einvernehmen mit der Bundesministerin oder dem Bundesminister für Finanzen durch Verordnung regeln, wobei insbesondere Regelungen über die einzelnen Verfahrensschritte, die in der Projektbeschreibung anzuwendenden Berechnungsgrundlagen, die Aufnahme in die regionalen Bauleitpläne, die Erstellung eines Raum- und Funktionsprogrammes, die Planungsfreigabe, die Baufreigabe, die Berichtspflichten der betreffenden Universität sowie Maßnahmen bei Nichteinhaltung getroffen werden können.“
  * § 118a Abs 9 Satz 2: „Die Bundesministerin oder der Bundesminister kann für Immobilienprojekte, deren Kosten zur Gänze von Dritten bedeckt werden, Ausnahmen von dieser Vorgehensweise genehmigen.“
  * § 118a Abs 10 Satz 1: „Die Bundesministerin oder der Bundesminister hat mit Bescheid die Rechtswidrigkeit einer Handlung eines Universitätsorgans festzustellen, wenn diese Handlung im Widerspruch zu dieser Bestimmung oder der Verordnung des Bundesministers für Bildung, Wissenschaft und Forschung über das Verfahren zur Planung und Abwicklung von Immobilienprojekten an Universitäten (Universitäten-Immobilienverordnung – Uni-ImmoV) steht oder wenn das Universitätsorgan die Vornahme einer gebotenen Handlung im Sinne der zitierten Bestimmungen unterlassen hat.“
  * § 118a Abs 10 Satz 2: „Im Bescheid kann eine vorzeitige Beendigung oder eine zeitliche Nachreihung des betroffenen Immobilienprojekts oder nachfolgender Immobilienprojekte der Universität bei der Einordnung in den gesamtösterreichischen Bauleitplan angeordnet werden.“
  * § 118a Abs 10 Satz 3: „Frustrierte Aufwendungen sind grundsätzlich von der Universität zu tragen.“
  * § 118a Abs 10 Satz 4: „Bei wesentlichen Änderungen der dem Immobilienprojekt zugrundeliegenden Voraussetzungen kann eine neuerliche Bewertung durch die Bundesministerin oder den Bundesminister erfolgen.“

* **§ 3 Abs 1 Z 2 Universitäten-Immobilienverordnung:**
  * Satz 3: „Fallen bei einem Immobilienprojekt sowohl Einmalkosten als auch laufende Mietkosten an, so ist jeweils das Verhältnis zwischen anfallenden Kosten und der jeweiligen Betragsgrenze zu ermitteln und in Prozenten auszudrücken.“
  * Satz 4: „Liegt die Summe dieser beiden so ermittelten Prozentsätze über 100 vH, so ist die Betragsgrenze überschritten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** §§ 118 und 118a in der heutigen Fassung seit 1. Oktober 2021 (§ 143 Abs 61); § 118a Abs 10 seit 1. Mai 2024 (§ 143 Abs 95 Z 1). Die Funktionen rechnen die heutige Fassung. Aus der Universitäten-Immobilienverordnung (§ 118a Abs 9) ist nur die Zusammenrechnung nach § 3 Abs 1 Z 2 gerechnet, ihr Verfahren nicht.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Justiz, VwGH und VfGH, zu §§ 117, 118 und 118a: kein Rechtssatz (Justiz mit der Abfrage ‚UG §‘, VwGH und VfGH mit ‚UniversitätsG 2002 §‘).

## Spannungen

### Bundesmittel oder Gesamtkosten

**Art:** Verordnung enger als Gesetzeswortlaut

**Wortlaut:** § 118a Abs 5 spricht von „vom Bund teilweise oder zur Gänze zu finanzierende Immobilienprojekte, deren Einmalkosten die Betragsgrenze … übersteigen“. § 3 Abs 3 der Universitäten-Immobilienverordnung verlangt, dass das Projekt die Grenze „durch Mittelverwendungen des Bundes“ überschreitet. Zudem rechnet § 3 Abs 1 Z 2 die Einmal- und die Mietkosten zusammen, wo § 118a Abs 5 zwei Grenzen nennt.

**Rechtsprechung:** Keine gefunden. Ob die Verordnung gesetzwidrig ist, ist unsicher.

**Modell:** `einvernehmenFinanzen` rechnet die Summe nach der Verordnung, sagt `ja`, wenn die Mittel des Bundes darüber liegen, und `offen`, wenn nur die gesamten Kosten darüber liegen.

## Befunde

**Annahmen:** Beträge in Cent. ‚Übersteigen‘ heißt mehr als der Betrag, der genaue Betrag löst noch nichts aus.

## Nicht modelliert

* @nicht-modelliert 20010147/p3/abs1/satz1: Einleitung der Begriffsbestimmungen.
* @nicht-modelliert 20010147/p3/abs1/z1/satz2: „Als Einheit“: die eingegebenen Kosten sind die des ganzen Projekts.
* @nicht-modelliert 20010147/p3/abs1/z1/satz3: Kostenbegriff (Einmal- und laufende Kosten); die Beträge sind Eingaben.
* @nicht-modelliert 20010147/p3/abs1/z1/satz4: Aufteilungsverbot: ob eine Aufteilung der Umgehung dient, ist eine Wertung ohne Maß; die eingegebenen Kosten sind die des Projekts als Einheit.
* @nicht-modelliert 20010147/p3/abs1/z1/satz5: Bekanntgabe mittelfristiger Projekte, ohne Frist und Folge.
* @nicht-modelliert 20010147/p3/abs1/z3/satz1: Beschreibung des Planungsinstruments.
* @nicht-modelliert 20010147/p3/abs1/z3/satz2: Jährlicher Baulagebericht an das Finanzministerium, Organisationspflicht.
* @nicht-modelliert 20010147/p3/abs1/z4/satz1: Beschreibung der regionalen Bauleitpläne.
* @nicht-modelliert 20010147/p3/abs1/z4/satz2: Zuordnung zu Planungsregionen (Organisation).
* @nicht-modelliert 20010147/p3/abs1/z4/lita: Planungsregion Süd (Organisation).
* @nicht-modelliert 20010147/p3/abs1/z4/litb: Planungsregion Ost (Organisation).
* @nicht-modelliert 20010147/p3/abs1/z4/litc: Planungsregion West (Organisation).
* @nicht-modelliert 20010147/p3/abs1/z4/s1/satz1: Verfahren der Bauleitplanrunden.
* @nicht-modelliert 20010147/p3/abs1/z4/s1/satz2: Beiziehung eines Vertreters des Ministeriums.
* @nicht-modelliert 20010147/p3/abs1/z4/s1/satz3: Geschäftsordnung, Befugnis ohne Voraussetzung.
* @nicht-modelliert 20010147/p3/abs2: Finanzierungsarten; die Einordnung hängt vom Globalbudget ab und ist nicht modelliert.
* @nicht-modelliert 20010147/p3/abs2/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 20010147/p3/abs2/z1/satz1: Vom Bund zu finanzierende Projekte: die Einordnung hängt vom Globalbudget ab;
  in `einvernehmenFinanzen` sind die über das Globalbudget hinausgehenden Mittel Eingabe.
* @nicht-modelliert 20010147/p3/abs2/z1/satz2: Haushaltsrechtliche Zurechnung der Mittel.
* @nicht-modelliert 20010147/p3/abs2/z2/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 20010147/p3/abs2/z2/lita: Eigenfinanzierte Projekte: Einordnung nach den Mitteln der Universität, nicht modelliert.
* @nicht-modelliert 20010147/p3/abs2/z2/litb: Zur Gänze drittfinanzierte Projekte: Einordnung, nicht modelliert.
* @nicht-modelliert 20010147/p3/abs3/satz2: Aufnahme in den Bauleitplan nach dem Einvernehmen (§ 6), Verfahrensfolge der Verordnung.
* @nicht-modelliert 20010147/p3/abs3/satz3: Regelmäßige Abstimmung, ohne Frist.
* @nicht-modelliert 20010147/p3/abs3/satz4: Verweis auf die §§ 4 bis 10 der Verordnung (Verfahren), nicht modelliert.
* @nicht-modelliert 20002128/p117/t1: Pflicht zu optimaler Raumnutzung ohne Maß und ohne Rechtsfolge.
* @nicht-modelliert 20002128/p118a/abs2/satz1: Führung der regionalen Bauleitpläne (Planungsaufgabe der Behörde).
* @nicht-modelliert 20002128/p118a/abs2/satz2: Veröffentlichung der Pläne, ohne Frist und Folge.
* @nicht-modelliert 20002128/p118a/abs3/satz1: Bekanntgabe der Vorhaben im Weg der Bauleitpläne (Organisation).
* @nicht-modelliert 20002128/p118a/abs3/satz2: Reihung nach Priorität ohne Maß.
* @nicht-modelliert 20002128/p118a/abs3/satz3: Einladung der Universitäten zu einem Vorschlag (Organisation).
* @nicht-modelliert 20002128/p118a/abs4: Ermessen der Bundesministerin oder des Bundesministers nach unbestimmten Gesichtspunkten.
* @nicht-modelliert 20002128/p118a/abs8/satz2: Pauschale Obergrenze durch Leistungsvereinbarung, der Betrag steht dort.
* @nicht-modelliert 20002128/p118a/abs8/satz3: Bedeckung aus dem Globalbudget, ohne Voraussetzung.
* @nicht-modelliert 20002128/p118a/abs9/satz1: Verordnungsermächtigung.
* @nicht-modelliert 20002128/p118a/abs9/satz2: Ermessen (‚kann … genehmigen‘).
* @nicht-modelliert 20002128/p118a/abs10/satz2: Ermessen (‚kann … angeordnet werden‘).
* @nicht-modelliert 20002128/p118a/abs10/satz3: ‚grundsätzlich‘ lässt Ausnahmen offen, die der Text nicht nennt.
* @nicht-modelliert 20002128/p118a/abs10/satz4: Ermessen (‚kann eine neuerliche Bewertung … erfolgen‘).

Das Verfahren nach den §§ 4 bis 12 der Universitäten-Immobilienverordnung (Projektkonzeption, Planungs- und Baufreigabe, Berichte,
Erwerb) läuft zwischen Universität und Ministerium und ist nicht gerechnet; § 12 Abs 5 nimmt von den Änderungen ab 1. Jänner 2025
die davor freigegebenen Projekte aus.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 117 bis 118a UG: Weitergabe gemieteter Räume, Immobilienprojekte, Einvernehmen ab 10 Mio Euro, Bauleitplan | `uni_immo_weitergabe`, `uni_immo_projekte`

set_option autoImplicit false

namespace AustrianLawLean.UG.Immobilien

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 118: Darf eine Universität angemietete Räume, die sie kurzfristig nicht für universitäre Zwecke braucht, an Dritte
    weitergeben? Nur soweit Mietvertrag und Mietrechtsgesetz es zulassen. Braucht sie die Räume, hilft § 118 nicht (`offen`).
    * @key 20002128/p118/t1 -/
def weitergabeAnDritte (vonBigOderDrittenGemietet kurzfristigNichtBenoetigt : Bool) (nachVertragUndMrgZulaessig : Wertung) : Wertung :=
  if vonBigOderDrittenGemietet && kurzfristigNichtBenoetigt then nachVertragUndMrgZulaessig else .offen

/-- § 118a Abs 1 Satz 1: Fehlt die Vereinbarung zwischen Bundesministerin oder Bundesminister und Universität, darf das
    Immobilienprojekt so nicht verwirklicht oder finanziert werden; die Vereinbarung allein genügt nicht (weitere Schritte).
    * @key 20002128/p118a/abs1/satz1 -/
def realisierungNachAbs1 (vereinbart : Bool) : Wertung := if vereinbart then .offen else .nein

/-- Die Arten, die § 118a Abs 1 Satz 2 als Immobilienprojekte nennt (‚insbesondere‘). -/
inductive Vorhaben where
  | neubau
  | umbau
  | sanierung
  | adaptierung
  | anmietung
  | erwerb
  | anderes
  deriving DecidableEq, Repr

/-- § 118a Abs 1 Satz 2: Ist es ein Immobilienprojekt? Die genannten Arten an Immobilien, die eine Universität nutzt, von ihr
    oder von Dritten für sie durchgeführt, ja. Andere Vorhaben bleiben offen (‚insbesondere‘).
    * @key 20002128/p118a/abs1/satz2
    * @key 20010147/p3/abs1/z1/satz1 -/
def istImmobilienprojekt (art : Vorhaben) (vonUniversitaetGenutzt vonUniOderFuerSieDurchgefuehrt : Bool) : Wertung :=
  if art == .anderes then .offen
  else if vonUniversitaetGenutzt && vonUniOderFuerSieDurchgefuehrt then .ja else .offen

/-- § 118a Abs 3 Satz 4: Wurde die Prioritätenreihung rechtzeitig aktualisiert (wenigstens alle drei Jahre)?
    * @key 20002128/p118a/abs3/satz4 -/
def reihungRechtzeitigAktualisiert (letzteReihung neueReihung : Datum) : Wertung :=
  if neueReihung.lt letzteReihung then .offen else Wertung.ofBool (neueReihung.le (letzteReihung.plusJahre 3))

/-- Überschreiten Einmalkosten (in Cent) und jährliche Mietkosten (in Cent) die Betragsgrenze nach § 118a Abs 5 oder, zusammen,
    nach § 3 Abs 1 Z 2 der Universitäten-Immobilienverordnung? Die beiden Anteile an 10 Millionen Euro und 600 000 Euro
    werden addiert; mehr als 100 vH überschreitet (liegt ein Anteil allein darüber, ist auch die Summe darüber). -/
def ueberBetragsgrenze (einmalCent mieteProJahrCent : Nat) : Bool :=
  decide (6 * (10000000 * 100) < 6 * einmalCent + 100 * mieteProJahrCent)

/-- § 118a Abs 5 mit § 3 Abs 1 Z 2 und Abs 3 der Universitäten-Immobilienverordnung: Muss vor der Freigabe das Einvernehmen
    mit dem Finanzministerium hergestellt werden? ‚Vom Bund zu finanzieren‘ sind nur die zusätzlichen Mittel, die über das
    Globalbudget hinausgehen (§ 3 Abs 2 Z 1); was aus dem Globalbudget bezahlt werden kann, gilt als eigenfinanziert.
    Bezahlt der Bund in diesem Sinn nichts, `nein`. Überschreiten die Mittel des Bundes die Grenze (auch in der Summe),
    `ja`. Überschreiten nur die gesamten Kosten die Grenze, `offen`: das Gesetz stellt auf ‚deren Einmalkosten‘ ab, die
    Verordnung auf ‚Mittelverwendungen des Bundes‘. Sind auch die gesamten Kosten nicht darüber, `nein`. Mittel des Bundes
    über den Gesamtkosten sind unmöglich (`offen`).
    * @key 20002128/p118a/abs5
    * @key 20010147/p3/abs1/z2/satz1
    * @key 20010147/p3/abs1/z2/satz2
    * @key 20010147/p3/abs1/z2/satz3
    * @key 20010147/p3/abs1/z2/satz4
    * @key 20010147/p3/abs3/satz1 -/
def einvernehmenFinanzen (einmalGesamtCent mieteGesamtCent einmalBundCent mieteBundCent : Nat) : Wertung :=
  if einmalGesamtCent < einmalBundCent ∨ mieteGesamtCent < mieteBundCent then .offen
  else if einmalBundCent = 0 ∧ mieteBundCent = 0 then .nein
  else if ueberBetragsgrenze einmalBundCent mieteBundCent then .ja
  else if ueberBetragsgrenze einmalGesamtCent mieteGesamtCent then .offen
  else .nein

/-- § 118a Abs 6 bis 8: Gehört ein Projekt in den gesamtösterreichischen Bauleitplan? Projekte von geringer wirtschaftlicher
    Bedeutung nicht (Abs 8 Satz 1). Sonst: freigegebene Projekte (Abs 6) und nach Abs 1 vereinbarte, die die Universität
    zur Gänze selbst bezahlt (Abs 7). Ohne Freigabe und ohne diese beiden Merkmale sagt das Gesetz nichts (`offen`).
    * @key 20002128/p118a/abs6/satz1
    * @key 20002128/p118a/abs6/satz2
    * @key 20002128/p118a/abs7
    * @key 20002128/p118a/abs8/satz1 -/
def imGesamtbauleitplan (freigegeben vereinbart eigenfinanziert : Bool) (geringeBedeutung : Wertung) : Wertung :=
  if geringeBedeutung == .ja then .nein
  else if geringeBedeutung == .nein && (freigegeben || (vereinbart && eigenfinanziert)) then .ja
  else .offen

/-- § 118a Abs 10 Satz 1: Muss die Bundesministerin oder der Bundesminister mit Bescheid die Rechtswidrigkeit feststellen?
    Ja, wenn ein Universitätsorgan gegen § 118a oder die Immobilienverordnung handelt oder eine gebotene Handlung
    unterlässt. Sonst sagt dieser Satz nichts.
    * @key 20002128/p118a/abs10/satz1 -/
def rechtswidrigkeitFeststellen (widerspruch gebotenesUnterlassen : Bool) : Wertung :=
  if widerspruch || gebotenesUnterlassen then .ja else .offen

/-- **Weitergabe und Vereinbarung.** -/
theorem uni_immo_weitergabe :
    weitergabeAnDritte true true .ja = .ja ∧ weitergabeAnDritte true true .nein = .nein ∧
    weitergabeAnDritte true true .offen = .offen ∧ weitergabeAnDritte true false .ja = .offen ∧
    weitergabeAnDritte false true .ja = .offen ∧ realisierungNachAbs1 false = .nein ∧
    realisierungNachAbs1 true = .offen := by decide

/-- **Projekte, Fristen, Schwellen, Plan.** -/
theorem uni_immo_projekte :
    istImmobilienprojekt .neubau true true = .ja ∧ istImmobilienprojekt .umbau true true = .ja ∧
    istImmobilienprojekt .sanierung true true = .ja ∧ istImmobilienprojekt .adaptierung true true = .ja ∧
    istImmobilienprojekt .anmietung true true = .ja ∧ istImmobilienprojekt .erwerb true true = .ja ∧
    istImmobilienprojekt .anderes true true = .offen ∧ istImmobilienprojekt .neubau false true = .offen ∧
    istImmobilienprojekt .neubau true false = .offen ∧
    reihungRechtzeitigAktualisiert ⟨2024, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    reihungRechtzeitigAktualisiert ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧
    reihungRechtzeitigAktualisiert ⟨2024, 3, 1⟩ ⟨2024, 3, 1⟩ = .ja ∧
    reihungRechtzeitigAktualisiert ⟨2024, 3, 1⟩ ⟨2024, 2, 1⟩ = .offen ∧
    einvernehmenFinanzen 1000000000 0 1000000000 0 = .nein ∧ einvernehmenFinanzen 1000000001 0 1000000001 0 = .ja ∧
    einvernehmenFinanzen 0 60000000 0 60000000 = .nein ∧ einvernehmenFinanzen 0 60000001 0 60000001 = .ja ∧
    einvernehmenFinanzen 500000000 30000000 500000000 30000000 = .nein ∧
    einvernehmenFinanzen 500000001 30000000 500000001 30000000 = .ja ∧
    einvernehmenFinanzen 500000000 30000001 500000000 30000001 = .ja ∧
    einvernehmenFinanzen 2000000000 0 100000000 0 = .offen ∧ einvernehmenFinanzen 1000000000 0 100000000 0 = .nein ∧
    einvernehmenFinanzen 0 90000000 0 1000000 = .offen ∧ einvernehmenFinanzen 500000000 30000001 1 1 = .offen ∧
    einvernehmenFinanzen 2000000000 90000000 0 0 = .nein ∧
    einvernehmenFinanzen 100 0 101 0 = .offen ∧ einvernehmenFinanzen 0 100 0 101 = .offen ∧
    imGesamtbauleitplan true false false .nein = .ja ∧ imGesamtbauleitplan false true true .nein = .ja ∧
    imGesamtbauleitplan false true false .nein = .offen ∧ imGesamtbauleitplan false false true .nein = .offen ∧
    imGesamtbauleitplan true true true .ja = .nein ∧ imGesamtbauleitplan true true true .offen = .offen ∧
    rechtswidrigkeitFeststellen true false = .ja ∧ rechtswidrigkeitFeststellen false true = .ja ∧
    rechtswidrigkeitFeststellen false false = .offen := by decide +kernel

end AustrianLawLean.UG.Immobilien
