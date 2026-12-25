import AustrianLawLean.StVfG.Wirksamkeit

/-!
# Sterbeverfügung: Freiwilligkeit, Form, Hilfsperson, Aufklärungsinhalt und Meldungen (§§ 2 bis 9 StVfG)

Fassung: RIS, Sterbeverfügungsgesetz (StVfG, Gesetzesnummer 20011782), geltende Fassung am 25. Dezember 2026, CC BY 4.0.
§ 2 (`NOR40240920`), § 3 (`NOR40240921`), § 4 (`NOR40240922`), § 5 (`NOR40240923`), § 6 (`NOR40279540`), § 7 (`NOR40240925`),
§ 8 (`NOR40279541`), § 9 (`NOR40279542`).

Zitate:
* **§ 2 Abs 1:** „Keine natürliche oder juristische Person ist verpflichtet, eine Hilfeleistung (§ 3 Z 4), wie etwa die Abgabe des
  Präparats (§ 3 Z 9) durch eine Apothekerin bzw. einen Apotheker, zu erbringen, eine ärztliche Aufklärung (§ 7) durchzuführen
  oder an der Errichtung einer Sterbeverfügung mitzuwirken. Ein darauf gerichtetes vertragliches Leistungsversprechen kann nicht
  gerichtlich geltend gemacht werden.“
* **§ 3 Z 3:** „„Hilfe leistende Person“: eine volljährige und entscheidungsfähige Person, die bereit ist, die sterbewillige
  Person bei der Durchführung der lebensbeendenden Maßnahme zu unterstützen;“
* **§ 3 Z 4:** „„Hilfeleistung“: die physische Unterstützung der sterbewilligen Person bei der Durchführung lebensbeendender
  Maßnahmen; die ärztliche Aufklärung oder die Mitwirkung an der Errichtung einer Sterbeverfügung ist keine Hilfeleistung;“
* **§ 4:** „Eine Sterbeverfügung kann nur höchstpersönlich errichtet werden.“
* **§ 5 Abs 1:** „In einer Sterbeverfügung ist der Entschluss der sterbewilligen Person festzuhalten, ihr Leben selbst zu
  beenden. Sie hat auch die ausdrückliche Erklärung zu enthalten, dass dieser Entschluss frei und selbstbestimmt nach
  ausführlicher Aufklärung gefasst wurde.“
* **§ 6 Abs 4:** „Die Hilfe leistende Person darf nicht mit der Person ident sein, die die Aufklärung (§ 7) leistet, eine
  Bestätigung nach § 8 Abs. 1 dritter Satz ausstellt oder die Sterbeverfügung oder ihre Erneuerung dokumentiert.“
* **§ 7 Abs 4:** „Wenn sich im Rahmen der ärztlichen Aufklärung ein Hinweis darauf ergibt, dass bei der sterbewilligen Person
  eine krankheitswertige psychische Störung vorliegt, deren Folge der Wunsch zur Beendigung ihres Lebens sein könnte, ist vor der
  Bestätigung nach Abs. 1 eine Abklärung dieser Störung einschließlich einer Beratung durch eine Fachärztin bzw. einen Facharzt
  für Psychiatrie und Psychotherapeutische Medizin oder eine klinische Psychologin bzw. einen klinischen Psychologen zu
  veranlassen.“
* **§ 8 Abs 2:** „Ist eine vorhergehende Sterbeverfügung noch gültig, so muss sie vor Errichtung einer neuen Sterbeverfügung
  widerrufen werden.“
* **§ 8 Abs 3:** „Bei Zweifeln an der Entscheidungsfähigkeit ist die Dokumentation der Errichtung abzulehnen.“
* **§ 9 Abs 4:** „Die Totenbeschauärztinnen und Totenbeschauärzte haben eine gesonderte Meldung an den Verantwortlichen für das
  Register nach Abs. 2 zu erstatten, wenn Hinweise vorliegen, dass der Tod in einem unmittelbaren oder mittelbaren kausalen
  Zusammenhang mit der Einnahme eines Präparats steht.“

## Geltungsbeginn

