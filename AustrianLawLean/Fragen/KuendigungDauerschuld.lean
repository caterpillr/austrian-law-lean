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
    Monat 12. Kündige ich im Monat 11, läuft die Frist im Monat 13 ab und die Kündigung wirkt zum nächsten Termin, Monat 18.
    Gerechnet wird in ganzen Monaten, Tage innerhalb eines Monats kennt das Modell nicht. -/
theorem frage_abo_monat_10_und_11 :
    (∀ e, e ≤ 10 → wirksamZum regelAbs1 e = 12) ∧ wirksamZum regelAbs1 11 = 18 :=
  ⟨fun e h => abs1_rechtzeitig_bis_monat_10 e h, by decide⟩

open AustrianLawLean.KSchG.Wiederkehrend AustrianLawLean.KSchG.WiederkehrendAllaussagen in
/-- **Frage:** Wenn ich mein Abo zu spät kündige, kann es dann sein, dass es mehr als ein halbes Jahr länger läuft, als
    die Frist verlangt?
    **Antwort:** Nein, im Modell höchstens fünf Monate über das Ende der Kündigungsfrist hinaus (§ 15 Abs 4 KSchG: nächster
    Termin im Halbjahresabstand, Monate ganz gerechnet). Fünf Monate werden tatsächlich erreicht: Kündigung im Monat 11, Fristende Monat 13,
    Wirkung zu Monat 18. Fällt das Fristende genau auf einen Termin (Kündigung im Monat 16, Fristende 18), wirkt sie dort. -/
theorem frage_hoechstens_fuenf_monate :
    (∀ e, 12 ≤ e + 2 → wirksamZum regelAbs1 e ≤ e + 2 + 5) ∧
    wirksamZum regelAbs1 11 = 11 + 2 + 5 ∧ wirksamZum regelAbs1 16 = 16 + 2 :=
  ⟨fun e h => verspaetung_hoechstens_fuenf regelAbs1 e h, by decide⟩

open AustrianLawLean.KSchG.Wiederkehrend AustrianLawLean.KSchG.WiederkehrendAllaussagen in
/-- **Frage:** Der Anbieter schreibt in die AGB: erster Kündigungstermin nach elf Monaten, dann alle sechs Monate, Frist zwei
    Monate. Das ist doch kürzer als das Gesetz, also günstig für mich?
    **Antwort:** Offen. Das Modell hält die Klausel für wirksam (Termin und Frist je nicht länger als in § 15 Abs 1 KSchG), aber
    sie kann den Verbraucher später aus dem Vertrag entlassen als das Gesetz: Bei Kündigung im Monat 10 wirkt sie erst zu
    Monat 17, nach dem Gesetz zu Monat 12. Ob das nach § 2 Abs 2 KSchG ein Nachteil ist, sagt das Modell nicht. -/
theorem frage_elf_monate_klausel :
    vereinbarungWirksam false false { ersterTermin := 11, frist := 2 } = true ∧
    wirksamZum { ersterTermin := 11, frist := 2 } 10 = 17 ∧ wirksamZum regelAbs1 10 = 12 :=
  vereinbarung_raster_verschoben

end AustrianLawLean.Fragen.KuendigungDauerschuld
