import AustrianLawLean.Grundlagen.Wertung

/-!
# Bauprodukte in den Ländern: gemeinsamer Rahmen der Strafbestimmungen

Keine Rechtsauskunft. Siehe README.

Gemeinsam haben die Strafbestimmungen der drei Landesgesetze Burgenland (Burgenländisches Bauprodukte- und
Marktüberwachungsgesetz 2016, § 26), Niederösterreich (NÖ Bauprodukte- und Marktüberwachungsgesetz 2013, § 24) und
Steiermark (Steiermärkisches Bauprodukte- und Marktüberwachungsgesetz 2013, § 23):

* die Form des Ergebnisses: ein Strafrahmen, ein Grund, warum das Gesetz nicht gilt, oder „nicht geregelt“;
* die Ersatzfreiheitsstrafe bei Uneinbringlichkeit (Abs 3 in allen drei Gesetzen, in Worten „bis zu sechs Wochen“);
* die Verfallsbedingung: Verfall ist möglich, wenn die Wirtschaftsakteurin oder der Wirtschaftsakteur nicht sicherstellt,
  dass die Bauprodukte nicht auf dem Markt bereitgestellt werden (Bgld § 26 Abs 6, NÖ § 24 Abs 6, Stmk § 23 Abs 7).

Die Unterschiede (Ziffern, Beträge, Zufluss der Geldstrafe, Fassungsdatum) stehen in den Modulen der Länder.

Gerichtliche Subsidiarität gilt in allen drei Ländern: NÖ ordnet sie im Eingang des § 24 Abs 1 selbst an; die §§ 26 (Bgld) und
23 (Stmk) bestimmen nichts anderes, dort gilt § 22 Abs 1 VStG (`NOR40147707`): „Soweit die Verwaltungsvorschriften nicht anderes
bestimmen, ist eine Tat als Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit
der Gerichte fallenden strafbaren Handlung bildet.“ Ob das der Fall ist, ist eine Wertung der Eingabe (`gerichtlich`).

Wortlaut der Ersatzfreiheitsstrafe (Bgld `LBG40026951`, NÖ `LNO40068028`, Stmk `LST40031078`): Bgld § 26 Abs 3 „im Fall der Uneinbringlichkeit der Geldstrafe mit einer
Ersatzfreiheitsstrafe bis zu sechs Wochen, zu bestrafen“; NÖ § 24 Abs 3 „zugleich für den Fall der Uneinbringlichkeit
mit einer Ersatzfreiheitsstrafe bis zu 6 Wochen, zu bestrafen“; Stmk § 23 Abs 3 „im Fall der Uneinbringlichkeit mit
Ersatzfreiheitsstrafe bis zu sechs Wochen, zu ahnden“.

Annahme (Lesart): Die Verfallsbedingung wird als Wertung geführt. `sichergestellt = .ja` schließt den Verfall aus,
`sichergestellt = .nein` eröffnet ihn als Befugnis (das Wort „können“ ist eine Befugnis, keine Pflicht), `.offen` bleibt offen.
Ob die Tat selbst vorliegt, ist eine Tatfrage und kommt als Eingabe, nicht aus dem Modell.

Maßgeblicher Tag (`tatzeit` in den Modulen der Länder): Bei einem Dauerdelikt ist es der letzte Tag der Tat, sonst der Tag der
Begehung; dauert ein Dauerdelikt noch an, der Tag, für den gefragt wird. Das Burgenland (§ 26 Abs 4) und die Steiermark (§ 23 Abs 4)
erklären die Übertretungen zu Dauerdelikten, das Burgenland, soweit der rechtswidrige Zustand anhält; NÖ sagt dazu nichts, dort
entscheidet der Aufrufer, ob die Tat ein Dauerdelikt ist. Die Ausnahme des § 1 Abs 2 VStG für ein zur Zeit der Entscheidung
günstigeres Recht rechnet das Modell nicht.

Zum Geltungsbeginn: Die Fassung jedes Gesetzes hat ihr eigenes Datum und steht im Kopf des Länder-Moduls. Nur `ergebnis`
prüft das Datum; `verfall`, `zufluss` und `dauerdelikt` kennen es nicht. Sie sind für Taten vor dem Geltungsbeginn nicht
anzuwenden (Annahme des Aufrufers).

## Rechtsprechung

