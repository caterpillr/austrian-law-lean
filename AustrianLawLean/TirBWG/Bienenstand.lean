import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Bienenwirtschaftsgesetz 2019 (TBWG 2019): Mindestabstände zu Nachbargrundstücken und zu anderen Bienenständen (§ 3, § 4)

Fassung: RIS, Landesrecht Tirol, Fassung vom 24. Dezember 2026, CC BY 4.0. Bienenwirtschaftsgesetz 2019, Tiroler – TBWG 2019
(Gesetzesnummer `20000801`, LGBl. Nr. 1/2020, zuletzt geändert durch LGBl. Nr. 79/2025). Dokumentnummern der zitierten
Bestimmungen (Fassung vom 24. Dezember 2026): § 3 `LTI40043517`, § 4 `LTI40053553`, § 14 `LTI40053557`.

Zitate (wörtlich, Fassung vom 24. Dezember 2026):
* **§ 3 Abs 1:** „Unbeschadet baurechtlicher Bestimmungen müssen Bienenstände so aufgestellt werden, dass zur gegenüberliegenden fremden Grundstücksgrenze ein Mindestabstand a) von sieben Metern auf der Seite der Flugöffnungen in Flugrichtung und b) von vier Metern auf den übrigen Seiten eingehalten wird, es sei denn, dass die Eigentümer des Nachbargrundstücks oder die sonst über das Nachbargrundstück Verfügungsberechtigten einem geringeren Abstand zustimmen.“
* **§ 3 Abs 2:** „Die Mindestabstände nach Abs. 1 reduzieren sich auf der Seite der Flugöffnungen auf vier Meter und entfallen auf den übrigen Seiten gänzlich, wenn a) der Bienenstand außerhalb geschlossener Ortschaften gegenüber unbebauten Nachbargrundstücken aufgestellt wird und Belästigungen der Benutzer der Nachbargrundstücke nicht zu befürchten sind oder b) zwischen dem Bienenstand und allen angrenzenden Nachbargrundstücken ein zumindest zwei Meter hohes, ununterbrochenes Flughindernis … vorhanden ist, … oder c) …“
* **§ 3 Abs 3:** „Gegenüber Nachbargrundstücken, auf denen sich Schulen, Kinderhorte, Kindergärten, sonstige der Betreuung von Kindern dienende Einrichtungen, Krankenanstalten, Kuranstalten, sonstige Einrichtungen des Pflege- und Gesundheitswesens oder öffentlich zugängliche Spielplätze, Spielwiesen, Liegewiesen, Sportplätze, Freizeitplätze, Parkanlagen, Gärten oder Friedhöfe befinden, ist an jeder Seite ein nicht nach Abs. 1 oder 2 unterschreitbarer Mindestabstand von sieben Metern einzuhalten.“
* **§ 4:** „Bienenstände mit mehr als 20 Bienenstöcken müssen zumindest 100 Meter Luftlinie, Bienenstände mit mehr als 40 Bienenstöcken zumindest 200 Meter Luftlinie und Bienenstände mit mehr als 60 Bienenstöcken zumindest 500 Meter Luftlinie von anderen Bienenständen entfernt aufgestellt werden, es sei denn, dass zwischen den beteiligten Bienenhaltern geringere Abstände vereinbart werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS: ‚Bienenwirtschaftsgesetz‘ und ‚Bienenstand‘ bei Vwgh, Lvwg und Justiz (Rechtssätze und Entscheidungstexte): keine Treffer. Vfgh nicht abgefragt. Das Modell stützt sich auf keine Entscheidung.

## Befunde

* **Auf der Flugseite zählen sieben Meter, auf den anderen Seiten vier (`tirol_sieben_vier`).** Die Flugseite ist anders als in Vorarlberg nicht auf zwei Meter gesenkt.
* **Die Reduktion nach Abs 2 senkt die Flugseite von sieben auf vier Meter und hebt die übrigen Seiten auf null (`tirol_reduktion`):** Sind die Voraussetzungen erfüllt, bleibt auf der Flugseite 4 m und die übrigen Seiten entfallen. Die Bedingung lit a hängt an der Wertung ‚Belästigungen nicht zu befürchten‘, die das Modell als `Wertung` führt; bei `offen` sagt es `none`.
* **Sensible Nachbarn bleiben bei sieben Metern an jeder Seite (`tirol_sensibel_sieben`):** Auch mit Reduktion nach Abs 2 und, nach dem Wortlaut von Abs 3, auch mit Zustimmung, weil Abs 3 nur von Abs 1 und 2 abgesetzt ist.
* **Bienenstände untereinander: 100 m ab 21, 200 m ab 41, 500 m ab 61 Bienenstöcken (`tirol_stand_100_200_500`).** Für ein Paar mit bis zu 20 Stöcken nennt § 4 keine Zahl; das Modell sagt `none`.

