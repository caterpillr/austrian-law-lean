import AustrianLawLean.BDG.Langzeitruhestand
import AustrianLawLean.BDG.Optionen
import AustrianLawLean.BDG.ZustellungDienst
import AustrianLawLean.BDG.DisziplinarVerfahren

/-!
# Fragen: Ruhestand, Optionen und Zustellung bei Bundesbeamten

Beispielfragen zu den Übergangs- und Schlussbestimmungen des BDG 1979 (§§ 232 bis 286). Stand 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BeamtenOptionen

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BDG

/-! ## Ruhestand -/

/-- **Frage:** Ich bin Bundesbeamter in Österreich, im Juni 1965 geboren und habe 42 beitragsgedeckte Dienstjahre. Kann ich schon mit 62 in den Ruhestand gehen?
    **Antwort:** Ja, mit schriftlicher Erklärung, frühestens mit Ablauf des Monats, in dem Sie 62 werden (§ 236d Abs 1 BDG). Ein Monat weniger als 504 genügt nicht. Welche Zeiten zählen,
    regelt Abs 2. Geben Sie die Erklärung rechtzeitig ab: Sie wirkt frühestens mit Ablauf des dritten Monats danach und darf höchstens ein
    Jahr vorher abgegeben werden (§ 15b Abs 4 BDG, sinngemäß). -/
theorem bdg_frage_langzeit_mit_62 :
    Langzeitruhestand.langzeitRuhestand ⟨1965, 6, 15⟩ ⟨504, 0, 0, 0, 0, 0, 0, 0⟩ (Ruhestand.monatsindex ⟨2027, 3, 1⟩) none =
      .wirksam (Ruhestand.monatsindex ⟨2027, 6, 1⟩) ∧
    Langzeitruhestand.langzeitRuhestand ⟨1965, 6, 15⟩ ⟨503, 0, 0, 0, 0, 0, 0, 0⟩ (Ruhestand.monatsindex ⟨2027, 3, 1⟩) none =
      .dienstzeitFehlt 1 := by decide

/-- **Frage:** Ich bin 1953 geboren, war Bundesbeamter in Österreich und habe früher für Studienzeiten besondere Pensionsbeiträge nachgekauft. Bekomme ich das Geld zurück?
    **Antwort:** Ja, auf Antrag, wenn es Beiträge für Schul- oder Studienzeiten nach § 236b in der alten Fassung vor 2011 waren (§ 236b Abs 7 BDG). Eine Frist nennt das Gesetz nicht. Der Betrag wird aufgewertet. -/
theorem bdg_frage_rueckerstattung_studienzeiten :
    Langzeitruhestand.rueckerstattung 1953 true true = .aufAntrag ∧
    Langzeitruhestand.rueckerstattung 1953 true false = .nochKeinAntrag := by decide

/-! ## Optionen und Zustellung -/

/-- **Frage:** Ich bin Wachebeamter des Bundes in Österreich und gebe am 15. März 2027 die Erklärung ab, in den Exekutivdienst überzugehen. Ab wann gilt das?
    **Antwort:** Ab 1. April 2027, dem Monatsersten nach der Abgabe (§ 262 Abs 3 BDG). Eine mit einer Bedingung versehene Erklärung wäre unwirksam. Die Verwendungsgruppe richtet sich nach Ihrer Verwendung und den Erfordernissen. -/
theorem bdg_frage_option_exekutivdienst :
    Optionen.wirkung .exekutiv262 ⟨true, true, false, false, false⟩ false false false ⟨2027, 3, 15⟩ =
      .wirksam .exekutivdienst ⟨2027, 4, 1⟩ ∧
    Optionen.wirkung .exekutiv262 ⟨true, true, false, false, false⟩ false false true ⟨2027, 3, 15⟩ =
      .unwirksamBedingung := by decide

/-- **Frage:** Ich habe als Bundesbeamtin in Österreich optiert und am 8. Februar 2027 erfahren, dass ich anders eingestuft werde als vorher mitgeteilt, bei gleichem Arbeitsplatz. Wie lange kann ich widerrufen?
    **Antwort:** Bis 10. Mai 2027, drei Monate ab der Bekanntgabe, weil der 8. Mai ein Samstag ist (§ 254 Abs 15 BDG). Dann tritt die Erklärung rückwirkend außer Kraft. -/
theorem bdg_frage_widerruf_einstufung :
    Optionen.ausserKraft true true ⟨2027, 2, 8⟩ ⟨2027, 5, 10⟩ = .ja ∧
    Optionen.ausserKraft true true ⟨2027, 2, 8⟩ ⟨2027, 5, 11⟩ = .nein := by decide +kernel

/-- **Frage:** Ich bin im österreichischen Bundesdienst, habe die Verständigung über eine Zustellung mit Zustellnachweis gelesen und bin die ganze Abholfrist über auf Urlaub. Ist mir das zugestellt?
    **Antwort:** Nein, wenn Sie erst nach Ablauf der Abholfrist zurückkommen (§ 277a Z 1 BDG). Kommen Sie vorher zurück, gilt die Zustellung am Tag nach der Rückkehr, sofern Sie das Dokument dann abholen können. Ohne Kenntnis von der Verständigung gilt das Zustellgesetz. -/
theorem bdg_frage_zustellung_im_urlaub :
    ZustellungDienst.zustellung277a true true true (some 120) true false none 114 = .nichtBewirkt ∧
    ZustellungDienst.zustellung277a true true true (some 100) true false none 114 = .wirksamAm 101 := by decide

/-- **Frage:** Meine Dienstbehörde in Österreich hat mich als Bundesbeamten 2014 belehrt. Wird die Aufzeichnung darüber von selbst vernichtet?
    **Antwort:** Nein, bei Belehrungen vor dem 1. Juli 2015 nur auf Ihren Antrag (§ 243 Abs 7 BDG). Außerdem müssen drei Jahre ohne weitere Dienstpflichtverletzung vergangen sein. -/
theorem bdg_frage_alte_belehrung :
    DisziplinarVerfahren.belehrungZuVernichten ⟨2014, 5, 1⟩ ⟨2027, 1, 1⟩ false false = some false ∧
    DisziplinarVerfahren.belehrungZuVernichten ⟨2014, 5, 1⟩ ⟨2027, 1, 1⟩ false true = some true := by decide +kernel

end AustrianLawLean.Fragen.BeamtenOptionen
