import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landes-Vergaberechtsschutz: gemeinsamer Rahmen der Nachprüfungsfristen und Entscheidungsfristen

Keine Rechtsauskunft. Siehe README.

Gemeinsamer Rahmen für fünf Landesgesetze über den Rechtsschutz bei der Vergabe öffentlicher Aufträge (Nachprüfung vor dem
Landesverwaltungsgericht): Kärnten (K-VergRG 2018), Salzburg (S.VKG 2018), Vorarlberg (Vergabenachprüfungsgesetz), Burgenland
(Bgld. VergRSG) und Steiermark (StVergRG 2018). Die Länder-Module (`KtnVergRSG`, `SbgVergKG`, `VbgVergNG`, `BgldVergRSG`,
`StmkVergRSG`) setzen hier ihre Zahlen ein und nennen die Abweichungen.

Fassung: RIS, Landesrecht, Gesamtfassungen vom 23. Dezember 2026 (abgefragt am 23. Dezember 2026), CC BY 4.0.
Gesetzesnummern: Kärnten 20000328, Salzburg 20001173, Vorarlberg 20000369, Burgenland 20000601, Steiermark 20001432.
Die Fristen-Vorschriften (Dokumentnummern `L…`): K § 15 `LKT40012397`; S § 13 `LSB40021353`; Vbg § 7 `LVB40036008`;
Bgld § 4 `LBG40020111`; Stmk § 6 `LST40022650`. Entscheidungsfristen: K § 20 `LKT40012402`; S § 18 `LSB40021358`;
Vbg § 21 `LVB40036015`; Bgld § 20 `LBG40020126`; Stmk § 11 `LST40022655`.

## Geltungsbeginn

Die modellierten Vorschriften stehen in ihrer heutigen Fassung seit diesen Tagen (RIS, Inkrafttretensdatum des Dokuments): Steiermark
10. Juli 2018 (§ 37), Vorarlberg 21. August 2018 (LGBl. Nr. 41/2018), Burgenland 22. August 2018 (LGBl. Nr. 43/2018), Salzburg
28. August 2018, Kärnten 18. Dezember 2018. Davor galt anderes, etwa in Vorarlberg im Unterschwellenbereich eine Frist von sieben
Tagen und im Burgenland ein Fristbeginn mit der Absendung. Die Übergangsbestimmungen (Burgenland § 25 Abs 4, Vorarlberg § 25 Abs 11,
Steiermark § 36) lassen bereits eingeleitete Vergabeverfahren beim alten Recht; Kärnten § 33 Abs 2 und Salzburg § 30 Abs 2 stellen auf
die Anhängigkeit ab. Jede Entscheidungsfunktion der Länder-Module nimmt deshalb den Tag der Einleitung des Vergabeverfahrens
(`eingeleitet`) und gibt für ein früher eingeleitetes Verfahren kein Ergebnis (`none`, `abInkraft`). Für Kärnten und Salzburg ist das
vorsichtiger als der Wortlaut: Auch Fälle, die dort schon unter das neue Gesetz fielen, bleiben unbeantwortet.

Lesarten, die der Wortlaut offen lässt (im Kopf jeder Definition genannt):
* **Der Tag des Beginns zählt nicht mit** (Lesart für alle fünf Gesetze): Die Fristen beginnen „mit der Übermittlung“ bzw.
  „mit der Bereitstellung“. Das Modell rechnet wie § 32 Abs 1 AVG, dass der Tag des Ereignisses nicht mitgezählt wird. Die
  Vorarlberger Fassung („die Frist beginnt an dem Tag, an dem die Mitteilung übermittelt … wird“) kann auch so gelesen werden,
  dass der Tag mitzählt; dort steht das Ende deshalb als Spanne (`VbgVergNG.Nachpruefung.ende`).
* **Verschiebung des letzten Tags**: Alle fünf Gesetze verweisen für das Verfahren auf das AVG (K § 5, S § 5, Stmk § 27, Bgld § 20a, Vbg § 24a). Das Modell wendet
  § 33 Abs 2 AVG an: Ein Fristende auf Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember rückt auf den nächsten Werktag
  (`fristendeAvg33`). Art 5 EuFrÜb ist die Gegenregel; wo beide auseinandergehen, gibt `fristende` ein Ende zwischen zwei Tagen.
