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
/-- **Frage:** Der NÖ Krankenanstaltensprengel schließt für die Gemeinden mit einer Rettungsorganisation einen Vertrag mit einer Mindestlaufzeit von vier Jahren, sonst vollständig.
Muss die Landesregierung die Genehmigung des Vertrags in Niederösterreich versagen?
**Antwort:** Ja. Nach § 3 Abs 3 Z 7 NÖ RDG braucht der Vertrag eine Mindestlaufzeit von fünf Jahren; fehlt das, ist nach Abs 5 zu versagen. -/
theorem frage_noe_laufzeit_vier_jahre :
    genehmigungZuVersagen { mustervertrag with laufzeitJahre := 4 } = true := by decide

open AustrianLawLean.NoeRDG.Rettungsdienst in
/-- **Frage:** Eine Patientin wird in Niederösterreich mit dem Rettungswagen ins Krankenhaus gebracht. Angenommen, der Sprengel hebt für die
Fahrt einen Kostenersatz ein, die Kosten betragen 100 Euro (Höhe nach Verordnung, hier Eingabe), und die Sozialversicherung zahlt 40 Euro an
den Sprengel. Muss die Patientin den Rest zahlen, wenn sie das Krankenhaus lebend erreicht?
**Antwort:** Ja, 60 Euro. Nach § 11 Abs 4 NÖ RDG besteht die Kostenersatzpflicht nur insoweit, als Dritte nichts zahlen. -/
theorem frage_noe_kostenrest :
    ersatzBetrag 10000 4000 false = 6000 := by decide

open AustrianLawLean.KtnRDG.Rettungsdienst in
/-- **Frage:** Ein Obmann einer Rettungsorganisation in Kärnten wurde von einem inländischen Gericht mit Vorsatz zu einer Freiheitsstrafe von
dreizehn Monaten verurteilt; er ist satzungsgemäß vertretungsberechtigt. Ist die Verlässlichkeit der Vertreter damit ausgeschlossen?
**Antwort:** Ja. Nach § 5 Abs 2 lit c K-RDG ist die Verlässlichkeit jedenfalls ausgeschlossen, wenn eine Verurteilung zu mehr als einem Jahr
mit Vorsatz durch ein inländisches Gericht vorliegt. Dreizehn Monate sind mehr als ein Jahr. -/
theorem frage_ktn_dreizehn_monate :
    verlaesslichkeitJedenfallsAusgeschlossen [beispielVerurteilung true 13] = true := by decide

open AustrianLawLean.KtnRDG.Rettungsdienst in
/-- **Frage:** Eine vertretungsberechtigte Person wurde in Kärnten zweimal von inländischen Gerichten mit Vorsatz verurteilt, jeweils zu sieben
Monaten Freiheitsstrafe. Ist die Verlässlichkeit damit jedenfalls ausgeschlossen?
**Antwort:** Nein. Die Regel fragt nach einer Verurteilung zu mehr als einem Jahr; ob mehrere Verurteilungen zusammengerechnet werden, sagt
der Wortlaut nicht, das Modell rechnet sie nicht zusammen (Lesart). -/
theorem frage_ktn_zwei_kurze :
    verlaesslichkeitJedenfallsAusgeschlossen [beispielVerurteilung true 7, beispielVerurteilung true 7] = false := by decide

open AustrianLawLean.KtnRDG.Rettungsdienst in
/-- **Frage:** Kosten eines Notarzteinsatzes mit bodengebundenem Notarztdienst in Kärnten betragen 1 000 Euro. Tragen die Gemeinden insgesamt
die Hälfte davon, also 500 Euro?
**Antwort:** Ja. Nach § 9a Abs 1 K-RDG erstatten die Gemeinden zusammen 50 v.H. der Kosten; wie viel davon auf eine einzelne Gemeinde entfällt,
richtet sich nach ihrer gewichteten Volkszahl (§ 9a Abs 2, nicht modelliert). -/
theorem frage_ktn_notarzt_gemeinde :
    gemeindeanteilCent 100000 = 50000 := by decide

open AustrianLawLean.StmkRDG.Rettungsdienst in
/-- **Frage:** Die Landesregierung hat einen Vertrag mit einer Rettungsorganisation in der Steiermark sechs Monate nach Vorlage nicht schriftlich
versagt; es liegt kein Versagungsgrund nach § 4 Abs 3 Satz 3 vor. Gilt die Genehmigung als erteilt?
**Antwort:** Ja. Nach § 4 Abs 3 Steiermärkisches Rettungsdienstgesetz gilt die Genehmigung als erteilt, wenn nicht binnen sechs Monaten
schriftlich versagt wird. Bei einem Versagungsgrund müsste die Behörde versagen (Satz 3); ob die Fiktion dann trotzdem eintritt, ist offen. -/
theorem frage_stmk_fiktion :
    genehmigungFiktiv 6 false .ja = .ja := by decide

open AustrianLawLean.StmkRDG.Rettungsdienst in
/-- **Frage:** Eine Person begeht in der Steiermark eine Verwaltungsübertretung nach § 16 Steiermärkisches Rettungsdienstgesetz. Darf die
Bezirksverwaltungsbehörde mehr als 3 634 Euro Geldstrafe verhängen?
**Antwort:** Nein. Der Strafrahmen ist mit „bis zu 3634 Euro“ nach oben begrenzt; 3 634,01 Euro übersteigen die Grenze. -/
theorem frage_stmk_strafe_obergrenze :
    geldstrafeHoechstens 363401 = false := by decide

end AustrianLawLean.Fragen.Rettungsdienst3
