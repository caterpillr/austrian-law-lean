import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Bauproduktegesetz: Strafrahmen (§ 18 Abs 2) und Übergangsrecht (§ 20 Abs 7)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `20000919` (RIS, Landesrecht Salzburg). Modelliert sind der Strafrahmen des § 18 Abs 2 und die Frage, welche
Fassung für eine Tat gilt (§ 20 Abs 5 und 7). Nicht modelliert sind die Ziffern des Abs 1 (ob eine Tat einer Ziffer entspricht),
die Dauerdelikte (Abs 3) und der Verfall (Abs 4).

Fassungen des § 18 Abs 2 (Wortlaut, RIS):
* `LSB40029688`, seit 1. 8. 2025 (LGBl Nr 78/2025): „mit Geldstrafe von mindestens 2.500 € und bis zu 50.000 €“ und für den
  Fall der Uneinbringlichkeit Ersatzfreiheitsstrafe bis zu sechs Wochen.
* `LSB40025224`, 1. 8. 2021 bis 31. 7. 2025 (LGBl Nr 62/2021): „mit Geldstrafe bis zu 50.000 €“ und Ersatzfreiheitsstrafe
  bis zu sechs Wochen; kein Mindestbetrag.
* Vor dem 1. 8. 2021 (Fassung 1. 1. 2015 bis 31. 7. 2021 laut RIS-Liste, Dokumentnummer nicht gelesen): nicht gelesen, daher `nichtModelliert`.

Übergangsrecht (§ 20 Abs 7, Fassung `LSB40029690` mit LGBl Nr 78/2025): Das Strafverfahren über Übertretungen, die vor dem
Inkrafttreten begangen worden sind, richtet sich nach den bis dahin geltenden Vorschriften, „es sei denn, dass das zur Zeit der
Erlassung des Bescheides in erster Instanz geltende Recht für den Täter günstiger wäre“. Der Zeitpunkt ist danach der erstinstanzliche
Bescheid. § 1 Abs 2 VStG (`NOR40147705`) stellt dagegen auf die „Entscheidung“ ab („Die Strafe richtet sich nach dem zur Zeit der Tat
geltenden Recht, es sei denn, dass das zur Zeit der Entscheidung geltende Recht in seiner Gesamtauswirkung für den Täter günstiger
wäre“). Ob der Landesgesetzgeber davon abweichen durfte, ist hier offen; das Modell folgt dem Wortlaut des § 20 Abs 7.

Annahmen:
* Der maßgebliche Tag (`stichtag`) ist der Tag der Tat; bei einem Dauerdelikt der letzte Tag (Eingabe).
* Die Tat ist nach der Fassung zur Tatzeit strafbar; ob sie einer Ziffer entspricht, ist Eingabe und nicht geprüft.
* Ob das neue Recht zur Zeit des erstinstanzlichen Bescheides günstiger ist, ist eine Wertung (`neuGuenstiger`), die der
  Aufrufer angibt. Sie hat keine Voreinstellung; `.offen` liefert `offen`.

## Geltungsbeginn

Die Fassung mit Mindeststrafe gilt seit 1. 8. 2025 (§ 20 Abs 7, Fassung LGBl Nr 78/2025; laut RIS ab diesem Tag). Ab 1. 8. 2021
gilt die Fassung ohne Mindeststrafe (§ 20 Abs 5, LGBl Nr 62/2021). Vor dem 1. 8. 2021 ist der Wortlaut des § 18 nicht gelesen:
`nichtModelliert`.

Ist das neue Recht für den Täter günstiger, ist es anzuwenden. Günstiger kann es nur am Tatbestand sein (eine Mindeststrafe bei
gleicher Obergrenze macht es nicht günstiger); welchen Rahmen es dann gibt und ob die Tat noch erfasst ist, bestimmt dieses
Modul nicht (`neuesRechtMassgeblich`).

## Rechtsprechung

Abfragen im RIS am 1. 1. 2027: Zum Gesetz (Titel „Bauproduktegesetz“) kein Rechtssatz bei VwGH und LVwG (je 0 Treffer). Zur
Günstigkeit des § 1 Abs 2 VStG: VwGH Ra 2023/03/0103, 21. 8. 2023, ECLI:AT:VWGH:2023:RA2023030103.L02 »sogar ungünstiger war«.
Der Rechtssatz betrifft das COVID-19-Maßnahmengesetz und eine Mindeststrafe dort. Dass eine Mindeststrafe das neue Recht
ungünstiger macht, ist auf dieses Gesetz übertragen **Analogie**.

## Befunde

* Die Mindeststrafe 2 500 Euro gilt für den 1. 8. 2025 und die Tage danach (`am_1_8_2025_mindest_2500`); für Taten vom 1. 8. 2021
  bis 31. 7. 2025 bleibt es ohne Mindestbetrag, wenn das neue Recht nicht günstiger ist (`vor_mindeststrafe_kein_mindest`,
  `altes_recht_ohne_mindest_beispiel`).
