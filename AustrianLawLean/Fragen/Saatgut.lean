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

/-- **Frage:** In Österreich lassen Sie eine Rebsendung für die Ausfuhr in ein Drittland untersuchen (ohne Reisekosten nach § 6 Abs 5). Die Sendung wird dem Kontrollorgan vorgeführt,
    die Untersuchung dauert 45 Minuten und findet während der Dienstzeit statt. Dürfen dafür mehr als 40 Euro verlangt werden?
    **Antwort:** Nein. Es sind 39,20 Euro: 8 Punkte Grundgebühr und 16 Punkte für jede angefangene halbe Stunde, also 40 Punkte zu
    0,98 Euro (§ 6 Abs 2 und 4 Rebenverkehrsverordnung). -/
theorem frage_ausfuhr_gebuehr :
    gebuehrCent ((punkteAusfuhr 45 true false).getD 0) = 3920 := by
  decide

/-- **Frage:** In Österreich wird dieselbe Untersuchung nicht vorgeführt. Gilt dann die Ausfuhrgebühr?
    **Antwort:** Offen. Die Regel des § 6 Abs 2 gilt nur, wenn die Sendung vorgeführt wird. Ob dann die allgemeine Gebühr nach § 6 Abs 1
    gilt, regelt die Verordnung nicht; das Modell gibt dafür keinen Betrag aus. -/
theorem frage_ausfuhr_ohne_vorfuehrung :
    punkteAusfuhr 45 false false = none := by
  decide

/-- **Frage:** In Österreich hat ein Betrieb gegen eine Pflicht des Pflanzenschutzgesetzes 2018 verstoßen. Die Tat war am 1. März 2020, ein Wiederholungsfall
    liegt nicht vor. Darf die Bezirksverwaltungsbehörde mehr als 30 000 Euro Geldstrafe verhängen?
    **Antwort:** Nein. Ohne Wiederholungsfall beträgt die Geldstrafe höchstens 30 000 Euro (§ 14 Abs 1 Pflanzenschutzgesetz 2018). Ob die Pflicht
    verletzt ist, prüft das Modell nicht. -/
theorem frage_geldstrafe_erste_tat :
    hoechstbetragCent ⟨2020, 3, 1⟩ .nein = some 3000000 := by
  decide

/-- **Frage:** In Österreich ist dieselbe Tat vom 1. März 2020 ein Wiederholungsfall. Darf die Behörde dann mehr als 30 000 Euro verhängen?
    **Antwort:** Offen. Das Gesetz sagt nicht, wann ein Wiederholungsfall vorliegt. Liegt er vor, sind bis zu 60 000 Euro zulässig
    (§ 14 Abs 1 Pflanzenschutzgesetz 2018). Solange die Wiederholung offen ist, nennt das Modell keinen Betrag. -/
theorem frage_geldstrafe_wiederholung :
    hoechstbetragCent ⟨2020, 3, 1⟩ .offen = none ∧ hoechstbetragCent ⟨2020, 3, 1⟩ .ja = some 6000000 := by
  decide

/-- **Frage:** In Österreich bewahrt ein registrierter Unternehmer seine Aufzeichnungen über Pflanzen vom 1. März 2020 an nur bis zum 1. Februar 2021 auf und vernichtet sie dann. Ist das erlaubt?
    **Antwort:** Nein. Das Pflanzenschutzgesetz 2018 verlangt, sachdienliche Unterlagen mindestens ein Jahr lang aufzubewahren
    (§ 7 Abs 3 Z 2). Ob die Aufzeichnungen vollständig waren, prüft das Modell nicht. -/
theorem frage_aufbewahrung_elf_monate :
    PflSchG.Aufzeichnungen.aufbewahrungStehtNichtEntgegen ⟨2020, 3, 1⟩ ⟨2021, 2, 1⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.Saatgut
