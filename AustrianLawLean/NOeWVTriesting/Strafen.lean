import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LandesabgabenStrafen.Rahmen

/-!
# Gemeindewasserleitungsverband der Triestingtal- und Südbahngemeinden: Strafe (§ 33), Veränderungsanzeige (§ 29), Information (§ 33a)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetz Gemeindewasserleitungsverband der Triestingtal- und Südbahngemeinden (Gesetzesnummer 20000669), Gesamtfassung
abgerufen am 29. Dezember 2026. Dokumente: § 29 `LNO40006258` (seit 1. Jänner 2015), § 33 `LNO40006262` (seit 1. Jänner 2015),
§ 33a `LNO40068044` (seit 29. Juni 2023).

## Geltungsbeginn

§ 29 und § 33 gelten seit 1. Jänner 2015 (`hoechstbetragFuer` liefert für Taten davor `none`); § 33a seit 29. Juni 2023. Frühere
Fassungen sind nicht gelesen.

## Wortlaut

**§ 33:** „Wer a) aus der Verbandswasserleitung ohne Bewilligung des Verbandes Wasser entnimmt, b) den Einbau eines Wasserzählers
behindert oder einen eingebauten Wasserzähler beschädigt, c) die in § 29 vorgesehene Veränderungsanzeige nicht oder nicht rechtzeitig
erstattet, … begeht, soferne die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet,
eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu € 215,– zu bestrafen.“

**§ 29 Abs 1:** „… hat der Liegenschaftseigentümer dem Verband diese Veränderung spätestens zwei Wochen nach ihrem Eintritt schriftlich
bekanntzugeben (Veränderungsanzeige).“

**§ 29 Abs 3:** „Die in den Abs. 1 und 2 festgesetzten Fristen können auf Antrag verlängert werden.“

**§ 33a Abs 2:** „Der Verband, wenn mindestens 10.000 m³ Wasser pro Tag bereitgestellt oder mindestens 50.000 Personen mit Wasser versorgt
werden, hat weiters mindestens einmal jährlich über die Struktur der Benützungsgebühren pro Kubikmeter Wasser zu informieren.“

Verwaltungsstrafbehörde ist die Bezirksverwaltungsbehörde (§ 33). Eine Ersatzfreiheitsstrafe nennt das Gesetz nicht; dafür gilt
das VStG (§ 16), nicht modelliert.

## Lesarten

* Die Frist des § 29 Abs 1 ist eine Tagesfrist (zwei Wochen nach dem Eintritt). Ob ein Samstag, Sonntag, Feiertag, Karfreitag oder
  24. Dezember am Ende sie verschiebt (§ 108 Abs 3 BAO), ist nicht entschieden: Das Gesetz verweist in § 32 Abs 1 auf die BAO, die
  Verschiebung ist daher eine offene Lesart. Bis zum 14. Tag ist die Frist nicht versäumt (`nein`), danach ist sie versäumt (`ja`);
  nur wenn der 14. Tag kein Werktag ist, bleibt es bis zum nächsten Werktag `offen`.
* § 29 Abs 3: Ist die Frist auf Antrag verlängert worden, kennt das Modell das neue Ende nicht und gibt `offen` aus.
* Ein Verstoß setzt Verschulden voraus; es ist eine Wertung der Eingabe.
* § 33 lit c: Ein Verstoß liegt nach dem Wortlaut „nicht oder nicht rechtzeitig“ vor; das Ergebnis ist `anzeigeVerpasst`.
* Die Frist des § 29 ist eine Anzeigepflicht der Liegenschaftseigentümer gegenüber dem Verband, keine Verfahrensfrist vor einer Behörde.
  Die Hemmung der COVID-19-Verfahrensfristen (22. März bis 30. April 2020) ist daher nicht angewendet; das ist eine Lesart, die
  das Modell nicht durch eine Entscheidung belegt.
* § 33a Abs 2: Die Schwellen sind Mindestangaben („mindestens“), die Eingaben sind die Wassermenge je Tag und die Zahl der Personen.

## Rechtsprechung

Zu §§ 29, 33 und 33a ist keine Entscheidung belegt (Wortsuche „Triestingtal“ beim VwGH und LVwG am 29. Dezember 2026; VwGH
Ra 2024/07/0065 betrifft das NÖ Wasserleitungsanschlussgesetz, nicht dieses Gesetz; ältere Treffer sind nicht gelesen).

## Befunde

* `hoechstbetrag`: 215 Euro für jede der drei Übertretungen.
* `strafbar`: Die Strafe entfällt, wenn die Tat eine gerichtlich strafbare Handlung ist (Eingabe).
* `anzeige_versaeumt_gdw`: Ohne Verlängerung und ohne Nichtwerktag am Fristende ist die Frist genau ab dem 15. Tag versäumt.
* `strukturinfoPflichtig` (aus dem gemeinsamen Baustein `LandesabgabenStrafen`): gleiche Schwellen wie im Tiroler Abgabengesetz § 13 Abs 2.