* **Ausschreibung (Abs 3)**: Die Verlängerung bis sieben Tage vor Ablauf der Angebotsfrist wird als Obergrenze gelesen, die
  die Frist des Abs 1 nicht verkürzt (`ausschreibungsFristTage`). Ob die Angebotsfrist ab derselben Bekanntmachung zählt, ist
  eine Annahme: `angebotsfrist` ist in Tagen ab der Bekanntmachung. Das Modell zählt hier nur Tage ab der Bekanntmachung und
  rechnet kein Kalenderdatum rückwärts: Ob ein so bestimmter letzter Tag an einem freien Tag vor- oder zurückrückt, ist nicht
  modelliert.

* **Postlauf**: Nach § 33 Abs 3 AVG wird die Zeit von der Übergabe an den Zustelldienst bis zum Einlangen in die Frist nicht
  eingerechnet. Das Ende im Modell ist der letzte Tag zum Einbringen oder zur Postaufgabe.

Die Rechtsprechung steht in den Länder-Modulen (`## Rechtsprechung`).
-/

-- Modultabelle: § 15 K-VergRG 2018, § 13 S.VKG 2018, § 6 StVergRG 2018, § 4 Bgld. VergRSG: Nachprüfungsfristen mit Zustellweg und Ausschreibung, Fristende (gemeinsamer Rahmen) | `verlaengerung_nie_kuerzer`, `verlaengerung_grenze_elektronisch`, `verlaengerung_grenze_nicht_elektronisch`

namespace AustrianLawLean.LandesVergabe.Nachpruefung

open AustrianLawLean.Grundlagen

/-- Der Weg, auf dem die gesondert anfechtbare Entscheidung dem Unternehmer bekannt wird. -/
inductive Zustellweg where
  /-- Übermittlung oder Bereitstellung auf elektronischem Weg, oder Bekanntmachung der Entscheidung. -/
  | elektronischOderBekanntmachung
  /-- Übermittlung über den Postweg oder einen anderen geeigneten Weg. -/
  | postOderAnders
  deriving DecidableEq, Repr

/-- Abs 1 (K § 15, S § 13, Bgld § 4, Stmk § 6 Abs 1): zehn Tage bei elektronischer Übermittlung oder Bekanntmachung, 15 Tage
bei Postweg oder anderer geeigneter Übermittlung. Vorarlberg hat eigene Stufen (§ 7 Abs 1, Modul `VbgVergNG.Nachpruefung`). -/
def antragsfristTage : Zustellweg → Nat
  | .elektronischOderBekanntmachung => 10
  | .postOderAnders => 15

/-- Abs 2 (K § 15 Abs 2, S § 13 Abs 2): bei einer Direktvergabe zehn Tage ab der Kenntnis oder dem Kennenmüssen (Beginn, nicht Zustellweg). -/
def direktvergabeFristTage : Nat := 10

/-- Abs 3 (K § 15, S § 13, Bgld § 4 Abs 3, Stmk § 6 Abs 2): die Schwelle, über die eine Ausschreibung verlängert angefochten
werden kann: die Angebotsfrist beträgt mehr als 17 Tage, wenn die Unterlagen elektronisch bereitgestellt werden, mehr als
22 Tage, wenn nicht. `elektronisch` ist die Tatsache, ob die Unterlagen elektronisch zur Verfügung gestellt werden. -/
def verlaengerungsSchwelle (elektronisch : Bool) : Nat :=
  if elektronisch then 17 else 22

/-- Abs 3 (Lesart, siehe Kopf): die Frist für die Nachprüfung der Ausschreibung. Ist die Angebotsfrist (`angebotsfrist`, Tage ab der
Bekanntmachung) länger als die Schwelle, reicht die Frist bis sieben Tage vor ihrem Ablauf; die Frist des Abs 1 wird nicht verkürzt
(`max`). Sonst gilt die Frist des Abs 1. -/
def ausschreibungsFristTage (elektronisch : Bool) (w : Zustellweg) (angebotsfrist : Nat) : Nat :=
  if verlaengerungsSchwelle elektronisch < angebotsfrist then
    max (antragsfristTage w) (angebotsfrist - 7)
  else
    antragsfristTage w

