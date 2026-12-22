import AustrianLawLean.NoeRDG.Rettungsdienst
import AustrianLawLean.KtnRDG.Rettungsdienst
import AustrianLawLean.StmkRDG.Rettungsdienst

/-!
# Fragen: Rettungsdienst in Niederösterreich, Kärnten und der Steiermark

Beispielfragen an die Module `NoeRDG.Rettungsdienst`, `KtnRDG.Rettungsdienst` und `StmkRDG.Rettungsdienst`. Die Antworten gelten im Modell
(siehe Dateikopf der Module), mit den Eingaben, die dort als Tatsachen geführt werden. Keine Rechtsauskunft. Siehe README.

Die Beträge sind die Wortlautbeträge der Gesetze; die jeweils gültigen Beträge folgen Verordnungen und Valorisierung und sind hier nicht gemodelt.

-/

namespace AustrianLawLean.Fragen.Rettungsdienst3

/-! ## Rettungsdienst in Niederösterreich, Kärnten und der Steiermark -/

open AustrianLawLean.NoeRDG.Rettungsdienst in
/-- **Frage:** Die Gemeinde schließt mit dem Rettungsdienst einen Vertrag mit einer Mindestlaufzeit von vier Jahren, sonst vollständig.
Muss die Landesregierung die Genehmigung des Vertrags in Niederösterreich versagen?
**Antwort:** Ja. Nach § 3 Abs 3 Z 7 NÖ RDG braucht der Vertrag eine Mindestlaufzeit von fünf Jahren; fehlt das, ist nach Abs 5 zu versagen. -/
theorem frage_noe_laufzeit_vier_jahre :
    genehmigungZuVersagen { mustervertrag with laufzeitJahre := 4 } = true := by decide

open AustrianLawLean.NoeRDG.Rettungsdienst in
/-- **Frage:** Eine Patientin wird mit Rettungswagen in Niederösterreich ins Krankenhaus gebracht. Die Sozialversicherung zahlt 40 Euro,
die Fahrt kostet 100 Euro. Muss die Patientin den Rest zahlen, wenn sie das Krankenhaus lebend erreicht?
**Antwort:** Ja, 60 Euro. Nach § 11 Abs 4 NÖ RDG besteht die Kostenersatzpflicht nur insoweit, als Dritte nichts zahlen; die Höhe der Kosten
kommt aus der Verordnung des Sprengels, hier als Eingabe von 100 Euro angenommen. -/
theorem frage_noe_kostenrest :
    ersatzBetrag 10000 4000 false = 6000 := by decide

open AustrianLawLean.KtnRDG.Rettungsdienst in
/-- **Frage:** Ein Obmann einer Rettungsorganisation in Kärnten wurde mit Vorsatz zu einer Freiheitsstrafe von dreizehn Monaten verurteilt.
Ist die Verlässlichkeit der Vertreter damit ausgeschlossen?
**Antwort:** Ja. Nach § 5 Abs 2 lit c K-RDG ist die Verlässlichkeit jedenfalls ausgeschlossen, wenn eine Verurteilung zu mehr als einem Jahr
mit Vorsatz vorliegt. Dreizehn Monate sind mehr als ein Jahr; zwölf Monate genügen nicht. -/
theorem frage_ktn_dreizehn_monate :
    verlaesslichkeitJedenfallsAusgeschlossen [⟨true, 13⟩] = true := by decide

open AustrianLawLean.KtnRDG.Rettungsdienst in
/-- **Frage:** Eine Person wurde in Kärnten zweimal mit Vorsatz verurteilt, jeweils zu sieben Monaten Freiheitsstrafe. Ist die Verlässlichkeit
damit jedenfalls ausgeschlossen?
**Antwort:** Nein. Die Regel fragt nach einer Verurteilung zu mehr als einem Jahr; ob mehrere Verurteilungen zusammengerechnet werden, sagt
der Wortlaut nicht, das Modell rechnet sie nicht zusammen (Lesart). -/
theorem frage_ktn_zwei_kurze :
    verlaesslichkeitJedenfallsAusgeschlossen [⟨true, 7⟩, ⟨true, 7⟩] = false := by decide

open AustrianLawLean.KtnRDG.Rettungsdienst in
/-- **Frage:** Die Kosten eines Notarzteinsatzes mit bodengebundenem Notarztdienst in Kärnten betragen 1 000 Euro. Wie viel davon trägt die
Gemeinde?
**Antwort:** Nach § 9a Abs 1 K-RDG 500 Euro, die Hälfte; der Rest trägt das Land. -/
theorem frage_ktn_notarzt_gemeinde :
    gemeindeanteilCent 100000 = 50000 := by decide

open AustrianLawLean.StmkRDG.Rettungsdienst in
/-- **Frage:** Die Landesregierung hat einen Vertrag mit einer Rettungsorganisation in der Steiermark sechs Monate lang nicht schriftlich
versagt. Gilt der Vertrag als genehmigt?
**Antwort:** Ja. Nach § 4 Abs 3 Steiermärkisches Rettungsdienstgesetz gilt die Genehmigung als erteilt, wenn nicht binnen sechs Monaten
schriftlich versagt wird. Ob die Behörde trotz eines Mangels im Vertrag versagen müsste, ist offen (siehe Befunde des Moduls). -/
theorem frage_stmk_fiktion :
    genehmigungErteilt 6 false = true := by decide

open AustrianLawLean.StmkRDG.Rettungsdienst in
/-- **Frage:** Eine Gemeinde in der Steiermark soll 3 634 Euro Geldstrafe für eine Verwaltungsübertretung nach § 16 Steiermärkisches
Rettungsdienstgesetz zahlen; darf die Behörde mehr verhängen?
**Antwort:** Nein. Der Strafrahmen ist mit „bis zu 3634 Euro“ nach oben begrenzt; 3 634,01 Euro übersteigen die Grenze. -/
theorem frage_stmk_strafe_obergrenze :
    geldstrafeHoechstens 363401 = false := by decide

end AustrianLawLean.Fragen.Rettungsdienst3
