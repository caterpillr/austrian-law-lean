import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.StmkPSMG.Strafen

/-!
# Steiermärkisches Pflanzenschutzmittelgesetz 2012: Register, Kennzeichnung und Aufbrauchsfrist (§ 3 Abs 3 bis 6)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Pflanzenschutzmittelgesetz 2012 (Gesetzesnummer `20000061`), § 3 in der
geltenden Fassung `LST40036114` (LGBl. Nr. 48/2026, in Kraft seit 10. Juni 2026; die Novelle ändert Abs 8, nicht Abs 3 bis 6).

Zitate (wörtlich):
* **§ 3 Abs 3:** „Es dürfen – unter Berücksichtigung der Aufbrauchsfrist – nur solche Pflanzenschutzmittel verwendet werden, die im
  österreichischen Pflanzenschutzmittelregister eingetragen sind.“
* **§ 3 Abs 4:** „Pflanzenschutzmittel dürfen nur verwendet werden, wenn sie – neben der Originalkennzeichnung – eine deutlich lesbare
  und unverwischbare Kennzeichnung einschließlich Gebrauchsanweisung in deutscher Sprache aufweisen.“
* **§ 3 Abs 5:** „Pflanzenschutzmittel dürfen längstens bis ein Jahr nach Ablauf der Abverkaufsfrist verwendet werden
  (Aufbrauchsfrist), sofern nicht auf Grund des Pflanzenschutzmittelgesetzes 2011 etwas anderes vorgesehen ist.“
* **§ 3 Abs 6:** „Das Lagern von Pflanzenschutzmitteln im Betrieb nach Ablauf der Aufbrauchsfrist gemäß Abs. 5 ist nicht zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Gerechnet wird für Tage ab dem 26. November 2015, davor `offen`. Der Tag ist eine vorsichtig gewählte Grenze (Inkrafttreten des § 3
Abs 2, § 23 Abs 3). In den früheren Fassungen ab dem 31. Dezember 2014 lauten § 3 Abs 3 bis 6 gleich; das Modell
rechnet trotzdem erst ab der genannten Grenze. Ältere Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt im RIS (Titel ‚Steiermärkisches Pflanzenschutzmittelgesetz‘ bei Vwgh, Lvwg und Vfgh, 29. 12. 2026): keine Entscheidung
mit diesem Gesetz als Fundstelle.

## Lesarten

* **Letzter Tag der Aufbrauchsfrist:** der Jahrestag des Endes der Abverkaufsfrist. Fällt er auf einen freien Tag, ist der nächste
  Werktag `offen` (das Gesetz sagt nichts zur Verschiebung).
* **Eingetragen und doch eine Abverkaufsfrist:** Ob die abgelaufene Frist auch ein (wieder) eingetragenes Mittel trifft, sagt das
  Gesetz nicht: innerhalb der Frist `ja`, danach `offen`.
* **Abweichendes nach dem Pflanzenschutzmittelgesetz 2011:** Ein anderes Ende ist eine Eingabe des Aufrufers; ist unbekannt, ob es
  eines gibt, ist die Antwort `offen`.

* **Frühjahr 2020:** Die Aufbrauchsfrist ist eine Frist des materiellen Rechts, keine Verfahrens-, Antrags- oder Verjährungsfrist. Die
  COVID-19-Gesetze über die Fristenunterbrechung sind deshalb nicht angewendet.

## Befunde

* **Höherer Strafrahmen für das Lagern als für das Verwenden (`lagern_teurer_als_verwenden`):** Nach § 20 Abs 1 liegt der Höchstbetrag für das
  Lagern eines abgelaufenen Mittels im Betrieb (Z 6) bei 3.500 Euro, für dessen Verwendung nach Ablauf der Frist (Z 5) bei 1.500 Euro.
* **In der Aufbrauchsfrist steht Abs 3 nicht entgegen (`aufbrauch_ersetzt_register`):** auch wenn das Mittel nicht mehr eingetragen
  ist. Abs 3 gilt „unter Berücksichtigung der Aufbrauchsfrist“; die anderen Voraussetzungen (Abs 1, 2, 4, 7) bleiben.

## Nicht modelliert

* **§ 3 Abs 7:** sachgemäße Verwendung nach Art 55 der Verordnung (EG) Nr. 1107/2009.
* **§ 3 Abs 9 bis 17:** Verhaltenspflichten (Austritt, Nachbarn, Lagerung, Geräte, Schutz, Luftfahrzeuge).
-/

