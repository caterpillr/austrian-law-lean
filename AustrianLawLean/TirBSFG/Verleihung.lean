import AustrianLawLean.TirBSFG.Befugnis

/-!
# Tiroler Bergsportführergesetz: Verleihung als Bergwanderführer, Schluchtenführer und Sportkletterlehrer (§§ 16, 21, 25b, 38)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Stand 29. Dezember 2026 (Gesetzesnummer 10000261). Modelliert: § 16 (`LTI40043243`, ab
1. Jänner 2020), § 21 (`LTI40043244`, ab 1. Jänner 2020), § 25b (`LTI40043245`, ab 1. Jänner 2020), § 38 Abs 2 und 3
(`LTI40053631`, ab 3. Jänner 2026).
(CC BY 4.0)

Die Voraussetzungen der Verleihung als Berg- und Schiführer (§ 4) stehen in `TirBSFG.Befugnis`; dieses Modul führt die Anträge der
drei anderen Befugnisse auf `Befugnis.verleihung` zurück und setzt die Unterschiede ein.

Zitate (wörtlich):
* **§ 16 Abs 2**: „Die fachliche Befähigung hat der Antragsteller durch das Zeugnis über die erfolgreiche Ablegung der
  Bergwanderführerprüfung nachzuweisen. Im übrigen gilt § 4 Abs. 2, 3, 5 und 6 sinngemäß.“
* **§ 21 Abs 2**: „Die fachliche Befähigung hat der Antragsteller durch das Zeugnis über die erfolgreiche Ablegung der
  Schluchtenführerprüfung nachzuweisen. Im übrigen gilt § 4 Abs. 2, 3, 4 zweiter und dritter Satz, 5 und 6 sinngemäß.“
* **§ 25b Abs 2**: „Die fachliche Befähigung hat der Antragsteller durch das Zeugnis über die erfolgreiche Ablegung der
  Sportkletterlehrerprüfung nachzuweisen. Im Übrigen gilt § 4 Abs. 2, 3, 4 zweiter und dritter Satz, 5 und 6 sinngemäß.“
* **§ 38 Abs 2**: „Die nach den §§ 11 und 18 des Tiroler Bergführergesetzes erfolgreich abgelegten Prüfungen gelten als Berg- und
  Schiführerprüfungen bzw. Bergwanderführerprüfungen im Sinn dieses Gesetzes.“
* **§ 38 Abs 3** (Anfang): „Personen, die die Bergwanderführerprüfung nach § 18 des Tiroler Bergführergesetzes erfolgreich
  abgelegt haben, darf die Befugnis als Bergwanderführer nach diesem Gesetz nur verliehen werden, wenn sie an einer
  Fortbildungsveranstaltung, in der die für die Durchführung von Bergwanderungen im Winter erforderlichen Fertigkeiten und
  Kenntnisse vermittelt werden, teilgenommen haben.“

## Annahmen und Lesarten

1. **Antrag**: Die Eingabe ist `Befugnis.Antrag`; `pruefungAbgelegt` ist der Tag der jeweiligen Prüfung (Bergwanderführer-,
   Schluchtenführer- oder Sportkletterlehrerprüfung). Alle Annahmen und Lesarten von `TirBSFG.Befugnis` (Verlässlichkeit, Alter der
   Nachweise, Versicherung, EU-Anerkennung) gelten hier sinngemäß.
2. **Fortbildung beim Bergwanderführer**: § 16 Abs 2 verweist auf § 4 Abs 2, 3, 5 und 6, nicht auf Abs 4. Eine Fortbildungsbestätigung
   wegen einer älteren Prüfung wird deshalb nicht verlangt. Technisch setzt das Modell dafür die Fortbildung auf den Antragstag
   (erfüllt), sonst bleibt der Antrag unverändert.
3. **Alte Bergwanderführerprüfung (§ 38 Abs 3)**: Ohne die Winterfortbildung ist die Verleihung ausgeschlossen („nur … wenn“).
   Die Winterfortbildung wird unabhängig vom Alter verlangt, ein Datum nennt der Text nicht.
4. **Verhältnis zu § 4**: Ein Berg- und Schiführer braucht die Verleihung als Bergwanderführer nicht (§ 3 Abs 5, siehe
   `TirBSFG.Befugnisse`).

## Befunde

