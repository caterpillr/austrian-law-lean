import AustrianLawLean.FinStrG.Beschlagnahme
import AustrianLawLean.FinStrG.Datentraeger
import AustrianLawLean.FinStrG.Durchsuchung

/-!
# Fragen: Finanzstrafrecht, Durchsuchung und Beschlagnahme

Beispielfragen zu §§ 89 bis 97 FinStrG. Die Antworten gelten im Modell (siehe Kopf der Module in `FinStrG/`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FinanzstrafrechtErmittlung

open FinStrG

/-- **Frage:** Die Finanzstrafbehörde steht vor meiner Tür und will die Wohnung durchsuchen. Muss sie mir etwas zeigen?
    **Antwort:** Ja. Sie braucht eine begründete schriftliche Anordnung des Vorsitzenden eines Spruchsenates und muss Ihnen gleich zu Beginn eine Kopie geben (§ 93 Finanzstrafgesetz). Ohne Anordnung darf sie nur beginnen, wenn Gefahr im Verzug ist und sie
    deshalb weder eine schriftliche noch eine mündliche Anordnung einholen kann; dann muss sie Ihnen die Gründe mündlich sagen. War die Anordnung vorerst mündlich, bekommen Sie die Kopie innerhalb von 24 Stunden. Gegen die Anordnung und die Durchführung können Sie innerhalb eines Monats
    Beschwerde an das Bundesfinanzgericht erheben (§ 150 Abs 2). -/
theorem frage_hausdurchsuchung_anordnung :
    Durchsuchung.hausdurchsuchung Durchsuchung.musterHaus = .ja ∧ Durchsuchung.hausdurchsuchung { Durchsuchung.musterHaus with anordnung := .keine .nein } = .nein ∧ Durchsuchung.hausdurchsuchung { Durchsuchung.musterHaus with anordnung := .keine .ja } = .ja ∧
    Durchsuchung.beschwerdestelle ⟨2026, 12, 23⟩ = .bundesfinanzgericht := by
  decide +kernel

/-- **Frage:** Darf jemand dabei sein, dem ich vertraue, wenn die Finanz mein Büro durchsucht?
    **Antwort:** Ja, bis zu zwei Personen, die Sie nennen, etwa Ihre Anwältin. Sie dürfen nicht selbst in derselben Sache verdächtig sein (§ 93 Abs 5 Finanzstrafgesetz). Die Beamten müssen auf sie warten, außer das würde die Durchsuchung unangemessen verzögern oder ihren Erfolg
    gefährden. Ihr Büro ist dabei wie eine Wohnung geschützt. -/
theorem frage_vertrauensperson_durchsuchung :
    Durchsuchung.zuzuziehen ⟨true, 2⟩ = 2 ∧ Durchsuchung.zuzuziehen ⟨true, 3⟩ = 2 ∧ Durchsuchung.aufVertrauenspersonWarten ⟨true, 1⟩ .nein .nein = .ja ∧ Durchsuchung.aufVertrauenspersonWarten ⟨true, 1⟩ .nein .ja = .nein ∧
    Durchsuchung.istHausdurchsuchung .geschaeftsraum = .ja := by
  decide

/-- **Frage:** Ich habe nur eine Steuererklärung zu spät abgegeben. Darf die Finanz deshalb meine Wohnung durchsuchen?
    **Antwort:** Nein, wenn nur eine Finanzordnungswidrigkeit im Raum steht (§ 93 Abs 2 Finanzstrafgesetz; so versteht ihn der Verwaltungsgerichtshof, 97/14/0153). Besteht aber der begründete Verdacht, dass Steuern hinterzogen oder grob fahrlässig verkürzt wurden, ist eine Durchsuchung möglich. Sie muss
    auch dann verhältnismäßig sein. -/
theorem frage_durchsuchung_ordnungswidrigkeit :
    Durchsuchung.hausdurchsuchung { Durchsuchung.musterHaus with nurOrdnungswidrigkeit := true } = .nein ∧ Durchsuchung.hausdurchsuchung { Durchsuchung.musterHaus with verhaeltnismaessig := .nein } = .nein ∧ Durchsuchung.hausdurchsuchung Durchsuchung.musterHaus = .ja := by
  decide

/-- **Frage:** Darf die Finanzstrafbehörde mein Handy mitnehmen und durchsuchen?
    **Antwort:** Seit 1. Jänner 2026 nur mit einer Anordnung des Vorsitzenden eines Spruchsenates. Darin muss stehen, welche Daten aus welchem Zeitraum gesucht werden (§ 92b Finanzstrafgesetz). Ohne Anordnung darf sie das Handy nur nehmen, wenn keine Zeit ist, auch nur eine mündliche
    Anordnung zu holen, und die Daten sonst verloren gingen. Dann darf sie vorläufig auch hineinschauen. Gegen die Anordnung und die Durchführung können Sie innerhalb eines Monats Beschwerde an das Bundesfinanzgericht erheben, auch wenn Sie nicht selbst beschuldigt sind. In Verfahren aus der Zeit vor 2026 gilt das, wenn die Beschlagnahme erst
    danach angeordnet wurde. -/
theorem frage_handy_finanzstrafbehoerde :
    Datentraeger.datenbeschlagnahme ⟨2026, 12, 23⟩ Datentraeger.musterHandy = .ja ∧ Datentraeger.datenbeschlagnahme ⟨2026, 12, 23⟩ { Datentraeger.musterHandy with anordnung := .keine .ja .nein } = .nein ∧ Datentraeger.anordnungVollstaendig { Datentraeger.musterAnordnung with zeitraum := false } = false ∧
    Datentraeger.sofortigeEinsicht ⟨2026, 12, 23⟩ { Datentraeger.musterHandy with anordnung := .keine .ja .ja } .nein = .ja ∧ Datentraeger.hatRecht .beschuldigterMitDatentraeger .beschwerde = true ∧ Datentraeger.hatRecht .unbeschuldigterMitDatentraeger .beschwerde = true ∧ Datentraeger.geltungsumfang ⟨2025, 6, 2⟩ ⟨2026, 1, 1⟩ ⟨2026, 12, 23⟩ = .alle := by
  decide +kernel

/-- **Frage:** Die Finanzstrafbehörde wertet das Handy meines Geschäftspartners aus. Darin sind auch Nachrichten von mir. Was darf ich verlangen?
    **Antwort:** Sie dürfen das Ergebnis der Auswertung sehen, soweit es Ihre Daten betrifft. Sie dürfen auch verlangen, dass Daten vernichtet werden, die für ein Strafverfahren sicher bedeutungslos sind oder nicht als Beweis verwendet werden dürfen (§ 92e Finanzstrafgesetz). Die Behörde
    muss Sie darüber informieren, wenn sie Sie kennt oder leicht ausforschen kann. Stehen Sie nur in der Buchhaltung, kann das entfallen, wenn die Verständigung aufwendig wäre. -/
theorem frage_nachrichten_auf_fremdem_handy :
    Datentraeger.hatRecht .betroffener .eigeneDatenEinsehen = true ∧ Datentraeger.hatRecht .betroffener .vernichtungBeantragen = true ∧ Datentraeger.hatRecht .betroffener .aufbereitungEinsehen = false ∧ Datentraeger.zuInformieren true .nein false .ja = .ja ∧ Datentraeger.zuInformieren true .nein true .ja = .nein := by
  decide

/-- **Frage:** Darf die Finanzstrafbehörde bei meiner Steuerberaterin meine Unterlagen beschlagnahmen?
    **Antwort:** Die Buchhaltung und die Belege ja. Den übrigen Schriftverkehr mit Ihnen nicht, außer er war zur Tat bestimmt, hat sie erleichtert oder stammt aus ihr (§ 89 Abs 3 Finanzstrafgesetz). Ist die Steuerberaterin selbst verdächtig, fällt dieser Schutz weg. Was für Ihre
    Verteidigung angefertigt wurde, ist geschützt, auch wenn es bei Ihnen zu Hause liegt (§ 89 Abs 4), außer Ihre Verteidigerin oder Ihr Verteidiger ist selbst verdächtig. Ob das auch für bloße Briefe bei Ihnen zu Hause gilt, hat der Verwaltungsgerichtshof, soweit ersichtlich, noch nicht entschieden. Widerspricht sie oder widersprechen Sie, müssen die Beamten die
    Unterlagen ungelesen versiegeln. Dann entscheidet der Vorsitzende eines Spruchsenates. -/
theorem frage_unterlagen_bei_steuerberaterin :
    Beschlagnahme.schutzLaesstZu ⟨2026, 12, 23⟩ { Beschlagnahme.musterKanzlei with unterlage := .buecher } = .ja ∧ Beschlagnahme.schutzLaesstZu ⟨2026, 12, 23⟩ { Beschlagnahme.musterKanzlei with unterlage := .belege } = .ja ∧ Beschlagnahme.schutzLaesstZu ⟨2026, 12, 23⟩ { Beschlagnahme.musterKanzlei with unterlage := .ausDerTat } = .ja ∧ Beschlagnahme.schutzLaesstZu ⟨2026, 12, 23⟩ { Beschlagnahme.musterKanzlei with verschwiegenerVerdaechtig := .ja } = .ja ∧ Beschlagnahme.schutzLaesstZu ⟨2026, 12, 23⟩ Beschlagnahme.musterKanzlei = .nein ∧
    Beschlagnahme.schutzLaesstZu ⟨2026, 12, 23⟩ { Beschlagnahme.musterFrei with herstellung := .fuerVerteidigung } = .nein ∧ Beschlagnahme.schutzLaesstZu ⟨2026, 12, 23⟩ { Beschlagnahme.musterFrei with herstellung := .fuerVerteidigung, verschwiegenerVerdaechtig := .ja } = .ja ∧ Beschlagnahme.zuVersiegeln ⟨2026, 12, 23⟩ true { Beschlagnahme.ohneEinwand with vomVerschwiegenen := true } = true ∧
    Beschlagnahme.zuVersiegeln ⟨2026, 12, 23⟩ true { Beschlagnahme.ohneEinwand with vomBeschuldigten := true } = true := by
  decide +kernel

/-- **Frage:** Der Zoll hat mein Auto beschlagnahmt, weil ein Bekannter damit geschmuggelt haben soll. Kann ich mich wehren?
    **Antwort:** Ja. Als Eigentümer dürfen Sie Beschwerde an das Bundesfinanzgericht erheben, auch wenn der Bescheid nur an den Lenker ging (Verwaltungsgerichtshof Ra 2026/16/0048). Die Frist beträgt einen Monat ab der Zustellung des Bescheides (§ 150 Abs 2); wann sie für Eigentümer beginnt, denen er nicht zugestellt wurde, sagt das Gesetz nicht. Wer das Auto nur geleast hat, darf das nicht. Die Behörde kann das Auto auch gegen Zahlung seines Wertes
    freigeben, wenn sie es nicht als Beweis braucht und kein anderes Hindernis besteht (§ 89 Abs 7 Finanzstrafgesetz). Ist die Beschlagnahme nicht mehr gerechtfertigt, muss sie das Auto ohne Antrag zurückgeben, und zwar dem, dem sie es abgenommen hat. -/
theorem frage_auto_vom_zoll_beschlagnahmt :
    Beschlagnahme.darfBeschlagnahmeAnfechten .eigentuemer = true ∧ Beschlagnahme.darfBeschlagnahmeAnfechten .nutzungsberechtigter = false ∧ Beschlagnahme.freigabeErlaubt Beschlagnahme.musterFreigabe = .ja ∧
    Beschlagnahme.freigabeErlaubt { Beschlagnahme.musterFreigabe with alsBeweisBenoetigt := true } = .nein ∧ Beschlagnahme.rueckgabepflicht .nein .bisherigerInhaber = .ja ∧ Beschlagnahme.rueckgabepflicht .nein .andererEigentuemer = .nein := by
  decide

end AustrianLawLean.Fragen.FinanzstrafrechtErmittlung