-- Modultabelle: § 3 Abs 3 bis 6 Stmk. PflSchMG 2012 (Register, Kennzeichnung, Aufbrauchsfrist, Lagerung) | `lagern_teurer_als_verwenden`, `aufbrauch_ersetzt_register`

namespace AustrianLawLean.StmkPSMG.Aufbrauchsfrist

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen (Datum)

/-- Ab diesem Tag wird gerechnet (siehe Kopf). -/
def geltungsbeginn : Datum := ⟨2015, 11, 26⟩

/-- Ob nach dem Pflanzenschutzmittelgesetz 2011 ein anderes Ende der Aufbrauchsfrist gilt. -/
inductive Abweichung where
  /-- Es ist nichts anderes vorgesehen: ein Jahr nach Ablauf der Abverkaufsfrist. -/
  | keine
  /-- Auf Grund des PSMG 2011 ist ein anderer letzter Tag vorgesehen. -/
  | bis (letzterTag : Datum)
  /-- Unbekannt, ob etwas anderes vorgesehen ist. -/
  | unbekannt
  deriving DecidableEq, Repr

/-- Ist am Tag `t` die Aufbrauchsfrist noch offen? `ja` bis zum letzten Tag (ein Jahr nach Ablauf der Abverkaufsfrist am Tag
    `abverkaufsEnde`), `nein` danach; bei einem freien letzten Tag ist der nächste Werktag `offen`.

@key p3@LST40036114/abs5 -/
def innerhalb (abverkaufsEnde : Datum) (abw : Abweichung) (t : Datum) : Wertung :=
  if Datum.lt t geltungsbeginn then .offen
  else
    match abw with
    | .keine => Fristende.rechtzeitigMitOderOhneVerschiebung (abverkaufsEnde.plusJahre 1) t
    | .bis d => Fristende.rechtzeitigMitOderOhneVerschiebung d t
    | .unbekannt => .offen

/-- Das Pflanzenschutzmittel und sein Zustand am Verwendungstag. -/
structure Mittel where
  /-- Tatsache: im österreichischen Pflanzenschutzmittelregister eingetragen (§ 3 Abs 3). -/
  registriert : Bool
  /-- Tatsache: Ende der Abverkaufsfrist, `none`, wenn keine läuft oder gelaufen ist. -/
  abverkaufsEnde : Option Datum
  /-- Abweichendes nach dem PSMG 2011. -/
  abweichung : Abweichung
  /-- Tatsache: Originalkennzeichnung vorhanden (§ 3 Abs 4). -/
  originalkennzeichnung : Bool
  /-- Wertung: deutlich lesbare und unverwischbare Kennzeichnung mit Gebrauchsanweisung in deutscher Sprache. -/
  deutscheKennzeichnung : Wertung

/-- Die Aufbrauchsfrist des Mittels am Tag `t`. Ohne Abverkaufsfrist läuft keine ab (`ja`), außer das PSMG 2011 sieht einen letzten
    Tag vor oder das ist unbekannt. Bei einem eingetragenen Mittel mit Abverkaufsfrist ist der Ablauf `offen`. -/
def Mittel.imAufbrauch (m : Mittel) (t : Datum) : Wertung :=
  match m.abverkaufsEnde with
  | none =>
    match m.abweichung with
    | .keine => .ja
    | .bis d => innerhalb d (.bis d) t
    | .unbekannt => .offen
  | some e => oder (if m.registriert then .offen else .nein) (innerhalb e m.abweichung t)

/-- § 3 Abs 3: eingetragen, oder nicht (mehr) eingetragen und noch in der Aufbrauchsfrist. Ohne Abverkaufsfrist läuft eine
    Aufbrauchsfrist nur, wenn das PSMG 2011 einen letzten Tag vorsieht; ist das unbekannt, ist es für ein nicht eingetragenes
    Mittel offen. -/
def Mittel.registerErfuellt (m : Mittel) (t : Datum) : Wertung :=
  match m.abverkaufsEnde with
  | none =>
    match m.abweichung with
    | .keine => ofBool m.registriert
    | .bis d => oder (ofBool m.registriert) (innerhalb d (.bis d) t)
    | .unbekannt => if m.registriert then .ja else .offen
  | some e => oder (if m.registriert then .offen else .nein) (innerhalb e m.abweichung t)

/-- **Ob § 3 Abs 3 bis 5 der Verwendung nicht entgegensteht.** `ja` heißt nur: diese Absätze hindern nicht (Abs 1, 2 und 7 sind
    eigene Voraussetzungen). Die Regeln sind „nur … wenn“ und „längstens bis“, also notwendige Bedingungen.

