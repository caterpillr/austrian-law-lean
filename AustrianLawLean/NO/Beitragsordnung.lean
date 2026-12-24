import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Notare: Kammerbeiträge, Verzugszinsen und Rückstandsausweis (§ 125a NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 125a (`NOR40244402`) seit 1. Juli 2022.
Die Funktionen antworten ab 1. Juli 2022; davor `none`.

Zitate:
* **§ 125a NO:**
  * § 125a Abs 1 Satz 1: „Das Notariatskollegium hat in einer der Beschlussfassung einer gemeinsamen Versammlung beider Gruppen unterliegenden Beitragsordnung nähere Vorschriften zur Festsetzung, Vorschreibung, Einhebung und Eintreibung von Kammerbeiträgen (§ 134 Abs. 2 Z 9) und von Beiträgen gemäß § 125 Abs. 4 Z 7 zu erlassen.“
  * § 125a Abs 1 Satz 2: „Für alle Beiträge gilt, dass das Ausscheiden aus dem Notariatskollegium nicht von der Verpflichtung zur Entrichtung der während der Zeit der Mitgliedschaft angefallenen Beiträge befreit.“
  * § 125a Abs 2 Satz 1: „In der Beitragsordnung sind insbesondere vorzusehen“
  * § 125a Abs 2 Z 1: „die allfällige Zweckwidmung der Beiträge;“
  * § 125a Abs 2 Z 2: „das Verfahren zur Festsetzung der Beiträge (Beitragsbeschluss); das Notariatskollegium kann dabei auch beschließen, dass neben den Mitgliedern der Notarengruppe des Kollegiums auch die Mitglieder der Kandidatengruppe Beitragsschuldner sind;“
  * § 125a Abs 2 Z 3: „Regeln zur Bemessung und zur Höhe der Beiträge; die Beitragshöhe einkommensabhängiger Beiträge ist als Prozentsatz der für die Vorsorge nach dem Notarversorgungsgesetz maßgeblichen Beitragsgrundlage festzusetzen;“
  * § 125a Abs 2 Z 4: „das Verfahren zur Vorschreibung der Beiträge, wobei insbesondere der Fälligkeitszeitpunkt und eine angemessene Zahlungsfrist festzusetzen sowie grundsätzlich eine monatliche Vorschreibung vorzusehen sind; im Einzelfall kann das Notariatskollegium auch beschließen, dass die Beiträge von den jeweiligen Rechtsträgern (§ 125 Abs. 4 Z 7) im Umfang der von ihnen erbrachten Leistungen unmittelbar vorgeschrieben und eingehoben werden;“
  * § 125a Abs 2 Z 5: „das Verfahren zur Einhebung der Beiträge und die Art ihrer Entrichtung;“
  * § 125a Abs 2 Z 6 Satz 1: „die Voraussetzungen für die Ausstellung eines Rückstandsausweises und die zwangsweise Hereinbringung der Beiträge, wobei von rückständigen Beiträgen ab dem Tag der Ausstellung des Rückstandsausweises Verzugszinsen in der Höhe von vier Prozentpunkten über dem zum Tag der Ausstellung geltenden Basiszinssatz zu entrichten sind; auf die Herabsetzung und die Nachsicht von den Verzugszinsen ist § 17 Abs. 3 Notarversorgungsgesetz, auf die Feststellungsverjährung und die Einhebungsverjährung der Beiträge § 68 ASVG sinngemäß anzuwenden; der Rückstandsausweis hat jedenfalls“
  * § 125a Abs 2 Z 6 lit a: „Namen und Anschrift des Beitragsschuldners,“
  * § 125a Abs 2 Z 6 lit b: „den rückständigen Betrag,“
  * § 125a Abs 2 Z 6 lit c: „die Art des Rückstands und“
  * § 125a Abs 2 Z 6 lit d: „den Vermerk, dass der Rückstandsausweis einem die Vollstreckbarkeit hemmenden Rechtszug nicht unterliegt,“
  * § 125a Abs 2 Z 6 Schlussteil: „zu enthalten.“
  * § 125a Abs 3: „Die Beitragsordnung ist in sinngemäßer Anwendung des § 140k kundzumachen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `NO §125a` (Justiz, nur Rechtssätze): 0 Treffer. VwGH nicht je Paragraph abgefragt.

## Befunde

* Verzugszinsen: vier Prozentpunkte über dem am Tag der Ausstellung des Rückstandsausweises geltenden Basiszinssatz, ab diesem Tag (`zinsen_125a`).

## Annahmen

* Der Basiszinssatz in Basispunkten ist Eingabe (nicht aus der Zeitreihe gelesen).

## Nicht modelliert

* @nicht-modelliert 10001677/p125a/abs1/satz1: Auftrag an das Kollegium, die Beitragsordnung zu erlassen.
* @nicht-modelliert 10001677/p125a/abs2/satz1: Einleitung der Inhalte der Beitragsordnung.
* @nicht-modelliert 10001677/p125a/abs2/z1: Zweckwidmung (Inhalt der Ordnung).
* @nicht-modelliert 10001677/p125a/abs2/z2: Festsetzungsverfahren und Beitragsschuldner (Beschluss des Kollegiums).
* @nicht-modelliert 10001677/p125a/abs2/z4: Vorschreibung, Fälligkeit, Zahlungsfrist (Inhalt der Ordnung, keine feste Zahl).
* @nicht-modelliert 10001677/p125a/abs2/z5: Einhebung und Entrichtung (Inhalt der Ordnung).
* @nicht-modelliert 10001677/p125a/abs3: Kundmachung in sinngemäßer Anwendung des § 140k.
* Herabsetzung und Nachsicht der Verzugszinsen (§ 17 Abs 3 NVG, sinngemäß) und Verjährung (§ 68 ASVG, sinngemäß): Verweise auf Regeln anderer Gesetze, hier nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 125a NO (Beitragsschuld nach Ausscheiden, Verzugszinsen, Inhalt des Rückstandsausweises) | `zinsen_125a`, `ausweis_125a`

namespace AustrianLawLean.NO.Beitragsordnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ab wann die Funktionen antworten. -/
def abBeitrag (stichtag : Datum) : Bool := Datum.le ⟨2022, 7, 1⟩ stichtag

/-- § 125a Abs 1 Satz 2 NO: Bleibt die Pflicht zur Zahlung nach dem Ausscheiden bestehen? Für während der Mitgliedschaft angefallene Beiträge ja; zu später
    angefallenen sagt der Satz nichts.
    @key 10001677/p125a/abs1/satz2 -/
def schuldetNachAusscheiden125a (stichtag : Datum) (angefallenAlsMitglied : Bool) : Option Wertung :=
  if !abBeitrag stichtag then none else some (if angefallenAlsMitglied then .ja else .offen)

/-- § 125a Abs 2 Z 3 NO: Ist die Höhe eines Beitrags als Prozentsatz festzusetzen? Einkommensabhängige Beiträge: Prozentsatz der Beitragsgrundlage nach dem NVG.
    @key 10001677/p125a/abs2/z3 -/
def prozentsatzPflicht125a (stichtag : Datum) (einkommensabhaengig : Bool) : Option Wertung :=
  if !abBeitrag stichtag then none else some (if einkommensabhaengig then .ja else .offen)

/-- § 125a Abs 2 Z 6 Satz 1 NO: der Zinssatz der Verzugszinsen in Basispunkten.
    @key 10001677/p125a/abs2/z6/satz1 -/
def zinssatzBp125a (stichtag : Datum) (basiszinssatzAmAusstellungstagBp : Int) : Option Int :=
  if !abBeitrag stichtag then none else some (basiszinssatzAmAusstellungstagBp + 400)

/-- § 125a Abs 2 Z 6 Satz 1 NO: Laufen am Tag Verzugszinsen? Ab dem Tag der Ausstellung des Rückstandsausweises.
    @key 10001677/p125a/abs2/z6/satz1 -/
def zinsenLaufen125a (stichtag : Datum) (ausstellung tag : Datum) : Option Bool :=
  if !abBeitrag stichtag then none else some (Datum.le ausstellung tag)

/-- Die Angaben eines Rückstandsausweises. -/
inductive Angabe125a where
  | nameUndAnschrift
  | betrag
  | artDesRueckstands
  | vermerkKeinHemmenderRechtszug
  deriving DecidableEq, Repr

/-- § 125a Abs 2 Z 6 lit a bis d NO: die fehlenden Pflichtangaben.
    @key 10001677/p125a/abs2/z6/lita
    @key 10001677/p125a/abs2/z6/litb
    @key 10001677/p125a/abs2/z6/litc
    @key 10001677/p125a/abs2/z6/litd
    @key 10001677/p125a/abs2/z6/s1 -/
def fehlendeAngaben125a (stichtag : Datum) (vorhanden : List Angabe125a) : Option (List Angabe125a) :=
  if !abBeitrag stichtag then none
  else some ([Angabe125a.nameUndAnschrift, .betrag, .artDesRueckstands, .vermerkKeinHemmenderRechtszug].filter (fun a => !vorhanden.contains a))

/-- Zinsen: vier Punkte über dem Basiszinssatz, ab dem Ausstellungstag. -/
theorem zinsen_125a :
    zinssatzBp125a ⟨2026, 1, 1⟩ 153 = some 553 ∧ zinssatzBp125a ⟨2026, 1, 1⟩ (-62) = some 338 ∧ zinssatzBp125a ⟨2022, 6, 30⟩ 153 = none ∧
    zinsenLaufen125a ⟨2026, 1, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some true ∧ zinsenLaufen125a ⟨2026, 1, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = some false ∧
    schuldetNachAusscheiden125a ⟨2026, 1, 1⟩ true = some .ja ∧ schuldetNachAusscheiden125a ⟨2026, 1, 1⟩ false = some .offen ∧
    prozentsatzPflicht125a ⟨2026, 1, 1⟩ true = some .ja ∧ prozentsatzPflicht125a ⟨2026, 1, 1⟩ false = some .offen := by
  decide

/-- Vier Pflichtangaben; die fehlenden werden genannt. -/
theorem ausweis_125a :
    fehlendeAngaben125a ⟨2026, 1, 1⟩ [] = some [.nameUndAnschrift, .betrag, .artDesRueckstands, .vermerkKeinHemmenderRechtszug] ∧
    fehlendeAngaben125a ⟨2026, 1, 1⟩ [.betrag, .nameUndAnschrift] = some [.artDesRueckstands, .vermerkKeinHemmenderRechtszug] ∧
    fehlendeAngaben125a ⟨2026, 1, 1⟩ [.nameUndAnschrift, .betrag, .artDesRueckstands, .vermerkKeinHemmenderRechtszug] = some [] := by
  decide

/-- Die Stichtage: vor Juli 2022 keine Antwort. -/
theorem stichtage_beitrag :
    abBeitrag ⟨2022, 7, 1⟩ = true ∧ abBeitrag ⟨2022, 6, 30⟩ = false ∧ zinsenLaufen125a ⟨2022, 6, 30⟩ ⟨2022, 1, 1⟩ ⟨2022, 1, 2⟩ = none := by
  decide

end AustrianLawLean.NO.Beitragsordnung
