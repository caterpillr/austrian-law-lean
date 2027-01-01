import AustrianLawLean.GeoDIG.Gemeinsam

/-!
# Oberösterreich: Beschränkung des Zugangs der Öffentlichkeit und Nutzung durch öffentliche Stellen

Keine Rechtsauskunft. Siehe README.

Gesetz: Oö. Geodateninfrastrukturgesetz, Gesetzesnummer 20000623, Fassung in Kraft am 1. Jänner 2027 (RIS-Abruf am 31. Dezember 2026;
§ 2 Abs 5 in der Fassung LGBl. Nr. 64/2025; § 15 Abs 5 in der Fassung LGBl. Nr. 90/2013).

* § 8 Abs 1 bis 5: Beschränkung des Zugangs der Öffentlichkeit; die Gründe stehen in `GeoDIG.Abs1Gruende` und `GeoDIG.Abs2Gruende`,
  die Sperre bei Emissionen (Abs 5) und die Verknüpfung in `GeoDIG.ooeTirolBeschraenkt`.
* § 10 Abs 2: Zugang und Nutzung durch inländische öffentliche Geodatenstellen ist ausgeschlossen, wenn die Gründe zutreffen.

Die Regel ist dieselbe wie in Tirol (Modul `TirGeoDIG.Zugang`); sie steht einmal in `GeoDIG.Gemeinsam`.

## Geltungsbeginn

Die Bestimmungen § 8 und § 10 Abs 2 stehen in dieser Fassung seit 18. Dezember 2010 (RIS-Fassungsliste: keine frühere Fassung); § 20 tritt
mit Ablauf des Tages der Kundmachung in Kraft (Kundmachungstag nicht im Modell). `beschraenktAm` gibt vor dem 18. Dezember 2010 `offen`.

## Rechtsprechung

Keine Entscheidung gefunden: RIS-Suche nach dem Titel ‚Oö. Geodateninfrastrukturgesetz‘ (Vwgh, Lvwg, Vfgh) am 31. Dezember 2026.

## Befunde

* Suchdienste sind nur aus den Gründen des Abs 1 beschränkbar. Für alle anderen Dienste kommen die Gründe des Abs 2 dazu; bei Emissionen
  sperrt Abs 5 die Gründe Z 2, 4, 6 und 7 (Vertraulichkeit der Verfahren, Geschäftsgeheimnis, personenbezogene Daten, Umweltschutz).
* Bei Emissionsdaten gelten der Personenbezug (Z 6) und der Umweltschutz (Z 7) nicht als Grund für eine Beschränkung.
* Der Wortlaut verlangt, dass der Zugang nachteilige Auswirkungen „hätte“. Ob das der Fall ist, ist eine Wertung und kommt als Eingabe ins Modell.

## Nicht modelliert

* § 8 Abs 3 (Dienste des elektronischen Geschäftsverkehrs nach § 9 Abs 4): dieselben Gründe wie Abs 2, nicht gesondert modelliert;
  als Darstellungsdienst zu lesen.
* § 8 Abs 4 (enge Auslegung und Abwägung im Einzelfall): Annahme des Moduls, dass jede Grund-Wertung `ja` das Ergebnis der Abwägung schon enthält.
* § 10 Abs 1 (‚sofern … erforderlich ist‘) und Abs 3 (keine praktischen Hindernisse): Voraussetzungen der Nutzung, nicht als Ergebnis gerechnet.
* § 10 Abs 4 und 5 (Lizenzen und Entgelte): siehe `OoeGeoDIG.Entgelt`.
* § 11 (Nutzung durch ausländische Stellen, einschließlich der Entgeltfreiheit für EU-Berichtspflichten in Abs 2): nicht modelliert.
-/

namespace AustrianLawLean.OoeGeoDIG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GeoDIG

/-- Beschränkung des Zugangs der Öffentlichkeit nach § 8 Oö für einen Dienst (`e`: Emissionen betroffen, § 8 Abs 5). -/
abbrev beschraenkt : Dienst → Wertung → Abs1Gruende → Abs2Gruende → Wertung :=
  ooeTirolBeschraenkt

/-- Die Regel am Stichtag `stichtag`: vor dem 18. Dezember 2010 (Beginn der Fassung) `offen`.
    @key 20000623/p8@LOO40010833/abs1 @key 20000623/p8@LOO40010833/abs2 @key 20000623/p8@LOO40010833/abs5 -/
def beschraenktAm (stichtag : Datum) (d : Dienst) (e : Wertung) (a : Abs1Gruende) (b : Abs2Gruende) : Wertung :=
  amStichtag stichtag ⟨2010, 12, 18⟩ (beschraenkt d e a b)