Die §§ 2 bis 5 und § 7 gelten seit dem 1. Jänner 2022 (§ 14 Abs 1) unverändert. § 6, § 8 und § 9 haben seit der Novelle 2026
(ab 30. Juli 2026) neue Fassungen; § 14 Abs 2 nennt § 6 Abs 1 und 4, § 8 Abs 1 und § 9 Abs 2. § 6 Abs 4 nannte vorher
(`NOR40240924`) nur die Aufklärende und die Dokumentierende; die Ausstellende einer Bestätigung und die Dokumentierende der
Erneuerung kamen dazu. `hilfspersonZulaessig` nimmt dafür den Stichtag als Eingabe.

## Befunde

* **Die Aufklärung ist keine Hilfeleistung (`aufklaerung_ist_keine_hilfeleistung`, ausgewiesen):** Nach § 3 Z 4 sind weder die
  ärztliche Aufklärung noch die Mitwirkung an der Errichtung eine Hilfeleistung; das ist für das Werbeverbot (`StVfG.Verbote`)
  wichtig.
* **Eine gültige Vorverfügung sperrt die neue (`alte_gueltig_sperrt`):** Die neue Errichtung darf erst nach dem Widerruf
  dokumentiert werden; offen bleibt sie, wenn die Wirksamkeit der alten offen ist.
* **Die Abklärung ist Sache des Hinweises, nicht eines Befunds (`abklaerung_bei_hinweis`):** § 7 Abs 4 verlangt sie schon, wenn
  sich ein Hinweis ergibt.

**Annahmen (Lesarten):** (1) § 5 Abs 1 nennt selbst keine Rechtsfolge eines fehlenden Inhalts. Ob das eine
Wirksamkeitsvoraussetzung im Sinne von § 10 Abs 1 ist, entscheidet das Modell nicht: Es nennt nur die fehlenden Angaben. (2) § 2 Abs 2 verbietet die Benachteiligung, nennt aber keine Folge; das Modell sagt nur, ob der Grund erfasst ist.

## Rechtsprechung

Abfragen (RIS, 25. 12. 2026) Norm ‚StVfG‘ beim VfGH und bei der Justiz: kein Treffer in den Rechtssätzen. Zu den Anträgen gegen
§ 2 Abs 1, § 3 Z 6 und § 6 entschied der VfGH (G 229/2023 ua): abgewiesen oder zurückgewiesen (`StVfG.Errichtung`).

## Nicht modelliert

* Die Verarbeitung der Daten durch den Bundesminister (§ 9 Abs 2), die Dosierungsanordnung als Zahl (§ 7 Abs 3), die
  Identifikationsdaten (§ 3 Z 10) und die Dokumentation über die Online-Schnittstelle samt ihrer Frist von 30 Jahren (§ 7
  Abs 3).
* Die Belehrung der dokumentierenden Person (§ 8 Abs 2) als Liste der Themen ist ein Katalog; modelliert ist, ob sie stattfand.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 bis 9 StVfG (Freiwilligkeit, Form, Hilfsperson, Register) | `alte_gueltig_sperrt`, `abklaerung_bei_hinweis`

namespace AustrianLawLean.StVfG.Dokumentation

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.StVfG.Wirksamkeit

/-! ## § 2: Freiwilligkeit und Benachteiligungsverbot -/

/-- § 2: die drei Arten der Mitwirkung. -/
inductive Mitwirkung where
  /-- Hilfeleistung (§ 3 Z 4), etwa die Abgabe des Präparats. -/
  | hilfeleistung
  /-- Ärztliche Aufklärung (§ 7). -/
  | aufklaerung
  /-- Mitwirkung an der Errichtung einer Sterbeverfügung. -/
  | errichtung
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Satz 2: Kann ein vertragliches Leistungsversprechen gerichtlich geltend gemacht werden? Ist es auf eine
    Mitwirkung gerichtet (`some art`), nein; für ein Versprechen anderen Inhalts (`none`) sagt der Satz nichts. -/
def versprechenEinklagbar : Option Mitwirkung → Option Bool
  | some _ => some false
  | none => none

/-- § 2 Abs 1 Satz 2: Für jede der drei Arten der Mitwirkung ausgeschlossen. -/
theorem versprechen_nie_einklagbar (m : Mitwirkung) : versprechenEinklagbar (some m) = some false := rfl