* Eine Fortbildung wegen einer älteren Prüfung verlangt das Gesetz beim Bergwanderführer nicht, weil § 16 Abs 2 nicht auf § 4
  Abs 4 verweist (`alte_pruefung_nur_bergwander`).

## Geltungsbeginn

Wie `Befugnis.verleihung`: Für Anträge vor dem 1. Jänner 2020 ist das Ergebnis `nichtGeregelt` (§ 4 Abs 1 lit a lautete damals
anders; die Verweise der §§ 16, 21 und 25b auf § 4 in früheren Fassungen sind nicht gelesen).

## Rechtsprechung

Zur Verleihung als Bergwanderführer LVwG Tirol 5. 11. 2021, LVwG-2021/47/0691-13, ECLI:AT:LVWGTI:2021:LVwG.2021.47.0691.13:
Die Behörde hatte die Verleihung versagt, weil statt des Zeugnisses der Bergwanderführerprüfung nach § 19 das Zeugnis eines anderen
Verbandes vorlag (nach dem Sachverhalt des Erkenntnisses). Die Beschwerde wurde abgewiesen. Die Anerkennung sonstiger Prüfungen (§ 19 Abs 5 in Verbindung mit
§ 11 Abs 7) ist hier keine eigene Eingabe: Eine anerkannte Prüfung ist als `pruefungAbgelegt` anzugeben.

## Nicht modelliert

* **§ 21 und § 25b Abs 1**: Die Merkmale stehen wie in § 4 Abs 1 in `Befugnis.Antrag` (Wertungen).
* **§ 38 Abs 1 und 4**: Übergang der Befugnisse bei Inkrafttreten (1998) und der Disziplinarorgane (2026).

Keine Rechtsauskunft. Siehe README.

## Stellen ohne eigene Rechnung

@nicht-modelliert 10000261/p38@LTI40053631/abs1: Befugnisse beim Inkrafttreten 1998, historisch
@nicht-modelliert 10000261/p38@LTI40053631/abs3/satz2-3: Durchführung der Winterfortbildung durch den Verband
@nicht-modelliert 10000261/p38@LTI40053631/abs4/satz1-2: Übergang der Disziplinarorgane 2026
-/

-- Modultabelle: §§ 16, 21, 25b, 38 Abs 2 und 3 Tiroler Bergsportführergesetz (Verleihung Bergwanderführer, Schluchtenführer, Sportkletterlehrer) | `alte_pruefung_nur_bergwander`, `alte_bergwanderpruefung_ohne_winter`

namespace AustrianLawLean.TirBSFG.Verleihung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TirBSFG.Befugnis (Antrag Verleihung verleihung musterAntrag)

/-- § 21 Abs 1 und 2: Verleihung als Schluchtenführer (auf Antrag). Verweist auf § 4 Abs 2, 3, 4 Satz 2 und 3, 5 und 6, also auf
`Befugnis.verleihung` mit der Schluchtenführerprüfung als `pruefungAbgelegt`.

@key 10000261/p21@LTI40043244/abs1/satz1
@key 10000261/p21@LTI40043244/abs1/lita
@key 10000261/p21@LTI40043244/abs1/litb
@key 10000261/p21@LTI40043244/abs1/litc
@key 10000261/p21@LTI40043244/abs1/litd
@key 10000261/p21@LTI40043244/abs2/satz1-2 -/
def schluchtenfuehrer (a : Antrag) : Verleihung := verleihung a

/-- § 25b Abs 1 und 2: Verleihung als Sportkletterlehrer (auf Antrag), wie beim Schluchtenführer.

@key 10000261/p25b@LTI40043245/abs1/satz1
@key 10000261/p25b@LTI40043245/abs1/lita
@key 10000261/p25b@LTI40043245/abs1/litb
@key 10000261/p25b@LTI40043245/abs1/litc
@key 10000261/p25b@LTI40043245/abs1/litd
@key 10000261/p25b@LTI40043245/abs2/satz1-2 -/
def sportkletterlehrer (a : Antrag) : Verleihung := verleihung a

/-- Zusätzliche Angaben zum Bergwanderführer (§ 38 Abs 2 und 3). -/
structure BergwanderZusatz where
  /-- Die Prüfung in `pruefungAbgelegt` ist die nach § 18 des Tiroler Bergführergesetzes (§ 38 Abs 2). -/
  altePruefung : Bool
  /-- An einer Fortbildungsveranstaltung zu Winterwanderungen teilgenommen (§ 38 Abs 3). -/
  winterfortbildung : Bool