**Annahmen (Lesarten):** (1) Die Grenze gilt inklusive (‚mindestens‘). (2) Die Stufen in § 4 gelten nach der Stockzahl des Standes, der aufgestellt wird; das Modell rechnet mit dieser Zahl. (3) Die Zahl der Stöcke ist eine Eingabe. (4) Die Zustimmung bei Abs 1 führt zu `none`, auch wenn Abs 2 zusätzlich greift, denn dann gibt es weder eine Zahl noch eine Untergrenze.

## Geltungsbeginn

Die Abstände gelten in der Fassung vom 24. Dezember 2026; § 3 gilt seit dem 1. Februar 2020, § 4 seit dem 22. November 2025 (Stichtage in den Funktionen `heimMindestabstandAm` und `standAbstandAm`). Die Übergangsregel des § 14 Abs 2 bis 4 (Bestandsstände, die am 1. Februar 2020 im Veterinärregister standen, bis zu einer Verlegung oder Erweiterung über 20 beziehungsweise 40 Stöcke) ist nicht als Eingabe modelliert. Für solche Stände gibt `standAbstand` trotzdem eine Zahl aus; das Ergebnis ist dann nicht anwendbar, bis die Übergangsregel eingebaut ist. § 14 Abs 6 (alte Fassung ab 60 Stöcken) ist ebenso nicht modelliert.

## Nicht modelliert

§ 1 (Geltungsbereich), § 2 (Begriffe: Bienenstand, Heim- und Wanderbienenstand, Bienenhaus), § 5 (Wanderung), § 6 (Verpflichtungen der Halter: Kennzeichnung, Kontrolle, Tränke, Beförderung), § 7 (Raubbienen), § 8 (Reinzuchtbelegstellen und Schutzgebiet von 9 km), § 9 und § 9a (Bienenzucht, Erhaltungszuchtgebiete), § 10 (Landwirtschaftskammer), § 11 (Herstellung des gesetzmäßigen Zustandes), § 12 (Strafen bis 2.000 Euro und 500 Euro, nur als Hinweis), § 13 (Datenschutz), § 14 Abs 5 und 6 (Reinzuchtbelegstellen, Übergang bei 60 Stöcken). Die Abstände nach § 3 Abs 2 lit b und c (Flughindernis und Höhe) sind nur mit der Tatsache, nicht mit der Bauausführung, gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TirBWG.Bienenstand

/-! ## Bienenstand zum Nachbargrundstück (§ 3) -/

/-- § 3 Abs 1 bis 3: Mindestabstand des Bienenstandes zur gegenüberliegenden fremden Grenze in Metern, `none`, wo das Gesetz keine
feste Zahl nennt. `sensibel`: Abs 3 (sieben Meter an jeder Seite, nicht unterschreitbar). `flugseite`: die Seite mit den
Flugöffnungen. `zustimmung`: Zustimmung des Nachbarn nach Abs 1 (keine feste Zahl). `aussenorts`: Abs 2 lit a Tatsache (außerhalb
geschlossener Ortschaften, gegenüber unbebauten Nachbargrundstücken). `reduziert`: Abs 2 lit b oder c erfüllt (Flughindernis oder
Höhe der Flugöffnungen). `belaestigung`: die Wertung ‚Belästigungen … nicht zu befürchten‘ aus Abs 2 lit a. -/
def heimMindestabstand (sensibel flugseite zustimmung reduziert aussenorts : Bool)
    (belaestigung : AustrianLawLean.Grundlagen.Wertung.Wertung) : Option Nat :=
  if sensibel then some 7
  else if zustimmung then none
  else if reduziert then (if flugseite then some 4 else some 0)
  else
    let reduziertA : Option Bool :=
      if aussenorts then
        (match belaestigung with
          | .ja => some true
          | .nein => some false
          | .offen => none)
      else some false
    match reduziertA with
    | none => none
    | some r =>
      if r then (if flugseite then some 4 else some 0)
      else (if flugseite then some 7 else some 4)

/-- § 3 Abs 1: Auf der Flugseite 7 m, auf den übrigen Seiten 4 m, ohne Reduktion und ohne Zustimmung. -/
theorem tirol_sieben_vier :
    heimMindestabstand false true false false false .nein = some 7 ∧
    heimMindestabstand false false false false false .nein = some 4 := by
  decide

/-- § 3 Abs 2: Mit Reduktion (Flughindernis oder Höhe) bleiben 4 m auf der Flugseite, die übrigen Seiten entfallen (0 m). -/
theorem tirol_reduktion :
    heimMindestabstand false true false true false .nein = some 4 ∧
    heimMindestabstand false false false true false .nein = some 0 := by
  decide

/-- § 3 Abs 2 lit a: Die Reduktion außerhalb geschlossener Ortschaften hängt an der Wertung. Bei `offen` sagt das Modell `none`. -/
theorem tirol_aussenorts_wertung :
    heimMindestabstand false true false false true .ja = some 4 ∧
    heimMindestabstand false true false false true .nein = some 7 ∧
    heimMindestabstand false true false false true .offen = none := by
  decide

