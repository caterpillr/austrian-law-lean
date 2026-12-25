import AustrianLawLean.TMSG.Bemessung
import AustrianLawLean.TMSG.Mittel
import AustrianLawLean.TMSG.Kuerzung
import AustrianLawLean.TMSG.Ersatz

/-!
# Fragen: Tiroler Mindestsicherung, Höhe, eigene Mittel, Kürzung und Ersatz

Beispielfragen an `TMSG.Bemessung`, `TMSG.Mittel`, `TMSG.Kuerzung` und `TMSG.Ersatz` (geltende Fassung; die meisten Bestimmungen seit 1. Juli 2026). Der
Ausgangsbetrag steht in einer Verordnung; ‚1 000 Euro‘ in den Beispielen ist ein angenommener Betrag. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MindestsicherungTirol

open AustrianLawLean.Grundlagen.Wertung.Wertung

open AustrianLawLean.TMSG.Bemessung in
/-- **Frage:** In unserer Wohngemeinschaft leben drei erwachsene Bezieher in einer Haushaltsgemeinschaft. Bekommt jeder
    70 Prozent des Ausgangsbetrags?
    **Antwort:** Nein. Die dritte Person zählt nur mit 45 Prozent, und die Summe (185 Prozent) wird auf 175 Prozent gekürzt
    und gleich verteilt (§§ 5a, 5e; Annahme: alle drei sind bezugsberechtigt). -/
theorem frage_drei_erwachsene :
    summeVolljaehrige 3 = 1850 ∧ summeGedeckelt 3 = 1750 := by
  decide

open AustrianLawLean.TMSG.Bemessung in
/-- **Frage:** Mein Sohn wird mitten im März 18. Zählt er im März noch als minderjährig?
    **Antwort:** Ja, für den ganzen März (§ 5a Abs 1 lit c letzter Satz). Bei einem Geburtstag am 1. März lässt das Gesetz die
    Antwort offen. -/
theorem frage_volljaehrig_im_maerz :
    minderjaehrigImMonat ⟨2009, 3, 15⟩ 2027 3 = ja ∧ minderjaehrigImMonat ⟨2009, 3, 1⟩ 2027 3 = offen := by
  decide

open AustrianLawLean.TMSG.Mittel in
/-- **Frage:** Ich habe während des Bezugs eine Arbeit angenommen. Zählt mein Lohn voll?
    **Antwort:** Nein. 35 Prozent des Nettoeinkommens, höchstens 35 Prozent des Ausgangsbetrags, bleiben für zwölf Monate
    frei (§ 15 Abs 3 lit b; Annahme: der Freibetrag war noch nie verbraucht; Ausgangsbetrag angenommen 1 000 Euro,
    Lohn 800 Euro netto). -/
theorem frage_freibetrag :
    freibetrag ⟨2027, 1, 1⟩ ⟨false, false, false, true⟩ ⟨0, none⟩ 80000 100000 = some 28000 := by
  decide +kernel

open AustrianLawLean.TMSG.Mittel in
/-- **Frage:** Muss ich meine Ersparnisse aufbrauchen, bevor ich Mindestsicherung bekomme?
    **Antwort:** Nein, soweit sie das Sechsfache des Ausgangsbetrags nicht übersteigen (§ 15 Abs 5 lit e; bei
    Zusatzleistungen das Zweifache). Was darüber liegt, ist einzusetzen. -/
theorem frage_ersparnisse :
    beweglichEinsetzen ⟨2027, 1, 1⟩ false true 600000 100000 0 false = some false ∧
    beweglichEinsetzen ⟨2027, 1, 1⟩ false true 600001 100000 0 false = some true := by
  decide +kernel