/-- § 16 Abs 1 und 2, § 38 Abs 3: Verleihung als Bergwanderführer. Ohne § 4 Abs 4: eine Fortbildung wegen älterer Prüfung wird nicht
verlangt. Mit alter Prüfung ohne Winterfortbildung ausgeschlossen.

@key 10000261/p16@LTI40043243/abs1/satz1
@key 10000261/p16@LTI40043243/abs1/lita
@key 10000261/p16@LTI40043243/abs1/litb
@key 10000261/p16@LTI40043243/abs1/litc
@key 10000261/p16@LTI40043243/abs1/litd
@key 10000261/p16@LTI40043243/abs2/satz1-2
@key 10000261/p38@LTI40053631/abs2
@key 10000261/p38@LTI40053631/abs3/satz1 -/
def bergwanderfuehrer (a : Antrag) (z : BergwanderZusatz) : Verleihung :=
  let ohneAbs4 := verleihung { a with fortbildung := some a.antragstag }
  if ohneAbs4 == .nichtGeregelt then .nichtGeregelt
  else if z.altePruefung && !z.winterfortbildung then .ausgeschlossen
  else ohneAbs4

/-! ## Muster und Sätze -/

/-- Muster: Antrag mit Prüfung aus 2015, ohne Fortbildungsbestätigung, alle Wertungen bejaht (Muster, nicht Voreinstellung). -/
def musterAltePruefung : Antrag :=
  { musterAntrag with
    pruefungAbgelegt := some ⟨2015, 6, 1⟩
    fortbildung := none
    haftpflichtAusreichend := Wertung.ja
    entscheidungsfaehig := Wertung.ja
    verlaesslichUndGeeignet := Wertung.ja }

/-- Dieselbe Person, dieselbe Prüfung von 2015: Als Bergwanderführer verleiht die Behörde, als Schluchtenführer oder
Sportkletterlehrer fehlt die Fortbildungsbestätigung. -/
theorem alte_pruefung_nur_bergwander :
    bergwanderfuehrer musterAltePruefung ⟨false, false⟩ = .ja ∧
    schluchtenfuehrer musterAltePruefung = .unvollstaendig ∧
    sportkletterlehrer musterAltePruefung = .unvollstaendig := by
  decide +kernel

/-- Mit einer Fortbildung innerhalb der letzten vier Jahre genügt sie auch dem Schluchtenführer. -/
theorem schlucht_mit_fortbildung :
    schluchtenfuehrer { musterAltePruefung with fortbildung := some ⟨2024, 1, 1⟩ } = .ja := by
  decide +kernel

/-- Wer die Bergwanderführerprüfung noch nach dem alten Bergführergesetz abgelegt hat, braucht die Winterfortbildung. -/
theorem alte_bergwanderpruefung_ohne_winter :
    bergwanderfuehrer { musterAltePruefung with pruefungAbgelegt := some ⟨1995, 6, 1⟩ } ⟨true, false⟩ = .ausgeschlossen ∧
    bergwanderfuehrer { musterAltePruefung with pruefungAbgelegt := some ⟨1995, 6, 1⟩ } ⟨true, true⟩ = .ja := by
  decide +kernel

/-- Ein Antrag vor dem 1. Jänner 2020 wird für keine der drei Befugnisse beantwortet. -/
theorem vor_2020 :
    bergwanderfuehrer { musterAltePruefung with antragstag := ⟨2019, 12, 31⟩ } ⟨false, false⟩ = .nichtGeregelt ∧
    schluchtenfuehrer { musterAltePruefung with antragstag := ⟨2019, 12, 31⟩ } = .nichtGeregelt ∧
    sportkletterlehrer { musterAltePruefung with antragstag := ⟨2019, 12, 31⟩ } = .nichtGeregelt := by
  decide +kernel

/-- § 16 Abs 1 lit a: Unter 18 ist die Verleihung ausgeschlossen. -/
theorem unter_achtzehn :
    bergwanderfuehrer { musterAltePruefung with geburtstag := ⟨2008, 6, 2⟩ } ⟨false, false⟩ = .ausgeschlossen ∧
    bergwanderfuehrer { musterAltePruefung with geburtstag := ⟨2008, 6, 1⟩ } ⟨false, false⟩ = .ja := by
  decide +kernel

end AustrianLawLean.TirBSFG.Verleihung
