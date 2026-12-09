import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.GehG.Gehaltsschema
import AustrianLawLean.VBG.Beendigung
import AustrianLawLean.PG1965.Ruhegenuss

/-!
# Fragen: Gehalt und Pension der Bundesbeamten

Beispielfragen an die Module von AP 133 (Gehaltsgesetz 1956, Vertragsbedienstetengesetz 1948, Pensionsgesetz 1965; Bundesbeamte und Vertragsbedienstete des Bundes im Allgemeinen Verwaltungsdienst, nicht Landes- und
Gemeindebedienstete, nicht Beamte, die nach 2004 aufgenommen oder nach 1975 geboren sind). Die Antworten gelten im Modell (siehe Dateikopf der Module); der Stand der Beträge ist der 9. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Beamtengehalt

/-! ## Gehalt: Vorrückung und Sonderzahlung -/

open GehG.Gehaltsschema in
/-- **Frage:** Ich bin Bundesbeamtin der Verwendungsgruppe A 2 und mein Besoldungsdienstalter hat am 17. März 2020 begonnen. Bin ich am 9. Dezember 2026 in der Gehaltsstufe 4 und beträgt mein Gehalt 2 853,60 Euro?
    **Antwort:** Ja, nach § 8 Abs 2 GehG rücke ich alle zwei Jahre mit dem Ersten des Monats vor, der auf die Vollendung der zwei Jahre folgt: am 1. April 2022, 2024 und 2026. Das sind drei Vorrückungen, also die Stufe 4, im Gehaltsansatz der Gruppe A 2
    (§ 28 GehG, Fassung seit 1. Juli 2026) 2 853,60 Euro; die nächste Vorrückung ist am 1. April 2028. Eine Dienstalterszulage gibt es erst nach der höchsten Stufe. -/
theorem frage_vorrueckung_stufe_4 :
    stufeAm ⟨2020, 3, 17⟩ ⟨2026, 12, 9⟩ (hoechsteStufe .a2) = 4 ∧ gehalt .a2 4 = some 285360 ∧ monatsbezug .a2 ⟨2020, 3, 17⟩ ⟨2026, 12, 9⟩ = some 285360 ∧
    vorrueckungstermin ⟨2020, 3, 17⟩ 4 = ⟨2028, 4, 1⟩ := by
  decide

open GehG.Bezuege in
/-- **Frage:** Mein Monatsbezug beträgt im Dezember 3 522,35 Euro, ich bin das ganze Vierteljahr im vollen Genuss des Monatsbezuges. Erhalte ich als Sonderzahlung für das vierte Quartal 1 761,18 Euro?
    **Antwort:** Ja, die Sonderzahlung beträgt 50 vH des Monatsbezuges (§ 3 Abs 3 GehG), also 1 761,175 Euro, kaufmännisch auf ganze Cent gerundet (§ 7 Abs 3 GehG) 1 761,18 Euro; bei 3 522,34 Euro wären es 1 761,17 Euro. -/
theorem frage_sonderzahlung :
    sonderzahlung 352235 92 92 = 176118 ∧ sonderzahlung 352234 92 92 = 176117 := by
  decide

/-! ## Vertragsbedienstete: Kündigung -/

open VBG.Beendigung in
/-- **Frage:** Ich bin seit acht Monaten Vertragsbedienstete des Bundes. Darf mich der Dienstgeber auch ohne Angabe eines Grundes kündigen, und wie lang ist die Frist?
    **Antwort:** Ja, die Pflicht, schriftlich und mit Angabe des Grundes zu kündigen, gilt erst für ein Dienstverhältnis, das ununterbrochen ein Jahr gedauert hat (§ 32 Abs 1 VBG); die Frist beträgt nach sechs Monaten zwei Wochen und endet mit dem
    Ablauf einer Woche (§ 33 VBG). Verboten bleibt die Kündigung wegen Telearbeit, Pflegefreistellung und dergleichen (Abs 7). Nach einem Jahr wäre eine Kündigung ohne Angabe des Grundes unzulässig. -/