/-- Ausnahme des Abs 3 (K § 15, S § 13, Bgld § 4, Stmk § 6 Abs 2: „mit Ausnahme der Bekanntmachung bei einer Direktvergabe mit vorheriger
Bekanntmachung“): Bei dieser Bekanntmachung gilt die Frist des Abs 1, auch wenn die Angebotsfrist die Schwelle überschreitet. `direktMitBek`
ist die Tatsache, ob es diese Bekanntmachung ist. -/
def ausschreibungsFristFuer (direktMitBek : Bool) (elektronisch : Bool) (w : Zustellweg) (angebotsfrist : Nat) : Nat :=
  if direktMitBek then antragsfristTage w else ausschreibungsFristTage elektronisch w angebotsfrist

/-- Übergang (siehe Kopf): Ein Ergebnis gibt es nur für Vergabeverfahren, die am Tag des Inkrafttretens (`inkraft`) oder später
eingeleitet wurden (`eingeleitet`); sonst `none`, weil das frühere Recht nicht modelliert ist. -/
def abInkraft {α : Type} (inkraft eingeleitet : Datum) (x : α) : Option α :=
  if Datum.le inkraft eingeleitet then some x else none

/-- Das Fristende einer Frist von `tage` Tagen ab dem Tag `beginn` (Lesart: der Tag des Beginns zählt nicht mit). Das
rechnerische Datum wird nach § 33 Abs 2 AVG bzw. Art 5 EuFrÜb verschoben, mit dem Baustein `Fristende.endeAvgOderArt5`; die
Verschiebung ist offen, wo die beiden Regeln auseinandergehen. -/
def fristende (beginn : Datum) (tage : Nat) : Fristende.Ende :=
  Fristende.endeAvgOderArt5 (beginn.plusTage tage)

/-- Entscheidungsfrist in Monaten (K § 20, Stmk § 11 Abs 1, Vbg § 21 Abs 2: zwei Monate, im Unterschwellenbereich einen Monat),
„spätestens … nach Einlangen des Antrages“. Die Frist ist eine Höchstfrist der Behörde: Ob ihr Ende an einem freien Tag auf den
nächsten Werktag rückt (§ 33 Abs 2 AVG), ordnet keine Fundstelle an. Deshalb ist das Ergebnis bis zum rechnerischen Tag `ja`, nach
dem verschobenen `nein`, dazwischen `offen`. Eine Rechtsfolge der verspäteten Entscheidung nennen die Bestimmungen nicht. -/
def innerhalbMonate (einlangen entscheidung : Datum) (monate : Nat) : Wertung.Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (einlangen.plusMonate monate) entscheidung

/-- Entscheidungsfrist in Tagen (S § 18, Bgld § 20 Abs 1, Stmk § 11 Abs 2: sechs Wochen als 42 Tage). Gleiche Lesarten wie
`innerhalbMonate`. -/
def innerhalbTage (einlangen entscheidung : Datum) (tage : Nat) : Wertung.Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (einlangen.plusTage tage) entscheidung

/-- In der gewählten Lesart (ausgewiesen) verkürzt die Verlängerung für Ausschreibungen die Frist nie: Die Frist des Abs 1 bleibt die
Untergrenze. -/
theorem verlaengerung_nie_kuerzer (el : Bool) (w : Zustellweg) (af : Nat) :
    antragsfristTage w ≤ ausschreibungsFristTage el w af := by
  unfold ausschreibungsFristTage
  split
  · exact Nat.le_max_left _ _
  · exact Nat.le_refl _

