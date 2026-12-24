import AustrianLawLean.NO.NotariatsaktOnline
import AustrianLawLean.NO.NotariatsaktSprache
import AustrianLawLean.NO.Beglaubigungen

/-!
# Notare: Bestätigungen aus Registern und Urkunden, fremde Sprache, elektronische Amtshandlung (§§ 89a bis 89c, 90, 90a NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 89a (`NOR40154373`, vom 1. 7. 2008 bis 31. 8. 2013 `NOR40097912`, ohne die Datenbanken), § 89b (`NOR40097913`), § 89c (`NOR40097914`), § 90 (`NOR40097915`), § 90a (`NOR40229276`)

Zitate:
* **§ 89a NO:**
  * § 89a Abs 1 Satz 1: „Der Notar ist berufen,“
  * § 89a Abs 1 Z 1: „die Übereinstimmung von Abschriften und Auszügen aus öffentlichen Büchern, Registern oder Datenbanken mit den darin enthaltenen Eintragungen zu beurkunden und“
  * § 89a Abs 1 Z 2: „Bestätigungen über Tatsachen, die sich aus öffentlichen Büchern, Registern oder Datenbanken, einschließlich der hinzugehörenden Verzeichnisse, Karteien, Pläne und Urkundensammlungen sowie den damit zusammenhängenden Akten von Gerichten und Verwaltungsbehörden ergeben, auszustellen.“
  * § 89a Abs 2: „Eine solche Beurkundung oder Bestätigung steht einer diesbezüglichen Beurkundung oder Bestätigung der das öffentliche Buch, das öffentliche Register oder die öffentliche Datenbank führenden Behörde gleich.“
  * § 89a Abs 3: „Der Notar hat in der Beurkundung oder Bestätigung den Tag der Einsichtnahme in das öffentliche Buch, das öffentliche Register oder die öffentliche Datenbank oder, wenn die Beurkundung auf Grund einer beglaubigten Abschrift, eines solchen Auszugs oder einer solchen Bestätigung vorgenommen wird, den Tag deren Ausstellung anzugeben.“
  * § 89a Abs 4: „Die Eintragung in das Geschäftsregister und die Einlegung einer Urschrift in die Akten des Notars sind auch dann nicht erforderlich, wenn die Beurkundung nicht in einer anderen Notariatsurkunde, sondern gesondert vorgenommen wird.“
  * § 89a Abs 5: „Die Abs. 1 bis 4 gelten für Beurkundungen des Notars über Eintragungen in den von der Österreichischen Notariatskammer geführten Registern und Archiven sinngemäß.“
* **§ 89b NO:**
  * § 89b Abs 1: „Der Notar ist berufen, Beurkundungen über Tatsachen, die sich aus öffentlichen, öffentlich beglaubigten Urkunden oder aus Akten von Gerichten und Verwaltungsbehörden ergeben, zu erteilen.“
  * § 89b Abs 2: „§ 89a Abs. 3 und 4 sind sinngemäß anzuwenden.“
* **§ 89c NO:**
  * § 89c: „Der Notar ist berufen, auch über sonstige Tatsachen Beurkundungen oder Bestätigungen nach Maßgabe der besonderen gesetzlichen Vorschriften auszustellen.“
* **§ 90 NO:**
  * § 90 Abs 1: „Notare oder deren Substituten, die befugt sind, in einer fremden Sprache einen Notariatsakt aufzunehmen, können in dieser Sprache auch Beurkundungen erteilen.“
  * § 90 Abs 2: „Auf Verlangen der Partei kann eine Beurkundung in Form eines Vermerkes (§ 76 Abs. 1 lit. a bis e, j und k) zusätzlich auch in einer fremden Sprache erfolgen, sofern der Notar oder sein Substitut die sprachliche Richtigkeit gewährleisten kann.“
