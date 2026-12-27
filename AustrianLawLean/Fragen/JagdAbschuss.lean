import AustrianLawLean.StmkJagdG.Abschuss
import AustrianLawLean.StmkJagdG.Verbote
import AustrianLawLean.TirJagdG.Abschuss
import AustrianLawLean.TirJagdG.Verbote

/-!
# Fragen: Abschussplan und verbotene Jagdarten in der Steiermark und in Tirol

Beispielfragen an die Module `Abschuss` und `Verbote` der Jagdgesetze der Steiermark und Tirols. Die Antworten gelten mit den im Dateikopf
der Module genannten Annahmen und nur ab den dort genannten Geltungstagen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JagdAbschuss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Steiermark -/

open StmkJagdG.Abschuss in
/-- **Frage:** Ihr steirischer Abschussplan nennt für das Jagdjahr 2026/27 fünf Rehböcke der Klasse II. Am Ende sind nur vier erlegt
    (angerechnetes Fallwild eingerechnet) und nichts an deren Stelle. Ist der Plan eingehalten?
    **Antwort:** Nein. Diese Zahl darf weder unter- noch überschritten werden (ohne besondere Genehmigung oder Anordnung). -/
theorem frage_stmk_rehbock_vier :
    erfuellt ⟨2026, 10, 1⟩ false .rehBockII 5 4 = some false := by decide +kernel

open StmkJagdG.Abschuss in
/-- **Frage:** Im steirischen Plan stehen drei Gamsböcke der Klasse I. Müssen Sie alle drei erlegen?
    **Antwort:** Nein. Gamswild der Klasse I ist ein Höchstabschuss: darunter ja, darüber nein. -/
theorem frage_stmk_gams_hoechst :
    erfuellt ⟨2026, 10, 1⟩ false .gamsKlasseI 3 0 = some true ∧ erfuellt ⟨2026, 10, 1⟩ false .gamsKlasseI 3 4 = some false := by
  decide +kernel

open StmkJagdG.Verbote in
/-- **Frage:** Dürfen Sie in der Steiermark mit einer Kugel, die auf 100 Meter 1 500 Joule bringt, auf ein Reh schießen?
    **Antwort:** Ja, was die Energie betrifft: für Rehwild genügen 1 000 Joule; für anderes Schalenwild wären 2 000 nötig. -/
theorem frage_stmk_energie :
    kugelVerboten ⟨2026, 9, 1⟩ .rehwild 1500 false = some nein ∧
    kugelVerboten ⟨2026, 9, 1⟩ .sonstigesSchalenwild 1500 false = some ja := by decide +kernel

open StmkJagdG.Verbote in
/-- **Frage:** Darf in der Steiermark nachts auf Schwarzwild geschossen werden, und mit einem elektronischen Zielgerät?
    **Antwort:** Ja. Das Nachtverbot gilt für Schwarzwild nicht. Auf landwirtschaftlichen Flächen zur Verhinderung von Wildschäden ist
    bei der Jagd ausschließlich auf Schwarzwild auch das Nachtzielgerät erlaubt, mit Schulungskurs und Zustimmung der oder des
    Jagdausübungsberechtigten. Lichtquellen bleiben verboten. -/
theorem frage_stmk_schwarzwild_nacht :
    nachtjagdVerboten ⟨2026, 11, 1⟩ .schwarzwild .nacht false = some nein ∧
    nachtzielgeraetErlaubt ⟨2026, 11, 1⟩ (some .schwarzwildLandwirtschaft) true true false = some true ∧
    nachtzielgeraetErlaubt ⟨2026, 11, 1⟩ (some .schwarzwildLandwirtschaft) true false false = some false := by decide +kernel

/-! ## Tirol -/

open TirJagdG.Abschuss in
/-- **Frage:** Sie haben in Tirol die Abschüsse beim weiblichen Rot- und Rehwild samt Kälbern und Kitzen in den letzten drei Jahren nicht erfüllt. Wird Ihr Tiroler Abschussplan
    deshalb abgelehnt?
    **Antwort:** Nein, wenn der Plan sonst alle Voraussetzungen erfüllt. (Die Kürzung nach § 37b Abs 1 betrifft die weiblichen Stücke sowie Kälber und Kitze.) Er wird genehmigt, die Freigabe der Trophäenträger kann aber
    gekürzt werden. -/
theorem frage_tir_nicht_erfuellt :
    entscheidung true ja true false false = .genehmigenMitKuerzung := by decide

open TirJagdG.Abschuss in
/-- **Frage:** Bis wann müssen Sie in Tirol den Abschussplan für das Jagdjahr 2026/27 abgeben?
    **Antwort:** Bis zum 7. April 2026 (ein Dienstag). Am 8. April ist es zu spät. -/
theorem frage_tir_vorlage :
    planRechtzeitig 2026 ⟨2026, 4, 7⟩ = some ja ∧ planRechtzeitig 2026 ⟨2026, 4, 8⟩ = some nein := by decide +kernel

open TirJagdG.Verbote in
/-- **Frage:** Sie legen in Tirol außerhalb einer Fütterungsanlage Mais für Wildschweine aus. Rehe könnten auch kommen. Ist das erlaubt?
    **Antwort:** Nein. Es reicht, dass auch anderes Schalenwild angelockt werden kann. Anderes gilt nur bei einer zulässigen Ankirrung
    nach § 40 Abs 5 oder auf Grund eines behördlichen Auftrags nach § 52 Tiroler Jagdgesetz. -/
theorem frage_tir_mais :
    ankirrungVerboten ⟨2026, 9, 1⟩ true false false false = some true := by decide +kernel

open TirJagdG.Verbote in
/-- **Frage:** Die Sonne geht in Tirol um 17 Uhr unter. Dürfen Sie um 18:15 Uhr noch auf einen Hasen schießen?
    **Antwort:** Ja, was die Nachtzeit betrifft: Sie beginnt erst 90 Minuten nach Sonnenuntergang, also nach 18:30 Uhr. -/
theorem frage_tir_hase_abends :
    tageszeit 420 1020 1095 = .tag ∧ nachtjagdVerboten ⟨2026, 11, 1⟩ .hase .tag false nein = some nein ∧
    nachtjagdVerboten ⟨2026, 11, 1⟩ .hase .nacht false nein = some ja := by decide +kernel

end AustrianLawLean.Fragen.JagdAbschuss
