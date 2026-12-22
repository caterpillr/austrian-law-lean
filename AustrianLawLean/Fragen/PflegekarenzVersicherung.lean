import AustrianLawLean.AlVG.PflegekarenzversicherungAllaussagen

/-!
# Fragen: Versicherung bei Pflegekarenz

Beispielfragen an das Modul `AlVG/PflegekarenzversicherungAllaussagen.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PflegekarenzVersicherung

open AustrianLawLean.AlVG.Pflegekarenzversicherung
open AustrianLawLean.AlVG.PflegekarenzversicherungAllaussagen

/-- **Frage:** Ich bin in Pflegekarenz und aus einem anderen Grund pflichtversichert. Gilt dann die Beitragsgrundlage nach § 29 Abs 2 AlVG, und trägt der Bund die Beiträge?
    **Antwort:** Offen. § 29 Abs 2 Satz 1 und Abs 4 AlVG regeln den Fall nicht: Die Beitragsgrundlagen sind an die Pflichtversicherung „nur auf Grund des Abs. 1“ geknüpft.
    Das Modell gibt für die Beitragsgrundlagen und den vom Bund getragenen Beitrag „nicht geregelt“, nie „der Bund trägt nichts“ (`abs2_abs4_gleicher_bereich`; für Abs 4 ist das eine
    Lesart, die die Bedingung aus Satz 1 mitliest). Welche Beiträge die andere Pflichtversicherung auslöst, bestimmen andere Vorschriften. Annahme: Die andere Pflichtversicherung
    besteht neben dem Abs 1 und ist festgestellt. -/
theorem frage_anderer_grund :
    beitragsgrundlagen false 100000 40000 = none ∧ bundTraegt false 100000 7 = none := by decide

/-- **Frage:** Ich bin Dienstnehmer in Pflegeteilzeit nach § 14d AVRAG, mein Dienstverhältnis unterliegt nicht der Pensionsversicherung. Gilt die Zeit als ruhegenussfähige Dienstzeit?
    **Antwort:** Offen. § 30 Abs 1 Satz 2 AlVG nennt für die Herabsetzung der Normalarbeitszeit nur die §§ 14a bis 14c und 14e AVRAG, nicht § 14d; zu § 14d sagt der Text nichts,
    und das Modell macht daraus kein „Nein“ (`ruhegenussfaehig_nie_nein`, `ruhegenussfaehig_offen_gdw`). Für die anderen vier Karenzarten ist die Antwort im Modell Ja, wenn es um eine Herabsetzung oder Freistellung geht (nicht nur um die Lage der Arbeitszeit), unter der Annahme,
    dass die Voraussetzung des Satzes 1 (Dienstverhältnis ohne Pensionsversicherung) erfüllt ist, die das Modell hier nicht prüft. -/
theorem frage_ruhegenuss_14d :
    ruhegenussfaehig .p14d = .offen ∧ ruhegenussfaehig .p14b = .ja := by decide

/-- **Frage:** Zahlt der Bund bei Pflegekarenz immer auf den Cent genau denselben Betrag, ob man die Beiträge für Kranken- und Pensionsversicherung einzeln
    oder zusammen rundet?
    **Antwort:** Nein, nicht immer. §§ 29 und 30 AlVG nennen keine Rundung. Rundet man ab, kann die Summe der einzeln gerundeten Beiträge einen Cent unter dem
    gemeinsam gerundeten liegen, nie mehr als einen Cent (`abrunden_summe_untergrenze`, `abrunden_summe_obergrenze`). Beispiel: Krankenversicherungsgrundlage 1 000,50 Euro bei 7 %,
    Pensionsversicherungsgrundlage 400,50 Euro bei 23 %: einzeln 70,03 + 92,11 = 162,14 Euro, zusammen 162,15 Euro. Das ist eine Lesart (Annahme: ganze Prozent, Abrundung). -/
theorem frage_rundung :
    abrunden (beitrag 100050 7) + abrunden (beitrag 40050 23) = 16214 ∧ abrunden (1621500, 100) = 16215 := by decide

end AustrianLawLean.Fragen.PflegekarenzVersicherung