@key p3@LST40036114/abs3
@key p3@LST40036114/abs4 -/
def Mittel.keinHindernis (m : Mittel) (t : Datum) : Wertung :=
  if Datum.lt t geltungsbeginn then .offen
  else
    und (m.registerErfuellt t)
      (und (ofBool m.originalkennzeichnung) (und m.deutscheKennzeichnung (m.imAufbrauch t)))

/-- Die Antwort zum Lagern. -/
inductive Lagerung where
  /-- Abs 6: nicht zulässig. -/
  | unzulaessig
  /-- Abs 6 steht nicht entgegen (die Frist läuft noch oder es gibt keine). -/
  | keinVerbotNachAbs6
  /-- Abs 6 erfasst den Fall nicht: nicht im Betrieb gelagert. -/
  | nichtErfasst
  /-- Ob die Frist abgelaufen ist, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **Lagern** am Tag `t` (§ 3 Abs 6): nur das Lagern im Betrieb ist erfasst.

@key p3@LST40036114/abs6 -/
def Mittel.lagern (m : Mittel) (imBetrieb : Bool) (t : Datum) : Lagerung :=
  if !imBetrieb then .nichtErfasst
  else
    match m.imAufbrauch t with
    | .ja => .keinVerbotNachAbs6
    | .nein => .unzulaessig
    | .offen => .offen

/-- **Höherer Strafrahmen für das Lagern:** Der Höchstbetrag nach § 20 Abs 1 Z 6 ist höher als der nach Z 5, auch im
    Wiederholungsfall. -/
theorem lagern_teurer_als_verwenden (w : Bool) :
    Strafen.hoechstbetrag .z5 w < Strafen.hoechstbetrag .z6 w := by
  cases w <;> decide

/-- **Die Aufbrauchsfrist ersetzt die Eintragung:** Solange die Frist läuft, ist Abs 3 erfüllt, auch
    ohne Eintragung. -/
theorem aufbrauch_ersetzt_register (m : Mittel) (e t : Datum) (h : m.abverkaufsEnde = some e)
    (hi : innerhalb e m.abweichung t = .ja) : m.registerErfuellt t = .ja := by
  unfold Mittel.registerErfuellt
  rw [h]
  show oder (if m.registriert then Wertung.offen else .nein) (innerhalb e m.abweichung t) = .ja
  rw [hi]
  cases m.registriert <;> rfl

/-- Ein Mittel im Betrieb, dessen Aufbrauchsfrist sicher abgelaufen ist, darf dort nicht lagern. -/
theorem lagern_nach_ablauf_unzulaessig (m : Mittel) (t : Datum) (h : m.imAufbrauch t = .nein) :
    m.lagern true t = .unzulaessig := by
  simp [Mittel.lagern, h]

/-- Musterfall: Abverkaufsfrist bis 31. Jänner 2026, alles ordentlich gekennzeichnet, nicht mehr eingetragen. -/
def musterMittel : Mittel :=
  ⟨false, some ⟨2026, 1, 31⟩, .keine, true, .ja⟩

/-- Der 31. Jänner 2027 ist ein Sonntag: bis dahin `ja`, am Montag, dem 1. Februar, `offen`, ab dem 2. Februar `nein`. -/
example : musterMittel.keinHindernis ⟨2027, 1, 31⟩ = .ja ∧ musterMittel.keinHindernis ⟨2027, 2, 1⟩ = .offen ∧
    musterMittel.keinHindernis ⟨2027, 2, 2⟩ = .nein := by decide +kernel

/-- Lagern im Betrieb: am Stichtag 30. 12. 2026 noch kein Verbot, am 2. 2. 2027 unzulässig; außerhalb des Betriebs nicht erfasst. -/
example : musterMittel.lagern true ⟨2026, 12, 30⟩ = .keinVerbotNachAbs6 ∧
    musterMittel.lagern true ⟨2027, 2, 2⟩ = .unzulaessig ∧
    musterMittel.lagern true ⟨2027, 2, 1⟩ = .offen ∧
    musterMittel.lagern false ⟨2027, 2, 2⟩ = .nichtErfasst := by decide +kernel

/-- Fehlt die deutsche Kennzeichnung oder die Originalkennzeichnung, hindert Abs 4. -/
example : ({ musterMittel with originalkennzeichnung := false } : Mittel).keinHindernis ⟨2026, 12, 30⟩ = .nein ∧
    ({ musterMittel with deutscheKennzeichnung := .nein } : Mittel).keinHindernis ⟨2026, 12, 30⟩ = .nein ∧
    ({ musterMittel with deutscheKennzeichnung := .offen } : Mittel).keinHindernis ⟨2026, 12, 30⟩ = .offen := by
  decide +kernel

