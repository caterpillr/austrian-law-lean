import AustrianLawLean.NoeRDG.Rettungsdienst
import AustrianLawLean.KtnRDG.Rettungsdienst
import AustrianLawLean.StmkRDG.Rettungsdienst

/-!
# Fragen: Rettungsdienst in Niederösterreich, Kärnten und der Steiermark

Beispielfragen an die Module `NoeRDG.Rettungsdienst`, `KtnRDG.Rettungsdienst` und `StmkRDG.Rettungsdienst`. Die Antworten gelten im Modell
(siehe Dateikopf der Module), mit den Eingaben, die dort als Tatsachen geführt werden. Keine Rechtsauskunft. Siehe README.

Jedes Modul antwortet erst ab seinem Geltungsbeginn (Niederösterreich 1. Jänner 2021, Kärnten 7. August 2024, Steiermark 1. Jänner 2025);
die Fragen meinen Sachverhalte danach.

Die Beträge sind die Wortlautbeträge der Gesetze; die jeweils gültigen Beträge folgen Verordnungen und Valorisierung und sind hier nicht gemodelt.

-/

namespace AustrianLawLean.Fragen.Rettungsdienst3

/-! ## Rettungsdienst in Niederösterreich, Kärnten und der Steiermark -/

open AustrianLawLean.NoeRDG.Rettungsdienst in
/-- **Frage:** Der NÖ Krankenanstaltensprengel schließt für die Gemeinden mit einer Rettungsorganisation einen Vertrag mit einer Mindestlaufzeit von vier Jahren, sonst vollständig.
Muss die Landesregierung die Genehmigung des Vertrags in Niederösterreich versagen?
**Antwort:** Ja. Nach § 3 Abs 3 Z 7 NÖ RDG braucht der Vertrag eine Mindestlaufzeit von fünf Jahren; fehlt das, ist nach Abs 5 zu versagen. -/
theorem frage_noe_laufzeit_vier_jahre :
    genehmigungZuVersagen ⟨2026, 6, 1⟩ { mustervertrag with laufzeitJahre := 4 } = some true := by decide

open AustrianLawLean.NoeRDG.Rettungsdienst in
/-- **Frage:** Eine Patientin wird in Niederösterreich mit dem Rettungswagen ins Krankenhaus gebracht. Angenommen, der Sprengel hebt für die
Fahrt einen Kostenersatz ein, die Kosten betragen 100 Euro (Höhe nach Verordnung, hier Eingabe), und die Sozialversicherung zahlt 40 Euro an
den Sprengel. Muss die Patientin den Rest zahlen, wenn sie das Krankenhaus lebend erreicht?
**Antwort:** Ja, 60 Euro. Nach § 11 Abs 4 NÖ RDG besteht die Kostenersatzpflicht nur insoweit, als Dritte nichts zahlen. -/
theorem frage_noe_kostenrest :
    ersatzBetrag ⟨2026, 6, 1⟩ 10000 4000 false = some 6000 := by decide

open AustrianLawLean.KtnRDG.Rettungsdienst in
/-- **Frage:** Ein Obmann einer Rettungsorganisation in Kärnten wurde von einem inländischen Gericht mit Vorsatz zu einer Freiheitsstrafe von
dreizehn Monaten verurteilt; er ist satzungsgemäß vertretungsberechtigt. Ist die Verlässlichkeit der Vertreter damit ausgeschlossen?
**Antwort:** Ja. Nach § 5 Abs 2 lit c K-RDG ist die Verlässlichkeit jedenfalls ausgeschlossen, wenn eine Verurteilung zu mehr als einem Jahr
mit Vorsatz durch ein inländisches Gericht vorliegt. Dreizehn Monate sind mehr als ein Jahr. -/
theorem frage_ktn_dreizehn_monate :
    verlaesslichkeitJedenfallsAusgeschlossen ⟨2026, 6, 1⟩ [beispielVerurteilung true 13] = some true := by decide

