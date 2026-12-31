import AustrianLawLean.StmkEinfG.Ablosung
import AustrianLawLean.Einforstung.Gemeinsam
import AustrianLawLean.SbgSERG.Aenderungen

/-!
# Fragen: Wald- und Weidenutzungsrechte in Salzburg und in der Steiermark

Beispielfragen zum Modul `StmkEinfG/Ablosung.lean` (Steiermärkisches Einforstungs-Landesgesetz 1983) und zu den Modulen unter `SbgSERG`
(Salzburger Einforstungsrechtegesetz 2027, LGBl Nr 144/2026, ab 1. Jänner 2027; bis 31. Dezember 2026 gilt in Salzburg das bisherige
Gesetz, siehe `SbgSERG.Aenderungen`). Die Antworten gelten nur für die modellierten Sätze (siehe Dateikopf der Module) und für die
Fassungen ab den dort genannten Tagen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaldWeideSbgStmk

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StmkEinfG.Ablosung (preisAntragStmk gegenleistungKapitalOhneEntwertungStmk dachholzVorausbezug)

/-! ## Salzburg (ab 1. Jänner 2027) -/

/-- **Frage:** Sie haben in Salzburg ein Holzbezugsrecht und es seit 30 Jahren nicht genutzt. Ist es deshalb verjährt?
    **Antwort:** Nein, Ihr Recht verjährt durch Nichtnutzung nicht (§ 2 Abs 3 Salzburger Einforstungsrechtegesetz 2027, ab 1. Jänner 2027;
    das galt schon bisher). Ob eine nicht angemeldete Holzmenge eines Jahres verfallen ist, ist damit nicht entschieden: Das kann in Ihrer
    Regulierungsurkunde stehen. Sehen Sie dort nach, bevor Sie Holz nachfordern. -/
theorem frage_sbg_verjaehrung :
    AustrianLawLean.SbgSERG.Bestand.verjaehrungDurchNichtausuebung ⟨2027, 1, 1⟩ 30 = some .nein := by decide

/-- **Frage:** Ihr Stall mit Holzbezugsrecht in Salzburg ist 2027 abgebrannt. Sie haben ihn wieder aufgebaut, bevor Sie den Schaden gemeldet
haben. Bekommen Sie noch Holz dafür?
    **Antwort:** Nein. War der Stall vor der Meldung wiederhergestellt, erlischt Ihr Anspruch für diesen Brand (§ 49 Abs 9 Salzburger
    Einforstungsrechtegesetz 2027). Melden Sie künftig einen Schaden binnen eines Monats ab Kenntnis beim Waldeigentümer und bauen Sie erst
    danach wieder auf. -/
theorem frage_sbg_elementar :
    AustrianLawLean.SbgSERG.Verfahren.elementarAnspruch ⟨2027, 10, 1⟩ 2027 true ⟨2027, 9, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Der Waldeigentümer will Ihr Holzrecht in Salzburg in Geld ablösen. Der Wald deckt die Bezüge, Sie brauchen das Holz weiter und
haben nichts vereinbart. Geht das?
    **Antwort:** Nach § 34 Salzburger Einforstungsrechtegesetz 2027 nein, solange der Wald Ihre Bezüge decken kann, Sie das Recht brauchen und
    nichts vereinbart ist. Anderes gilt, wenn ein Haus mit Holzbezugsrecht verfallen oder aufgelassen ist und die Frist abgelaufen ist (dann
    Geld auf Antrag, § 7 Abs 4 und 5), und bei Gewerbeholz entscheidet die Behörde nach Ermessen (§ 38). Geben Sie keine Zustimmung, ohne sich
    beraten zu lassen. -/
theorem frage_sbg_geldabloesung :
    AustrianLawLean.SbgSERG.Abloesung.geldAbloesung ⟨2027, 1, 1⟩ .nein
        (AustrianLawLean.SbgSERG.Abloesung.grundEins .nein .nein .nein .nein) .nein .nein = some .nein := by decide

/-! ## Steiermark -/

/-- **Frage:** Sie sind Berechtigter in der Steiermark. Der Preis Ihres Holzbezugs wurde vor vier Jahren festgesetzt, die Wertänderung seither
beträgt 10 Prozent. Dürfen Sie einen Antrag auf Änderung stellen?
    **Antwort:** Nein. Nach § 16 Satz 3 des Steiermärkischen Einforstungs-Landesgesetzes 1983 kann ein solcher Antrag, wenn die
    Wertänderung nicht mehr als 15 Prozent beträgt, nur nach zehn Jahren gestellt werden. Hier sind es vier Jahre. -/
theorem frage_stmk_preis :
    preisAntragStmk ⟨2024, 1, 1⟩ 100 48 = some .nein := by decide

/-- **Frage:** In der Steiermark sind in den Urkunden fünf Kreuzer im Jahr als Gegenleistung festgelegt. Ergibt das bei vier Prozent ein
Kapital von 250 Cent?
    **Antwort:** Das ist offen. In der Steiermark gilt ein Kreuzer als zwei Cent (in Salzburg ab 1. 1. 2027 nach einem eigenen neuen Gesetz, LGBl Nr 144/2026, als 16 Cent), ohne weiteres ergäben sich 250 Cent; bei der Ablösung ist aber die
    Geldentwertung seit 1914 zu berücksichtigen, und wie, sagt das Gesetz dort nicht (§§ 22 Abs 2 und 37 Steiermärkisches
    Einforstungs-Landesgesetz 1983). -/
theorem frage_stmk_gegenleistung :
    gegenleistungKapitalOhneEntwertungStmk ⟨2024, 1, 1⟩ 5 40 = some 250 := by decide

/-- **Frage:** Ihr Haus in der Steiermark hat ein feuersicheres Dach. Sie möchten 25 Jahre Dachholz im Voraus. Ist das möglich?
    **Antwort:** Nein, nicht nach § 11 Abs 1 Satz 1 des Steiermärkischen Einforstungs-Landesgesetzes 1983: die Agrarbehörde kann einen
    Vorausbezug an Dachholz nur bis zu 20 Jahren bewilligen. Ein Vorausbezug nach der Urkunde (§ 11 Abs 2) ist davon zu unterscheiden. -/
theorem frage_stmk_dachholz :
    dachholzVorausbezug ⟨2024, 1, 1⟩ .ja 300 = some .nein := by decide

end AustrianLawLean.Fragen.WaldWeideSbgStmk
