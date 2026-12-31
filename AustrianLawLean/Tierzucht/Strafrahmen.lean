import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Geregelt
import AustrianLawLean.VStG.Jugendliche58

/-!
# Landes-Tierzuchtgesetze: Strafrahmen

Gemeinsamer Rahmen für die Strafbestimmungen von sieben Landes-Tierzuchtgesetzen (Kärnten, Niederösterreich,
Oberösterreich, Salzburg, Tirol, Vorarlberg, Wien).
Das Burgenländische Tierzuchtgesetz 2019 und das Steiermärkische Tierzuchtgesetz 2019 sind nicht erfasst und nicht gelesen.
 Jedes Land hat seine Datei `<Land>/Strafen.lean` mit dem
Strafparagraphen; hier steht nur, welche Angaben ein Strafparagraph macht und was ein Schweigen bedeutet.

Fassung: RIS, geltende Fassungen am 29. Dezember 2026 (Dokumentnummern je Land im Kopf der Datei des Landes).

Jedes Feld ist `Geregelt`: `wert` heißt, der Strafparagraph sagt es selbst; `schweigt` heißt, er sagt dazu nichts.
Was dann gilt, steht nicht in den Feldern, sondern in den Prüfungen: Das Verwaltungsstrafgesetz 1991 (VStG, Bundesrecht,
Gesetzesnummer `10005770`) gilt auch für Übertretungen nach Landesgesetzen, soweit diese nichts anderes bestimmen.

* **§ 8 VStG** (`NOR12063090`), Abs 1: „Sofern eine Verwaltungsvorschrift den Versuch einer Verwaltungsübertretung ausdrücklich für strafbar erklärt, unterliegt der Strafe, wer vorsätzlich eine zur wirklichen Ausübung führende Handlung unternimmt.“ Abs 2: „Wegen Versuches wird nicht bestraft, wer aus freien Stücken die Ausführung aufgibt oder verhindert oder den Erfolg abwendet.“
* **§ 16 Abs 2 VStG** (`NOR12063098`): „Die Ersatzfreiheitsstrafe darf das Höchstmaß der für die Verwaltungsübertretung angedrohten Freiheitsstrafe und, wenn keine Freiheitsstrafe angedroht und nicht anderes bestimmt ist, zwei Wochen nicht übersteigen.“ Keiner der sieben Strafparagraphen droht eine Freiheitsstrafe an.
* **§ 22 Abs 1 VStG** (`NOR40147707`): „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“
* **§ 58 Abs 2 VStG:** Bei Jugendlichen ab 16 darf auch die Ersatzfreiheitsstrafe zwei Wochen nicht übersteigen (Modul `VStG.Jugendliche58`).

## Geltungsbeginn

Jeder Strafparagraph hat seinen Tag `inkraft` (Beginn der geltenden Fassung laut RIS-Verzeichnis, 29. Dezember 2026).
Eine Prüfung für eine Tat davor gibt `nichtGeregelt`, nie „zulässig“ oder „ueberschritten“. Beispiel: Vor dem
29. Juli 2020 ist für Kärnten keine Höchstgrenze modelliert (`KTZG` und `Vergleich.kaernten_fassungsbeginn`).

Nicht modelliert: die einzelnen Tatbestände (Ziffern der Aufzählungen, Verpflichtungen nach der Verordnung (EU)
2016/1012), Anerkennung und Genehmigung von Zuchtverbänden und Zuchtprogrammen, Verfahren, die Verjährung (§ 31 VStG:
auch eine alte Tat gibt `innerhalbGrenze`) und das Zusammentreffen mehrerer Taten (§ 22 Abs 2 VStG; der Höchstbetrag gilt
je Übertretung). Unmündige (unter 14) sind nach § 4 Abs 1 VStG nicht strafbar; `pruefeGeldstrafe` und `versuchErfasst`
fragen das Alter nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Tierzucht

open AustrianLawLean.Grundlagen

/-- Die Behörde, die nach dem Strafparagraphen die Geldstrafe verhängt. -/
inductive Strafbehoerde where
  /-- „Bezirksverwaltungsbehörde“ (Kärnten, Niederösterreich, Oberösterreich, Tirol). -/
  | bezirksverwaltungsbehoerde
  /-- „Bezirkshauptmannschaft“ (Vorarlberg). -/
  | bezirkshauptmannschaft
  /-- „Magistrat“ (Wien). -/
  | magistrat
  deriving DecidableEq, Repr

