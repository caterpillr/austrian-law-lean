import AustrianLawLean.AlVG.Altersteilzeit82Allaussagen

/-!
# Fragen: Übergangsbestimmungen zum Altersteilzeitgeld (§ 82 AlVG)

Beispielfragen an das Modul `AlVG.Altersteilzeit82Allaussagen`. Die Antworten gelten im Modell (siehe Dateikopf von `AlVG.Altersteilzeit82`;
Fassung vom 16. Dezember 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AltersteilzeitUebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AlVG.Inkrafttreten79 (d)
open AustrianLawLean.AlVG.Altersteilzeit82
open AustrianLawLean.AlVG.Altersteilzeit82Allaussagen

/-- **Frage:** Unsere Altersteilzeitvereinbarung wurde irgendwann zwischen dem 1. April und dem 31. Dezember 2003 wirksam. Ist das für die Übergangsregel in § 82 Abs 1 AlVG
(Altersteilzeitgeld trotz höherem Pensionsalter) gleichgültig, an welchem Tag genau?
**Antwort:** Ja. **Annahme:** Der Arbeitgeber hat Anspruch nach § 27 in der Fassung BGBl. I Nr. 92/2000, die Person kann wegen des höheren Mindestalters nicht mit dem Ende der Laufzeit in
Pension gehen und die übrigen Voraussetzungen sind erfüllt. Im Modell gilt Abs 1 dann für jeden gültigen Tag des Wirksamwerdens im Fenster (`abs1_fenster_alle_tage`), zum Beispiel
den 1. 4. 2003 und den 31. 12. 2003; der 31. 3. 2003 und der 1. 1. 2004 liegen außerhalb. -/
theorem frage_abs1_fenster :
    (∀ w : Datum, 1 ≤ w.monat → 1 ≤ w.tag → w.tag ≤ 31 → w.jahr = 2003 → 4 ≤ w.monat → abs1Anwendbar w true true true = some true) ∧
    abs1Anwendbar (d 2003 4 1) true true true = some true ∧ abs1Anwendbar (d 2003 12 31) true true true = some true ∧
    abs1Anwendbar (d 2003 3 31) true true true = none ∧ abs1Anwendbar (d 2004 1 1) true true true = none :=
  ⟨fun w hm ht0 ht hj hm4 => (abs1_fenster_alle_tage w hm ht0 ht).2 ⟨hj, hm4⟩, by decide, by decide, by decide, by decide⟩

/-- **Frage:** Mein Regelpensionsalter liegt höchstens fünf Jahre entfernt. Kann die Höchstdauer der Altersteilzeit bei einem späteren Beginn der Laufzeit länger sein als bei einem
früheren Beginn (§ 82 Abs 8 AlVG)?
**Antwort:** Nein. Im Modell wird die Höchstdauer mit späterem Laufzeitbeginn nie länger (`hoechstdauer_antiton`), und sie beträgt nie weniger als dreieinhalb und nie mehr als
viereinhalb Jahre (`hoechstdauer_schranken`): Beginn 2026 viereinhalb Jahre, 2027 vier, 2028 dreieinhalb. Für Laufzeiten ab 2029 lässt der Text die Dauer offen und das Modell trifft keine
Aussage (`some .offen`). -/
theorem frage_hoechstdauer_nie_laenger :
    (∀ (a b : Datum) (n m : Nat), Datum.le a b = true → hoechstdauerHalbjahre true a = some (.halbjahre n) →
      hoechstdauerHalbjahre true b = some (.halbjahre m) → m ≤ n) ∧
    hoechstdauerHalbjahre true (d 2026 6 15) = some (.halbjahre 9) ∧ hoechstdauerHalbjahre true (d 2027 6 15) = some (.halbjahre 8) ∧
    hoechstdauerHalbjahre true (d 2028 6 15) = some (.halbjahre 7) ∧ hoechstdauerHalbjahre true (d 2029 6 15) = some .offen :=
  ⟨fun a b n m hab ha hb => hoechstdauer_antiton a b hab n m ha hb, by decide, by decide, by decide, by decide⟩

/-- **Frage:** Bei einer Blockzeitvereinbarung beginnt die Laufzeit am 1. Dezember 2026, der Anspruch auf Altersteilzeitgeld aber erst im März 2027. Ist offen, ob für den
Lohnausgleich die Neufassung des § 27 gilt (§ 82 Abs 7 Satz 4 und 5 AlVG)?
**Antwort:** Nein. Im Modell ist dieser Fall nicht offen: Beginnt die Laufzeit nach dem 31. Oktober 2026, ist die Berechnung nach der Neufassung `ja`, und zwar für jeden Anspruchsbeginn
(`berechnung_blockzeit_ja`). Offen bleibt die Frage nur für Laufzeiten bis 31. Oktober 2026 mit späterem Anspruchsbeginn (Beispiel Laufzeit 1. 10. 2026, Anspruch 1. 11. 2026). Beginnt der Anspruch nicht vor der Laufzeit, liegt er nach Laufzeitbeginn ebenfalls nach dem 31. Oktober 2026; das Modell stützt
das `ja` auf den Laufzeitbeginn (Satz 4). -/
theorem frage_blockzeit_neufassung :
    (∀ l a a' : Datum, neuesRechtBlockzeit l = true → neueBerechnungBlockzeit l a = .ja ∧ neueBerechnungBlockzeit l a = neueBerechnungBlockzeit l a') ∧
    neueBerechnungBlockzeit (d 2026 12 1) (d 2027 3 1) = .ja ∧ neueBerechnungBlockzeit (d 2026 10 1) (d 2026 11 1) = .offen :=
  ⟨fun l a a' h => berechnung_blockzeit_ja l a a' h, by decide, by decide⟩

end AustrianLawLean.Fragen.AltersteilzeitUebergang
