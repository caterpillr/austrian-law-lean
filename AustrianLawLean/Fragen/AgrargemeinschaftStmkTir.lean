import AustrianLawLean.StmkAgrG.Teilung
import AustrianLawLean.StmkAgrG.Bewertung
import AustrianLawLean.StmkAgrG.Fristen
import AustrianLawLean.TirBGV.Zahlungen
import AustrianLawLean.TirBGV.Jahresrechnung

/-!
# Fragen: Agrargemeinschaften in der Steiermark und in Tirol

Beispielfragen an die Module `StmkAgrG.*` (Agrargemeinschaftengesetz 1985, § 2 Abs 3, § 11, § 21, § 25 Abs 1) und `TirBGV.*`
(Buchführungs- und Gebarungsverordnung für atypische Gemeindegutsagrargemeinschaften, §§ 1, 6 bis 9, 11). Die Antworten gelten im Modell
(siehe Dateikopf der Module), nur für die geprüften Fälle. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AgrargemeinschaftStmkTir

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StmkAgrG.Teilung
open AustrianLawLean.StmkAgrG.Fristen
open AustrianLawLean.StmkAgrG.Bewertung
open AustrianLawLean.TirBGV.Zahlungen
open AustrianLawLean.TirBGV.Jahresrechnung

/-- **Frage:** Ich bin in einer steirischen Agrargemeinschaft eines von fünf Mitgliedern. Muss sie körperschaftlich eingerichtet sein?
    **Antwort:** Ja. Ab fünf Mitgliedern ist die Agrargemeinschaft körperschaftlich einzurichten (§ 2 Abs 3 Stmk. AgrGG 1985). Bei vier Mitgliedern sagt das Gesetz dazu nichts: Das ist offen.
    Für Sachverhalte vor dem 16. November 2001 ist die Fassung nicht geklärt: Das ist offen. -/
theorem frage_agr_stmk_koerperschaft_fuenf : koerperschaftPflicht 5 = .ja ∧ koerperschaftPflicht 4 = .offen := by
  decide

/-- **Frage:** In unserer steirischen Agrargemeinschaft sind neun Parteien. Zwei wollen die Teilung der ganzen Gemeinschaft (Spezialteilung). Reicht das, damit das Verfahren eingeleitet wird?
    **Antwort:** Das ist offen. Ein Drittel der Parteien muss zustimmen, bei neun Parteien also drei; mit zwei Zustimmenden trägt der Antrag allein nicht (§ 11 Abs 1 Stmk. AgrGG 1985). Mit drei Zustimmenden ist der Antrag da.
    Wollen nur zwei Mitglieder ausscheiden und die Gemeinschaft bestehen lassen, genügt ihr Antrag (§ 11 Abs 1 Satz 2). Ob die Behörde von Amts wegen einleitet, ist hier nicht entschieden. -/
theorem frage_agr_stmk_drittel_neun : drittelAntrag 9 2 = some .offen ∧ drittelAntrag 9 3 = some .ja := by
  decide

/-- **Frage:** Die Teilung unserer steirischen Agrargemeinschaft würde die pflegliche Bewirtschaftung der Teile gefährden. Darf sie trotzdem stattfinden?
    **Antwort:** Nein. Eine Teilung ist nur zulässig, wenn die pflegliche Behandlung und die zweckmäßige Bewirtschaftung nicht gefährdet werden (§ 11 Abs 3 Stmk. AgrGG 1985). Ohne Gefährdung und ohne abträgliche Aufhebung ist das offen, weil die Vorschrift nicht mehr sagt.
    Wollen nur einzelne Mitglieder ausscheiden, begründet ein rein privates Interesse allein die Teilung nicht. -/
theorem frage_agr_stmk_teilung_gefaehrdet : teilungZulaessig .ja .offen = .nein ∧ teilungZulaessig .nein .nein = .offen := by
  decide

/-- **Frage:** Ich erhalte aus meinem Anteilsrecht an einer steirischen Agrargemeinschaft jährlich 150 Euro; dieser Betrag ist festgestellt. Ist die Gegenleistung dann 3 000 Euro wert?
    **Antwort:** Ja, es ist das Zwanzigfache des Jahresbetrags (§ 21 Stmk. AgrGG 1985). Ist der Jahresbetrag nicht festgestellt, rechnet das Modell nichts: Das ist offen.
    Die Abgabe ist hier in Cent gerechnet. -/
theorem frage_agr_stmk_gegenleistung : gegenleistungswert (some 15000) = some 300000 ∧ gegenleistungswert none = none := by
  decide