* **§ 90a NO:**
  * § 90a: „Über die in § 79 Abs. 9 geregelten Fälle hinaus können die Notare auch die weiteren nach den Bestimmungen dieses Abschnitts zu besorgenden notariellen Amtshandlungen unter Nutzung einer elektronischen Kommunikationsmöglichkeit (§ 69b) vornehmen, dies in sinngemäßer Anwendung von § 69b Abs. 2 und 3.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz unter ‚NO §89a‘ (6 Treffer) und ‚§89b‘ (5), ‚§89c‘, ‚§90‘, ‚§90a‘ 0; alle Treffer gelesen. VwGH (nur Rechtssätze) ‚NO §89a‘ 0.

* § 89a, OGH **RS0130184** (5Ob96/15a, 2015): § 89a betrifft nur österreichische Register; ein Online-Ausdruck des niederländischen Handelsregisters hat keine Kraft einer öffentlichen Urkunde (`RegisterBestaetigung.bestaetigung89a`).
* § 89a, OGH RS0113604 (5Ob116/00w): ein am selben Tag erstellter Firmenbuchauszug genügt im Grundbuch; RS0125695, RS0130032 (§ 142 UGB), RS0112023, RS0113605 betreffen Einzelfälle und keine Rechenregel dieser Module.
* § 89b, OGH **RS0060652**: Die Beurkundung enthält keine rechtlichen Schlussfolgerungen, nur Tatsachen; **RS0112024**: zusammenfassen erlaubt, keine Auslegung.
* § 89b, OGH **RS0128960** (5Ob120/13b): Privaturkunden sind nicht erfasst.

## Spannungen

**Wortlautfragen:**
* § 89a Abs 1 spricht von ‚öffentlichen Büchern, Registern oder Datenbanken‘ ohne Staat; die Beschränkung auf österreichische folgt aus RS0130184.
* § 90a verweist auf § 69b Abs 2 und 3, nicht auf die Unterschriften nach Abs 4; die Unterschrift bei elektronischer Amtshandlung regelt das Modell hier nicht.

## Befunde

* **Ausland bleibt draußen:** Für Auszüge aus ausländischen Registern kann sich eine Partei nicht auf § 89a stützen (`no_register_beispiele`).

## Annahmen

* Die Qualifikation für eine Sprache ist die der §§ 62, 63 (`NotariatsaktSprache.Qualifikation.genuegt`); deshalb gilt § 90 Abs 1 hier ab 1. 7. 2022.
* § 90a wird ab 1. 7. 2022 gerechnet, weil § 69b in der gelesenen Fassung erst von da an gilt; die Fassung des § 90a vom 1. 1. 2021 ist sonst gleich.

## Nicht modelliert

Keine weiteren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 89a bis 89c, 90, 90a NO (Register- und Urkundenbestätigungen, fremde Sprache, elektronische Amtshandlung), OGH RS0130184, RS0060652, RS0128960 | `no_register_beispiele`, `no_urkunden_beispiele`, `no_sprache_elektronisch_beispiele`, `no_registerbestaetigung_fassungen_beispiele`

namespace AustrianLawLean.NO.RegisterBestaetigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Wirkungskreis (abFassung)
open AustrianLawLean.NO.NotariatsaktOnline (Video69b)
open AustrianLawLean.NO.NotariatsaktSprache (Qualifikation)
open AustrianLawLean.NO.Beglaubigungen (Zweck76)

/-! ## § 89a: Register -/

/-- Woher die Eintragung stammt. -/
inductive Register89a where
  /-- Österreichisches öffentliches Buch oder Register. -/
  | inlaendischOeffentlich
  /-- Österreichische öffentliche Datenbank (im Gesetz ab 1. 9. 2013). -/
  | datenbank
  /-- Von der Österreichischen Notariatskammer geführtes Register oder Archiv (Abs 5). -/
  | notariatskammer
  | auslaendisch
  | privat
  deriving DecidableEq, Repr

/-- **§ 89a Abs 1 und Abs 5:** Kann der Notar Abschriften beurkunden und Tatsachen bestätigen? Ein ausländisches Register fällt nicht darunter
    (RS0130184).
    * @key p89a/abs1/satz1
    * @key p89a/abs1/z1
    * @key p89a/abs1/z2
    * @key p89a/abs5 -/