example : versprechenEinklagbar (some .aufklaerung) = some false ∧ versprechenEinklagbar none = none := ⟨rfl, rfl⟩

/-- § 2 Abs 2: der Grund einer Benachteiligung. -/
inductive Grund where
  /-- Die Person hat mitgewirkt. -/
  | geleistet (art : Mitwirkung)
  /-- Die Person hat sich geweigert mitzuwirken. -/
  | verweigert (art : Mitwirkung)
  /-- Ein anderer Grund. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 2 Abs 2: Ist die Benachteiligung wegen dieses Grundes verboten? `none` für andere Gründe (nicht geregelt). -/
def benachteiligungVerboten : Grund → Option Bool
  | .geleistet _ => some true
  | .verweigert _ => some true
  | .anderer => none

/-- § 2 Abs 2: Mitwirkende und Weigernde sind gleich geschützt. -/
theorem benachteiligung_beide_seiten (m : Mitwirkung) :
    benachteiligungVerboten (.geleistet m) = some true ∧ benachteiligungVerboten (.verweigert m) = some true := ⟨rfl, rfl⟩

example : benachteiligungVerboten .anderer = none := rfl

/-- § 3 Z 4: Ist eine Handlung Hilfeleistung? Nur die physische Unterstützung bei der Durchführung; Aufklärung und Mitwirkung an der
    Errichtung sind keine. -/
def istHilfeleistung (art : Mitwirkung) (physischeUnterstuetzungBeiDurchfuehrung : Bool) : Bool :=
  match art with
  | .hilfeleistung => physischeUnterstuetzungBeiDurchfuehrung
  | .aufklaerung => false
  | .errichtung => false

/-- § 3 Z 4 zweiter Halbsatz (ausgewiesen). -/
theorem aufklaerung_ist_keine_hilfeleistung (p : Bool) :
    istHilfeleistung .aufklaerung p = false ∧ istHilfeleistung .errichtung p = false := ⟨rfl, rfl⟩

example : istHilfeleistung .hilfeleistung true = true ∧ istHilfeleistung .hilfeleistung false = false := ⟨rfl, rfl⟩

/-! ## § 3 Z 3 und § 6 Abs 4: die Hilfe leistende Person -/

/-- Die Rollen, die § 6 Abs 4 nennt. -/
inductive Rolle where
  /-- Leistet die Aufklärung nach § 7. -/
  | aufklaerend
  /-- Stellt eine Bestätigung nach § 8 Abs 1 dritter Satz aus (erst seit der Novelle 2026). -/
  | bestaetigend
  /-- Dokumentiert die Sterbeverfügung. -/
  | dokumentiertErrichtung
  /-- Dokumentiert die Erneuerung (erst seit der Novelle 2026). -/
  | dokumentiertErneuerung
  deriving DecidableEq, Repr

/-- § 6 Abs 4 in der am Tag `stichtag` geltenden Fassung: Schließt diese Rolle die Person als Hilfsperson aus? -/
def rolleSchliesstAus (stichtag : Datum) : Rolle → Bool
  | .dokumentiertErneuerung => Datum.le StVfG.Errichtung.inkrafttretenNovelle stichtag
  | .bestaetigend => Datum.le StVfG.Errichtung.inkrafttretenNovelle stichtag
  | .aufklaerend => true
  | .dokumentiertErrichtung => true

/-- § 3 Z 3 und § 6 Abs 4: Kann die Person Hilfe leisten? `volljaehrig` und `bereit` sind Tatsachen, die
    Entscheidungsfähigkeit ist eine Wertung. -/
def hilfspersonZulaessig (stichtag : Datum) (volljaehrig bereit : Bool) (entscheidungsfaehig : Wertung)
    (rollen : List Rolle) : Option Wertung :=
  if Datum.lt stichtag StVfG.Errichtung.inkrafttretenGesetz then none
  else some (if !volljaehrig || !bereit || rollen.any (rolleSchliesstAus stichtag) then .nein else entscheidungsfaehig)

/-- Die Sperren für die Bestätigende und die Dokumentierende der Erneuerung beginnen mit der Novelle 2026; die für die
    Aufklärende und die Dokumentierende der Errichtung gelten schon vorher. -/