* Die Untergrenze ist die Hälfte des Mindestbetrags, wenn die Milderung des § 20 VStG greift: 125 000 Cent, also 1 250 Euro
  (`untergrenze_beispiel`).

## Nicht modelliert

* Die Ziffern des Abs 1: ob eine Tat einer Ziffer entspricht, ist Eingabe und nicht geprüft. Die Ziffern haben sich zwischen
  den Fassungen geändert (neue Ziffern 20a und 20b, erweiterte Z 6 und 7 bis 11).
* Dauerdelikte (Abs 3) und Verfall (Abs 4): nicht modelliert; Verfall ist nur bei bestimmten Ziffern möglich.
* Die Ersatzfreiheitsstrafe (bis sechs Wochen, Abs 2) ist nur im Wortlaut genannt.
* Die Milderung des § 20 VStG hat zwei Voraussetzungen (beträchtliches Überwiegen der Milderungsgründe; Jugendlicher). Das Modell
  nimmt sie als eine einzige Wertung `milderung`; getrennte Eingaben sind offen.
* Absehen von der Strafe oder Ermahnung (§ 45 VStG, hier nicht am Text geprüft): `untergrenzeMitMilderung` sagt nur etwas
  über die Unterschreitung nach § 20 VStG und ist keine absolute Untergrenze.
* Verjährung (VStG § 31), Strafbemessung innerhalb des Rahmens (VStG § 19), Zuständigkeit (Bezirksverwaltungsbehörde).
* Die Fassung vor 1. 8. 2021 ist nicht gelesen.
-/

namespace AustrianLawLean.SlbgBauprodG.Strafen

open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der Fassung mit Mindeststrafe (§ 20 Abs 7 Fassung LGBl Nr 78/2025, Beginn des auf die Kundmachung folgenden Monats,
    laut RIS ab 1. 8. 2025).
    @key 20000919/p20@LSB40029690/abs7/satz1 -/
def mindeststrafeBeginn : AustrianLawLean.Grundlagen.Datum := ⟨2025, 8, 1⟩

/-- Beginn der Fassung 2021 (LGBl Nr 62/2021, § 20 Abs 5): ab hier ist der Wortlaut des § 18 gelesen.
    @key 20000919/p20@LSB40029690/abs5
    @nicht-modelliert 20000919/p20@LSB40029690/abs2: Verordnungen ab Kundmachung, Wirksamkeit frühestens 2015; Ermächtigung ohne Frist für Private
    @nicht-modelliert 20000919/p20@LSB40029690/abs3: 2015 anhängige Verfahren nach altem Recht; abgeschlossener Übergang
    @nicht-modelliert 20000919/p20@LSB40029690/abs4: alte Zulassungen und Zeugnisse gelten bis zum Ablauf; Dauer steht in ihnen selbst
    @nicht-modelliert 20000919/p20@LSB40029690/abs6: Inkrafttreten der §§ 2 und 12e bis 12i (LGBl Nr 68/2023), betrifft keine hier gerechnete Bestimmung -/
def fassung2021Beginn : AustrianLawLean.Grundlagen.Datum := ⟨2021, 8, 1⟩

/-- Strafrahmen in Euro nach § 18 Abs 2. `mindest = none`: kein Mindestbetrag (Fassung bis 31. 7. 2025). -/
structure Strafrahmen where
  mindest : Option Nat
  hoechst : Nat
  deriving DecidableEq, Repr

/-- Ergebnis für eine Tat nach diesem Gesetz. `nichtModelliert` heißt: das Modell kennt die Fassung für den Tag nicht
    (vor dem 1. 8. 2021, Wortlaut nicht gelesen). `offen` heißt: es hängt an einer offenen Wertung. -/
inductive Ergebnis where
  | rahmen (r : Strafrahmen)
  | nichtModelliert
  | offen
  /-- Das günstigere neue Recht ist anzuwenden; seinen Rahmen und ob die Tat noch erfasst ist, bestimmt das Modell nicht. -/
  | neuesRechtMassgeblich
  deriving DecidableEq, Repr

/-- Der Rahmen der Geldstrafe für eine Tat am Tag `stichtag`. `neuGuenstiger` ist die Wertung, ob das neue Recht zur Zeit
    des erstinstanzlichen Bescheides für den Täter günstiger ist (§ 20 Abs 7 Satz 2). Ist es günstiger, ist es anzuwenden;
    sein Rahmen wird hier nicht bestimmt, denn die Mindeststrafe macht das neue Recht nicht günstiger.
    @key 20000919/p18@LSB40029688/abs2
    @key 20000919/p20@LSB40029690/abs7/satz2
    @nicht-modelliert 20000919/p18@LSB40029688/abs1: ob eine Tat einer Ziffer entspricht, ist Eingabe; die Strafe dafür steht in Abs 2
    @nicht-modelliert 20000919/p18@LSB40029688/abs3: Dauerdelikt; der letzte Tag des Zustands ist als Stichtag einzugeben
    @nicht-modelliert 20000919/p18@LSB40029688/abs4: Verfallserklärung, Ermessen der Behörde, nur für bestimmte Ziffern und wenn der Wirtschaftsakteur
    nicht sicherstellt, dass die Produkte nicht auf dem Markt bereitgestellt werden
    @nicht-modelliert 20000919/p18@LSB40029688/abs5: Verwendung der Strafgelder durch das Österreichische Institut für Bautechnik, ohne Folge für die Person -/