open AustrianLawLean.TMSG.Kuerzung in
/-- **Frage:** Ich war innerhalb eines Jahres seit der Gewährung 20 Tage bei meiner Familie im Ausland, ohne besonderen Grund. Ruht meine Mindestsicherung?
    **Antwort:** Ja. Ab dem 15. Tag ruht der Anspruch auf Grundleistungen (§ 19a Abs 1 und 2). Erloschen ist er nicht.
    Mit Erstreckung aus besonders berücksichtigungswürdigen Gründen wären bis zu sechs Wochen frei. -/
theorem frage_auslandsaufenthalt :
    ruht ⟨2027, 1, 1⟩ 20 none = some true ∧ erloschen ⟨2027, 1, 1⟩ 20 0 none 0 = some nein ∧
    ruht ⟨2027, 1, 1⟩ 20 (some 42) = some false := by
  decide +kernel

open AustrianLawLean.TMSG.Kuerzung in
/-- **Frage:** Die Behörde hat mir schon dreimal gekürzt. Kann beim vierten Mal alles wegfallen?
    **Antwort:** Ja, die vierte Kürzung ist die Einstellung der Leistungen (§ 19 Abs 1), ausgenommen die nach § 7. Von der
    Einstellung kann aus besonders berücksichtigungswürdigen Gründen abgesehen werden. -/
theorem frage_vierte_kuerzung :
    kuerzungProzent 3 = 75 ∧ kuerzungProzent 4 = 100 := by
  decide

open AustrianLawLean.TMSG.Ersatz in
/-- **Frage:** Ich habe 2027 Mindestsicherung bezogen. Kann das Land 2031 noch Kostenersatz verlangen?
    **Antwort:** Nein, wenn der Anspruch nicht grundbücherlich sichergestellt ist und die Verjährung weder gehemmt noch
    unterbrochen wurde: Er verjährt mit Ablauf des 31. Dezember 2030 (§ 25 Abs 1 und 2). -/
theorem frage_ersatz_nach_vier_jahren :
    verjaehrt false false 2027 ⟨2031, 1, 1⟩ = some ja := by
  decide +kernel

open AustrianLawLean.TMSG.Ersatz AustrianLawLean.TMSG.Kuerzung in
/-- **Frage:** Meine Tochter hat jetzt ein gutes Einkommen. Muss sie dem Land meine Mindestsicherung ersetzen?
    **Antwort:** Nein, das Land kann von ihr keinen Kostenersatz verlangen (§ 23 Abs 3 lit a). Aber Sie müssen Unterhalt von
    ihr verlangen, wenn das nicht offensichtlich aussichtslos oder unzumutbar ist (§ 17 Abs 1). Tun Sie das nicht in
    zumutbarer Weise, kann die Leistung gekürzt werden (§ 19 Abs 1 lit c). Unterhalt, den Sie bekommen, mindert die Leistung.
    Lebt sie bei Ihnen, kann ihr Einkommen mitzählen. -/
theorem frage_tochter :
    dritteErsatzpflicht ⟨2027, 1, 1⟩ true .kind false = some false ∧
    grundGreift .anspruecheNichtVerfolgt false false false = true ∧ kuerzungProzent 1 = 30 := by
  decide

open AustrianLawLean.TMSG.Bemessung in
/-- **Frage:** Ich lebe allein in Innsbruck und zahle 900 Euro Miete. Übernimmt die Mindestsicherung sie 2027 ganz?
    **Antwort:** Nein. Für Alleinlebende sind es in Innsbruck höchstens 825 Euro im Monat (Wohnbedarfsverordnung, seit
    1. Juli 2026). In Kufstein liegt die Grenze niedriger, 2026 waren es 777,41 Euro. -/
theorem frage_wohnen_innsbruck :
    wohnHoechstTirol ⟨2027, 1, 1⟩ .abs2 .innsbruckStadt 127048000 true = some 82500000 ∧
    wohnLeistung 90000000 0 82500000 = 82500000 ∧
    wohnHoechstTirol ⟨2026, 7, 1⟩ .abs2 .kufstein 122989000 true = some 77741000 := by
  decide +kernel

end AustrianLawLean.Fragen.MindestsicherungTirol
