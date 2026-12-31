import AustrianLawLean.UG.Strafbestimmungen
import AustrianLawLean.UG.Beurteilung
import AustrianLawLean.UG.Grade
import AustrianLawLean.UG.Habilitation
import AustrianLawLean.UG.Gleichbehandlungsorgane
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VwGVG.Vorverfahren

/-!
# Fragen: Ghostwriting, Titel, Habilitation und Bewerbung an der Universität

Beispielfragen zu den §§ 44, 73, 89, 103, 116 und 116a des Universitätsgesetzes 2002, samt § 7 VStG. Die Antworten gelten im Modell
(siehe Dateikopf der Module) und nur für öffentliche Universitäten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UniversitaetTitelUndBewerbung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Ghostwriting und Titel -/

open UG.Strafbestimmungen in
/-- **Frage:** Was droht in Österreich, wenn ich jemandem die Bachelorarbeit schreibe?
    **Antwort:** Eine Verwaltungsstrafe bis 25.000 Euro, wenn Sie wissen oder annehmen können, dass die Arbeit als eigene Leistung abgegeben wird. Das gilt auch, wenn Sie kein Geld nehmen. Unschädlich ist nur unentgeltliche Hilfe, die die Eigenständigkeit nicht beeinträchtigt. Wer damit laufend Einkünfte erzielen will, riskiert bis 60.000 Euro. Ist die Tat auch gerichtlich strafbar, gilt stattdessen das Strafrecht. -/
theorem frage_bachelorarbeit_schreiben :
    uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja true .nein .nein = .ja ∧
    uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja false .ja .nein = .ja ∧
    uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja false .nein .nein = .nein ∧
    uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja true .nein .ja = .nein ∧
    hoechststrafe116a false = 2500000 ∧ hoechststrafe116a true = 6000000 := by decide

open UG.Beurteilung UG.Grade UG.Strafbestimmungen in
/-- **Frage:** Werde ich in Österreich bestraft, wenn ich für eine fremd verfasste Abschlussarbeit bezahle und sie abgebe?
    **Antwort:** Ja, wenn Sie die Arbeit vorsätzlich bestellt haben und die verfassende Person damit eine Übertretung nach § 116a begeht; laut den Erläuterungen gilt dafür die Anstiftung nach § 7 des Verwaltungsstrafgesetzes. Die erschlichene Beurteilung ist außerdem mit Bescheid für nichtig zu erklären. Ein schon verliehener Grad kann bei schwerwiegendem Fehlverhalten dieser Art auch Jahre später widerrufen werden. -/
theorem frage_fremde_arbeit_abgeben :
    auftraggeber116a .ja (uebertretung116a ⟨2027, 1, 1⟩ .herstellenOderBereitstellen .ja true .nein .nein) = .ja ∧
    auftraggeber116a .nein .ja = .nein ∧
    nichtigZuErklaeren .arbeit .nein .ja = .ja ∧
    widerruf { nurPlagiat with anderesFehlverhalten := .ja, plagiat := .nein } .bachelorDiplomOderMasterarbeit false
      ⟨2025, 6, 2⟩ ⟨2045, 6, 1⟩ = .aufzuheben := by decide +kernel

open UG.Strafbestimmungen in
/-- **Frage:** Werde ich in Österreich bestraft, wenn ich einen Doktortitel führe, der mir nicht zusteht?
    **Antwort:** Offen, das hängt vom Grund und von Ihrem Vorsatz ab. Wer vorsätzlich unberechtigt einen akademischen Grad führt, riskiert bis 15.000 Euro; unberechtigt ist er zum Beispiel, wenn er durch ein Plagiat erlangt wurde oder von einer Einrichtung stammt, die vom Sitzstaat nicht anerkannt ist. Ohne Vorsatz gibt es nach dieser Bestimmung keine Strafe. Ist die Tat gerichtlich strafbar, gilt stattdessen das Strafrecht. -/
theorem frage_falscher_doktortitel :
    unberechtigt ⟨2027, 1, 1⟩ .fuehren ohneMangel = .offen ∧
    unberechtigt ⟨2027, 1, 1⟩ .fuehren { ohneMangel with plagiat := true } = .ja ∧
    unberechtigt ⟨2027, 1, 1⟩ .fuehren { ohneMangel with nichtAnerkannt := true } = .ja ∧
    uebertretung116 ⟨2027, 1, 1⟩ .ja .inlaendischerGrad .ja .nein = .ja ∧
    uebertretung116 ⟨2027, 1, 1⟩ .nein .inlaendischerGrad .ja .nein = .nein ∧
    uebertretung116 ⟨2027, 1, 1⟩ .ja .inlaendischerGrad .ja .ja = .nein ∧
    hoechststrafe116 = 1500000 := by decide

open UG.Strafbestimmungen in
/-- **Frage:** Darf ich mich in Österreich Professor nennen?
    **Antwort:** Offen. Das Universitätsgesetz bestraft das unberechtigte Führen von akademischen Graden und von Bezeichnungen, die dem Hochschulwesen eigentümlich sind; »Professor« allein ist das nach der Rechtsprechung nicht. Bei einer Zusammensetzung wie »emeritierter Professor« kann es anders sein. Andere Vorschriften, etwa zu Berufstiteln, sind hier nicht geprüft. -/
theorem frage_professor_nennen :
    uebertretung116 ⟨2027, 1, 1⟩ .ja .anderes .ja .nein = .offen := by decide

/-! ## Habilitation und Bewerbung -/

open UG.Habilitation VwGVG.Vorverfahren in
/-- **Frage:** Kann ich mich wehren, wenn mein Habilitationsantrag an einer österreichischen Universität abgelehnt wird?
    **Antwort:** Ja, über den Antrag ergeht ein Bescheid, und dagegen steht die Beschwerde an das Bundesverwaltungsgericht offen. Die Frist beträgt in der Regel vier Wochen ab der Zustellung. Die Beschwerde bringen Sie bei der Behörde ein, die den Bescheid erlassen hat. -/
theorem frage_habilitation_abgelehnt :
    beschwerdeZulaessig true = .ja ∧ VwGVG.Beschwerde.beschwerdefristWochen .bescheid = 4 ∧
    einbringungBisVorlage .bescheid = some .belangteBehoerde := by decide

open UG.Gleichbehandlungsorgane in
/-- **Frage:** Gilt das Bundes-Gleichbehandlungsgesetz für mich, wenn mich eine österreichische Universität nicht angestellt hat?
    **Antwort:** Ja, für Bewerberinnen und Bewerber gilt es, auch beim Schadenersatz; die Universität haftet dafür. Ausgenommen sind nur bestimmte Teile des Gesetzes. Fristen für Ihre Ansprüche sind hier nicht gerechnet, lassen Sie sich daher rasch beraten, etwa beim Arbeitskreis für Gleichbehandlungsfragen oder bei der Arbeiterkammer. -/
theorem frage_uni_bewerbung_abgelehnt :
    bGlbgAnwendbar .bewerberArbeitsverhaeltnis .uebriger = .ja ∧
    bGlbgAnwendbar .bewerberArbeitsverhaeltnis .ausgenommen = .nein := by decide

end AustrianLawLean.Fragen.UniversitaetTitelUndBewerbung