open AustrianLawLean.KtnRDG.Rettungsdienst in
/-- **Frage:** Eine vertretungsberechtigte Person wurde in Kärnten zweimal von inländischen Gerichten mit Vorsatz verurteilt, jeweils zu sieben
Monaten Freiheitsstrafe. Ist die Verlässlichkeit damit jedenfalls ausgeschlossen?
**Antwort:** Offen nach dem Wortlaut; im Modell liegt der Ausschlussgrund nicht vor. Die Regel fragt nach einer Verurteilung zu mehr als
einem Jahr; ob mehrere Verurteilungen zusammengerechnet werden, sagt der Wortlaut nicht, das Modell rechnet sie nicht zusammen (Lesart).
Ob die Verlässlichkeit ohne diesen Grund gegeben ist, bleibt eine Wertung. -/
theorem frage_ktn_zwei_kurze :
    verlaesslichkeitJedenfallsAusgeschlossen ⟨2026, 6, 1⟩ [beispielVerurteilung true 7, beispielVerurteilung true 7] = some false := by decide

open AustrianLawLean.KtnRDG.Rettungsdienst in
/-- **Frage:** Kosten eines Notarzteinsatzes mit bodengebundenem Notarztdienst in Kärnten betragen 1 000 Euro. Tragen die Gemeinden insgesamt
die Hälfte davon, also 500 Euro?
**Antwort:** Ja. Nach § 9a Abs 1 K-RDG erstatten die Gemeinden zusammen 50 v.H. der Kosten; wie viel davon auf eine einzelne Gemeinde entfällt,
richtet sich nach ihrer gewichteten Volkszahl (§ 9a Abs 2, nicht modelliert). -/
theorem frage_ktn_notarzt_gemeinde :
    gemeindeanteilCent ⟨2026, 6, 1⟩ 100000 = some 50000 := by decide

open AustrianLawLean.StmkRDG.Rettungsdienst in
/-- **Frage:** Ein Vertrag mit einer Rettungsorganisation in der Steiermark wird der Landesregierung am 2. März 2026 vorgelegt und nicht
schriftlich versagt; es liegt kein Versagungsgrund nach § 4 Abs 3 Satz 3 vor. Gilt die Genehmigung am 3. September 2026 als erteilt?
**Antwort:** Ja. Nach § 4 Abs 3 Steiermärkisches Rettungsdienstgesetz gilt die Genehmigung als erteilt, wenn nicht binnen sechs Monaten
schriftlich versagt wird. Bei einem Versagungsgrund müsste die Behörde versagen (Satz 3); ob die Fiktion dann trotzdem eintritt, ist
offen. -/
theorem frage_stmk_fiktion :
    genehmigungFiktiv ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ none .ja = some .ja := by decide +kernel

open AustrianLawLean.StmkRDG.Rettungsdienst in
/-- **Frage:** Ein Vertrag wird der Landesregierung in der Steiermark am 31. August 2025 vorgelegt. Die sechs Monate enden rechnerisch am
Samstag, 28. Februar 2026. Gilt die Genehmigung am 1. März 2026 schon als erteilt?
**Antwort:** Nein. Fällt das Ende auf einen Samstag, rechnet das Modell nach § 33 Abs 2 AVG und Art 5 EuFrÜb bis Montag, 2. März 2026
(Lesart, das Gesetz selbst sagt dazu nichts); eine Versagung an diesem Tag ist noch rechtzeitig. -/
theorem frage_stmk_fristende :
    genehmigungFiktiv ⟨2025, 8, 31⟩ ⟨2026, 3, 1⟩ none .ja = some .nein := by decide +kernel

open AustrianLawLean.StmkRDG.Rettungsdienst in
/-- **Frage:** Eine Person begeht in der Steiermark eine Verwaltungsübertretung nach § 16 Steiermärkisches Rettungsdienstgesetz. Darf die
Bezirksverwaltungsbehörde mehr als 3 634 Euro Geldstrafe verhängen?
**Antwort:** Nein. Der Strafrahmen ist mit „bis zu 3634 Euro“ nach oben begrenzt; 3 634,01 Euro übersteigen die Grenze. -/
theorem frage_stmk_strafe_obergrenze :
    geldstrafeHoechstens ⟨2025, 6, 1⟩ 363401 = some false := by decide

end AustrianLawLean.Fragen.Rettungsdienst3
