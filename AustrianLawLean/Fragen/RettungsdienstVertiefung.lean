import AustrianLawLean.TRDG.Finanzierung
import AustrianLawLean.KtnRDG.Beitraege
import AustrianLawLean.NoeRDG.Beitrag
import AustrianLawLean.StmkRDG.Verfahren

/-!
# Fragen: Rettungsdienst in Tirol, Kärnten, Niederösterreich und der Steiermark (Kosten, Entschädigung, Fristen)

Beispielfragen an die Module `TRDG.Finanzierung`, `KtnRDG.Beitraege`, `NoeRDG.Beitrag` und `StmkRDG.Verfahren`. Die Antworten gelten
im Modell (siehe Dateikopf der Module) für die dort genannten Fassungen, mit den Eingaben, die als Tatsachen geführt werden.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.RettungsdienstVertiefung

open AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.TRDG.Finanzierung in
/-- **Frage:** Eine Person wird in Tirol im Jahr 2026 von der Rettung geholt. Es gibt keine besondere gesetzliche Regel und keine
Vereinbarung über die Kosten. Trägt sie die Kosten des Einsatzes?
**Antwort:** Ja. Nach § 10 Abs 1 Tiroler Rettungsdienstgesetz trägt die Person die Aufwendungen, zu deren Gunsten der Einsatz
erfolgt ist. Gibt es eine besondere Bestimmung oder Vereinbarung, sagt Abs 1 nichts. -/
theorem frage_tirol_einsatzkosten :
    (kostentraeger ⟨2026, 6, 1⟩ false true .nein).map Kostenfolge.beguenstigteNachAbs1 = some true := by decide

open AustrianLawLean.TRDG.Finanzierung in
/-- **Frage:** Die Rettung benützt in Tirol bei einem Einsatz ein fremdes Grundstück, und dem Eigentümer entsteht dadurch ein
Vermögensnachteil. Bekommt er vom Land eine Vergütung?
**Antwort:** Ja, nach § 9 Abs 2; die Landesregierung setzt sie auf Antrag fest. Für die Benützung eines Gebäudes nennt Abs 2 keine
Vergütung (im Modell ‚nicht geregelt‘). -/
theorem frage_tirol_verguetung :
    verguetung ⟨2026, 6, 1⟩ .grundstueck true true = some .gegenLand := by decide

open AustrianLawLean.KtnRDG.Beitraege in
/-- **Frage:** Ein Rettungseinsatz in Kärnten beschädigt den Zaun eines Nachbarn, der den Einsatz dulden muss. Der Einsatz galt
ausschließlich dem Schutz seines eigenen Hauses vor Schaden. Bekommt er eine Entschädigung?
**Antwort:** Nein. Nach § 7 Abs 2 lit a K-RDG besteht kein Anspruch, wenn die Maßnahme ausschließlich oder
überwiegend der Abwehr von Schäden von ihm diente oder sonst in seinem Interesse lag. -/
theorem frage_ktn_eigenes_haus :
    entschaedigung ⟨2026, 6, 1⟩ .rettung { musterfall with imEigenenInteresse := true } = some .ausgeschlossen := by decide

open AustrianLawLean.KtnRDG.Beitraege in
/-- **Frage:** Bei einem ordnungsgemäßen Einsatz eines Notarztdienstes in Kärnten, der weder im Interesse des Betroffenen
oder seines Haushalts liegt noch mit seiner Zustimmung erfolgt, entsteht einem Duldungspflichtigen ein Schaden, den kein Dritter
ersetzen muss. Muss das Land die Entschädigung leisten (und nicht die Gemeinde)?
**Antwort:** Ja. Nach § 7 Abs 1 K-RDG leistet bei Flugrettungseinsätzen und Einsätzen der bodengebundenen Notarztdienste das
Land, sonst die Gemeinde. Die Höhe ist ‚angemessen‘, entgangener Gewinn wird nicht ersetzt. -/
theorem frage_ktn_notarzt_zahlerin :
    entschaedigung ⟨2026, 6, 1⟩ .notarztdienst musterfall = some (.gebuehrt .land) := by decide

open AustrianLawLean.NoeRDG.Beitrag in
/-- **Frage:** In Niederösterreich fordert der Krankenanstaltensprengel am 2. März 2026 zur Zahlung des Kostenersatzes auf. Am
30. März 2026 ist noch nicht gezahlt. Ist schon mit Bescheid vorzuschreiben?
**Antwort:** Nein. Die vier Wochen enden erst am 30. März 2026; am 31. März ist vorzuschreiben. -/
theorem frage_noe_vier_wochen :
    bescheidFaellig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ none = some .nein := by decide +kernel

open AustrianLawLean.NoeRDG.Beitrag in
/-- **Frage:** Schuldet in Niederösterreich auch eine unterhaltspflichtige Person den Kostenersatz, wenn die Hilfeleistung für ihr
Kind durchgeführt wurde?
**Antwort:** Ja, in Niederösterreich sind nach § 11 Abs 3 NÖ RDG auch die nach bürgerlichem Recht Unterhaltspflichtigen
kostenersatzpflichtig, soweit nicht Dritte wie die Sozialversicherung Ersatz leisten; § 11 Abs 4 nennt weitere Ausnahmen. -/
theorem frage_noe_unterhalt :
    ersatzpflichtig ⟨2026, 6, 1⟩ .unterhaltspflichtig = some true := by decide

open AustrianLawLean.StmkRDG.Verfahren in
/-- **Frage:** Einer Gemeinde in der Steiermark wird die Bekanntgabe des Rettungsbeitrags am 2. März 2026 zugestellt. Kann sie noch
am 14. April 2026 die Entscheidung der Landesregierung beantragen?
**Antwort:** Nein. Die sechs Wochen nach § 11 Abs 4 Steiermärkisches Rettungsdienstgesetz enden am 13. April 2026 und sind nicht erstreckbar. -/
theorem frage_stmk_sechs_wochen :
    gemeindeantragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein := by decide +kernel

open AustrianLawLean.StmkRDG.Verfahren in
/-- **Frage:** Eine Organisation der Bergrettung hat ihren Sitz in der Steiermark und arbeitet nicht auf Gewinn. Steht damit schon
fest, dass sie anzuerkennen ist?
**Antwort:** Nein. § 6 Abs 2 Steiermärkisches Rettungsdienstgesetz verlangt außerdem etwa den passenden Vereinszweck und eine
Einsatzstelle in jedem politischen Bezirk; ohne diese Angaben lässt das Modell die Anerkennung offen. -/
theorem frage_stmk_anerkennung :
    anerkennung ⟨2026, 6, 1⟩ true true .offen = some .offen := by decide

end AustrianLawLean.Fragen.RettungsdienstVertiefung