theorem hilfsperson_grenzen :
    hilfspersonZulaessig ⟨2026, 12, 1⟩ true true .ja [] = some .ja ∧
    hilfspersonZulaessig ⟨2026, 12, 1⟩ false true .ja [] = some .nein ∧
    hilfspersonZulaessig ⟨2026, 12, 1⟩ true false .ja [] = some .nein ∧
    hilfspersonZulaessig ⟨2026, 12, 1⟩ true true .offen [] = some .offen ∧
    hilfspersonZulaessig ⟨2026, 12, 1⟩ true true .ja [.aufklaerend] = some .nein ∧
    hilfspersonZulaessig ⟨2026, 7, 29⟩ true true .ja [.bestaetigend] = some .ja ∧
    hilfspersonZulaessig ⟨2026, 7, 30⟩ true true .ja [.bestaetigend] = some .nein ∧
    hilfspersonZulaessig ⟨2026, 7, 29⟩ true true .ja [.dokumentiertErneuerung] = some .ja ∧
    hilfspersonZulaessig ⟨2026, 7, 30⟩ true true .ja [.dokumentiertErneuerung] = some .nein ∧
    hilfspersonZulaessig ⟨2026, 7, 29⟩ true true .ja [.dokumentiertErrichtung] = some .nein ∧
    hilfspersonZulaessig ⟨2021, 12, 31⟩ true true .ja [] = none := by
  decide +kernel

/-! ## §§ 4 und 5: Höchstpersönlichkeit und Inhalt -/

/-- § 4: Wer die Verfügung errichtet. -/
inductive Errichtende where
  | sterbewilligeSelbst
  /-- Ein gewillkürter oder gesetzlicher Vertreter. -/
  | vertretung
  deriving DecidableEq, Repr

/-- § 4: „Eine Sterbeverfügung kann nur höchstpersönlich errichtet werden.“ -/
def errichtungMoeglich : Errichtende → Bool
  | .sterbewilligeSelbst => true
  | .vertretung => false

/-- § 5 Abs 1: die verlangten Angaben. -/
inductive Inhalt where
  | entschlussDasLebenSelbstZuBeenden
  | erklaerungFreiUndSelbstbestimmtNachAufklaerung
  deriving DecidableEq, Repr

/-- § 5 Abs 1: Was fehlt? (Annahme 1.) Die Hilfe leistenden Personen sind nach Abs 2 nur ein Kann-Inhalt. -/
def fehlenderInhalt (enthalten : List Inhalt) : List Inhalt :=
  [.entschlussDasLebenSelbstZuBeenden, .erklaerungFreiUndSelbstbestimmtNachAufklaerung].filter fun x => !enthalten.contains x

/-- Beide Angaben werden verlangt, keine Hilfsperson. -/
theorem inhalt_grenzen :
    fehlenderInhalt [.entschlussDasLebenSelbstZuBeenden, .erklaerungFreiUndSelbstbestimmtNachAufklaerung] = [] ∧
    fehlenderInhalt [.entschlussDasLebenSelbstZuBeenden] = [.erklaerungFreiUndSelbstbestimmtNachAufklaerung] ∧
    (fehlenderInhalt []).length = 2 ∧
    errichtungMoeglich .vertretung = false ∧ errichtungMoeglich .sterbewilligeSelbst = true := by decide

/-! ## § 7 Abs 2 bis 4: Inhalt der Aufklärung und Abklärung -/

/-- § 7 Abs 2 Z 1 bis 5: die Mindestinhalte der Aufklärung. -/
inductive Aufklaerungsinhalt where
  | alternativenUndVorsorge
  | dosierungUndBegleitmedikation
  | einnahmeUndKomplikationen
  | psychotherapieUndSuizidpraevention
  | weitereBeratung
  deriving DecidableEq, Repr

/-- § 7 Abs 2: die fehlenden Inhalte; nach Abs 3 muss nicht jede ärztliche Person alles mitteilen, deshalb zählt die
    Vereinigung beider Dokumente. -/
def fehlendeAufklaerung (ersteAerztin zweiteAerztin : List Aufklaerungsinhalt) : List Aufklaerungsinhalt :=
  [.alternativenUndVorsorge, .dosierungUndBegleitmedikation, .einnahmeUndKomplikationen, .psychotherapieUndSuizidpraevention,
    .weitereBeratung].filter fun x => !(ersteAerztin.contains x || zweiteAerztin.contains x)