/-- Was der Verfall nach dem Strafparagraphen erfasst. -/
inductive VerfallUmfang where
  /-- Samen, Eizellen oder Embryonen, die entgegen dem Landesgesetz oder den Verordnungen auf Grund dieses Gesetzes in
  Verkehr gebracht, abgegeben oder verwendet werden (Kärnten § 19 Abs 2; ein bloßer Verstoß gegen Unionsrecht ist damit
  nicht gemeint). -/
  | rechtswidrigVerwendet
  /-- Dazu Samen, der mit Erbfehlern behaftet ist (Tirol § 19 Abs 2). -/
  | rechtswidrigOderErbfehlerSamen
  deriving DecidableEq, Repr

/-- Der Gegenstand, um dessen Verfall es geht. -/
inductive Gegenstand where
  | samen
  | eizelle
  | embryo
  /-- Alles andere (Tier, Gerät, Unterlage). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Die Angaben eines Strafparagraphen eines Landes-Tierzuchtgesetzes. -/
structure Strafparagraph where
  /-- Kurzname des Gesetzes, z. B. „K-TZG 2020“. -/
  gesetz : String
  /-- Paragraph der Strafbestimmung, z. B. „§ 19“. -/
  paragraph : String
  /-- Tag, ab dem diese Fassung des Paragraphen gilt (RIS-Verzeichnis). Für eine Tat davor sagen die Prüfungen
  `nichtGeregelt`. -/
  inkraft : Datum
  /-- Behörde, die die Geldstrafe verhängt. -/
  behoerde : Geregelt Strafbehoerde
  /-- Höchstbetrag der Geldstrafe in Euro. -/
  hoechstbetragEuro : Geregelt Nat
  /-- Ersatzfreiheitsstrafe bei Uneinbringlichkeit, in Wochen. -/
  ersatzfreiheitWochen : Geregelt Nat
  /-- Der Versuch ist strafbar (`wert true`). -/
  versuchStrafbar : Geregelt Bool
  /-- Was nach dem Strafparagraphen für verfallen erklärt werden kann. -/
  verfall : Geregelt VerfallUmfang
  /-- Die Verwaltungsübertretung entfällt, soweit die Tat den Tatbestand einer gerichtlich strafbaren Handlung
  erfüllt (`wert true`). -/
  subsidiaer : Geregelt Bool
  deriving Repr

/-- Ob das Gesetz an dieser Stelle einen Wert nennt (nicht: ob der Wert gilt). -/
def nenntWert {α : Type} : Geregelt α → Bool
  | .wert _ => true
  | .schweigt _ => false

/-- Ausgang einer Prüfung gegen einen Höchstbetrag oder eine Höchstdauer. `innerhalbGrenze` heißt nur, dass die
Obergrenze eingehalten ist, nicht dass die Strafe richtig bemessen ist. `nichtGeregelt`: die Tat liegt vor dem Beginn
dieser Fassung, oder das Modell kennt für den Fall keine Grenze. -/
inductive Hoechstgrenze where
  | innerhalbGrenze
  /-- Der Wert überschreitet die Grenze. -/
  | ueberschritten
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Der Stichtag der Fassungen dieses Modells: 29. Dezember 2026 (Stand des RIS-Verzeichnisses). -/
def fassungsstand : Datum := { jahr := 2026, monat := 12, tag := 29 }

/-- Prüft eine Geldstrafe in Euro, die für eine Tat am Tag `tat` verhängt wird, gegen den Höchstbetrag des
Paragraphen. Die Mindeststrafe (§ 13 VStG) wird nicht geprüft. Vor dem Beginn der Fassung `nichtGeregelt`. -/
def pruefeGeldstrafe (r : Strafparagraph) (tat : Datum) (euro : Nat) : Hoechstgrenze :=
  if tat.lt r.inkraft then .nichtGeregelt else
  match r.hoechstbetragEuro with
  | .wert h => if euro ≤ h then .innerhalbGrenze else .ueberschritten
  | .schweigt _ => .nichtGeregelt

/-- Höchstmaß der Ersatzfreiheitsstrafe in Tagen für Erwachsene: die Wochen des Paragraphen (er bestimmt dann
„anderes“), sonst die zwei Wochen des § 16 Abs 2 VStG. -/
def ersatzHoechstTage (r : Strafparagraph) : Nat :=
  match r.ersatzfreiheitWochen with
  | .wert w => 7 * w
  | .schweigt _ => 14

