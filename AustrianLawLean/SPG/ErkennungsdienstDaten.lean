import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wer bekommt meine Fingerabdrücke und Polizeifotos? (§§ 68, 69, 71, 72, 75, 76, 79, 80 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 68 (`NOR40202140`), § 69 (`NOR40202141`), § 71 (`NOR40202143`), § 76 (`NOR40202146`) und § 80 (`NOR40202147`) in Kraft ab 25. Mai 2018, § 72 (`NOR12063374`) ab 1. Mai 1993, § 75 (`NOR40263026`) ab 23. Juli 2024, § 79 (`NOR40032770`) ab 1. Oktober 2002.

* **Zentral gespeichert:** Fingerabdrücke, Fotos und DNA von Verdächtigen stehen allen Sicherheitsbehörden gemeinsam zur Verfügung.
* **DNA:** Ob sie an Medien oder Zeugen gehen darf, sagt § 71 nicht. Behörden dürfen sie aus der gemeinsamen Datei zum Wiedererkennen abfragen.
* **An die Zeitung:** Fahndungsfotos nur in drei Fällen: Identität anders kaum zu klären, weitere Angriffe zu verhindern, Flucht vor der Festnahme.
* **Auf eigenen Wunsch:** Wer Fingerabdrücke zum Beispiel für ein Visum braucht, kann sie bei der Behörde nehmen lassen. Dafür muss man sich ausweisen.
* **Auskunft:** Man kann fragen, was gespeichert ist. Bei Spuren ohne Namen muss man zum Vergleich eigene Daten abgeben.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 68, 69, 71, 72, 75, 76, 79 und 80 SPG. Zu §§ 68, 69, 72 und 79 gab es keine Treffer.

* **VfGH G385/02** (Dokumentnummer `JFR_09969071_02G00385_01`): Früher war die Auskunft über erkennungsdienstliche Daten ausgeschlossen. Der »generelle - Ausschluss des (selbst einfachgesetzlichen) Auskunftsrechts« war verfassungswidrig. Seither regelt § 80 die Auskunft.
* **OLG Wien 18 Bs 202/98** (Dokumentnummer `JJR_19981109_OLG0009_0180BS00202_9800000_001`): Eine Zeitung, die ein Fahndungsfoto auf Ersuchen der Polizei bringt, zahlt keine Entschädigung. Es ist »ohne Belang, ob die Übermittlung des Lichtbildes an die Medien entsprechend den Bestimmungen des § 71 Abs 3 SPG erfolgt ist oder nicht«.

## Befunde

* **Ein veraltetes Wort** (§ 71 Abs 3 Z 1 lit c): Das Gesetz spricht noch vom ‚Haftbefehl‘. Die Strafprozessordnung kennt seit 2008 nur noch die Festnahme auf Anordnung der Staatsanwaltschaft.
* **Strafdrohung bei Flucht** (`spg_ed_medien`): Bei einem Vergehen muss die Höchststrafe über einem Jahr liegen. Genau ein Jahr genügt nicht.
* **Unverdächtige kommen nicht in die zentrale Evidenz** (`spg_ed_zentral`): Wer nur Spuren hinterlassen haben könnte, wird dort nicht gespeichert.
* **DNA von Toten schon** (`spg_ed_zentral`): Wurde die DNA einer Leiche mit Tatortspuren verglichen, darf sie in die zentrale Evidenz. Fingerabdrücke aus demselben Anlass nennt § 75 Abs 1 nicht.

## Auslegung

* **‚Haftbefehl‘** steht im Modell für jede angeordnete Festnahme.
* **DNA:** § 67 regelt ihre Ermittlung eigens. § 73 Abs 1 und § 75 Abs 1 nennen diesen Paragraphen, § 69 Abs 1 und § 71 nicht. Das Modell antwortet dort für DNA `offen`. Liegt sie rechtmäßig in der zentralen Evidenz, dürfen Behörden sie nach § 75 Abs 2 Satz 2 abfragen und bekommen, soweit es zum Wiedererkennen nötig ist (`Zweck.abfrage`).
* **Daten auf eigenen Antrag** (§ 68 Abs 1): In die zentrale Evidenz kommen sie nur mit Einwilligung.
* **Ein Jahr für Vergleichsdaten** (§ 80 Abs 1 Satz 3): „Innerhalb eines Zeitraums von einem Jahr“ darf nicht vernichtet werden. Der Jahrestag gehört noch dazu.
* **Andere Herkunft der Daten:** Nennt § 71 oder § 75 eine Herkunft nicht, antwortet das Modell `nein`. Das heißt nur: Dieser Paragraph erlaubt es nicht.
* **Auskunft und Beschwerde** (§ 80 Abs 1 Satz 3): Endet das Verfahren vor der Datenschutzbehörde schon vor Ablauf des Jahres, ist offen, ob das Jahr weiterläuft.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Alle Bestimmungen zusammen gelten so seit 23. Juli 2024; für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p69/abs2/satz1: Womit die Behörde Verwechslungen verhindert, bleibt ihr überlassen.
* @nicht-modelliert p71/abs1/satz2: Anmerkung des RIS zu einem aufgehobenen Absatz.
* @nicht-modelliert p75/abs1a/satz2: Verwaltungsdaten zur Spur, etwa eine Aktenzahl.
* @nicht-modelliert p75/abs2/satz1: allgemeine Ermächtigung, die gespeicherten Daten zu verarbeiten.
* Inhalt der Auskunft nach dem Datenschutzgesetz (§§ 42, 44 DSG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 68, 69, 71, 72, 75, 76, 79, 80 SPG; VfGH G385/02; OLG Wien 18 Bs 202/98 | `spg_ed_auf_antrag`, `spg_ed_vorsorge`, `spg_ed_verwechslung`, `spg_ed_an_behoerden`, `spg_ed_medien`, `spg_ed_zeugen`, `spg_ed_wissenschaft`, `spg_ed_zentral`, `spg_ed_tatortspur`, `spg_ed_abfrage`, `spg_ed_zustaendig`, `spg_ed_auskunft`

namespace AustrianLawLean.SPG.ErkennungsdienstDaten

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Nach welcher Bestimmung die Daten ermittelt wurden. Ob es DNA ist, sagt bei den Funktionen der Parameter `dna`. -/
inductive Herkunft where
  /-- §§ 65 Abs 1, 67 Abs 1 Satz 1: Verdächtiger. -/
  | verdacht
  /-- §§ 65 Abs 2, 67 Abs 1 Satz 2: Unverdächtiger, dessen Spuren auszusortieren sind. -/
  | spurenAussortieren
  /-- § 65 Abs 3: zur Feststellung der Identität. `hilflos`: ein hilfloser Mensch (§ 35 Abs 1 Z 3). -/
  | identitaet (hilflos : Bool)
  /-- § 65a: Vermisster. -/
  | vermisst
  /-- § 66 Abs 1: Leiche mit ungeklärter Identität. -/
  | leicheIdentitaet
  /-- § 66 Abs 2: Leiche, Vergleich mit Spuren eines Angriffs. -/
  | leicheSpuren
  /-- § 68 Abs 1: auf eigenen Antrag. `speichernErlaubt`: Er hat eingewilligt, dass die Behörde die Daten speichert. -/
  | antrag (speichernErlaubt : Bool)
  /-- § 68 Abs 3 und 4: zur Vorsorge, weil er ein Verbrechen oder einen Unfall fürchtet. -/
  | vorsorge
  deriving DecidableEq, Repr

/-! ## Freiwillig -/

/-- Ein Antrag auf Fotos oder Fingerabdrücke, etwa für ein ausländisches Visum. -/
structure Antrag where
  bedarfGlaubhaft : Wertung
  /-- Der Antragsteller kann sich genügend ausweisen. -/
  ausgewiesen : Bool
  /-- Er willigt ein, dass die Behörde die Daten speichert. -/
  speichernErlaubt : Bool
  deriving DecidableEq, Repr

inductive Erledigung where
  | abweisen
  /-- Herstellen und mit einer Bestätigung ausfolgen. `speichern`: Die Behörde darf sie auch behalten. -/
  | ausfolgen (speichern : Bool)
  | offen
  deriving DecidableEq, Repr

/-- § 68 Abs 1 und 2: Was macht die Behörde mit dem Antrag?
    * @key p68/abs1
    * @key p68/abs2 -/
def Antrag.erledigung (a : Antrag) : Erledigung :=
  if !a.ausgewiesen then .abweisen
  else match a.bedarfGlaubhaft with
    | .ja => .ausfolgen a.speichernErlaubt
    | .nein => .abweisen
    | .offen => .offen

/-- Was jemand befürchtet. -/
inductive Furcht where
  /-- Opfer eines Verbrechens gegen Leben oder Gesundheit zu werden. -/
  | verbrechen
  /-- Opfer eines Unfalls zu werden, zum Beispiel als Bergführer. -/
  | unfall
  | anderes
  deriving DecidableEq, Repr

/-- § 68 Abs 3 bis 5: Darf die Behörde zur Vorsorge Daten ermitteln und speichern?
    * @key p68/abs3
    * @key p68/abs4
    * @key p68/abs5 -/
def Furcht.vorsorge (f : Furcht) (einwilligung ausgewiesen : Bool) : Bool := match f with
  | .verbrechen | .unfall => einwilligung && ausgewiesen
  | .anderes => false

/-! ## Verwechslung -/

/-- § 69 Abs 1: Muss die Behörde die anderen Stellen verständigen, die die Daten haben? Der Absatz betrifft Daten von Verdächtigen nach § 65 Abs 1. Für andere Daten und für DNA sagt er nichts.
    * @key p69/abs1 -/
def Herkunft.verwechslungMelden (h : Herkunft) (dna : Bool) (zuordnungFraglich : Wertung) : Wertung :=
  if h = .verdacht ∧ dna = false then zuordnungFraglich else und zuordnungFraglich offen

/-- § 69 Abs 2 Satz 2: Darf die Behörde Daten eines Menschen verarbeiten, der mit dem Betroffenen verwechselt werden kann?
    * @key p69/abs2/satz2 -/
def datenDesDoppelgaengers (nurGegenVerwechslung einwilligung : Bool) : Bool := nurGegenVerwechslung && einwilligung

/-! ## Weitergabe -/

/-- § 71 Abs 1: Erlaubt dieser Absatz die Weitergabe an Behörden für Sicherheitspolizei, Strafverfolgung und andere Sicherheitsverwaltung? `zurWiedererkennungNoetig`: soweit sie dafür erforderlich ist. DNA nennt er nicht; für sie bleibt es `offen`.
    * @key p71/abs1/satz1 -/
def Herkunft.anBehoerde (h : Herkunft) (dna : Bool) (zurWiedererkennungNoetig : Wertung) : Wertung := if dna then und zurWiedererkennungNoetig offen else match h with
  | .verdacht | .vermisst | .leicheIdentitaet | .vorsorge => zurWiedererkennungNoetig
  | .spurenAussortieren | .identitaet _ | .leicheSpuren | .antrag _ => nein

/-- Warum das Foto in die Medien soll. -/
inductive Medienfall where
  /-- lit a: Die Identität lässt sich anders nur mit unverhältnismäßigem Aufwand klären. -/
  | identitaetKlaeren (andersUnverhaeltnismaessig : Wertung)
  /-- lit b: Tatsachen sprechen dafür, dass die Veröffentlichung weiteren gefährlichen Angriffen des Betroffenen entgegenwirkt. -/
  | weitereAngriffe (wirktEntgegen : Wertung)
  /-- lit c: Er ist flüchtig und seine Festnahme angeordnet. `verbrechen`: wegen eines Verbrechens. Sonst wegen eines Vergehens; `vorsatz`: vorsätzlich begangen; `hoechststrafe` in Monaten. -/
  | flucht (festnahmeAngeordnet verbrechen vorsatz : Bool) (hoechststrafe : Nat)
  deriving DecidableEq, Repr

/-- § 71 Abs 3 Z 1: Liegt ein Fall für die Medien vor?
    * @key p71/abs3/z1/satz1
    * @key p71/abs3/z1/lita
    * @key p71/abs3/z1/litb
    * @key p71/abs3/z1/litc -/
def Medienfall.traegt (h : Herkunft) : Medienfall → Wertung
  | .identitaetKlaeren w => match h with
    | .identitaet _ | .leicheIdentitaet => w
    | _ => nein
  | .weitereAngriffe w => if h = .verdacht then w else nein
  | .flucht festnahme verbrechen vorsatz hoechststrafe => match h with
    | .verdacht | .identitaet _ => ofBool (festnahme && (verbrechen || (vorsatz && decide (12 < hoechststrafe))))
    | _ => nein

inductive Empfaenger where
  | medien (f : Medienfall)
  /-- Die Polizei veröffentlicht selbst, zum Beispiel auf ihrer Website. -/
  | eigeneVeroeffentlichung (f : Medienfall)
  /-- Jemand, der die Person vielleicht kennt. -/
  | identitaetszeuge
  /-- `hilftWohl`: Er wird den Täter wohl anhand der Daten erkennen. -/
  | tatzeuge (hilftWohl : Wertung)
  deriving DecidableEq, Repr

/-- § 71 Abs 3 bis 5: Darf die Polizei die Daten so weitergeben oder veröffentlichen? `erforderlichUndVerhaeltnismaessig`: Umfang und Eingriff in das Privat- und Familienleben stehen im richtigen Verhältnis zum Ziel. DNA nennt der Paragraph nicht; für sie bleibt es `offen`.
    * @key p71/abs3/satz1
    * @key p71/abs3/z2
    * @key p71/abs3/z3
    * @key p71/abs4
    * @key p71/abs5 -/
def Herkunft.weitergabe (h : Herkunft) (dna : Bool) (e : Empfaenger) (erforderlichUndVerhaeltnismaessig : Wertung) : Wertung :=
  let anlass := if dna then offen else match e with
    | .medien f | .eigeneVeroeffentlichung f => f.traegt h
    | .identitaetszeuge => match h with
      | .verdacht | .identitaet _ | .leicheIdentitaet => ja
      | _ => nein
    | .tatzeuge hilftWohl => if h = .verdacht then hilftWohl else nein
  und anlass erforderlichUndVerhaeltnismaessig

/-- § 72: Darf die Behörde die Daten für die Forschung weitergeben? `berechtigt`: Eine inländische Universität oder ein Bundesministerium verlangt sie. `vereinbar`: mit sparsamer Verwaltung und den technischen Erfordernissen der Evidenz.
    * @key p72/t1 -/
def fuerForschung (berechtigt nichtPersonenbezogen : Bool) (vereinbar : Wertung) : Wertung := und (ofBool (berechtigt && nichtPersonenbezogen)) vereinbar

/-! ## Zentrale Evidenz -/

/-- § 75 Abs 1 Satz 1 und 2: Dürfen die Daten in die Zentrale erkennungsdienstliche Evidenz? DNA von Leichen auch dann, wenn sie nur mit Spuren verglichen wurde (§ 67 Abs 1a). Bei hilflosen Menschen nur, solange sie gebraucht werden (`funktionErfuellt = nein`).
    * @key p75/abs1/satz1
    * @key p75/abs1/satz2 -/
def Herkunft.zentral (h : Herkunft) (dna : Bool) (funktionErfuellt : Wertung) : Wertung := match h with
  | .verdacht | .vermisst | .leicheIdentitaet | .vorsorge => ja
  | .antrag speichernErlaubt => ofBool speichernErlaubt
  | .leicheSpuren => ofBool dna
  | .identitaet true => nicht funktionErfuellt
  | .identitaet false | .spurenAussortieren => nein

/-- § 75 Abs 1 Satz 3: Dürfen Daten aus anderen Ermittlungen hinein?
    * @key p75/abs1/satz3 -/
def andereDaten (rechtmaessigErmittelt jetztSicherheitspolizeilichZulaessig : Wertung) : Wertung := und rechtmaessigErmittelt jetztSicherheitspolizeilichZulaessig

/-- Eine Spur vom Tatort, deren Urheber noch unbekannt ist. -/
structure Spur where
  /-- Nach der Strafprozessordnung ermittelt. -/
  nachStPO : Bool
  /-- Sie stammt wohl von jemandem, der einer gerichtlich strafbaren Vorsatztat verdächtig ist. -/
  vonVerdaechtigem : Wertung
  /-- Man könnte sie auch durch erkennungsdienstliche Maßnahmen gewinnen, wie Fingerabdruck oder DNA. -/
  vergleichbar : Bool
  deriving DecidableEq, Repr

/-- § 75 Abs 1a Satz 1: Darf die Polizei die Spur speichern, um sie einem Menschen zuzuordnen?
    * @key p75/abs1a/satz1 -/
def Spur.speichern (s : Spur) : Wertung := und (ofBool (s.nachStPO && s.vergleichbar)) s.vonVerdaechtigem

/-- § 75 Abs 1a Satz 3: Muss die Spur gelöscht werden?
    * @key p75/abs1a/satz3 -/
def spurLoeschen (verdachtBesteht : Wertung) (strafaktZuLoeschen : Bool) : Wertung := oder (nicht verdachtBesteht) (ofBool strafaktZuLoeschen)

inductive Zweck where
  | sicherheitspolizei
  | strafrechtspflege
  | sicherheitsverwaltung
  /-- Etwas anderes. `ermaechtigung`: Ein Gesetz erlaubt es ausdrücklich. -/
  | anderer (ermaechtigung : Bool)
  deriving DecidableEq, Repr

/-- § 75 Abs 2 Satz 2 und 3: Dürfen Behörden die Evidenz dafür abfragen?
    * @key p75/abs2/satz2
    * @key p75/abs2/satz3 -/
def Zweck.abfrage (zurWiedererkennungNoetig : Wertung) : Zweck → Wertung
  | .anderer ermaechtigung => ofBool ermaechtigung
  | _ => zurWiedererkennungNoetig

/-! ## Wer zuständig ist -/

inductive Stelle where
  /-- Bezirkshauptmannschaft oder Magistrat; wo die Landespolizeidirektion erste Instanz ist, diese. Gewählt vom Antragsteller. -/
  | bezirkNachWahl
  /-- Dieselbe Behörde am Hauptwohnsitz oder am Ort der gefährlichen Tätigkeit. -/
  | bezirkAmWohnsitzOderTaetigkeitsort
  | landespolizeidirektion
  | innenministerium
  /-- Die Behörde, die die Amtshandlung führt. -/
  | amtshandelndeBehoerde
  /-- Die Behörde, die die Daten zuerst verarbeitet hat. -/
  | urspruenglicheBehoerde
  deriving DecidableEq, Repr

inductive Anliegen where
  /-- Fotos oder Fingerabdrücke auf Antrag. -/
  | aufAntrag
  | vorsorge
  | forschung
  /-- Weitergabe an Medien oder Zeugen. -/
  | medienUndZeugen
  /-- Verständigung von der Löschung. `spurenevidenz`: aus der Spurenausscheidungsevidenz. -/
  | verstaendigungLoeschung (spurenevidenz : Bool)
  /-- Antrag auf Löschung samt Antwort. `beimMinisterium`: Das Innenministerium verarbeitet die Daten. -/
  | loeschungsantrag (beimMinisterium : Bool)
  | auskunft (beimMinisterium : Bool)
  deriving DecidableEq, Repr

/-- §§ 76, 80 Abs 2: Wer ist zuständig?
    * @key p76/abs1
    * @key p76/abs2
    * @key p76/abs3
    * @key p76/abs4/satz1
    * @key p76/abs4/satz2
    * @key p76/abs6/satz1
    * @key p76/abs6/satz2
    * @key p76/abs6/satz3
    * @key p80/abs2 -/
def Anliegen.zustaendig : Anliegen → Stelle
  | .aufAntrag => .bezirkNachWahl
  | .vorsorge => .bezirkAmWohnsitzOderTaetigkeitsort
  | .medienUndZeugen => .amtshandelndeBehoerde
  | .verstaendigungLoeschung false => .urspruenglicheBehoerde
  | .loeschungsantrag false | .auskunft false => .landespolizeidirektion
  | .forschung | .verstaendigungLoeschung true | .loeschungsantrag true | .auskunft true => .innenministerium

/-! ## Einsicht und Auskunft -/

inductive Akteneinsicht where
  | keine
  /-- Ansehen ja, abschreiben oder kopieren nein. -/
  | ohneKopie
  deriving DecidableEq, Repr

/-- § 79: Darf man die Daten im Akt einsehen? `loeschungNach74`: im Verfahren über einen Löschungsantrag nach § 74.
    * @key p79/abs1
    * @key p79/abs2 -/
def akteneinsicht (loeschungNach74 : Bool) : Akteneinsicht := if loeschungNach74 then .ohneKopie else .keine

/-- § 80 Abs 1 Satz 1 und 2: Bekommt man Auskunft, ob eine gespeicherte Tatortspur von einem selbst stammt? Die Behörde darf dafür Foto, Fingerabdruck oder DNA nehmen. Wer nicht mitmacht, bekommt keine.
    * @key p80/abs1/satz1
    * @key p80/abs1/satz2 -/
def auskunftUeberSpur (vergleichsdatenVerlangt machtMit : Bool) : Bool := !vergleichsdatenVerlangt || machtMit

/-- Wie es um eine Beschwerde an die Datenschutzbehörde steht. -/
inductive Beschwerdestand where
  | keine
  | laeuft
  | beendet (rechtskraeftig : Datum)
  deriving DecidableEq, Repr

/-- § 80 Abs 1 Satz 3: Darf die Behörde die Vergleichsdaten an diesem Tag schon vernichten? Der letzte Tag des Jahres ist noch gesperrt.
    * @key p80/abs1/satz3 -/
def darfVernichten (ermittelt : Datum) (b : Beschwerdestand) (tag : Datum) : Wertung :=
  let jahrUm := lt (plusJahre ermittelt 1) tag
  match b with
  | .keine => ofBool jahrUm
  | .laeuft => nein
  | .beendet ende => if lt tag ende then nein else if jahrUm then ja else offen

/-! ## Sätze -/

/-- Auf Antrag nur mit Ausweis und glaubhaftem Bedarf. Gespeichert wird nur mit Einwilligung. -/
theorem spg_ed_auf_antrag :
    (Antrag.mk ja true false).erledigung = .ausfolgen false ∧ (Antrag.mk ja true true).erledigung = .ausfolgen true ∧ (Antrag.mk ja false true).erledigung = .abweisen ∧ (Antrag.mk nein true true).erledigung = .abweisen ∧
    (Antrag.mk offen true true).erledigung = .offen := by
  decide

/-- Zur Vorsorge nur mit Einwilligung und Ausweis. -/
theorem spg_ed_vorsorge :
    Furcht.verbrechen.vorsorge true true = true ∧ Furcht.unfall.vorsorge true true = true ∧ Furcht.unfall.vorsorge false true = false ∧ Furcht.verbrechen.vorsorge true false = false ∧ Furcht.anderes.vorsorge true true = false := by
  decide

/-- Droht bei Daten eines Verdächtigen eine Verwechslung, müssen alle Stellen es erfahren. Daten eines Doppelgängers nur mit dessen Einwilligung. -/
theorem spg_ed_verwechslung :
    Herkunft.verdacht.verwechslungMelden false ja = ja ∧ Herkunft.verdacht.verwechslungMelden true ja = offen ∧ (Herkunft.antrag true).verwechslungMelden false ja = offen ∧ (Herkunft.antrag true).verwechslungMelden false nein = nein ∧
    datenDesDoppelgaengers true true = true ∧ datenDesDoppelgaengers true false = false ∧ datenDesDoppelgaengers false true = false := by
  decide

/-- Fotos und Fingerabdrücke von Verdächtigen, Vermissten, unbekannten Toten und zur Vorsorge dürfen an Behörden gehen. Für DNA lässt § 71 es offen. -/
theorem spg_ed_an_behoerden :
    ([Herkunft.verdacht, .vermisst, .leicheIdentitaet, .vorsorge].all fun h => h.anBehoerde false ja == ja && h.anBehoerde false nein == nein && h.anBehoerde true ja == offen && h.anBehoerde true nein == nein) = true ∧
    ([Herkunft.spurenAussortieren, .identitaet true, .identitaet false, .leicheSpuren, .antrag true].all fun h => h.anBehoerde false ja == nein) = true := by
  decide

/-- Befund: In die Medien bei Flucht nur wegen eines Verbrechens oder eines vorsätzlichen Vergehens mit mehr als einem Jahr Höchststrafe. -/
theorem spg_ed_medien :
    Herkunft.verdacht.weitergabe false (.medien (.flucht true true false 0)) ja = ja ∧ Herkunft.verdacht.weitergabe false (.medien (.flucht true false true 13)) ja = ja ∧ Herkunft.verdacht.weitergabe false (.medien (.flucht true false true 12)) ja = nein ∧
    Herkunft.verdacht.weitergabe false (.medien (.flucht true false false 24)) ja = nein ∧ Herkunft.verdacht.weitergabe false (.medien (.flucht false true true 24)) ja = nein ∧
    Herkunft.vermisst.weitergabe false (.medien (.flucht true true true 24)) ja = nein ∧
    Herkunft.verdacht.weitergabe false (.medien (.weitereAngriffe ja)) ja = ja ∧ (Herkunft.identitaet true).weitergabe false (.medien (.weitereAngriffe ja)) ja = nein ∧
    (Herkunft.identitaet true).weitergabe false (.medien (.identitaetKlaeren ja)) ja = ja ∧ Herkunft.leicheIdentitaet.weitergabe false (.eigeneVeroeffentlichung (.identitaetKlaeren ja)) ja = ja ∧
    Herkunft.verdacht.weitergabe false (.medien (.identitaetKlaeren ja)) ja = nein ∧ Herkunft.verdacht.weitergabe false (.eigeneVeroeffentlichung (.weitereAngriffe ja)) nein = nein := by
  decide

/-- Zeugen dürfen Fotos und Fingerabdrücke sehen, Tatzeugen nur die von Verdächtigen und nur, wenn es wohl hilft. Für DNA ist es offen. -/
theorem spg_ed_zeugen :
    Herkunft.verdacht.weitergabe false .identitaetszeuge ja = ja ∧ Herkunft.leicheIdentitaet.weitergabe false .identitaetszeuge ja = ja ∧ Herkunft.vorsorge.weitergabe false .identitaetszeuge ja = nein ∧
    Herkunft.verdacht.weitergabe false (.tatzeuge ja) ja = ja ∧ Herkunft.verdacht.weitergabe false (.tatzeuge nein) ja = nein ∧ (Herkunft.identitaet false).weitergabe false (.tatzeuge ja) ja = nein ∧
    Herkunft.verdacht.weitergabe true .identitaetszeuge ja = offen ∧ Herkunft.verdacht.weitergabe true (.medien (.weitereAngriffe ja)) ja = offen ∧ Herkunft.verdacht.weitergabe true (.medien (.weitereAngriffe ja)) nein = nein := by
  decide

/-- Für die Forschung nur an inländische Universitäten und Ministerien und nur für Arbeiten ohne Personenbezug. -/
theorem spg_ed_wissenschaft : fuerForschung true true ja = ja ∧ fuerForschung false true ja = nein ∧ fuerForschung true false ja = nein ∧ fuerForschung true true nein = nein := by
  decide

/-- Befund: Daten Unverdächtiger, die nur Spuren hinterlassen haben könnten, kommen nicht in die zentrale Evidenz. DNA von Leichen darf hinein, Daten auf eigenen Antrag nur mit Einwilligung. -/
theorem spg_ed_zentral :
    ([Herkunft.verdacht, .vermisst, .leicheIdentitaet, .antrag true, .vorsorge].all fun h => h.zentral false nein == ja && h.zentral true nein == ja) = true ∧
    ([Herkunft.identitaet false, .spurenAussortieren, .antrag false].all fun h => h.zentral false nein == nein && h.zentral true nein == nein) = true ∧ Herkunft.leicheSpuren.zentral false nein = nein ∧ Herkunft.leicheSpuren.zentral true nein = ja ∧
    (Herkunft.identitaet true).zentral false nein = ja ∧ (Herkunft.identitaet true).zentral false ja = nein ∧ andereDaten ja ja = ja ∧ andereDaten nein ja = nein ∧ andereDaten ja nein = nein := by
  decide

/-- Tatortspuren dürfen gespeichert werden, bis der Verdacht wegfällt oder der Strafakt zu löschen ist. -/
theorem spg_ed_tatortspur :
    (Spur.mk true ja true).speichern = ja ∧ (Spur.mk false ja true).speichern = nein ∧ (Spur.mk true nein true).speichern = nein ∧ (Spur.mk true ja false).speichern = nein ∧
    spurLoeschen ja false = nein ∧ spurLoeschen nein false = ja ∧ spurLoeschen ja true = ja := by
  decide

/-- Abfragen nur zum Wiedererkennen oder mit ausdrücklicher Erlaubnis eines Gesetzes. -/
theorem spg_ed_abfrage :
    ([Zweck.sicherheitspolizei, .strafrechtspflege, .sicherheitsverwaltung].all fun z => z.abfrage ja == ja && z.abfrage nein == nein) = true ∧ (Zweck.anderer true).abfrage nein = ja ∧ (Zweck.anderer false).abfrage ja = nein := by
  decide

/-- Für den eigenen Antrag kann man die Behörde wählen. Auskunft und Löschung: Landespolizeidirektion, oder das Innenministerium, wenn es die Daten verarbeitet. -/
theorem spg_ed_zustaendig :
    Anliegen.aufAntrag.zustaendig = .bezirkNachWahl ∧ Anliegen.vorsorge.zustaendig = .bezirkAmWohnsitzOderTaetigkeitsort ∧ Anliegen.forschung.zustaendig = .innenministerium ∧
    Anliegen.medienUndZeugen.zustaendig = .amtshandelndeBehoerde ∧ (Anliegen.verstaendigungLoeschung true).zustaendig = .innenministerium ∧ (Anliegen.verstaendigungLoeschung false).zustaendig = .urspruenglicheBehoerde ∧
    (Anliegen.loeschungsantrag false).zustaendig = .landespolizeidirektion ∧ (Anliegen.loeschungsantrag true).zustaendig = .innenministerium ∧
    (Anliegen.auskunft false).zustaendig = .landespolizeidirektion ∧ (Anliegen.auskunft true).zustaendig = .innenministerium := by
  decide

/-- Kopien gibt es nie, Einsicht nur im Löschungsverfahren. Über Spuren nur, wenn man beim Vergleich mitmacht. Die Vergleichsdaten bleiben ein Jahr, bei Beschwerde bis zum Ende des Verfahrens. -/
theorem spg_ed_auskunft :
    akteneinsicht true = .ohneKopie ∧ akteneinsicht false = .keine ∧ auskunftUeberSpur true true = true ∧ auskunftUeberSpur true false = false ∧ auskunftUeberSpur false false = true ∧
    darfVernichten ⟨2026, 3, 1⟩ .keine ⟨2027, 3, 1⟩ = nein ∧ darfVernichten ⟨2026, 3, 1⟩ .keine ⟨2027, 3, 2⟩ = ja ∧ darfVernichten ⟨2026, 3, 1⟩ .laeuft ⟨2028, 3, 1⟩ = nein ∧
    darfVernichten ⟨2026, 3, 1⟩ (.beendet ⟨2027, 6, 1⟩) ⟨2027, 5, 31⟩ = nein ∧ darfVernichten ⟨2026, 3, 1⟩ (.beendet ⟨2027, 6, 1⟩) ⟨2027, 6, 1⟩ = ja ∧
    darfVernichten ⟨2026, 3, 1⟩ (.beendet ⟨2026, 9, 1⟩) ⟨2027, 3, 1⟩ = offen ∧ darfVernichten ⟨2026, 3, 1⟩ (.beendet ⟨2026, 9, 1⟩) ⟨2027, 3, 2⟩ = ja := by
  decide +kernel

end AustrianLawLean.SPG.ErkennungsdienstDaten
