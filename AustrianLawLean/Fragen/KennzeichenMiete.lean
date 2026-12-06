import AustrianLawLean.KFG.Kennzeichen
import AustrianLawLean.KFG.Mietfahrzeug
import AustrianLawLean.KFG.Strafrahmen
import AustrianLawLean.BStMG.Mautschuldner

/-!
# Fragen: Kennzeichen, Mietfahrzeuge und Maut beim Zulassungsbesitzer

Beispielfragen an die Module von AP 97. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KennzeichenMiete

open AustrianLawLean.KFG AustrianLawLean.AVG.Fristen in
/-- **Frage:** Ich vermiete Autos ohne Lenker. Die Behörde fragt mich, wer gefahren ist. Genügt es zu
    schreiben, an wen ich vermietet habe?
    **Antwort:** Ja, wenn ohne Lenker vermietet wurde: Die Nennung des Mieters genügt, daraus ist zu schließen,
    dass ohne Lenker vermietet wurde (VwGH 90/03/0164); der Mieter wird auskunftspflichtig (§ 103a Abs 1 Z 3
    KFG). Nur wenn du ausdrücklich offenlässt, ob mit oder ohne Lenker, verletzt du die Auskunftspflicht. -/
theorem frage_nur_mieter_nennen :
    Mietfahrzeug.folge { ohneLenker := true } true .nenntMieterLaesstOffen = .pflichtVerletzt ∧
    Mietfahrzeug.folge { ohneLenker := true } true .nenntNurMieter = .mieterAuskunftspflichtig := by
  decide

open AustrianLawLean.BStMG AustrianLawLean.AVG.Fristen in
/-- **Frage:** Mein Mieter ist ohne Vignette gefahren und ich habe die Aufforderung zur Ersatzmaut
    bekommen. Ich zahle rechtzeitig. Ist der Mieter dann auch straflos?
    **Antwort:** Ja, im Modell: Lenker und Zulassungsbesitzer sind Mautschuldner; entspricht einer von
    ihnen der Aufforderung in der Frist, ist die Tat straflos (§ 20 Abs 5 BStMG). Ein Dritter
    bewirkt das nicht. Das ist eine Anwendung des Wortlauts, Rechtsprechung dazu fehlt. -/
theorem frage_zahlung_durch_zulassungsbesitzer :
    Mautschuldner.straflosDurchZahlung .zulassungsbesitzer
      { entrichtet := false,
        aufforderung := some (.schriftlichAnZulassungsbesitzer, tagNr 2026 12 1),
        zahlung := some (tagNr 2026 12 22) } (tagNr 2026 12 22) = true := by
  decide

open AustrianLawLean.KFG AustrianLawLean.AVG.Fristen in
/-- **Frage:** Mein Wunschkennzeichen wurde am 15. Jänner 2012 zugewiesen. Wann endet das Recht und was
    kostet die Verlängerung?
    **Antwort:** Es endet am 15. Jänner 2027; die Verlängerung kostet 214 Euro (200 Euro Abgabe, 14 Euro
    Kostenbeitrag, § 48a KFG). Ein Antrag nach diesem Tag ist zu spät. -/
theorem frage_wunschkennzeichen_ende :
    Kennzeichen.rechtEnde ⟨2012, 1, 15⟩ 0 = tagNr 2027 1 15 ∧
    Kennzeichen.verlaengerungKostenCent = 21400 ∧
    Kennzeichen.verlaengerungsantragZeitgerecht ⟨2012, 1, 15⟩ 0 (tagNr 2027 2 2) = false := by
  decide

open AustrianLawLean.KFG AustrianLawLean.AVG.Fristen in
/-- **Frage:** Wie hoch darf die vorläufige Sicherheit bei einer Kontrolle sein?
    **Antwort:** Bis 30. September 2026 höchstens 2 180 Euro, seit 1. Oktober 2026 6 500 Euro
    (§ 134 Abs 4, § 135 Abs 51 KFG). -/
theorem frage_vorlaeufige_sicherheit :
    Strafrahmen.sicherheitHoechstEuroAm (tagNr 2026 9 30) = 2180 ∧
    Strafrahmen.sicherheitHoechstEuroAm (tagNr 2026 12 6) = 6500 := by
  decide

end AustrianLawLean.Fragen.KennzeichenMiete
