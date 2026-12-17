import AustrianLawLean.BKUVG.HinterbliebenenrenteAllaussagen

/-!
# Fragen: Hinterbliebenenrenten der Beamten-Unfallversicherung (B-KUVG)

Beispielfragen an `AustrianLawLean.BKUVG.HinterbliebenenrenteAllaussagen` (§§ 112, 115, 116 B-KUVG, Stand 9. Dezember 2026).
Die Antworten gelten im Modell: Die Einzelrenten werden auf Cent abgerundet (Lesart), eine Versehrtenrente als zweite Grenze liegt nicht vor.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Hinterbliebenenrenten

open AustrianLawLean.BKUVG.Hinterbliebenenrente
open AustrianLawLean.BKUVG.HinterbliebenenrenteAllaussagen

/-- **Frage:** Mein Mann ist an den Folgen eines Dienstunfalls gestorben. Ich habe drei Kinder des Verstorbenen, die den zweiten Elternteil nicht verloren haben, und bin unter 60 Jahre alt und voll erwerbsfähig.
    Wird meine Witwenrente wegen des Höchstausmaßes von 80 v. H. der Bemessungsgrundlage gekürzt?
    **Antwort:** Nein (im Modell, ohne Versehrtenrente als zweite Grenze und mit der Grundrente von 20 v. H.): Witwe und drei einfach verwaiste Kinder bekommen je 20 v. H., zusammen 80 v. H., das ist höchstens das Höchstausmaß
    (§ 116 B-KUVG; wegen der Abrundung kann es knapp darunter liegen). Das gilt für jede Bemessungsgrundlage (`witwe_drei_einfache_nie_gekuerzt`). Mit einem vierten Kind ginge es über das Höchstausmaß (ab 20 Cent, `witwe_vier_einfache_gekuerzt`), ebenso bei erhöhter Witwenrente (40 v. H.; `beispiel_erhoeht_drei_einfache`). Eltern- und Geschwisterrenten (§§ 113, 114) zählen nach § 116 mit, sind aber nicht modelliert. -/
theorem frage_witwe_drei_kinder (bgl : Nat) :
    (witweUndDreiEinfache bgl).sum ≤ hoechstausmass bgl none :=
  (witwe_drei_einfache_nie_gekuerzt bgl).1

/-- **Frage:** Ich bin Witwe über 60 (erhöhte Rente, 40 v. H.) und habe zwei doppelt verwaiste Kinder, deren Eltern beide gestorben sind, die Bemessungsgrundlage beträgt 3 000 Euro. Bekommen wir alle zusammen 3 000 Euro?
    **Antwort:** Nein, zusammen höchstens 2 400 Euro (80 v. H.). Die Renten von 1 200, 900 und 900 Euro werden im Verhältnis gekürzt auf 960, 720 und 720 Euro (§ 116 B-KUVG;
    Lesart: Abrundung auf Cent). Dass die gekürzten Renten zusammen nie über dem Höchstausmaß liegen, gilt für beliebig viele Renten (`kuerzung_summe_hoechstens`);
    wegen der Abrundung können sie bei `n` Renten bis zu `n - 1` Cent darunter bleiben (`kuerzung_verlust_hoechstens`). Ob ein Kind doppelt verwaist ist, ist Eingabe des Modells (§ 115 Abs 2 B-KUVG). -/
theorem frage_witwe_zwei_doppelte :
    ([120000, 90000, 90000].map (gekuerzt 240000 300000)) = [96000, 72000, 72000] :=
  beispiel_zwei_doppelte.2.1

end AustrianLawLean.Fragen.Hinterbliebenenrenten
