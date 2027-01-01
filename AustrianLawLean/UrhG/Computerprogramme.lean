import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UrhG.Verwertungsrechte

/-!
# Urheberrecht: Computerprogramme, Dienstnehmer, Sicherungskopie, Dekompilierung, gebrauchte Lizenzen (§§ 40a bis 40e UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 40a (`NOR12036604`), § 40b (`NOR12036605`), § 40c (`NOR12036606`), § 40d (`NOR12036607`), § 40e (`NOR12036608`).

Zitate:
* **§ 40a UrhG:**
  * § 40a Abs 1: „Computerprogramme sind Werke im Sinn dieses Gesetzes, wenn sie das Ergebnis der eigenen geistigen Schöpfung ihres Urhebers sind.“
  * § 40a Abs 2: „In diesem Gesetz umfaßt der Ausdruck … Computerprogramm … alle Ausdrucksformen einschließlich des Maschinencodes sowie das Material zur Entwicklung des Computerprogramms.“
* **§ 40b UrhG:**
  * § 40b Satz 1: „Wird ein Computerprogramm von einem Dienstnehmer in Erfüllung seiner dienstlichen Obliegenheiten geschaffen, so steht dem Dienstgeber hieran ein unbeschränktes Werknutzungsrecht zu, wenn er mit dem Urheber nichts anderes vereinbart hat.“
  * § 40b Satz 2: „In solchen Fällen ist der Dienstgeber auch zur Ausübung der in § 20 und § 21 Abs. 1 bezeichneten Rechte berechtigt; das Recht des Urhebers, nach § 19 die Urheberschaft für sich in Anspruch zu nehmen, bleibt unberührt.“
* **§ 40c UrhG:**
  * § 40c Satz 1: „Werknutzungsrechte an Computerprogrammen können, wenn mit dem Urheber nichts anderes vereinbart worden ist, ohne dessen Einwilligung auf einen anderen übertragen werden.“
  * § 40c Satz 2: „Die Vorschriften des § 29 gelten für Werknutzungsrechte an Computerprogrammen nicht.“
* **§ 40d UrhG:**
  * § 40d Abs 1: „§ 42 gilt für Computerprogramme nicht.“
  * § 40d Abs 2: „Computerprogramme dürfen vervielfältigt und bearbeitet werden, soweit dies für ihre bestimmungsgemäße Benutzung durch den zur Benutzung Berechtigten notwendig ist; hiezu gehört auch die Anpassung an dessen Bedürfnisse.“
  * § 40d Abs 3 Satz 1: „Die zur Benutzung eines Computerprogramms berechtigte Person darf“
  * § 40d Abs 3 Z 1: „Vervielfältigungsstücke für Sicherungszwecke (Sicherungskopien) herstellen, soweit dies für die Benutzung des Computerprogramms notwendig ist;“
  * § 40d Abs 3 Z 2: „das Funktionieren des Programms beobachten, untersuchen oder testen, um die einem Programmelement zugrunde liegenden Ideen und Grundsätze zu ermitteln, wenn sie dies durch Handlungen zum Laden, Anzeigen, Ablaufen, Übertragen oder Speichern des Programms tut, zu denen sie berechtigt ist.“
  * § 40d Abs 4: „Auf die Rechte nach Abs. 2 und 3 kann wirksam nicht verzichtet werden; dies schließt Vereinbarungen über den Umfang der bestimmungsgemäßen Benutzung im Sinn des Abs. 2 nicht aus.“