def bestaetigung89a (stichtag : Datum) (r : Register89a) : Option Ausgang :=
  abFassung (if r == .datenbank then ⟨2013, 9, 1⟩ else ⟨2008, 7, 1⟩) stichtag
    (match r with
     | .inlaendischOeffentlich | .datenbank | .notariatskammer => .besteht
     | .auslaendisch => .ausgeschlossen
     | .privat => .nichtGeregelt)

/-- **§ 89a Abs 2:** Steht die Bestätigung der des registerführenden Amts gleich?
    * @key p89a/abs2 -/
def gleichgestellt89a (stichtag : Datum) (r : Register89a) : Option Ausgang := bestaetigung89a stichtag r

/-- **§ 89a Abs 3 und § 89b Abs 2:** Ist der richtige Tag angegeben? Bei Einsicht der Tag der Einsicht, bei Grundlage einer beglaubigten
    Abschrift, eines Auszugs oder einer Bestätigung der Tag ihrer Ausstellung.
    * @key p89a/abs3
    * @key p89b/abs2 -/
def tagAngegeben89a (stichtag : Datum) (grundlageBeglaubigteAbschrift einsichtstag ausstellungstag : Bool) : Option Bool :=
  abFassung ⟨2008, 7, 1⟩ stichtag (if grundlageBeglaubigteAbschrift then ausstellungstag else einsichtstag)

/-- **§ 89a Abs 4 und § 89b Abs 2:** Eintragung in das Geschäftsregister und Urschrift in den Akten sind nicht nötig, auch wenn gesondert
    beurkundet wird.
    * @key p89a/abs4 -/
def registerNoetig89a (stichtag : Datum) : Option Ausgang := abFassung ⟨2008, 7, 1⟩ stichtag .ausgeschlossen

/-! ## §§ 89b und 89c: Tatsachen aus Urkunden -/

/-- Die Quelle einer Tatsache. -/
inductive Quelle89b where
  | oeffentlicheUrkunde
  | oeffentlichBeglaubigteUrkunde
  | aktenVonGerichtOderBehoerde
  | privaturkunde
  deriving DecidableEq, Repr

/-- **§ 89b Abs 1:** Kann über die Tatsache beurkundet werden? Aus Privaturkunden nicht (RS0128960), rechtliche Schlussfolgerungen
    nicht (RS0060652).
    * @key p89b/abs1 -/
def beurkundung89b (stichtag : Datum) (q : Quelle89b) (rechtlicheSchlussfolgerung : Bool) : Option Ausgang :=
  abFassung ⟨2008, 7, 1⟩ stichtag
    (if q == .privaturkunde || rechtlicheSchlussfolgerung then .ausgeschlossen else .besteht)

/-- **§ 89c:** Sonstige Tatsachen nur nach besonderen gesetzlichen Vorschriften.
    * @key p89c/t1 -/
def sonstigeTatsache89c (stichtag : Datum) (besondereVorschrift : Bool) : Option Ausgang :=
  abFassung ⟨2008, 7, 1⟩ stichtag (if besondereVorschrift then .besteht else .nichtGeregelt)

/-! ## § 90: Fremde Sprache -/

/-- **§ 90 Abs 1:** Beurkundung in der fremden Sprache: befugt ist, wer in dieser Sprache einen Notariatsakt aufnehmen darf.
    * @key p90/abs1 -/
def beurkundungFremdsprache90 (stichtag : Datum) (q : Qualifikation) : Option Ausgang :=
  abFassung ⟨2022, 7, 1⟩ stichtag (if q.genuegt then .besteht else .nichtGeregelt)

/-- Vermerke, die nach § 90 Abs 2 auch in fremder Sprache möglich sind (§ 76 Abs 1 lit a bis e, j und k). -/
def vermerk90 (z : Zweck76) : Bool :=
  match z with
  | .abschriftUebereinstimmung | .uebersetzungRichtigkeit | .echtheitUnterschrift | .zeitpunktVorweisung | .lebenPerson
  | .eintragungenRegister | .tatsachenAusUrkunden => true
  | _ => false