def rahmenFuer (stichtag : AustrianLawLean.Grundlagen.Datum) (neuGuenstiger : Wertung) : Ergebnis :=
  if stichtag.lt fassung2021Beginn = true then .nichtModelliert
  else if stichtag.lt mindeststrafeBeginn = false then .rahmen ⟨some 2500, 50000⟩
  else match neuGuenstiger with
    | .ja => .neuesRechtMassgeblich
    | .nein => .rahmen ⟨none, 50000⟩
    | .offen => .offen

/-- Untergrenze nach § 20 VStG in Cent (Geld in ganzen Cent): Überwiegen die Milderungsgründe beträchtlich oder ist der Täter
    ein Jugendlicher, kann die Mindeststrafe bis zur Hälfte unterschritten werden. `mindest` ist der Mindestbetrag in ganzen
    Euro; die Hälfte ist damit immer eine ganze Zahl von Cent. `none` heißt hier: offen, ob die Milderung greift. -/
def untergrenzeMitMilderung (mindest : Nat) (milderung : Wertung) : Option Nat :=
  match milderung with
  | .ja => some (mindest * 50)
  | .nein => some (mindest * 100)
  | .offen => none

/-! ## Sätze und Beispiele -/

/-- Beispiel: Eine Tat am 31. 7. 2025 hat keinen Mindestbetrag, wenn das neue Recht nicht günstiger ist. -/
theorem vor_mindeststrafe_kein_mindest :
    rahmenFuer ⟨2025, 7, 31⟩ .nein = .rahmen ⟨none, 50000⟩ := by
  decide

/-- Am 1. 8. 2025 gilt der Mindestbetrag 2 500 Euro; für diesen Tag hängt der Rahmen nicht von der Günstigkeitswertung ab. -/
theorem am_1_8_2025_mindest_2500 (g : Wertung) :
    rahmenFuer ⟨2025, 8, 1⟩ g = .rahmen ⟨some 2500, 50000⟩ := by
  cases g <;> decide

/-- Beispiel: Vor dem 1. 8. 2021 ist der Wortlaut nicht gelesen: das Ergebnis ist `nichtModelliert`, nicht eine Strafe. -/
theorem vor_2021_nichtModelliert : rahmenFuer ⟨2020, 6, 1⟩ .nein = .nichtModelliert := by
  decide

/-- Beispiel: Eine Tat vom 15. 3. 2024 (Fassung ohne Mindestbetrag) hat keine Untergrenze, wenn das neue Recht nicht günstiger ist:
    nur die Obergrenze 50 000 Euro. -/
theorem altes_recht_ohne_mindest_beispiel :
    rahmenFuer ⟨2024, 3, 15⟩ .nein = .rahmen ⟨none, 50000⟩ := by
  decide

/-- Beispiel (kein Regelfall): Ist das neue Recht günstiger (etwa wegen einer engeren Ziffer), gibt das Modell weder den alten
    Rahmen noch die neue Mindeststrafe aus. -/
theorem altes_recht_neu_guenstiger_beispiel :
    rahmenFuer ⟨2024, 3, 15⟩ .ja = .neuesRechtMassgeblich := by
  decide

/-- Ist die Günstigkeit offen, bleibt der Rahmen für eine Tat vor dem 1. 8. 2025 offen, nicht „ohne Mindestbetrag“. -/
theorem altes_recht_guenstigkeit_offen : rahmenFuer ⟨2024, 3, 15⟩ .offen = .offen := by
  decide

/-- Beispiel: Ein Mindestbetrag von 2 500 Euro senkt sich bei beträchtlich überwiegenden Milderungsgründen auf 1 250 Euro
    (125 000 Cent). -/
theorem untergrenze_beispiel :
    untergrenzeMitMilderung 2500 .ja = some 125000 ∧ untergrenzeMitMilderung 2500 .nein = some 250000 ∧
    untergrenzeMitMilderung 2500 .offen = none := by
  decide

/-- Nicht-Leerheit der Untergrenze bei ungerader Mindeststrafe: 2 501 Euro ergeben 1 250,50 Euro (125 050 Cent). -/
theorem untergrenze_ungerade : untergrenzeMitMilderung 2501 .ja = some 125050 := by
  decide

end AustrianLawLean.SlbgBauprodG.Strafen