/-- Ohne Abverkaufsfrist und ohne Eintragung: nicht verwendbar; unbekannte Abweichung: offen. -/
example : ({ musterMittel with abverkaufsEnde := none } : Mittel).keinHindernis ⟨2026, 12, 30⟩ = .nein ∧
    ({ musterMittel with abweichung := .unbekannt } : Mittel).keinHindernis ⟨2026, 12, 30⟩ = .offen ∧
    ({ musterMittel with abweichung := .bis ⟨2026, 6, 30⟩ } : Mittel).keinHindernis ⟨2026, 12, 30⟩ = .nein := by
  decide +kernel

/-- Nicht mehr eingetragen, keine Abverkaufsfrist, aber ein nach dem PSMG 2011 vorgesehener letzter Tag (30. 6. 2027): bis dahin
    hindern Abs 3 bis 5 die Verwendung nicht, danach schon. Ist unbekannt, ob es einen gibt, ist es offen. -/
example : ({ musterMittel with abverkaufsEnde := none, abweichung := .bis ⟨2027, 6, 30⟩ } : Mittel).keinHindernis ⟨2027, 6, 30⟩ = .ja ∧
    ({ musterMittel with abverkaufsEnde := none, abweichung := .bis ⟨2027, 6, 30⟩ } : Mittel).keinHindernis ⟨2027, 7, 1⟩ = .nein ∧
    ({ musterMittel with abverkaufsEnde := none, abweichung := .unbekannt } : Mittel).keinHindernis ⟨2026, 12, 30⟩ = .offen ∧
    ({ musterMittel with abverkaufsEnde := none, abweichung := .unbekannt, registriert := true } : Mittel).registerErfuellt ⟨2026, 12, 30⟩ = .ja := by
  decide +kernel

/-- Eingetragen und Abverkaufsfrist abgelaufen: offen. Ohne Abverkaufsfrist, aber mit einem nach dem PSMG 2011 vorgesehenen und
    verstrichenen letzten Tag: nicht mehr lagern. -/
example : ({ musterMittel with registriert := true } : Mittel).keinHindernis ⟨2027, 2, 2⟩ = .offen ∧
    ({ musterMittel with abverkaufsEnde := none, abweichung := .bis ⟨2026, 1, 1⟩ } : Mittel).lagern true ⟨2026, 12, 30⟩
      = .unzulaessig := by decide +kernel

/-- Die drei allgemeinen Sätze an Daten: Strafrahmen, Aufbrauchsfrist am 30. 12. 2026, Lagern am 2. 2. 2027. -/
example : Strafen.hoechstbetrag .z5 false < Strafen.hoechstbetrag .z6 false := lagern_teurer_als_verwenden false

example : musterMittel.registerErfuellt ⟨2026, 12, 30⟩ = .ja :=
  aufbrauch_ersetzt_register musterMittel ⟨2026, 1, 31⟩ ⟨2026, 12, 30⟩ rfl (by decide +kernel)

example : musterMittel.lagern true ⟨2027, 2, 2⟩ = .unzulaessig :=
  lagern_nach_ablauf_unzulaessig musterMittel ⟨2027, 2, 2⟩ (by decide +kernel)

/-- Grenztag 26. 11. 2015 und die einzelnen Fälle der Aufbrauchsfrist. -/
example : innerhalb ⟨2015, 1, 1⟩ .keine ⟨2015, 11, 25⟩ = .offen ∧ innerhalb ⟨2015, 1, 1⟩ .keine ⟨2015, 11, 26⟩ = .ja ∧
    (⟨false, none, .keine, true, .ja⟩ : Mittel).imAufbrauch ⟨2020, 1, 1⟩ = .ja ∧
    (⟨false, none, .unbekannt, true, .ja⟩ : Mittel).imAufbrauch ⟨2020, 1, 1⟩ = .offen ∧
    (⟨true, some ⟨2016, 1, 1⟩, .keine, true, .ja⟩ : Mittel).imAufbrauch ⟨2020, 1, 1⟩ = .offen ∧
    (⟨false, none, .unbekannt, true, .ja⟩ : Mittel).registerErfuellt ⟨2020, 1, 1⟩ = .offen ∧
    (⟨true, none, .keine, true, .ja⟩ : Mittel).keinHindernis ⟨2015, 11, 25⟩ = .offen ∧
    (⟨true, none, .keine, true, .ja⟩ : Mittel).keinHindernis ⟨2015, 11, 26⟩ = .ja := by decide +kernel

end AustrianLawLean.StmkPSMG.Aufbrauchsfrist