* **VwGH 96/05/0107** (7. 3. 2000, VwSlg 15360 A/2000, ECLI:AT:VWGH:2000:1996050107.X05): »Für die Frage, wann die Zeit der Tat bzw Begehung der Tat bei einem fortgesetzten Delikt und Dauerdelikt war, ist das Tatende bzw der letzte Teilakt entscheidend« (zum VStG § 1 Abs 2; der Rechtssatz betrifft eine Wiener Bauordnung, nicht diese Gesetze).

## Nicht modelliert

* Verjährung (Bgld § 26 Abs 4, NÖ ohne Regel, Stmk § 23 Abs 4 Satz 2) und § 31 VStG: nur als Text.
* Strafbemessung innerhalb des Rahmens (VStG § 19), Versuch, Teilnahme, Zusammentreffen mit anderen Strafnormen.
* Verfahren, die bei Inkrafttreten anhängig waren (Bgld: keine Übergangsregel für Strafen; NÖ § 26 Abs 1 und 5; Stmk § 24 Abs 1 und § 24a).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BauprodukteLaender

/-- Strafrahmen in Euro. `mindest = none`: das Gesetz nennt für diese Ziffer keinen Mindestbetrag. -/
structure Strafrahmen where
  mindest : Option Nat
  hoechst : Nat
  deriving DecidableEq, Repr

/-- Wem eine Geldstrafe zufließt. -/
inductive Zufluss where
  /-- Österreichisches Institut für Bautechnik. -/
  | institut
  /-- Das Land. -/
  | land
  deriving DecidableEq, Repr

/-- Ergebnis für eine Tat: ein Strafrahmen, ein benannter Grund, warum das Gesetz nicht gilt, oder „nicht geregelt“. -/
inductive Ergebnis where
  /-- Verwaltungsübertretung mit diesem Rahmen. -/
  | rahmen (r : Strafrahmen)
  /-- Die Tat bildet den Tatbestand einer gerichtlich strafbaren Handlung (NÖ § 24 Abs 1 Eingang, sonst § 22 Abs 1 VStG):
      keine Verwaltungsübertretung. -/
  | gerichtlichStrafbar
  /-- Offen, ob die Tat gerichtlich strafbar ist (im Burgenland auch: der Verweis der Ziffer 15 geht ins Leere): kein
      Strafrahmen und kein Freispruch. -/
  | offen
  /-- Das Modell sagt nichts: die Ziffer ist kein Tatbestand des Abs 1, oder die Tat liegt vor dem Geltungsbeginn. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Ersatzfreiheitsstrafe bei Uneinbringlichkeit der Geldstrafe, in Wochen (Abs 3 aller drei Gesetze). -/
def ersatzfreiheitsstrafeWochen : Nat := 6

/-- Verfall ist möglich (Wertung), wenn die Ziffer für Verfall in Frage kommt (`faehig`, eine Eigenschaft der Ziffer) und
    die Wirtschaftsakteurin oder der Wirtschaftsakteur nicht sicherstellt, dass die Bauprodukte nicht auf den Markt kommen
    (`sichergestellt`). `ja` heißt: der Verfall ist möglich. -/
def verfallMoeglichWertung (faehig : Bool) (sichergestellt : AustrianLawLean.Grundlagen.Wertung.Wertung) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if faehig then
    match sichergestellt with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen
  else .nein

/-! ## Sätze und Beispiele -/

/-- Beispiel: Ist die Ziffer für Verfall nicht vorgesehen, bleibt der Verfall auch dann aus, wenn nichts sichergestellt ist. -/
theorem verfall_ohne_faehigkeit :
    verfallMoeglichWertung false .nein = .nein ∧ verfallMoeglichWertung false .offen = .nein := by
  decide

/-- Die Sicherung schließt den Verfall aus, ihr Fehlen eröffnet ihn, und eine offene Sicherung bleibt offen. -/
theorem bauproduktelaender_verfall_nach_sicherung :
    verfallMoeglichWertung true .ja = .nein ∧ verfallMoeglichWertung true .nein = .ja ∧
    verfallMoeglichWertung true .offen = .offen := by
  decide

/-- Beispiel: ein Bauprodukt einer Ziffer mit Verfallsmöglichkeit, bei dem nichts sichergestellt ist: Verfall ist möglich. -/
theorem verfall_beispiel_moeglich : verfallMoeglichWertung true .nein = .ja := by
  decide

end AustrianLawLean.BauprodukteLaender