/-- **Frage:** Ich habe die vorläufige Übernahme der Abfindungsgrundstücke einer steirischen Agrargemeinschaft am 15. März 2027 erhalten. Ist mein Ausgleichungsantrag am 14. Mai 2027 noch rechtzeitig?
    **Antwort:** Ja. Das rechnerische Ende ist Samstag, der 15. Mai 2027. Ob und wie weit es sich auf den Montag, 17. Mai 2027 (Pfingstmontag), und danach verschiebt, ist bis zum 18. Mai 2027 offen. Am 25. Mai 2027 ist der Antrag verspätet (§ 25 Abs 1 Stmk. AgrGG 1985).
    Ein Antrag vor der Übernahme ist offen. -/
theorem frage_agr_stmk_ausgleichung : ausgleichungsantrag (some ⟨2027, 3, 15⟩) ⟨2027, 1, 1⟩ ⟨2027, 5, 14⟩ = .ja ∧
    ausgleichungsantrag (some ⟨2027, 3, 15⟩) ⟨2027, 1, 1⟩ ⟨2027, 5, 18⟩ = .offen ∧
    ausgleichungsantrag (some ⟨2027, 3, 15⟩) ⟨2027, 1, 1⟩ ⟨2027, 5, 25⟩ = .nein := by
  decide

/-- **Frage:** Ich bin Kassier einer Agrargemeinschaft auf Gemeindegut in Tirol. Darf ich eine Zahlung anweisen, die nur der Obmann unterschrieben hat?
    **Antwort:** Nein. Eine Zahlungsanordnung braucht die zweite Bestätigung mit vollem Namenszug und Datum, bevor sie erteilt wird (§ 6 Abs 2, § 7 Abs 2 der Tiroler Buchführungs- und Gebarungsverordnung).
    Ob die Zahlung selbst richtig ist, prüft das Modell nicht. -/
theorem frage_agr_tirol_zweite_bestaetigung : formGemaess musterNurEineUnterschrift = .nein := by
  decide

/-- **Frage:** Die Agrargemeinschaft in Tirol will einem Mitglied Bargeld auszahlen. Es unterschreibt eine Quittung ohne Ort und Tag. Geht das?
    **Antwort:** Nein. Barauszahlungen sind nur gegen eine vollständige Auszahlungsbestätigung zulässig; sie muss Name, Betrag, Zahlungsgrund, Ort und Tag sowie die Unterschrift des Empfängers enthalten (§ 8 Abs 5 der Tiroler Verordnung).
    Vollständig vorliegend ist die Barauszahlung damit nur nicht ausgeschlossen (`offen`). Ein anderer Nachweis (§ 8 Abs 6, Vermerk „Betrag erhalten“
    mit Ort, Tag und Unterschrift auf der Zahlungsanordnung oder der Originalrechnung) ist hier nicht geprüft. -/
theorem frage_agr_tirol_barauszahlung :
    barauszahlungNichtAusgeschlossen (.bestaetigung { name := true, betrag := true, zahlungsgrund := true, ortUndTag := false, unterschrift := true }) = .nein ∧
    barauszahlungNichtAusgeschlossen (.bestaetigung { name := true, betrag := true, zahlungsgrund := true, ortUndTag := true, unterschrift := true }) = .offen := by
  decide

/-- **Frage:** Unsere Agrargemeinschaft in Tirol steht nicht auf Gemeindegut. Gilt für sie die Buchführungs- und Gebarungsverordnung?
    **Antwort:** Nein. Die Verordnung regelt nur Agrargemeinschaften auf Gemeindegut (§ 1 Abs 1 der Verordnung). -/
theorem frage_agr_tirol_kein_gemeindegut : umfang false false false = .nicht ∧ umfang true false false = .vollstaendig := by
  decide

/-- **Frage:** Muss die Agrarbehörde die Jahresrechnung unserer Tiroler Agrargemeinschaft im Internet veröffentlichen?
    **Antwort:** Ja, wenn die Jahresrechnung vollständig und rechnerisch richtig ist (§ 11 der Verordnung). Ist sie das nicht, sagt die Verordnung nichts dazu: Das ist offen.
    Vorlage an die Agrarbehörde nur digital und mit den Sachkonten des Portals (§ 9 Abs 1). -/
theorem frage_agr_tirol_veroeffentlichung : veroeffentlichung true true = .ja ∧ veroeffentlichung true false = .offen := by
  decide

end AustrianLawLean.Fragen.AgrargemeinschaftStmkTir
