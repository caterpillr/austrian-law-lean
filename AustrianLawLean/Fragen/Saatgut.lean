import AustrianLawLean.PflSchG.Strafen
import AustrianLawLean.PflSchG.Aufzeichnungen
import AustrianLawLean.RebenVV.Gebuehren

/-!
# Fragen: Pflanzenschutz und Rebenverkehr

Beispielfragen an die Module `PflSchG.Strafen`, `PflSchG.Aufzeichnungen` und `RebenVV.Gebuehren`. Die Antworten gelten im Modell
(Fassung am 1. Jänner 2027; Beträge in Cent).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Saatgut

open AustrianLawLean.PflSchG.Strafen AustrianLawLean.RebenVV.Gebuehren

/-- **Frage:** In Österreich lassen Sie eine Rebsendung für die Ausfuhr in ein Drittland untersuchen. Die Sendung wird dem Kontrollorgan
    vorgeführt, die Untersuchung dauert 45 Minuten und findet während der Dienstzeit statt. Beträgt die Gebühr nach § 6 der
    Rebenverkehrsverordnung (ohne Reisekosten) mehr als 40 Euro?
    **Antwort:** Nein. Es sind 39,20 Euro: 8 Punkte Grundgebühr und 16 Punkte für jede angefangene halbe Stunde, also 40 Punkte zu
    0,98 Euro. Ob daneben eine Gebühr nach dem Tarif zum Pflanzenschutzgesetz 2018 anfällt, ist damit nicht beantwortet (§ 6 Abs 2,
    4 und 5 Rebenverkehrsverordnung; § 10 Pflanzenschutzgesetz 2018). -/
theorem frage_ausfuhr_gebuehr :
    gebuehrCent ((punkteAusfuhr 45 true false).getD 0) = 3920 := by
  decide

/-- **Frage:** In Österreich wird eine Rebsendung für die Ausfuhr in ein Drittland untersucht, ohne dass sie dem Kontrollorgan vorgeführt
    wird. Gilt dann die Ausfuhrgebühr oder steht eine andere Gebühr fest?
    **Antwort:** Das ist offen. Die Ausfuhrgebühr setzt die Vorführung voraus. Nach dem Wortlaut liegt die allgemeine Untersuchungsgebühr
    nahe; ob stattdessen nach Aufwand abzurechnen ist, ist nicht entschieden (§ 6 Abs 1, 2 und 6 Rebenverkehrsverordnung). -/
theorem frage_ausfuhr_ohne_vorfuehrung :
    punkteAusfuhr 45 false false = none := by
  decide

/-- **Frage:** In Österreich hat Ihr Betrieb am 1. März 2020 erstmals gegen eine Pflicht des Pflanzenschutzgesetzes 2018 verstoßen. Darf die
    Bezirksverwaltungsbehörde mehr als 30 000 Euro Geldstrafe verhängen?
    **Antwort:** Nein. Ohne Wiederholungsfall beträgt die Geldstrafe höchstens 30 000 Euro (§ 14 Abs 1 Pflanzenschutzgesetz 2018). -/
theorem frage_geldstrafe_erste_tat :
    hoechstbetragCent ⟨2020, 3, 1⟩ .nein = some 3000000 := by
  decide

/-- **Frage:** In Österreich ist ein Verstoß vom 1. März 2020 gegen das Pflanzenschutzgesetz 2018 ein Wiederholungsfall. Darf die Behörde dann
    mehr als 30 000 Euro Geldstrafe verhängen?
    **Antwort:** Ja. Im Wiederholungsfall reicht der Strafrahmen bis 60 000 Euro. Wann ein Wiederholungsfall vorliegt, sagt das Gesetz
    nicht. Ob die Tat verjährt ist, ist nicht geprüft (§ 14 Abs 1 Pflanzenschutzgesetz 2018). -/
theorem frage_geldstrafe_wiederholung :
    hoechstbetragCent ⟨2020, 3, 1⟩ .ja = some 6000000 := by
  decide

/-- **Frage:** In Österreich bewahrt ein registrierter Unternehmer seine sachdienlichen Unterlagen über Pflanzen vom 1. März 2020 an nur bis zum
    1. Februar 2021 auf und vernichtet sie dann. Ist das erlaubt?
    **Antwort:** Nein. Das Pflanzenschutzgesetz 2018 verlangt, sachdienliche Unterlagen mindestens ein Jahr lang aufzubewahren. Für
    Aufzeichnungen zur Rückverfolgbarkeit verlangt das Unionsrecht sogar mindestens drei Jahre (§ 7 Abs 3 Z 2
    Pflanzenschutzgesetz 2018; Art 69 Abs 4 Verordnung (EU) 2016/2031). -/
theorem frage_aufbewahrung_elf_monate :
    PflSchG.Aufzeichnungen.aufbewahrungStehtNichtEntgegen ⟨2020, 3, 1⟩ ⟨2021, 2, 1⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.Saatgut