/-- § 3 Abs 3: Sensible Nachbarn: 7 m an jeder Seite, auch mit Reduktion und Zustimmung. -/
theorem tirol_sensibel_sieben (flugseite zustimmung reduziert aussenorts : Bool) (w : AustrianLawLean.Grundlagen.Wertung.Wertung) :
    heimMindestabstand true flugseite zustimmung reduziert aussenorts w = some 7 := by
  cases flugseite <;> cases zustimmung <;> cases reduziert <;> cases aussenorts <;> cases w <;> decide

/-- § 3 Abs 1: Zustimmung nimmt die feste Zahl weg; das Modell sagt `none`. -/
theorem tirol_zustimmung_offen :
    heimMindestabstand false true true false false .nein = none := by
  decide

/-- Nicht-Leerheit: je ein Beispiel für 7, 4, 0 und `none`. -/
example : heimMindestabstand false true false false false .nein = some 7 ∧
    heimMindestabstand false false false true false .nein = some 0 ∧
    heimMindestabstand true false false false false .offen = some 7 ∧
    heimMindestabstand false false true false false .nein = none := by
  decide

/-! ## Abstand zwischen Bienenständen (§ 4) -/

/-- § 4: Mindestabstand zwischen Bienenständen (Luftlinie) in Metern nach der Stockzahl des Standes, `none` bei höchstens 20 Stöcken
(das Gesetz nennt dann keine Zahl). -/
def standAbstand (stoecke : Nat) : Option Nat :=
  if 60 < stoecke then some 500
  else if 40 < stoecke then some 200
  else if 20 < stoecke then some 100
  else none

/-- § 4: 21 Stöcke verlangen 100 m, 41 Stöcke 200 m, 61 Stöcke 500 m; 20 Stöcke nennen keine Zahl. -/
theorem tirol_stand_100_200_500 :
    standAbstand 20 = none ∧ standAbstand 21 = some 100 ∧ standAbstand 41 = some 200 ∧ standAbstand 61 = some 500 := by
  decide

/-- § 4: Bei 40 Stöcken gilt noch 100 m (nicht ‚mehr als 40‘), bei 41 schon 200 m. -/
theorem tirol_stand_grenze_40_41 : standAbstand 40 = some 100 ∧ standAbstand 41 = some 200 := by
  decide

/-- Nicht-Leerheit: ein Stand mit 70 Stöcken verlangt 500 m. -/
example : standAbstand 70 = some 500 := by decide

/-! ## Stichtag: Fassung nach Datum (§ 3 seit 1. Februar 2020, § 4 seit 22. November 2025) -/

/-- Beginn der Fassung von § 3 (`LTI40043517`, RIS: ab 2020-02-01). -/
def fassungSection3 : Grundlagen.Datum := ⟨2020, 2, 1⟩

/-- Beginn der Fassung von § 4 (`LTI40053553`, RIS: ab 2025-11-22). -/
def fassungSection4 : Grundlagen.Datum := ⟨2025, 11, 22⟩

/-- § 3 am Stichtag: Vor dem 1. Februar 2020 sagt das Modell `none`. -/
def heimMindestabstandAm (stichtag : Grundlagen.Datum) (sensibel flugseite zustimmung reduziert aussenorts : Bool)
    (belaestigung : AustrianLawLean.Grundlagen.Wertung.Wertung) : Option Nat :=
  if Grundlagen.Datum.lt stichtag fassungSection3 then none
  else heimMindestabstand sensibel flugseite zustimmung reduziert aussenorts belaestigung

/-- § 4 am Stichtag: Vor dem 22. November 2025 nennt die jetzige Fassung keine Zahl; das Modell sagt `none`. -/
def standAbstandAm (stichtag : Grundlagen.Datum) (stoecke : Nat) : Option Nat :=
  if Grundlagen.Datum.lt stichtag fassungSection4 then none
  else standAbstand stoecke

/-- Grenztage: 31. Jänner 2020 vor § 3 in dieser Fassung (`none`), 1. Februar 2020 gilt § 3 (7 m auf der Flugseite). -/
theorem tirol_stichtag_section3 :
    heimMindestabstandAm ⟨2020, 1, 31⟩ false true false false false .nein = none ∧
    heimMindestabstandAm ⟨2020, 2, 1⟩ false true false false false .nein = some 7 := by
  decide

/-- Grenztage: 21. November 2025 vor § 4 in dieser Fassung (`none`), 22. November 2025 gilt die Stufe 100 m bei 21 Stöcken. -/
theorem tirol_stichtag_section4 :
    standAbstandAm ⟨2025, 11, 21⟩ 21 = none ∧
    standAbstandAm ⟨2025, 11, 22⟩ 21 = some 100 := by
  decide

end AustrianLawLean.TirBWG.Bienenstand