theorem frage_kuendigung_acht_monate :
    dienstgeberKuendigung 8 false false false false = .zulaessig ∧ kuendigungsfrist 8 = .wochen 2 ∧
    dienstgeberKuendigung 14 true false true false = .formmangel ∧ dienstgeberKuendigung 8 false false false true = .verbotenerGrund := by
  decide

/-! ## Pension: Ruhegenuss und Abschläge -/

open PG1965.Ruhegenuss in
/-- **Frage:** Ich bin Bundesbeamter (am 1. März 1996 aufgenommen, am 15. Februar 1971 geboren) und gehe am 1. März 2036 nach 40 ruhegenussfähigen Dienstjahren, ohne Abschlag (mit Ablauf des Monats, in dem ich 65 werde), in den Ruhestand. Bekomme ich 80 % meiner Berechnungsgrundlage als Ruhegenuss?
    **Antwort:** Nein, 80 % sind nur die Bemessungsgrundlage (§ 5 Abs 1 PG); der Ruhegenuss ist davon das Prozentausmaß nach § 7 Abs 1 PG: 40 Jahre mal 2,2222 % sind 88,888 %, auf zwei Kommastellen gerundet 88,89 %. Das sind 71,11 % der Berechnungsgrundlage
    (bei 4 500,00 Euro 3 200,04 Euro). Das gilt für die Grundregel; die Übergangsvorschriften (§§ 90a, 92 bis 94 PG, Vergleichsberechnung) sind im Modell nicht abgebildet. Wer vor dem 1. Mai 1995 aufgenommen wurde und am 31. Dezember 2003 mindestens zehn Jahre Gesamtdienstzeit hatte,
    wird nicht nach § 7, sondern nach § 90 Abs 1 PG bemessen; deshalb ist hier ein Beamter gewählt, auf den § 90 nicht zutrifft. -/
theorem frage_ruhegenuss_40_jahre :
    altersvorsorge ⟨1996, 3, 1⟩ ⟨1971, 2, 15⟩ = .pg1965 ∧ kuerzungsmonate ⟨1971, 2, 15⟩ ⟨2036, 3, 1⟩ = 0 ∧ erhoehungsmonate ⟨1971, 2, 15⟩ ⟨2036, 3, 1⟩ = 0 ∧
    ausmass 40 0 = 8889 ∧ ruhegenuss 450000 8000 40 0 = 320004 := by
  decide

open PG1965.Ruhegenuss in
/-- **Frage:** Ich werde zwölf Monate vor dem Ablauf des Monats, in dem ich 65 werde, wegen Dienstunfähigkeit in den Ruhestand versetzt (kein Dienstunfall). Wird das Prozentausmaß der Bemessungsgrundlage um 3,36 Prozentpunkte gekürzt?
    **Antwort:** Ja, für jeden Monat zwischen der Wirksamkeit der Versetzung und dem Ablauf des Monats, in dem ich das 65. Lebensjahr vollende, sind 0,28 Prozentpunkte zu kürzen (§ 5 Abs 2 PG): 12 mal 0,28 sind 3,36, also 76,64 statt 80 % (Grundregel; das Übergangsrecht der §§ 90 ff PG ist im Modell nicht abgebildet).
    Wäre die Dienstunfähigkeit überwiegend Folge eines Dienstunfalls mit zuerkannter Versehrtenrente, gäbe es keine Kürzung (§ 5 Abs 4 PG); eine Untergrenze von 62 % gilt nach 65 Monaten (Abs 5). -/
theorem frage_abschlag_zwoelf_monate :
    bemessungsprozent 28 12 0 = 7664 ∧ bemessungsprozent 28 0 0 = 8000 ∧ bemessungsprozent 28 65 0 = 6200 := by
  decide

end AustrianLawLean.Fragen.Beamtengehalt
