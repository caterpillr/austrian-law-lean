import AustrianLawLean.KSchG.Wiederkehrend
import AustrianLawLean.KSchG.WiederkehrendAllaussagen

/-!
# Fragen: Kündigung von Abos und Wartungsverträgen (§ 15 KSchG), Allaussagen

Beispielfragen an die Module `KSchG.Wiederkehrend` und `KSchG.WiederkehrendAllaussagen`. Die Antworten gelten im
Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KuendigungDauerschuld

open AustrianLawLean.KSchG.Wiederkehrend AustrianLawLean.KSchG.WiederkehrendAllaussagen in
/-- **Frage:** Mein Fitness- oder Zeitschriften-Abo läuft auf unbestimmte Zeit. Bis zu welchem Monat nach Vertragsbeginn
    muss ich kündigen, damit der Vertrag zum Ende des ersten Jahres endet, und was passiert, wenn ich einen Monat zu
    spät bin?
    **Antwort:** Im Modell nach § 15 Abs 1 und 4 KSchG: Bis einschließlich Monat 10 (zwei Monate Frist), dann endet der Vertrag mit
    Monat 12; „Monat n“ meint den Zeitpunkt n Monate nach Vertragsbeginn. Kündige ich im Monat 11, läuft die Frist im Monat 13 ab und die Kündigung wirkt zum nächsten Termin, Monat 18.
    Gerechnet wird in ganzen Monaten, Tage innerhalb eines Monats kennt das Modell nicht. -/
theorem frage_abo_monat_10_und_11 :
    (∀ e, wirksamZum regelAbs1 e = 12 ↔ e ≤ 10) ∧ wirksamZum regelAbs1 11 = 18 :=
  ⟨fun e => by
    have := rechtzeitig_gdw regelAbs1 e
    simp only [regelAbs1] at this ⊢
    omega, by decide⟩

open AustrianLawLean.KSchG.Wiederkehrend AustrianLawLean.KSchG.WiederkehrendAllaussagen in
/-- **Frage:** Wenn ich mein Abo zu spät kündige, kann es dann sein, dass es mehr als ein halbes Jahr länger läuft, als
    die Frist verlangt?
    **Antwort:** Nein, im Modell (gesetzliche Regel: erster Termin Monat 12, Frist zwei Monate) höchstens fünf Monate über das
    Ende der Kündigungsfrist hinaus (§ 15 Abs 4 KSchG: nächster Termin im Halbjahresabstand, Monate ganz gerechnet; endet die
    Frist genau an einem Termin, gilt dieser, eine Lesart von „nach Ablauf“). Fünf Monate werden tatsächlich erreicht: Kündigung im Monat 11, Fristende Monat 13,
    Wirkung zu Monat 18. Fällt das Fristende genau auf einen Termin (Kündigung im Monat 16, Fristende 18), wirkt sie dort. -/
theorem frage_hoechstens_fuenf_monate :
    (∀ e, 12 ≤ e + 2 → wirksamZum regelAbs1 e ≤ e + 2 + 5) ∧
    wirksamZum regelAbs1 11 = 11 + 2 + 5 ∧ wirksamZum regelAbs1 16 = 16 + 2 :=
  ⟨fun e h => verspaetung_hoechstens_fuenf regelAbs1 e h, by decide⟩

open AustrianLawLean.KSchG.Wiederkehrend AustrianLawLean.KSchG.WiederkehrendAllaussagen in
/-- **Frage:** Der Anbieter schreibt in die AGB: erster Kündigungstermin nach elf Monaten, dann alle sechs Monate, Frist zwei
    Monate. Das ist doch kürzer als das Gesetz, also günstig für mich?
    **Antwort:** Nicht in jedem Fall. Im Modell ist die Klausel für eine Kündigung im Monat 9 günstiger (Wirkung zu Monat 11
    statt 12), für eine im Monat 10 ungünstiger (Wirkung erst zu Monat 17 statt 12). Ob sie deshalb nach § 2 Abs 2 KSchG
    unwirksam ist, bleibt offen; die Funktion `vereinbarungWirksam` vergleicht Termin und Frist nur je für sich mit § 15 Abs 1
    (Ausgabe dort `true`) und ist dafür keine Antwort. -/
theorem frage_elf_monate_klausel :
    vereinbarungWirksam false false { ersterTermin := 11, frist := 2 } = true ∧
    wirksamZum { ersterTermin := 11, frist := 2 } 10 = 17 ∧ wirksamZum regelAbs1 10 = 12 ∧
    wirksamZum { ersterTermin := 11, frist := 2 } 9 = 11 ∧ wirksamZum regelAbs1 9 = 12 := by
  decide

end AustrianLawLean.Fragen.KuendigungDauerschuld