/-- **§ 90 Abs 2:** Zusätzlich in einer fremden Sprache, auf Verlangen und nur, wenn der Notar die sprachliche Richtigkeit gewährleisten kann.
    * @key p90/abs2 -/
def vermerkZusaetzlich90 (stichtag : Datum) (z : Zweck76) (verlangt richtigkeitGewaehrleistet : Bool) : Option Ausgang :=
  abFassung ⟨2008, 7, 1⟩ stichtag
    (if !vermerk90 z || !verlangt then .nichtGeregelt
     else if richtigkeitGewaehrleistet then .besteht else .ausgeschlossen)

/-! ## § 90a: Elektronische Amtshandlung -/

/-- **§ 90a:** Die weiteren Amtshandlungen dieses Abschnitts können unter Nutzung der elektronischen Kommunikation vorgenommen werden,
    sinngemäß nach § 69b Abs 2 und 3. Ein Wechselprotest nie (§ 89 Abs 1).
    * @key p90a/t1 -/
def elektronisch90a (stichtag : Datum) (wechselprotest : Bool) (v : Video69b) : Option Ausgang :=
  abFassung ⟨2022, 7, 1⟩ stichtag
    (if wechselprotest then .ausgeschlossen
     else if !v.technikVerfuegbar || v.identitaet == .anderer || !v.verbindungUnunterbrochen then .ausgeschlossen
     else match Wertung.und v.identitaetSicher v.sorgfaltErfuellbar with
       | .ja => .besteht
       | .nein => .ausgeschlossen
       | .offen => .offen)

/-! ## Beispiele -/

/-- Eine sichere Videoidentifikation. -/
def sicher : Video69b := ⟨true, .videoMitLichtbildausweis, .ja, .ja, true, []⟩

theorem no_register_beispiele :
    bestaetigung89a ⟨2026, 12, 24⟩ .inlaendischOeffentlich = some .besteht
    ∧ bestaetigung89a ⟨2026, 12, 24⟩ .notariatskammer = some .besteht
    ∧ bestaetigung89a ⟨2026, 12, 24⟩ .auslaendisch = some .ausgeschlossen
    ∧ bestaetigung89a ⟨2026, 12, 24⟩ .privat = some .nichtGeregelt
    ∧ bestaetigung89a ⟨2013, 8, 31⟩ .datenbank = none
    ∧ bestaetigung89a ⟨2013, 9, 1⟩ .datenbank = some .besteht
    ∧ bestaetigung89a ⟨2008, 7, 1⟩ .inlaendischOeffentlich = some .besteht
    ∧ bestaetigung89a ⟨2008, 6, 30⟩ .inlaendischOeffentlich = none
    ∧ gleichgestellt89a ⟨2026, 12, 24⟩ .auslaendisch = some .ausgeschlossen
    ∧ tagAngegeben89a ⟨2026, 12, 24⟩ true true false = some false
    ∧ tagAngegeben89a ⟨2026, 12, 24⟩ true false true = some true
    ∧ tagAngegeben89a ⟨2026, 12, 24⟩ false false true = some false
    ∧ registerNoetig89a ⟨2026, 12, 24⟩ = some .ausgeschlossen := by decide

theorem no_urkunden_beispiele :
    beurkundung89b ⟨2026, 12, 24⟩ .oeffentlicheUrkunde false = some .besteht
    ∧ beurkundung89b ⟨2026, 12, 24⟩ .aktenVonGerichtOderBehoerde false = some .besteht
    ∧ beurkundung89b ⟨2026, 12, 24⟩ .oeffentlichBeglaubigteUrkunde true = some .ausgeschlossen
    ∧ beurkundung89b ⟨2026, 12, 24⟩ .privaturkunde false = some .ausgeschlossen
    ∧ sonstigeTatsache89c ⟨2026, 12, 24⟩ true = some .besteht
    ∧ sonstigeTatsache89c ⟨2026, 12, 24⟩ false = some .nichtGeregelt := by decide