## Nicht modelliert

* § 29 Abs 2 (Bescheid nach Feststellung ohne Anzeige, zwei Wochen nach Zustellung): nicht modelliert.
* § 33a Abs 1 (jährliche Information über den Wasserpreis je Liter und Kubikmeter): nicht modelliert.
* Verfolgungsverjährung (§ 31 VStG) und Strafbemessung (§ 19 VStG): nicht modelliert.
* Die Zuständigkeit der Organe (§ 31) und die Übergangsbestimmungen (§ 35): Organisation.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 29, 33 und 33a Triestingtal-Verband | `anzeige_versaeumt_gdw`

namespace AustrianLawLean.NOeWVTriesting.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Die Tatbestände des § 33 lit a bis c. -/
inductive Verstoss where
  /-- lit a: Wasser aus der Verbandswasserleitung ohne Bewilligung entnommen. -/
  | entnahmeOhneBewilligung
  /-- lit b: Einbau eines Wasserzählers behindert oder einen eingebauten Wasserzähler beschädigt. -/
  | zaehlerBehindertOderBeschaedigt
  /-- lit c: Veränderungsanzeige nach § 29 nicht oder nicht rechtzeitig erstattet. -/
  | veraenderungsanzeigeVersaeumt
  deriving DecidableEq, Repr

/-- § 33: Geldstrafe bis zu 215 Euro, in Cent. -/
def hoechstbetrag : Nat := 21500

/-- § 33: Die Verwaltungsübertretung entfällt, wenn die Tat eine gerichtlich strafbare Handlung ist (Eingabe). Das Verschulden ist
    eine Wertung. -/
def strafbar (begangen gerichtlichStrafbar : Bool) (verschulden : AustrianLawLean.Grundlagen.Wertung.Wertung) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if begangen && !gerichtlichStrafbar then verschulden else .nein

/-- § 29 Abs 1: Veränderungsanzeige binnen zwei Wochen nach dem Eintritt. Verpasst, wenn die Frist (14 Tage) um ist; fällt das Ende auf
    einen Nichtwerktag, verschiebt sich die Frist bis zum nächsten Werktag (Eingabe), bis dahin `offen`. Ist die Frist auf Antrag
    verlängert (§ 29 Abs 3, Eingabe), kennt das Modell das neue Ende nicht: nach dem 14. Tag `offen`. -/
def anzeigeVerpasst (tageNachEintritt : Nat) (fristendeKeinWerktag : Bool) (tageBisWerktag : Nat) (verlaengert : Bool) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if verlaengert && decide (14 < tageNachEintritt) then .offen
  else AustrianLawLean.LandesabgabenStrafen.fristVerpasst 14 tageNachEintritt fristendeKeinWerktag tageBisWerktag

/-- Ohne Verlängerung und mit einem Werktag am Fristende ist die Anzeige genau dann versäumt, wenn mehr als 14 Tage vergangen sind. -/
theorem anzeige_versaeumt_gdw (t : Nat) : anzeigeVerpasst t false 0 false = .ja ↔ 14 < t := by
  unfold anzeigeVerpasst AustrianLawLean.LandesabgabenStrafen.fristVerpasst
  by_cases h : t ≤ 14
  · simp [h]
  · simp [h]; omega

/-- Höchstbetrag für eine Tat am Tag `tat`; `none` vor dem 1. Jänner 2015 (frühere Fassung nicht gelesen). -/
def hoechstbetragFuer (stichtag : Datum) : Option Nat :=
  AustrianLawLean.LandesabgabenStrafen.mitFassung (Datum.mk 2015 1 1) stichtag hoechstbetrag

/-- Beispiel: 215 Euro. -/
example : hoechstbetrag = 21500 := by decide

/-- Beispiel: Strafbar, wenn keine gerichtlich strafbare Handlung vorliegt. -/
example : strafbar true false .ja = .ja ∧ strafbar true true .ja = .nein ∧ strafbar true false .offen = .offen := by decide

/-- Grenze: Am 14. Tag ist die Anzeige rechtzeitig; am 15. Tag verpasst, wenn der 14. Tag ein Werktag war. -/
example : anzeigeVerpasst 14 false 0 false = .nein ∧ anzeigeVerpasst 15 false 0 false = .ja ∧ anzeigeVerpasst 15 false 0 true = .offen := by decide

/-- Fällt der 14. Tag auf einen Nichtwerktag, ist der 15. Tag offen, solange der nächste Werktag nicht vorbei ist. -/
example : anzeigeVerpasst 15 true 1 false = .offen ∧ anzeigeVerpasst 16 true 1 false = .ja := by decide

/-- Fassung: Vor dem 1. Jänner 2015 keine Aussage. -/
example : hoechstbetragFuer (Datum.mk 2014 12 31) = none ∧ hoechstbetragFuer (Datum.mk 2015 1 1) = some 21500 := by decide

end AustrianLawLean.NOeWVTriesting.Strafen
