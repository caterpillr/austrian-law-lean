import AustrianLawLean.JagdFischerei.Grundstueck

/-!
# Kärntner Jagdgesetz 2000: Eigenjagd und Ruhen der Jagd (§§ 5, 15)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 25. Dezember 2026. Kärntner Jagdgesetz 2000, Gesetzesnummer 20000013.
Dokumentnummern: § 5 (`LKT40004176`), § 15 (`LKT40020187`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 5 Abs 1:** „Ein Eigenjagdgebiet ist eine demselben Eigentümer gehörende, zusammenhängende, jagdlich nutzbare Grundfläche von mindestens
  115 ha.“
* **§ 15 Abs 1 (Auszug):** „[…] in Häusern und Gehöften samt den dazugehörigen, durch Umfriedung vollständig abgeschlossenen Höfen
  und Hausgärten, in unmittelbarer Nähe von nicht derart abgeschlossenen Gebäuden […] ruht die Jagd.“
* **§ 15 Abs 2 (Z 2, Auszug):** „das Ruhen der Jagd auf Grundstücken zu verfügen, die durch eine feste Umfriedung dauernd umschlossen sind;“
* **§ 15 Abs 3:** „Auf Grundflächen, die durch landesübliche Weidezäune verhagt sind, findet die Bestimmung des Abs. 2 keine Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (Norm „Krnt JagdG 2000 §15“): 3 Rechtssätze des VwGH, 1 Entscheidung des LVwG Kärnten (nicht ausgewertet).
* **VfGH 15. 10. 2016, G 7/2016** (VfSlg. 20.103, ECLI:AT:VFGH:2016:G7.2016): Die Regelung des Kärntner Jagdgesetzes, die eine
  Jagdfreistellung an die Umfriedung knüpft, wurde nicht als verfassungswidrig aufgehoben, auch nicht für Eigentümer, die die Jagd aus
  Überzeugung ablehnen. Keine eigene Rechtsfolge im Modell.
* **VwGH Ra 2018/03/0031** (28. 3. 2018, ECLI:AT:VWGH:2018:RA2018030031.L01): Der VfGH habe keine Veranlassung gesehen, die Rechtslage
  nach dem OÖ Jagdgesetz 1964 »im Hinblick auf das Anliegen der revisionswerbenden Parteien, eine "Jagdfreistellung" der in ihrem Eigentum
  stehenden Grundstücke zu erreichen, anders zu beurteilen«. Er verweist für Kärnten auf VfSlg. 20.103/2016. Keine eigene Rechtsfolge im Modell.

## Befunde

* **Antrag auch ohne Schalenwilddichte (`fest_genuegt`):** Anders als Niederösterreich verlangt Kärnten nur eine feste, dauernde Umfriedung.
* **Nah am Haus ruht die Jagd ohne Zaun (`ktn_nahe_gebaeude_ruht`):** Dafür braucht es weder Antrag noch Umfriedung.
* **Weidezaun nicht (`ktn_weidezaun_kein_antrag`):** Ein Weidezaun genügt für den Antrag nicht.

## Nicht modelliert

* Friedhöfe, öffentliche Anlagen, Verkehrswege, Sportplätze und Gehege; Ausnahmen, die die Behörde anordnet; die Folgen des Ruhens für Wild und Jagdberechtigte.
* § 5 Abs 2 (Grenzlage) und der Abzug von Gehegen nach § 8.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 und 15 Kärntner Jagdgesetz 2000: Eigenjagd ab 115 Hektar, Ruhen der Jagd auf Hausgärten und auf Antrag bei fester Umfriedung | `fest_genuegt`

namespace AustrianLawLean.KtnJG.Grund

open AustrianLawLean.JagdFischerei.Grundstueck

/-- § 5 Abs 1: Mindestfläche der Eigenjagd in Hektar (ohne Grenzlage nach Abs 2). -/
def mindestEigenjagdHa : Nat := 115

/-- § 15 Abs 1 bis 3. Haus samt umfriedetem Garten ruht von selbst; für fest, dauernd umschlossene Flächen verfügt die Behörde das Ruhen
    auf Antrag. Weidezäune zählen nicht. -/
def ruhen (g : Grundstueck) : Ruhen :=
  if g.hausgarten || g.naheGebaeude then .vonSelbst
  else if g.fest && !g.nurWeidezaun then .aufAntrag
  else .keines

theorem ktn_nahe_gebaeude_ruht (g : Grundstueck) (h : g.naheGebaeude = true) : ruhen g = .vonSelbst := by
  simp [ruhen, h]

theorem ktn_weidezaun_kein_antrag (g : Grundstueck) (hh : g.hausgarten = false) (hn : g.naheGebaeude = false)
    (hw : g.nurWeidezaun = true) : ruhen g = .keines := by
  simp [ruhen, hh, hn, hw]

theorem fest_genuegt : ruhen { leer with fest := true } = .aufAntrag := by decide

/-- § 5 Abs 1: die Eigenjagd ab 115 Hektar (ausgewiesen: entfaltet die Definition). -/
theorem ktn_eigenjagd_ab : mindestEigenjagdHa = 115 := rfl

end AustrianLawLean.KtnJG.Grund
