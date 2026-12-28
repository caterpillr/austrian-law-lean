import AustrianLawLean.KtnAGO.Mandate
import AustrianLawLean.KtnAGO.Ausschuesse
import AustrianLawLean.KtnAGO.Fragerecht

/-!
# Fragen: Gemeinderat in Kärnten – Mandat, Ausschüsse und Fragestunde

Beispielfragen an die Module `KtnAGO.Mandate`, `KtnAGO.Ausschuesse` und `KtnAGO.Fragerecht`. Die Antworten gelten im Modell, für
Kärnten, für die genannten Stichtage und mit den dort genannten Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KtnGemeindeorgane

/-- **Frage:** Sie sind Gemeinderätin in Kärnten und wollen Ihr Mandat zurücklegen, „wenn die Partei eine Nachfolge gefunden
hat“; Ihre Erklärung langt am 3. Mai 2027 beim Gemeindeamt ein. Gilt diese Bedingung?
**Antwort:** Nein. Bedingungen haben keine Wirkung. Ihre schriftliche, eigenhändig unterschriebene Erklärung wirkt ab dem
Einlangen beim Gemeindeamt; nur ein von Ihnen genannter späterer Tag würde das verschieben. -/
theorem frage_ktn_verzicht_bedingung :
    AustrianLawLean.KtnAGO.Mandate.verzichtWirksamAb ⟨true, true, ⟨2027, 5, 3⟩, none, true⟩ = some (some ⟨2027, 5, 3⟩) := by
  decide +kernel

/-- **Frage:** Ein Gemeinderat in Kärnten hat vom 10. Jänner bis 10. März 2027 ohne triftigen Grund alle Sitzungen versäumt, obwohl
ihn der Bürgermeister schriftlich unter Hinweis auf die Folgen zum Erscheinen aufgefordert hat. Hat er damit sein Mandat verloren?
**Antwort:** Nein. Nach dem Modell ist der Grund für einen Mandatsverlust gegeben, verloren ist das Mandat aber erst, wenn es der
Verfassungsgerichtshof auf Antrag des Gemeinderates für verlustig erklärt (der zweite Teil des Satzes folgt aus der Definition nach
§ 30 Abs 2). -/
theorem frage_ktn_fehlen :
    AustrianLawLean.KtnAGO.Mandate.verlustGrund ⟨2027, 3, 11⟩ AustrianLawLean.KtnAGO.Mandate.musterFern = some .ja ∧
    AustrianLawLean.KtnAGO.Mandate.mandatEndet false false false false false = false := by decide +kernel

/-- **Frage:** Nach der Kärntner Gemeinderatswahl am 28. Februar 2027 (kein Einspruch): Ist eine erste Sitzung des neuen
Gemeinderates am 11. April 2027 noch rechtzeitig?
**Antwort:** Ja. Sechs Wochen nach der Wahl enden am 11. April, einem Sonntag; bis dahin ist die Sitzung jedenfalls rechtzeitig. -/
theorem frage_ktn_erste_sitzung :
    AustrianLawLean.KtnAGO.Mandate.ersteSitzungRechtzeitig ⟨⟨2027, 2, 28⟩, false, false⟩ ⟨2027, 4, 11⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Ist in Kärnten ein Ausschuss mit drei Mitgliedern zulässig, in dem eine Partei mit Anspruch auf einen Sitz im
Gemeindevorstand nicht vertreten ist, ohne dass er erweitert wird?
**Antwort:** Nein. Der Ausschuss ist um ein Mitglied dieser Partei zu erweitern, außer es ist der Kontrollausschuss. -/
theorem frage_ktn_ausschuss_erweitern :
    AustrianLawLean.KtnAGO.Ausschuesse.erweiterung false [1, 2] [1] = [2] ∧
    AustrianLawLean.KtnAGO.Ausschuesse.erweiterung true [1, 2] [1] = [] := by decide

/-- **Frage:** Kann in Kärnten die Partei des Bürgermeisters den Obmann des Kontrollausschusses vorschlagen, wenn noch eine zweite
Partei im Gemeinderat sitzt?
**Antwort:** Nein. Sie hat nach § 26 Abs 3 in keinem Fall Anspruch darauf, außer sie ist die einzige Partei. Gilt für die Fassung bis
28. Februar 2027 (im Modell am 1. Juni 2026). -/
theorem frage_ktn_obmann_kontrolle (ps : List AustrianLawLean.KtnAGO.Ausschuesse.Partei) (i : Nat) (hn : 2 ≤ ps.length)
    (h : AustrianLawLean.KtnAGO.Ausschuesse.obmann ⟨2026, 6, 1⟩ ps = some (.zusteht i)) :
    ∃ p ∈ ps, p.id = i ∧ p.buergermeisterpartei = false :=
  AustrianLawLean.KtnAGO.Ausschuesse.nie_buergermeisterpartei ⟨2026, 6, 1⟩ ps i hn h

/-- **Frage:** Darf der Gemeinderat in Kärnten die Übernahme einer kleinen Haftung dem Gemeindevorstand übertragen?
**Antwort:** Nein. Haftungen dürfen nie übertragen werden, ebenso wenig genehmigungspflichtige Darlehen oder Leasingverträge und die
Veräußerung oder dingliche Belastung von unbeweglichem Gemeindevermögen. -/
theorem frage_ktn_haftung_uebertragen :
    AustrianLawLean.KtnAGO.Ausschuesse.uebertragbar ⟨2026, 6, 1⟩
      { AustrianLawLean.KtnAGO.Ausschuesse.musterAufgabe with art := .haftung } .ja = some .nein := by decide +kernel

/-- **Frage:** Sie sind Gemeinderat in Kärnten und Obmann zweier Ausschüsse. Bekommen Sie dafür das vierfache Sitzungsgeld?
**Antwort:** Nein. Haben Sie keinen Anspruch auf einen Bezug, bekommen Sie als Obmann das Doppelte (im Modell für die Sitzung Ihres
Ausschusses), auch wenn Sie mehrere Obmannfunktionen ausüben; mit Anspruch auf einen Bezug gebührt gar kein Sitzungsgeld. -/
theorem frage_ktn_sitzungsgeld_obmann :
    AustrianLawLean.KtnAGO.Fragerecht.sitzungsgeld ⟨2026, 1, 1⟩ 10000 .ausschussObmann false true = some 20000 := by
  decide +kernel

/-- **Frage:** Sie haben in Kärnten diesen Monat schon zwei Fragen für die Fragestunde eingebracht. Muss der Bürgermeister eine
dritte annehmen?
**Antwort:** Nein. Er hat sie an Sie zurückzustellen. -/
theorem frage_ktn_dritte_anfrage :
    AustrianLawLean.KtnAGO.Fragerecht.zurueckzustellen ⟨2026, 1, 1⟩ 2 = some true := by decide +kernel

/-- **Frage:** Eine schriftliche Anfrage an den Bürgermeister in Kärnten wurde am 10. März 2026 gestellt. Ist die schriftliche
Antwort am 11. Mai 2026 noch rechtzeitig?
**Antwort:** Offen. Die zwei Monate enden am 10. Mai, einem Sonntag; ob sich das Ende auf den Montag verschiebt, sagt die
Gemeindeordnung nicht. -/
theorem frage_ktn_anfrage_frist :
    AustrianLawLean.KtnAGO.Fragerecht.schriftlicheAntwortRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 5, 11⟩ = some .offen := by
  decide +kernel

end AustrianLawLean.Fragen.KtnGemeindeorgane
