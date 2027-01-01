import AustrianLawLean.GeoDIG.Gemeinsam

/-!
# Tirol: Beschränkung des Zugangs der Öffentlichkeit und Nutzung durch öffentliche Stellen

Keine Rechtsauskunft. Siehe README.

Gesetz: Tiroler Geodateninfrastrukturgesetz, Gesetzesnummer 20000437, Fassung in Kraft am 1. Jänner 2027 (RIS-Abruf am 31. Dezember 2026;
§ 8 und § 10 in der Fassung ab 1. Jänner 2020).

* § 8 Abs 1 bis 5: Beschränkung des Zugangs der Öffentlichkeit. Abs 1 (Suchdienste): öffentliche Sicherheit, Landesverteidigung,
  internationale Beziehungen. Abs 2 (andere Dienste, § 6 Abs 3 lit b bis e): auch Vertraulichkeit der Verfahren, laufende Gerichtsverfahren,
  Geschäftsgeheimnisse, geistiges Eigentum, personenbezogene Daten, Umweltschutz. Abs 5: bei Emissionen sind die Gründe lit b, d, f und g
  des Abs 2 unzulässig.
* § 10 Abs 2: Zugang und Nutzung durch inländische öffentliche Geodatenstellen ist ausgeschlossen, wenn die Gründe zutreffen.

Die Regel ist dieselbe wie in Oberösterreich; die Rechenregel steht in `GeoDIG.ooeTirolBeschraenkt`, die Gründe in `GeoDIG.Abs1Gruende`,
`GeoDIG.Abs2Gruende` und `GeoDIG.NutzungGruende`. Dieses Modul hält die Beispiele nach Tiroler Buchstaben fest.

## Geltungsbeginn

§ 8 und § 10 Abs 2 stehen in dieser Fassung seit 1. Jänner 2020 (die früheren Fassungen bis 31. 12. 2019
sind nicht gelesen). § 17 tritt mit Ablauf des Tages der Kundmachung in Kraft (Kundmachungstag nicht im Modell). `beschraenktAm` gibt vor dem
1. Jänner 2020 `offen`.

## Rechtsprechung

Keine Entscheidung gefunden: RIS-Suche nach dem Titel ‚Tiroler Geodateninfrastrukturgesetz‘ (Vwgh, Lvwg, Vfgh) am 31. Dezember 2026.

## Befunde

* Suchdienste sind nur aus den Gründen des Abs 1 beschränkbar, die Gründe des Abs 2 kommen für alle übrigen Dienste hinzu.
* Bei Emissionen fallen genau die Gründe lit b (Verfahren), d (Geschäftsgeheimnis), f (personenbezogene Daten) und g (Umweltschutz) weg.
  Tirol und Oberösterreich nehmen bei Emissionen also dieselben Gründe aus.

## Nicht modelliert

* § 3 Abs 11 (für § 8 und § 10 Abs 2 zählen bei Angelegenheiten der Landesgesetzgebung eigene Stellen als öffentliche Geodatenstellen): Voraussetzung,
  die das Modell nicht prüft.
* § 8 Abs 3 (Dienste des elektronischen Geschäftsverkehrs nach § 9 Abs 4): dieselben Gründe wie Abs 2.
* § 8 Abs 4 (enge Auslegung, Abwägung): Annahme des Moduls, dass jede Grund-Wertung `ja` das Ergebnis der Abwägung schon enthält.
* § 10 Abs 1 (‚sofern … erforderlich‘) und Abs 3 (keine praktischen Hindernisse): Voraussetzungen der Nutzung.
* § 10 Abs 4 und 5 (Entgelte, Lizenzen): siehe `TirGeoDIG.Entgelt`.
* § 11 (ausländische Stellen): nicht modelliert.
-/

namespace AustrianLawLean.TirGeoDIG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GeoDIG

/-- Beschränkung des Zugangs der Öffentlichkeit nach § 8 Tirol für einen Dienst (`e`: Emissionen betroffen, § 8 Abs 5). -/
abbrev beschraenkt : Dienst → Wertung → Abs1Gruende → Abs2Gruende → Wertung :=
  ooeTirolBeschraenkt