/-- § 7 Abs 3: Die Inhalte dürfen auf die zwei ärztlichen Personen verteilt sein. -/
theorem aufklaerung_verteilt :
    fehlendeAufklaerung [.alternativenUndVorsorge, .psychotherapieUndSuizidpraevention]
      [.dosierungUndBegleitmedikation, .einnahmeUndKomplikationen, .weitereBeratung] = [] ∧
    fehlendeAufklaerung [.alternativenUndVorsorge] [.dosierungUndBegleitmedikation, .einnahmeUndKomplikationen,
      .weitereBeratung] = [.psychotherapieUndSuizidpraevention] ∧
    (fehlendeAufklaerung [] []).length = 5 := by decide

/-- § 7 Abs 4: Ergibt sich ein Hinweis auf eine krankheitswertige psychische Störung, deren Folge der Wunsch sein könnte, ist vor
    der Bestätigung eine Abklärung zu veranlassen; die Bestätigung ist vor der Abklärung nicht zulässig. -/
def bestaetigungZulaessig (hinweis abgeklaert : Bool) : Bool := !hinweis || abgeklaert

/-- § 7 Abs 4: Bei Hinweis ohne Abklärung keine Bestätigung, ohne Hinweis hindert Abs 4 nicht. -/
theorem abklaerung_bei_hinweis (a : Bool) :
    bestaetigungZulaessig true false = false ∧ bestaetigungZulaessig true true = true ∧ bestaetigungZulaessig false a = true := by
  cases a <;> decide

/-! ## § 8 Abs 2 und 3: Dokumentation der Errichtung -/

/-- Sachverhalt vor der dokumentierenden Person. -/
structure Dokumentationsfall where
  /-- § 8 Abs 2: schriftlich vor einer dokumentierenden Person (§ 3 Z 6). -/
  schriftlichVorDokumentierender : Bool
  /-- § 8 Abs 2: Die Dokumentation über die ärztliche Aufklärung wurde wiedergegeben. -/
  aufklaerungWiedergegeben : Bool
  /-- § 8 Abs 2: über die rechtlichen Aspekte belehrt. -/
  belehrt : Bool
  /-- § 8 Abs 2: Einsicht in das Sterbeverfügungsregister vor der Errichtung. -/
  registerEingesehen : Bool
  /-- § 8 Abs 2: Eine frühere Sterbeverfügung der Person, falls es eine gibt. -/
  vorhergehende : Option Sterbeverfuegung
  /-- § 8 Abs 3 Z 1 bis 3: die schriftlichen Bestätigungen auf dem Dokument samt Dosierungsanordnung liegen vor. -/
  bestaetigungenAufDokument : Bool
  /-- § 8 Abs 3: Es besteht Zweifel an der Entscheidungsfähigkeit (`ja`: Zweifel). -/
  zweifelEntscheidungsfaehigkeit : Wertung
  /-- Tag der Errichtung. -/
  tag : Datum
  deriving DecidableEq, Repr

/-- § 8 Abs 2 letzter Satz: Ist eine vorhergehende Verfügung am Tag der neuen Errichtung noch gültig (und nicht widerrufen)? -/
def vorhergehendeGueltig (f : Dokumentationsfall) : Wertung :=
  match f.vorhergehende with
  | none => .nein
  | some v => wirksamAm v f.tag

/-- Ergebnis der Dokumentationsprüfung. -/
inductive Dokumentationsergebnis where
  /-- § 14 Abs 1: Der Tag liegt vor dem 1. Jänner 2022. -/
  | vorInkrafttreten
  /-- Mindestens eine Voraussetzung des § 8 Abs 2 oder 3 fehlt, oder die Errichtung ist abzulehnen. -/
  | abzulehnen
  /-- Die vorhergehende Verfügung oder die Zweifel sind offen. -/
  | offen
  /-- Nichts spricht im Modell gegen die Dokumentation. -/
  | zulaessigImModell
  deriving DecidableEq, Repr

