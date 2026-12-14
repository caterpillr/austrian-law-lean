import AustrianLawLean.WrBuG.Ausschank
import AustrianLawLean.NOeBuG.Ausschank
import AustrianLawLean.BgldBuG.Ausschank
import AustrianLawLean.StmkBuG.Ausschank
import AustrianLawLean.KtnBuG.Ausschank

/-!
# Fragen: Buschenschank in fünf Bundesländern

Beispielfragen an die Module `WrBuG`, `NOeBuG`, `BgldBuG`, `StmkBuG` und `KtnBuG` (Ausschank,
Anmeldung, Untersagung, Ausschankzeit und Dauer). Die Antworten gelten im Modell; die Annahmen stehen
im Kopf der Module (Fassung der RIS-Seiten vom 14. Dezember 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Buschenschank

/-! ## Wien -/

open AustrianLawLean.WrBuG in
/-- **Frage:** Ich betreibe in Wien einen Buschenschank. Ich melde am 1. Juni für den 15. Juni an. Darf ich am 15. Juni ausschenken?
    **Antwort:** Nein, die Anmeldung ist 14 Tage vorher eingegangen; das Wiener Gesetz verlangt drei Wochen (21 Tage). -/
theorem frage_wien_anmeldung_zu_spaet : anmeldungRechtzeitig 14 = false := by decide

open AustrianLawLean.WrBuG in
/-- **Frage:** In Wien ist am 24. Dezember um 15 Uhr noch Buschenschank geöffnet. Ist das erlaubt?
    **Antwort:** Nein, am 24. Dezember endet die Ausschankzeit nach der Verordnung schon um 14 Uhr. -/
theorem frage_wien_heiligabend : ausschankErlaubt 12 24 (uhr 15 0) = false := by decide

/-! ## Niederösterreich -/

open AustrianLawLean.NOeBuG in
/-- **Frage:** Ich melde in Niederösterreich zwei Wochen vor dem Termin an. Die Gemeinde untersagt nichts. Darf ich am Termin beginnen?
    **Antwort:** Ja, die Gemeinde kann nur innerhalb einer Woche nach Einlangen untersagen; danach darf zum angemeldeten Termin begonnen werden. -/
theorem frage_noe_beginn_ohne_untersagung : untersagungsfristAbgelaufen 14 = true := by decide

open AustrianLawLean.NOeBuG in
/-- **Frage:** In Niederösterreich, zwischen zwei Ausschankzeiten in derselben Gemeinde liegen drei Wochen. Ist das genug?
    **Antwort:** Nein, das Gesetz verlangt mindestens vier Wochen (28 Tage) Pause in derselben Gemeinde. -/
theorem frage_noe_pause : pauseOk 21 = false := by decide

/-! ## Burgenland -/

open AustrianLawLean.BgldBuG in
/-- **Frage:** Im Burgenland möchte ich sieben Monate am Stück ausschenken. Ist das erlaubt?
    **Antwort:** Nein, ohne Unterbrechung höchstens sechs Monate. Die Ausnahmen der Gemeinde (§ 6 Abs 2) betreffen nur die Ausschankzeit, nicht die Dauer. -/
theorem frage_bgld_sieben_monate : dauerOk 7 9 = false := by decide

open AustrianLawLean.BgldBuG in
/-- **Frage:** Im Burgenland sechs Monate am Stück und insgesamt neun Monate im Kalenderjahr. Ist das erlaubt?
    **Antwort:** Ja, sechs Monate am Stück und höchstens neun Monate im Kalenderjahr sind zulässig. -/
theorem frage_bgld_sechs_und_neun : dauerOk 6 9 = true := by decide

/-! ## Steiermark -/

open AustrianLawLean.StmkBuG in
/-- **Frage:** In der Steiermark melde ich zwei Wochen vor dem Termin an. Darf ich am Termin ausschenken?
    **Antwort:** Nein, ohne Untersagungsbescheid darf erst vier Wochen nach der Anmeldung begonnen werden; die Frist ist nicht abgelaufen. -/
theorem frage_stmk_zwei_wochen : untersagungsfristAbgelaufen 14 = false := by decide

open AustrianLawLean.StmkBuG in
/-- **Frage:** In der Steiermark ist um 23 Uhr Buschenschank geöffnet. Ist das erlaubt?
    **Antwort:** Ja, die Offenhaltezeit reicht von 8 bis 24 Uhr. -/
theorem frage_stmk_23_uhr : ausschankErlaubt (uhr 23 0) = true := by decide

/-! ## Kärnten -/

open AustrianLawLean.KtnBuG in
/-- **Frage:** In Kärnten möchte ich an 201 Tagen im Jahr Buschenschank betreiben. Ist das erlaubt?
    **Antwort:** Nein, das Jahr ist auf höchstens 200 Ausschanktage begrenzt. -/
theorem frage_ktn_201_tage : tageOk 201 = false := by decide

open AustrianLawLean.KtnBuG in
/-- **Frage:** In Kärnten ist um 22:30 Uhr noch Buschenschank geöffnet. Ist das erlaubt?
    **Antwort:** Ja, die Offenhaltezeit reicht bis 23 Uhr. -/
theorem frage_ktn_2230 : ausschankErlaubt (uhr 22 30) = true := by decide

end AustrianLawLean.Fragen.Buschenschank