/-- Prüft eine Ersatzfreiheitsstrafe in Tagen für eine Tat am Tag `tat`, je nach Altersstufe des Täters zur Tatzeit.
Ab 16 höchstens 14 Tage (§ 58 Abs 2 VStG), auch wo das Land drei Wochen nennt. Unter 16 sagt der Text nichts
Ausdrückliches (siehe `VStG.Jugendliche58.ersatzfreiheitsstrafeImRahmen`), unter 14 ist die Tat nicht strafbar (§ 4
VStG); beide Fälle geben `nichtGeregelt`. -/
def pruefeErsatzfreiheit (r : Strafparagraph) (tat : Datum) (alter : VStG.Jugendliche58.Stufe) (tage : Nat) :
    Hoechstgrenze :=
  if tat.lt r.inkraft then .nichtGeregelt else
  match alter with
  | .erwachsen => if tage ≤ ersatzHoechstTage r then .innerhalbGrenze else .ueberschritten
  | .ab16 => if tage ≤ Nat.min 14 (ersatzHoechstTage r) then .innerhalbGrenze else .ueberschritten
  | .unter16 => .nichtGeregelt
  | .unmuendig => .nichtGeregelt

/-- Ob ein Versuch nach § 8 VStG der Strafe unterliegt: Der Paragraph erklärt ihn ausdrücklich für strafbar, der
Täter handelt vorsätzlich, die Handlung führt zur wirklichen Ausübung, und er gibt nicht aus freien Stücken auf
(oder verhindert die Ausführung oder wendet den Erfolg ab). Schweigt der Paragraph, ist die Antwort nein. `none` vor
dem Beginn der Fassung. Schuldfähigkeit und Rechtfertigung werden nicht geprüft. -/
def versuchErfasst (r : Strafparagraph) (tat : Datum) (vorsaetzlich zurAusfuehrungFuehrend freiwilligAbgestanden : Bool) :
    Option Bool :=
  if tat.lt r.inkraft then none else
  some ((match r.versuchStrafbar with | .wert b => b | .schweigt _ => false) &&
    vorsaetzlich && zurAusfuehrungFuehrend && !freiwilligAbgestanden)

/-- Ob die Verwaltungsstrafbarkeit entfällt, weil die Tat den Tatbestand einer in die Zuständigkeit der Gerichte
fallenden strafbaren Handlung bildet (§ 22 Abs 1 VStG; in Niederösterreich im Paragraphen wiederholt). Keines der
sieben Gesetze bestimmt anderes. `none` vor dem Beginn der Fassung. -/
def entfaelltWegenGericht (r : Strafparagraph) (tat : Datum) (gerichtlichStrafbar : Bool) : Option Bool :=
  if tat.lt r.inkraft then none else
  some (gerichtlichStrafbar && (match r.subsidiaer with | .wert b => b | .schweigt _ => true))

/-- Ergebnis der Prüfung des Verfalls nach dem Strafparagraphen. -/
inductive Verfall where
  /-- Der Verfall „kann“ ausgesprochen werden: Ermessen der Behörde. -/
  | imErmessen
  /-- Der Verfall nach dem Strafparagraphen erfasst den Gegenstand nicht. -/
  | nichtErfasst
  /-- Der Strafparagraph sieht keinen Verfall vor. -/
  | nichtVorgesehen
  /-- Die Tat liegt vor dem Beginn der Fassung. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Verfall nach dem Strafparagraphen: nur Samen, Eizellen oder Embryonen, die entgegen dem Landesgesetz oder den
Verordnungen auf Grund dieses Gesetzes in Verkehr gebracht, abgegeben oder verwendet werden (`rechtswidrig`; ein bloßer
Verstoß gegen Unionsrecht ist damit nicht gemeint), in Tirol auch Samen mit Erbfehlern. Der Verfall wegen Erbfehlern
knüpft an keine Tat; `tat` dient dort nur als Stichtag. -/
def pruefeVerfall (r : Strafparagraph) (tat : Datum) (g : Gegenstand) (rechtswidrig erbfehler : Bool) : Verfall :=
  if tat.lt r.inkraft then .nichtGeregelt else
  match r.verfall with
  | .schweigt _ => .nichtVorgesehen
  | .wert u =>
    if (g != .sonstiges && rechtswidrig) ||
        (u == .rechtswidrigOderErbfehlerSamen && g == .samen && erbfehler) then .imErmessen
    else .nichtErfasst

end AustrianLawLean.Tierzucht