theorem no_sprache_elektronisch_beispiele :
    beurkundungFremdsprache90 ⟨2026, 12, 24⟩ ⟨true, 0, false, false⟩ = some .besteht
    ∧ beurkundungFremdsprache90 ⟨2026, 12, 24⟩ ⟨false, 119, true, false⟩ = some .nichtGeregelt
    ∧ vermerkZusaetzlich90 ⟨2026, 12, 24⟩ .lebenPerson true true = some .besteht
    ∧ vermerkZusaetzlich90 ⟨2026, 12, 24⟩ .lebenPerson true false = some .ausgeschlossen
    ∧ vermerkZusaetzlich90 ⟨2026, 12, 24⟩ .lebenPerson false true = some .nichtGeregelt
    ∧ vermerkZusaetzlich90 ⟨2026, 12, 24⟩ .bekanntmachungUndZustellung true true = some .nichtGeregelt
    ∧ elektronisch90a ⟨2026, 12, 24⟩ false sicher = some .besteht
    ∧ elektronisch90a ⟨2026, 12, 24⟩ true sicher = some .ausgeschlossen
    ∧ elektronisch90a ⟨2026, 12, 24⟩ false { sicher with identitaet := .anderer } = some .ausgeschlossen
    ∧ elektronisch90a ⟨2026, 12, 24⟩ false { sicher with sorgfaltErfuellbar := .offen } = some .offen
    ∧ elektronisch90a ⟨2026, 12, 24⟩ false { sicher with verbindungUnunterbrochen := false } = some .ausgeschlossen
    ∧ elektronisch90a ⟨2022, 6, 30⟩ false sicher = none := by decide

/-- Jede Regel rechnet erst ab dem Beginn der gelesenen Fassung; dazu Grenzfälle der Verknüpfungen. -/
theorem no_registerbestaetigung_fassungen_beispiele :
    bestaetigung89a ⟨2008, 6, 30⟩ .notariatskammer = none
    ∧ (bestaetigung89a ⟨2008, 7, 1⟩ .notariatskammer).isSome
    ∧ bestaetigung89a ⟨2013, 8, 31⟩ .datenbank = none
    ∧ (bestaetigung89a ⟨2013, 9, 1⟩ .datenbank).isSome
    ∧ gleichgestellt89a ⟨2008, 6, 30⟩ .inlaendischOeffentlich = none
    ∧ (gleichgestellt89a ⟨2008, 7, 1⟩ .inlaendischOeffentlich).isSome
    ∧ tagAngegeben89a ⟨2008, 6, 30⟩ true true true = none
    ∧ (tagAngegeben89a ⟨2008, 7, 1⟩ true true true).isSome
    ∧ registerNoetig89a ⟨2008, 6, 30⟩ = none
    ∧ (registerNoetig89a ⟨2008, 7, 1⟩).isSome
    ∧ beurkundung89b ⟨2008, 6, 30⟩ .oeffentlicheUrkunde false = none
    ∧ (beurkundung89b ⟨2008, 7, 1⟩ .oeffentlicheUrkunde false).isSome
    ∧ sonstigeTatsache89c ⟨2008, 6, 30⟩ true = none
    ∧ (sonstigeTatsache89c ⟨2008, 7, 1⟩ true).isSome
    ∧ beurkundungFremdsprache90 ⟨2022, 6, 30⟩ ⟨true, 0, false, false⟩ = none
    ∧ (beurkundungFremdsprache90 ⟨2022, 7, 1⟩ ⟨true, 0, false, false⟩).isSome
    ∧ vermerkZusaetzlich90 ⟨2008, 6, 30⟩ .lebenPerson true true = none
    ∧ (vermerkZusaetzlich90 ⟨2008, 7, 1⟩ .lebenPerson true true).isSome
    ∧ elektronisch90a ⟨2022, 6, 30⟩ false sicher = none
    ∧ (elektronisch90a ⟨2022, 7, 1⟩ false sicher).isSome := by decide

end AustrianLawLean.NO.RegisterBestaetigung
