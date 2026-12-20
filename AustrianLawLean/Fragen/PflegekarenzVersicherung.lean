import AustrianLawLean.AlVG.PflegekarenzversicherungAllaussagen

/-!
# Fragen: Versicherung bei Pflegekarenz

Beispielfragen an das Modul `AlVG/PflegekarenzversicherungAllaussagen.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PflegekarenzVersicherung

open AustrianLawLean.AlVG.Pflegekarenzversicherung
open AustrianLawLean.AlVG.PflegekarenzversicherungAllaussagen

/-- **Frage:** Ich bin in Pflegekarenz, bin aber nebenbei aus einem anderen Grund pflichtversichert. Sagt das Gesetz, welche Beitragsgrundlage dann gilt und
    ob der Bund die Beiträge trägt?
    **Antwort:** Nein, das Gesetz sagt dazu nichts. Die Beitragsgrundlagen (§ 29 Abs 2 AlVG) und die Kostentragung durch den Bund (Abs 4) sind
    nach dem Wortlaut an die Pflichtversicherung „nur auf Grund des Abs. 1“ geknüpft; besteht die Versicherung auch aus anderem Grund, ergibt das Modell für
    alle vier Ergebnisse „nicht geregelt“, nie „der Bund trägt nichts“ (`abs2_abs4_gleicher_bereich`). Annahme: Ob die andere Pflichtversicherung besteht, ist
    festgestellt. -/
theorem frage_anderer_grund :
    beitragsgrundlagen false 100000 40000 = none ∧ bundTraegt false 100000 7 = none := by decide

/-- **Frage:** Ich bin Beamter in Pflegekarenz nach § 14d AVRAG. Zählt die Zeit als ruhegenussfähige Dienstzeit?
    **Antwort:** Offen. § 30 Abs 1 Satz 2 AlVG nennt nur die §§ 14a bis 14c und 14e AVRAG; zu § 14d sagt der Text nichts, und das Modell macht daraus kein
    „Nein“ (`ruhegenussfaehig_nie_nein`, `ruhegenussfaehig_offen_gdw`). Für die anderen vier Karenzarten ist die Antwort Ja. -/
theorem frage_ruhegenuss_14d :
    ruhegenussfaehig .p14d = .offen ∧ ruhegenussfaehig .p14b = .ja := by decide

/-- **Frage:** Zahlt der Bund bei Pflegekarenz immer auf den Cent genau denselben Betrag, ob man die Beiträge für Kranken- und Pensionsversicherung einzeln
    oder zusammen rundet?
    **Antwort:** Nein, nicht immer. Das Gesetz nennt keine Rundung. Rundet man ab, kann die Summe der einzeln gerundeten Beiträge einen Cent unter dem
    gemeinsam gerundeten liegen, nie mehr als einen Cent (`abrunden_summe_untergrenze`, `abrunden_summe_obergrenze`). Beispiel: Grundlagen 1 000,50 Euro und
    400,50 Euro bei 7 %: einzeln 70,03 + 28,03 = 98,06 Euro, zusammen 98,07 Euro. Das ist eine Lesart (Annahme: ganze Prozent, Abrundung). -/
theorem frage_rundung :
    abrunden (beitrag 100050 7) + abrunden (beitrag 40050 7) = 9806 ∧ abrunden (beitrag (100050 + 40050) 7) = 9807 := by decide

end AustrianLawLean.Fragen.PflegekarenzVersicherung