/-- Die Regel am Stichtag `stichtag`: vor dem 1. Jänner 2020 (Beginn der Fassung von § 8) `offen`.
    @key 20000437/p8@LTI40043283/abs1 @key 20000437/p8@LTI40043283/abs2 @key 20000437/p8@LTI40043283/abs5 -/
def beschraenktAm (stichtag : Datum) (d : Dienst) (e : Wertung) (a : Abs1Gruende) (b : Abs2Gruende) : Wertung :=
  amStichtag stichtag ⟨2020, 1, 1⟩ (beschraenkt d e a b)

/-- Nutzung durch eine inländische öffentliche Geodatenstelle (§ 10 Abs 2) ist ausgeschlossen.
    @key 20000437/p10@LTI40043284/abs2 -/
abbrev nutzungAusgeschlossen : NutzungGruende → Wertung :=
  NutzungGruende.ausgeschlossen

/-- Der Suchdienst folgt nur Abs 1; der Personenbezug (lit f) sperrt ihn nicht, auch wenn er bei den übrigen Diensten sperrt. -/
theorem tirolZugang_suche_nur_abs1 (e : Wertung) (a : Abs1Gruende) (b : Abs2Gruende) :
    beschraenkt .suche e a b = a.beschraenkt := rfl

/-- Bei Emissionen sperrt der Umweltschutz (lit g) nicht, wenn sonst nichts zutrifft. -/
theorem tirolZugang_emission_umwelt_frei (a : Abs1Gruende) (b : Abs2Gruende)
    (ha : a.sicherheit = nein ∧ a.landesverteidigung = nein ∧ a.internationaleBeziehungen = nein)
    (hg : b.gerichtsverfahren = nein) (hgeist : b.geistigesEigentum = nein) :
    beschraenkt .download ja a b = nein := by
  obtain ⟨h1, h2, h3⟩ := ha
  simp [beschraenkt, ooeTirolBeschraenkt, emissionsFilter, Abs1Gruende.beschraenkt, oder, h1, h2, h3, hg, hgeist]

/-- Beispiel (lit g, Umweltschutz, bei Emissionen): nicht beschränkt. -/
example : beschraenkt .download ja ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, nein, ja⟩ = nein := by decide

/-- Beispiel (lit e, Geistiges Eigentum, bei Emissionen): beschränkt. -/
example : beschraenkt .download ja ⟨nein, nein, nein⟩ ⟨nein, nein, nein, ja, nein, nein⟩ = ja := by decide

/-- Beispiel (lit c, laufendes Gerichtsverfahren, bei Emissionen): beschränkt. -/
example : beschraenkt .darstellung ja ⟨nein, nein, nein⟩ ⟨nein, ja, nein, nein, nein, nein⟩ = ja := by decide

/-- Beispiel (lit f, Personenbezug, bei Emissionen): nicht beschränkt; ohne Emissionen beschränkt. -/
example : beschraenkt .darstellung ja ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, ja, nein⟩ = nein := by decide
example : beschraenkt .darstellung nein ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, ja, nein⟩ = ja := by decide

/-- Beispiel: Nutzung durch eine Behörde, wenn die Nutzung die öffentliche Sicherheit gefährden würde: ausgeschlossen. -/
example : nutzungAusgeschlossen ⟨nein, ja, nein, nein, nein⟩ = ja := by decide
example : nutzungAusgeschlossen ⟨nein, nein, nein, nein, nein⟩ = nein := by decide

/-! Grenze der Fassung: am Vortag `offen`, am ersten Tag das Ergebnis der Regel. -/
example : beschraenktAm ⟨2019, 12, 31⟩ .suche nein ⟨ja, nein, nein⟩ ⟨nein, nein, nein, nein, nein, nein⟩ = offen := by decide +kernel
example : beschraenktAm ⟨2020, 1, 1⟩ .suche nein ⟨ja, nein, nein⟩ ⟨nein, nein, nein, nein, nein, nein⟩ = ja := by decide +kernel

end AustrianLawLean.TirGeoDIG