/-- § 8 Abs 2 und 3. -/
def dokumentationPruefen (f : Dokumentationsfall) : Dokumentationsergebnis :=
  let stichtag := f.tag
  if Datum.lt stichtag StVfG.Errichtung.inkrafttretenGesetz then .vorInkrafttreten
  else if !f.schriftlichVorDokumentierender || !f.aufklaerungWiedergegeben || !f.belehrt || !f.registerEingesehen
      || !f.bestaetigungenAufDokument || vorhergehendeGueltig f = .ja || f.zweifelEntscheidungsfaehigkeit = .ja then
    .abzulehnen
  else if vorhergehendeGueltig f = .offen || f.zweifelEntscheidungsfaehigkeit = .offen then .offen
  else .zulaessigImModell

/-- Muster: vollständig, ohne frühere Verfügung, ohne Zweifel. -/
def muster : Dokumentationsfall :=
  { schriftlichVorDokumentierender := true, aufklaerungWiedergegeben := true, belehrt := true, registerEingesehen := true,
    vorhergehende := none, bestaetigungenAufDokument := true, zweifelEntscheidungsfaehigkeit := .nein, tag := ⟨2027, 3, 1⟩ }

/-- § 8 Abs 2 letzter Satz: Eine gültige Vorverfügung sperrt die neue, bis sie widerrufen ist oder abgelaufen ist. -/
theorem alte_gueltig_sperrt :
    dokumentationPruefen { muster with vorhergehende := some ⟨⟨2026, 10, 5⟩, [], none⟩ } = .abzulehnen ∧
    dokumentationPruefen { muster with vorhergehende := some ⟨⟨2026, 10, 5⟩, [], some ⟨2027, 2, 20⟩⟩ } = .zulaessigImModell ∧
    dokumentationPruefen { muster with tag := ⟨2027, 10, 5⟩, vorhergehende := some ⟨⟨2026, 10, 5⟩, [], none⟩ } = .abzulehnen ∧
    dokumentationPruefen { muster with tag := ⟨2027, 10, 6⟩, vorhergehende := some ⟨⟨2026, 10, 5⟩, [], none⟩ } = .zulaessigImModell ∧
    dokumentationPruefen { muster with tag := ⟨2026, 6, 15⟩, vorhergehende := some ⟨⟨2025, 6, 10⟩, [], none⟩ } = .offen := by
  decide +kernel

/-- Die übrigen Ausgänge: jede fehlende Voraussetzung einzeln, Zweifel und offene Zweifel. -/
theorem dokumentation_grenzen :
    dokumentationPruefen muster = .zulaessigImModell ∧
    dokumentationPruefen { muster with schriftlichVorDokumentierender := false } = .abzulehnen ∧
    dokumentationPruefen { muster with aufklaerungWiedergegeben := false } = .abzulehnen ∧
    dokumentationPruefen { muster with belehrt := false } = .abzulehnen ∧
    dokumentationPruefen { muster with registerEingesehen := false } = .abzulehnen ∧
    dokumentationPruefen { muster with bestaetigungenAufDokument := false } = .abzulehnen ∧
    dokumentationPruefen { muster with zweifelEntscheidungsfaehigkeit := .ja } = .abzulehnen ∧
    dokumentationPruefen { muster with zweifelEntscheidungsfaehigkeit := .offen } = .offen ∧
    dokumentationPruefen { muster with tag := ⟨2021, 12, 31⟩ } = .vorInkrafttreten := by
  decide +kernel

/-! ## § 9 Abs 3 und 4: Meldungen an das Register -/

/-- § 9 Abs 3 Z 1 bis 8: die Angaben der Meldung nach der Errichtung. -/
inductive Errichtungsangabe where
  | sterbewillige
  | hilfspersonen
  | aufklaerungsUndErrichtungsdatum
  | aufklaerendeAerzte
  | abklaerendeFachperson
  | dosierungsanordnung
  | terminalePhase
  | dokumentierende
  deriving DecidableEq, Repr

/-- § 9 Abs 3: Die für diesen Fall verlangten Angaben. Die Hilfspersonen nur, wenn welche angegeben sind (Z 2), die Fachperson
    nur bei einer Abklärung nach § 7 Abs 4 (Z 5), die terminale Phase nur, wenn sie vorliegt (Z 7). -/