* **§ 40e UrhG:**
  * § 40e Abs 1 Satz 1: „Der Code eines Computerprogramms darf vervielfältigt und seine Codeform übersetzt werden, sofern folgende Bedingungen erfüllt sind:“
  * § 40e Abs 1 Z 1: „Die Handlungen sind unerläßlich, um die erforderlichen Informationen zur Herstellung der Interoperabilität eines unabhängig geschaffenen Computerprogramms mit anderen Programmen zu erhalten;“
  * § 40e Abs 1 Z 2: „die Handlungen werden von einer zur Verwendung des Vervielfältigungsstücks eines Computerprogramms berechtigten Person oder in deren Namen von einer hiezu ermächtigten Person vorgenommen;“
  * § 40e Abs 1 Z 3: „die für die Herstellung der Interoperabilität notwendigen Informationen sind für die unter Z 1 genannten Personen noch nicht ohne weiteres zugänglich gemacht; und“
  * § 40e Abs 1 Z 4: „die Handlungen beschränken sich auf die Teile des Programms, die zur Herstellung der Interoperabilität notwendig sind.“
  * § 40e Abs 2 Satz 1: „Die nach Abs. 1 gewonnenen Informationen dürfen nicht“
  * § 40e Abs 2 Z 1: „zu anderen Zwecken als zur Herstellung der Interoperabilität des unabhängig geschaffenen Programms verwendet werden;“
  * § 40e Abs 2 Z 2: „an Dritte weitergegeben werden, es sei denn, daß dies für die Interoperabilität des unabhängig geschaffenen Programms notwendig ist;“
  * § 40e Abs 2 Z 3: „für die Entwicklung, Vervielfältigung oder Verbreitung eines Programms mit im wesentlichen ähnlicher Ausdrucksform oder für andere, das Urheberrecht verletzende Handlungen verwendet werden.“
  * § 40e Abs 3: „Auf das Recht der Dekompilierung (Abs. 1) kann wirksam nicht verzichtet werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur`: § 40a (2), § 40b (1), §§ 40c bis 40e keine. Volltext: OGH 4 Ob 182/20y; EuGH C-128/11 (UsedSoft), Tenor und Rn 69 bis 71 und 88; EuGH C-166/15 (Sicherungskopie) und C-13/20 (Fehlerberichtigung), Tenor und tragende Gründe.

* **RS0120097**, **RS0119862** (Individualität, Arbeitsergebnis nicht geschützt).
* **RS0133442** (4 Ob 182/20y): § 40b gilt nur für Dienstnehmer; Organe ohne Weisungsbindung sind keine.
* **EuGH C-128/11**: Das Verbreitungsrecht an einer mit Zustimmung heruntergeladenen Kopie ist erschöpft, wenn ein unbefristetes Nutzungsrecht gegen Entgelt eingeräumt wurde; der zweite Erwerber ist
  rechtmäßiger Erwerber; keine Aufspaltung, eigene Kopie unbrauchbar machen. Ergangen zu Art 4 und 5 RL 2009/24/EG.
* **EuGH C-166/15**: Wer den Originaldatenträger beschädigt, zerstört oder verloren hat, darf die Sicherungskopie dem Zweiterwerber nicht ohne Zustimmung des Rechtsinhabers übergeben.
* **EuGH C-13/20**: Der rechtmäßige Erwerber darf zur Berichtigung von Fehlern, die das Funktionieren beeinträchtigen, auch dekompilieren, ohne die Bedingungen der Interoperabilitätsausnahme; nur im
  nötigen Ausmaß und gegebenenfalls unter Einhaltung vertraglich festgelegter Bedingungen. Ergangen zu Art 5 Abs 1 RL 91/250/EWG, hier auf § 40d Abs 2 übertragen (Lesart).

## Zeitliche Geltung

§§ 40a bis 40e seit 1. März 1993 (BGBl. Nr. 93/1993); §§ 40b und 40c gelten nicht für früher geschaffene Programme (Art II Abs 5).

## Annahmen

* Soweit eine Funktion es nicht als Eingabe führt: Es geht um ein geschütztes Werk (§ 1) oder ein Programm bzw. Datenbankwerk, der Schutz läuft und keine Einwilligung oder freie
  Werknutzung regelt den Fall anders. Vertragliche Abreden, die das Gesetz zulässt, gehen vor, wo eine Eingabe sie nennt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40a–40e UrhG, EuGH C-128/11, OGH RS0133442 | `urhg_dienstnehmer_beispiele`, `urhg_sicherungskopie_beispiele`, `urhg_gebrauchtsoftware_beispiele`

namespace AustrianLawLean.UrhG.Computerprogramme

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-! ## Schutzgegenstand (§ 40a) -/

/-- Wovon die Rede ist. -/
inductive Ausdrucksform where
  | quellcode
  | maschinencode
  | entwicklungsmaterial
  /-- Das durch die Anwendung erzielte Arbeitsergebnis; nicht Teil des Programms (RS0119862). -/
  | arbeitsergebnis
  deriving DecidableEq, Repr

/-- § 40a: Ist das ein geschütztes Computerprogramm? Alle Ausdrucksformen samt Entwicklungsmaterial, wenn das Programm Ergebnis der eigenen geistigen Schöpfung ist; ein Arbeitsergebnis der
    Anwendung ist nicht vom Programmschutz erfasst. Wie viel Gestaltung genügt, ist Wertung (RS0120097).
    @key 10001848/p40a/abs1
    @key 10001848/p40a/abs2 -/
def geschuetztesProgramm (f : Ausdrucksform) (eigeneGeistigeSchoepfung : Wertung) : Wertung :=
  match f with
  | .arbeitsergebnis => nein
  | _ => eigeneGeistigeSchoepfung

theorem urhg_programm_beispiele :
    geschuetztesProgramm .quellcode ja = ja ∧ geschuetztesProgramm .maschinencode ja = ja ∧ geschuetztesProgramm .entwicklungsmaterial ja = ja ∧ geschuetztesProgramm .quellcode nein = nein ∧
    geschuetztesProgramm .arbeitsergebnis ja = nein ∧ geschuetztesProgramm .quellcode offen = offen := by decide

/-! ## Dienstnehmer und Übertragung (§§ 40b, 40c) -/

/-- Seit 1. März 1993 geschaffene Programme: §§ 40b und 40c gelten nicht für ältere (Art II Abs 5 BGBl. Nr. 93/1993).
    * @key 10001848/art2@NOR12160286/abs5 -/
def seit1993 (geschaffen : Datum) : Bool := decide ((Datum.mk 1993 3 1).toTag ≤ geschaffen.toTag)

/-- § 40b Satz 1: Hat der Dienstgeber das unbeschränkte Werknutzungsrecht? Wenn ein Dienstnehmer das Programm in Erfüllung seiner dienstlichen Obliegenheiten schafft und nichts anderes vereinbart
    ist. Organe einer juristischen Person ohne Weisungsbindung sind keine Dienstnehmer (RS0133442, Eingabe `dienstnehmer`).
    @key 10001848/p40b/t1/satz1 -/
def dienstgeberRecht (geschaffen : Datum) (dienstnehmer inErfuellungDerDienstpflicht anderesVereinbart : Wertung) : Anspruchsfolge :=
  if seit1993 geschaffen then folgtWenn (und dienstnehmer (und inErfuellungDerDienstpflicht (nicht anderesVereinbart))) else .nichtAusDieser

/-- Die Rechte, von denen § 40b Satz 2 spricht. -/
inductive Persoenlichkeitsrecht where
  /-- § 19: Urheberschaft in Anspruch nehmen. -/
  | urheberschaft
  /-- § 20: Urheberbezeichnung. -/
  | bezeichnung
  /-- § 21 Abs 1: Änderungen. -/
  | aenderungen
  deriving DecidableEq, Repr

/-- § 40b Satz 2: Darf auch der Dienstgeber das Recht ausüben? §§ 20 und 21 Abs 1, wenn er das Werknutzungsrecht hat; das Recht nach § 19 bleibt beim Urheber.
    @key 10001848/p40b/t1/satz2 -/
def dienstgeberUebtAus (r : Persoenlichkeitsrecht) (recht : Anspruchsfolge) : Wertung :=
  match r, recht with
  | .urheberschaft, _ => nein
  | _, .besteht => ja
  | _, .offen => offen
  | _, _ => offen

theorem urhg_dienstnehmer_beispiele :
    dienstgeberRecht ⟨2027, 1, 1⟩ ja ja nein = .besteht ∧ dienstgeberRecht ⟨2027, 1, 1⟩ nein ja nein = .nichtAusDieser ∧ dienstgeberRecht ⟨2027, 1, 1⟩ ja nein nein = .nichtAusDieser ∧
    dienstgeberRecht ⟨2027, 1, 1⟩ ja ja ja = .nichtAusDieser ∧ dienstgeberRecht ⟨2027, 1, 1⟩ ja offen nein = .offen ∧ dienstgeberRecht ⟨1993, 3, 1⟩ ja ja nein = .besteht ∧
    dienstgeberRecht ⟨1993, 2, 28⟩ ja ja nein = .nichtAusDieser ∧
    dienstgeberUebtAus .urheberschaft .besteht = nein ∧ dienstgeberUebtAus .bezeichnung .besteht = ja ∧ dienstgeberUebtAus .aenderungen .besteht = ja ∧
    dienstgeberUebtAus .bezeichnung .offen = offen ∧ dienstgeberUebtAus .bezeichnung .nichtAusDieser = offen := by decide

/-- § 40c Satz 1: Dürfen Werknutzungsrechte an einem Programm ohne Einwilligung des Urhebers weitergegeben werden? Ja, wenn mit ihm nichts anderes vereinbart ist; für vor dem 1. März 1993
    geschaffene Programme gilt das nicht (dort §§ 27, 28). § 29 gilt für Programme nicht (Satz 2; Eingabe in `Werknutzungsrechte.aufloesbar`).
    @key 10001848/p40c/t1/satz1
    @key 10001848/p40c/t1/satz2 -/
def programmRechtOhneEinwilligung (geschaffen : Datum) (anderesVereinbart : Wertung) : Anspruchsfolge :=
  if seit1993 geschaffen then folgtWenn (nicht anderesVereinbart) else .nichtAusDieser

theorem urhg_programm_uebertragung_beispiele :
    programmRechtOhneEinwilligung ⟨2027, 1, 1⟩ nein = .besteht ∧ programmRechtOhneEinwilligung ⟨2027, 1, 1⟩ ja = .nichtAusDieser ∧
    programmRechtOhneEinwilligung ⟨1992, 1, 1⟩ nein = .nichtAusDieser := by decide

/-! ## Freie Werknutzungen und Dekompilierung (§§ 40d, 40e) -/

/-- Was mit dem Programm geschehen soll. -/
inductive Handlung where
  /-- Private Kopie nach § 42. -/
  | privatkopie
  /-- Vervielfältigen oder Bearbeiten, soweit für die bestimmungsgemäße Benutzung (auch Anpassung) notwendig. -/
  | benutzungOderAnpassung (notwendig : Wertung)
  /-- Sicherungskopie, soweit für die Benutzung notwendig. -/
  | sicherungskopie (notwendig : Wertung)
  /-- Fehler berichtigen, die das Funktionieren beeinträchtigen, auch durch Dekompilieren, im nötigen Ausmaß (§ 40d Abs 2, EuGH C-13/20). -/
  | fehlerberichtigung (erforderlich vertraglicheBedingungenEingehalten : Wertung)
  /-- Beobachten, Untersuchen, Testen zur Ermittlung der Ideen und Grundsätze durch Handlungen, zu denen man berechtigt ist. -/
  | beobachten (zurErmittlungDerIdeen durchBerechtigteHandlungen : Wertung)
  deriving DecidableEq, Repr

/-- § 40d Abs 1 bis 3: Darf der zur Benutzung Berechtigte das? Privatkopie (§ 42) gibt es bei Programmen nicht; die anderen drei nur für den Berechtigten und unter ihrer Bedingung.
    @key 10001848/p40d/abs1
    @key 10001848/p40d/abs2
    @key 10001848/p40d/abs3/satz1
    @key 10001848/p40d/abs3/z1
    @key 10001848/p40d/abs3/z2 -/
def freieNutzung (berechtigtZurBenutzung : Wertung) : Handlung → Anspruchsfolge
  | .privatkopie => .ausgeschlossen
  | .benutzungOderAnpassung n => folgtWenn (und berechtigtZurBenutzung n)
  | .sicherungskopie n => folgtWenn (und berechtigtZurBenutzung n)
  | .fehlerberichtigung e v => folgtWenn (und berechtigtZurBenutzung (und e v))
  | .beobachten i b => folgtWenn (und berechtigtZurBenutzung (und i b))

/-- § 40d Abs 4: Ist eine Klausel wegen dieses Absatzes unwirksam, die auf das Recht zu dieser Handlung verzichtet? Der Absatz schützt nur die Rechte nach Abs 2 und 3; für die private Kopie
    sagt er nichts. Ob die Klausel ein Verzicht ist oder bloß den Umfang der bestimmungsgemäßen Benutzung regelt (was Abs 4 nicht ausschließt), entscheidet die Eingabe `verzichtet`.
    @key 10001848/p40d/abs4 -/
def klauselUnwirksam (verzichtet : Wertung) : Handlung → Wertung
  | .privatkopie => nein
  | _ => verzichtet

theorem urhg_programm_privatkopie (b : Wertung) : freieNutzung b .privatkopie = .ausgeschlossen := rfl

theorem urhg_sicherungskopie_beispiele :
    freieNutzung ja (.sicherungskopie ja) = .besteht ∧ freieNutzung ja (.sicherungskopie nein) = .nichtAusDieser ∧ freieNutzung nein (.sicherungskopie ja) = .nichtAusDieser ∧
    freieNutzung ja (.benutzungOderAnpassung ja) = .besteht ∧ freieNutzung ja (.benutzungOderAnpassung offen) = .offen ∧ freieNutzung ja (.beobachten ja ja) = .besteht ∧
    freieNutzung ja (.beobachten ja nein) = .nichtAusDieser ∧ freieNutzung ja (.beobachten nein ja) = .nichtAusDieser ∧
    freieNutzung ja (.fehlerberichtigung ja ja) = .besteht ∧ freieNutzung ja (.fehlerberichtigung ja nein) = .nichtAusDieser ∧ freieNutzung ja (.fehlerberichtigung nein ja) = .nichtAusDieser ∧
    freieNutzung nein (.fehlerberichtigung ja ja) = .nichtAusDieser ∧
    klauselUnwirksam ja (.sicherungskopie ja) = ja ∧ klauselUnwirksam ja (.benutzungOderAnpassung ja) = ja ∧ klauselUnwirksam ja (.beobachten ja ja) = ja ∧
    klauselUnwirksam ja (.fehlerberichtigung ja ja) = ja ∧ klauselUnwirksam ja .privatkopie = nein ∧ klauselUnwirksam nein (.sicherungskopie ja) = nein ∧
    klauselUnwirksam offen (.sicherungskopie ja) = offen := by decide

/-- Die Bedingungen des § 40e Abs 1. -/
structure Dekompilieren where
  /-- Z 1: unerlässlich, um die Informationen für die Interoperabilität eines unabhängig geschaffenen Programms zu erhalten. -/
  unerlaesslichFuerInteroperabilitaet : Wertung
  /-- Z 2: durch den zur Verwendung Berechtigten oder eine in seinem Namen ermächtigte Person. -/
  durchBerechtigteOderErmaechtigte : Wertung
  /-- Z 3: Informationen sind noch nicht ohne weiteres zugänglich gemacht. -/
  nochNichtOhneWeiteresZugaenglich : Wertung
  /-- Z 4: nur die dafür notwendigen Teile. -/
  nurNotwendigeTeile : Wertung
  deriving DecidableEq, Repr

/-- § 40e Abs 1 und 3: Darf der Code vervielfältigt und übersetzt werden? Alle vier Bedingungen. Ein Verzicht darauf ist unwirksam.
    @key 10001848/p40e/abs1/satz1
    @key 10001848/p40e/abs1/z1
    @key 10001848/p40e/abs1/z2
    @key 10001848/p40e/abs1/z3
    @key 10001848/p40e/abs1/z4
    @key 10001848/p40e/abs3 -/
def dekompilieren (d : Dekompilieren) (_verzichtet : Wertung) : Anspruchsfolge :=
  folgtWenn (und d.unerlaesslichFuerInteroperabilitaet (und d.durchBerechtigteOderErmaechtigte (und d.nochNichtOhneWeiteresZugaenglich d.nurNotwendigeTeile)))

theorem urhg_dekompilieren_verzicht_unbeachtlich (d : Dekompilieren) (x y : Wertung) : dekompilieren d x = dekompilieren d y := rfl

def alleBedingungen : Dekompilieren := ⟨ja, ja, ja, ja⟩

/-- Wozu die gewonnenen Informationen dienen sollen. -/
inductive Verwendung where
  | fuerDieInteroperabilitaet
  | andererZweck
  | weitergabeAnDritte (fuerInteroperabilitaetNotwendig : Wertung)
  /-- Entwicklung, Vervielfältigung oder Verbreitung eines Programms mit im Wesentlichen ähnlicher Ausdrucksform oder andere Urheberrechtsverletzungen. -/
  | aehnlichesProgrammOderVerletzung
  deriving DecidableEq, Repr

/-- § 40e Abs 2: Ist die Verwendung verboten? Für andere Zwecke, unnötige Weitergabe und ähnliche Programme ja; für die Interoperabilität selbst verbietet Abs 2 nichts.
    @key 10001848/p40e/abs2/satz1
    @key 10001848/p40e/abs2/z1
    @key 10001848/p40e/abs2/z2
    @key 10001848/p40e/abs2/z3 -/
def verwendungVerboten : Verwendung → Wertung
  | .fuerDieInteroperabilitaet => nein
  | .andererZweck => ja
  | .weitergabeAnDritte n => nicht n
  | .aehnlichesProgrammOderVerletzung => ja

theorem urhg_dekompilieren_beispiele :
    dekompilieren alleBedingungen nein = .besteht ∧ dekompilieren { alleBedingungen with unerlaesslichFuerInteroperabilitaet := nein } nein = .nichtAusDieser ∧
    dekompilieren { alleBedingungen with durchBerechtigteOderErmaechtigte := nein } nein = .nichtAusDieser ∧
    dekompilieren { alleBedingungen with nochNichtOhneWeiteresZugaenglich := nein } nein = .nichtAusDieser ∧ dekompilieren { alleBedingungen with nurNotwendigeTeile := nein } nein = .nichtAusDieser ∧
    verwendungVerboten .fuerDieInteroperabilitaet = nein ∧ verwendungVerboten .andererZweck = ja ∧ verwendungVerboten (.weitergabeAnDritte ja) = nein ∧
    verwendungVerboten (.weitergabeAnDritte nein) = ja ∧ verwendungVerboten .aehnlichesProgrammOderVerletzung = ja := by decide

/-! ## Gebrauchte Softwarelizenzen (EuGH C-128/11, UsedSoft) -/

/-- Die Merkmale aus C-128/11 (Tenor und Rn 69 bis 71) und C-166/15. -/
structure Lizenzverkauf where
  /-- Der Rechtsinhaber hat dem Herunterladen oder Verbreiten im EWR zugestimmt. -/
  mitZustimmungImEwr : Wertung
  zeitlichUnbegrenzt : Wertung
  /-- Gegen ein Entgelt, das eine dem wirtschaftlichen Wert der Kopie entsprechende Vergütung erzielen soll. -/
  gegenEinmaligesEntgelt : Wertung
  eigeneKopieUnbrauchbarGemacht : Wertung
  /-- Eine für mehr Nutzer erworbene Lizenz wird aufgespalten weiterverkauft. -/
  lizenzAufgespalten : Wertung
  /-- Statt des beschädigten, zerstörten oder verlorenen Originals wird ohne Zustimmung die Sicherungskopie übergeben (C-166/15). -/
  sicherungskopieErsatzOhneZustimmung : Wertung
  deriving DecidableEq, Repr

/-- EuGH C-128/11: Darf die heruntergeladene Programmkopie samt Lizenz weiterverkauft werden? Dann hat sich das Verbreitungsrecht erschöpft und der Erwerber ist rechtmäßiger Benutzer. Mit
    Aufspalten einer Mehrplatzlizenz nicht; die eigene Kopie muss unbrauchbar gemacht werden, und die Sicherungskopie darf nicht ohne Zustimmung statt des Originals mitgegeben werden
    (C-166/15). Für E-Books gilt anderes (`UrhG.Verwertungsrechte.urhg_ebook_keine_erschoepfung`). -/
def gebrauchtverkauf (l : Lizenzverkauf) : Anspruchsfolge :=
  folgtWenn (und l.mitZustimmungImEwr (und l.zeitlichUnbegrenzt (und l.gegenEinmaligesEntgelt (und l.eigeneKopieUnbrauchbarGemacht (und (nicht l.lizenzAufgespalten) (nicht l.sicherungskopieErsatzOhneZustimmung))))))

def unbefristetGekauft : Lizenzverkauf := ⟨ja, ja, ja, ja, nein, nein⟩

theorem urhg_gebrauchtsoftware_beispiele :
    gebrauchtverkauf unbefristetGekauft = .besteht ∧ gebrauchtverkauf { unbefristetGekauft with zeitlichUnbegrenzt := nein } = .nichtAusDieser ∧
    gebrauchtverkauf { unbefristetGekauft with mitZustimmungImEwr := nein } = .nichtAusDieser ∧ gebrauchtverkauf { unbefristetGekauft with gegenEinmaligesEntgelt := nein } = .nichtAusDieser ∧
    gebrauchtverkauf { unbefristetGekauft with eigeneKopieUnbrauchbarGemacht := nein } = .nichtAusDieser ∧ gebrauchtverkauf { unbefristetGekauft with lizenzAufgespalten := ja } = .nichtAusDieser ∧
    gebrauchtverkauf { unbefristetGekauft with sicherungskopieErsatzOhneZustimmung := ja } = .nichtAusDieser := by decide

end AustrianLawLean.UrhG.Computerprogramme