/-- Die Nutzung durch eine inländische öffentliche Geodatenstelle (§ 10 Abs 2) ist ausgeschlossen (`nutzungAusgeschlossen`).
    @key 20000623/p10@LOO40010835/abs2 -/
abbrev nutzungAusgeschlossen : NutzungGruende → Wertung :=
  NutzungGruende.ausgeschlossen

/-- Vor dem Beginn der Fassung ist die Antwort `offen`, auch wenn die Regel sonst sperrt. -/
theorem oeZugang_vor_fassung_offen (stichtag : Datum) (a : Abs1Gruende) (b : Abs2Gruende)
    (h : Datum.lt stichtag ⟨2010, 12, 18⟩ = true) :
    beschraenktAm stichtag .darstellung ja a b = offen := by
  simp [beschraenktAm, amStichtag, h]

/-- Ein Suchdienst wird nur aus den Gründen des Abs 1 beschränkt: Gründe des Abs 2 gelten für ihn nicht. -/
theorem oeZugang_suche_nur_abs1 (e : Wertung) (a : Abs1Gruende) (b : Abs2Gruende) :
    beschraenkt .suche e a b = a.beschraenkt := rfl

/-- Bei Emissionen sperren die Gründe Z 2, 4, 6 und 7 nicht: Sind Gerichtsverfahren und geistiges Eigentum `nein`, die übrigen Abs 2-Gründe beliebig,
und die Abs 1-Gründe `nein`, ist der Zugang nicht beschränkt, auch wenn Verfahren, Geschäftsgeheimnis, Personenbezug und Umwelt zutreffen. -/
theorem oeZugang_emission_sperrt_nicht (a : Abs1Gruende) (b : Abs2Gruende)
    (ha : a.sicherheit = nein ∧ a.landesverteidigung = nein ∧ a.internationaleBeziehungen = nein)
    (hg : b.gerichtsverfahren = nein) (hgeist : b.geistigesEigentum = nein) :
    beschraenkt .darstellung ja a b = nein := by
  obtain ⟨h1, h2, h3⟩ := ha
  simp [beschraenkt, ooeTirolBeschraenkt, emissionsFilter, Abs1Gruende.beschraenkt, oder, h1, h2, h3, hg, hgeist]

/-- Beispiel: Betreffen die Daten Emissionen und ist nur der Umweltschutz (Z 7) einschlägig, ist der Zugang nicht beschränkt. -/
example : beschraenkt .darstellung ja ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, nein, ja⟩ = nein := by decide

/-- Beispiel: Ohne Emission sperrt derselbe Umweltschutz-Grund. -/
example : beschraenkt .darstellung nein ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, nein, ja⟩ = ja := by decide

/-- Beispiel: Ein Geistiges Eigentum (Z 5) sperrt auch bei Emissionen. -/
example : beschraenkt .download ja ⟨nein, nein, nein⟩ ⟨nein, nein, nein, ja, nein, nein⟩ = ja := by decide

/-- Beispiel: Der Personenbezug (Z 6) sperrt bei Emissionen nicht, ist aber ohne Emission ein Grund; mit unentschiedener Emission bleibt es offen. -/
example : beschraenkt .darstellung ja ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, ja, nein⟩ = nein := by decide
example : beschraenkt .darstellung offen ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, ja, nein⟩ = offen := by decide

/-- Beispiel: Ein Suchdienst wird durch die öffentliche Sicherheit beschränkt, nicht durch den Umweltschutz. -/
example : beschraenkt .suche nein ⟨ja, nein, nein⟩ ⟨nein, nein, nein, nein, nein, nein⟩ = ja := by decide
example : beschraenkt .suche nein ⟨nein, nein, nein⟩ ⟨nein, nein, nein, nein, nein, ja⟩ = nein := by decide

/-- Beispiel: Nutzung durch eine Behörde, wenn ein laufendes Gerichtsverfahren gefährdet würde, ist ausgeschlossen. -/
example : nutzungAusgeschlossen ⟨ja, nein, nein, nein, nein⟩ = ja := by decide
example : nutzungAusgeschlossen ⟨nein, nein, nein, nein, nein⟩ = nein := by decide

/-! Grenze der Fassung: am Vortag `offen`, am ersten Tag das Ergebnis der Regel. -/
example : beschraenktAm ⟨2010, 12, 17⟩ .suche nein ⟨ja, nein, nein⟩ ⟨nein, nein, nein, nein, nein, nein⟩ = offen := by decide +kernel
example : beschraenktAm ⟨2010, 12, 18⟩ .suche nein ⟨ja, nein, nein⟩ ⟨nein, nein, nein, nein, nein, nein⟩ = ja := by decide +kernel

end AustrianLawLean.OoeGeoDIG