def verlangteAngaben (hilfspersonenAngegeben abklaerungErfolgt terminalePhase : Bool) : List Errichtungsangabe :=
  [.sterbewillige] ++ (if hilfspersonenAngegeben then [.hilfspersonen] else []) ++
  [.aufklaerungsUndErrichtungsdatum, .aufklaerendeAerzte] ++ (if abklaerungErfolgt then [.abklaerendeFachperson] else []) ++
  [.dosierungsanordnung] ++ (if terminalePhase then [.terminalePhase] else []) ++ [.dokumentierende]

/-- § 9 Abs 3: fehlende Angaben der Meldung. -/
def fehlendeAngaben (hilfspersonen abklaerung terminal : Bool) (gemeldet : List Errichtungsangabe) : List Errichtungsangabe :=
  (verlangteAngaben hilfspersonen abklaerung terminal).filter fun x => !gemeldet.contains x

/-- Zwischen fünf und acht Angaben, je nach den drei bedingten Ziffern. -/
theorem meldung_errichtung_grenzen :
    (verlangteAngaben false false false).length = 5 ∧ (verlangteAngaben true true true).length = 8 ∧
    fehlendeAngaben false false false [.sterbewillige, .aufklaerungsUndErrichtungsdatum, .aufklaerendeAerzte,
      .dosierungsanordnung, .dokumentierende] = [] ∧
    fehlendeAngaben true false false [.sterbewillige, .aufklaerungsUndErrichtungsdatum, .aufklaerendeAerzte,
      .dosierungsanordnung, .dokumentierende] = [.hilfspersonen] := by decide

/-- § 9 Abs 4: Die Totenbeschau meldet gesondert, wenn Hinweise auf einen unmittelbaren oder mittelbaren kausalen Zusammenhang
    mit der Einnahme eines Präparats vorliegen. -/
def todesfallMeldepflicht (unmittelbarerHinweis mittelbarerHinweis : Bool) : Bool :=
  unmittelbarerHinweis || mittelbarerHinweis

/-- Unmittelbarer und mittelbarer Zusammenhang lösen die Meldung je für sich aus. -/
theorem todesfall_grenzen :
    todesfallMeldepflicht true false = true ∧ todesfallMeldepflicht false true = true ∧
    todesfallMeldepflicht false false = false := by decide

/-- § 9 Abs 4 Satz 2: die Angaben der Todesfallmeldung. -/
inductive Todesangabe where
  | verstorbene
  | datumUndOrt
  | verfuegungFallsBekannt
  | obduktion
  | meldendePerson
  | meldedatum
  deriving DecidableEq, Repr

/-- § 9 Abs 4 Z 1 bis 6: die verlangten Angaben. Z 3 nur, falls etwas über eine Verfügung bekannt ist, Z 4 („allfällige
    Anordnung“) nur, wenn eine Leichenöffnung oder Obduktion angeordnet ist. -/
def verlangteTodesangaben (verfuegungBekannt obduktionAngeordnet : Bool) : List Todesangabe :=
  [.verstorbene, .datumUndOrt] ++ (if verfuegungBekannt then [.verfuegungFallsBekannt] else []) ++
  (if obduktionAngeordnet then [.obduktion] else []) ++ [.meldendePerson, .meldedatum]

/-- § 9 Abs 4: die fehlenden Angaben. -/
def fehlendeTodesangaben (verfuegungBekannt obduktionAngeordnet : Bool) (gemeldet : List Todesangabe) : List Todesangabe :=
  (verlangteTodesangaben verfuegungBekannt obduktionAngeordnet).filter fun x => !gemeldet.contains x

/-- Vier bis sechs Angaben; Unbekanntes und nicht Angeordnetes fehlt nicht. -/
theorem todesangaben_grenzen :
    (verlangteTodesangaben false false).length = 4 ∧ (verlangteTodesangaben true true).length = 6 ∧
    fehlendeTodesangaben false false [.verstorbene, .datumUndOrt, .meldendePerson, .meldedatum] = [] ∧
    fehlendeTodesangaben true false [.verstorbene, .datumUndOrt, .meldendePerson, .meldedatum]
      = [.verfuegungFallsBekannt] ∧
    fehlendeTodesangaben false true [.verstorbene, .datumUndOrt, .meldendePerson, .meldedatum] = [.obduktion] := by
  decide

end AustrianLawLean.StVfG.Dokumentation
