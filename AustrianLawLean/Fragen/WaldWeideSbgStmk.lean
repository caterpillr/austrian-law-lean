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
    **Antwort:** Nein. Nach § 2 Abs 3 des Salzburger Einforstungsrechtegesetzes 2027 (ab 1. Jänner 2027) verjähren Einforstungsrechte
    durch Nichtausübung nicht. Ob eine nicht angemeldete Holzmenge eines Jahres verfallen ist, sagt dieser Satz nicht; darüber kann die
    Regulierungsurkunde bestimmen. -/
theorem frage_sbg_verjaehrung :
    AustrianLawLean.SbgSERG.Bestand.verjaehrungDurchNichtausuebung ⟨2027, 1, 1⟩ 30 = some .nein := by decide

/-- **Frage:** Ihr eingeforsteter Stall in Salzburg ist abgebrannt. Sie haben ihn wieder aufgebaut, bevor Sie den Schaden gemeldet haben.
Bekommen Sie noch Holz dafür?
    **Antwort:** Nein. Ist die Baulichkeit vor der Meldung wiederhergestellt worden, erlischt der Anspruch für diesen Fall (§ 49 Abs 9
    Salzburger Einforstungsrechtegesetz 2027, ab 1. Jänner 2027). Melden Sie einen Brand binnen eines Monats ab Kenntnis. -/
theorem frage_sbg_elementar :
    AustrianLawLean.SbgSERG.Verfahren.elementarAnspruch ⟨2027, 10, 1⟩ 2027 true ⟨2027, 9, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Die verpflichtete Seite will Ihr Holzrecht in Salzburg in Geld ablösen. Der Wald deckt die Bezüge, Sie brauchen das Recht
weiter und haben nichts vereinbart. Geht das?
    **Antwort:** Nein. Ab 1. Jänner 2027 ist eine Ablösung in Geld nur zulässig, wenn der Grund die Bezüge dauernd nicht decken kann, das
    Recht dauernd entbehrlich ist oder Sie es vereinbaren (§ 34 Salzburger Einforstungsrechtegesetz 2027). Bis 31. Dezember 2026 gilt
    das bisherige Gesetz, das statt der Vereinbarung den dauernden Ersatz als Grund nennt. -/
theorem frage_sbg_geldabloesung :
    AustrianLawLean.SbgSERG.Abloesung.geldAbloesung ⟨2027, 1, 1⟩ .nein
        (AustrianLawLean.SbgSERG.Abloesung.grundEins .nein .nein .nein .nein)
        
        .nein .nein = some .nein := by decide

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