/-- Ohne die Verlängerung (Angebotsfrist nicht über der Schwelle) gilt genau die Frist des Abs 1. -/
theorem ohne_verlaengerung (el : Bool) (w : Zustellweg) (af : Nat) (h : af ≤ verlaengerungsSchwelle el) :
    ausschreibungsFristTage el w af = antragsfristTage w := by
  unfold ausschreibungsFristTage
  have hn : ¬ (verlaengerungsSchwelle el < af) := by omega
  simp [hn]

/-- Die Grenze bei elektronischen Unterlagen: Bei einer Angebotsfrist von 17 Tagen gilt die Frist des Abs 1 (zehn Tage), bei 18
Tagen reicht die Frist bis zum elften Tag (18 − 7). -/
theorem verlaengerung_grenze_elektronisch :
    ausschreibungsFristTage true .elektronischOderBekanntmachung 17 = 10 ∧
    ausschreibungsFristTage true .elektronischOderBekanntmachung 18 = 11 := by
  decide +kernel

/-- Die Grenze bei nicht elektronischen Unterlagen: 22 Tage bleibt bei der Frist des Abs 1, 23 Tage verlängert bis zum 16. Tag
(23 − 7). -/
theorem verlaengerung_grenze_nicht_elektronisch :
    ausschreibungsFristTage false .elektronischOderBekanntmachung 22 = 10 ∧
    ausschreibungsFristTage false .elektronischOderBekanntmachung 23 = 16 := by
  decide +kernel

/-- Beispiel für ein Fristende auf einem Sonntag: Beginn Donnerstag, 5. März 2026, zehn Tage, Ende Sonntag, 15. März 2026. Beide
Regeln (§ 33 Abs 2 AVG und Art 5 EuFrÜb) verschieben auf Montag, 16. März 2026; das Ende ist also ein Tag, nicht eine Spanne. -/
theorem fristende_sonntag :
    fristende ⟨2026, 3, 5⟩ 10 = .am (⟨2026, 3, 16⟩ : Datum).toTag := by
  decide +kernel

/-- Beispiel für eine Frist, die nicht auf ein freies Datum fällt: Beginn Montag, 2. März 2026, zehn Tage, Ende Donnerstag,
12. März 2026. -/
example : fristende ⟨2026, 3, 2⟩ 10 = .am (⟨2026, 3, 12⟩ : Datum).toTag := by
  decide +kernel

/-- Beispiel für die Postfrist: Beginn Montag, 2. März 2026, 15 Tage ergeben Dienstag, 17. März 2026. -/
example : (⟨2026, 3, 2⟩ : Datum).plusTage (antragsfristTage .postOderAnders) = ⟨2026, 3, 17⟩ := by
  decide +kernel

/-- Beispiel für die Entscheidungsfrist in Monaten: Einlangen am 31. Dezember 2025, zwei Monate später ist der 28. Februar 2026
(Klemmregel), ein Samstag. Bis zum 28. Februar `ja`, am 2. März (Montag) offen, am 3. März `nein`. -/
example : innerhalbMonate ⟨2025, 12, 31⟩ ⟨2026, 2, 28⟩ 2 = .ja ∧ innerhalbMonate ⟨2025, 12, 31⟩ ⟨2026, 3, 2⟩ 2 = .offen ∧
    innerhalbMonate ⟨2025, 12, 31⟩ ⟨2026, 3, 3⟩ 2 = .nein := by
  decide +kernel

/-- Beispiel für die Entscheidungsfrist in Tagen: sechs Wochen ab dem 2. März 2026 enden am Montag, 13. April 2026. -/
example : innerhalbTage ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ 42 = .ja ∧ innerhalbTage ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ 42 = .nein := by
  decide +kernel

/-- Die Ausnahme des Abs 3: Bei der Bekanntmachung einer Direktvergabe mit vorheriger Bekanntmachung bleibt es bei der Frist des
Abs 1, sonst reicht sie bei 30 Tagen Angebotsfrist bis zum 23. Tag. -/
example : ausschreibungsFristFuer true true .elektronischOderBekanntmachung 30 = 10 ∧
    ausschreibungsFristFuer false true .elektronischOderBekanntmachung 30 = 23 := by
  decide +kernel

end AustrianLawLean.LandesVergabe.Nachpruefung
