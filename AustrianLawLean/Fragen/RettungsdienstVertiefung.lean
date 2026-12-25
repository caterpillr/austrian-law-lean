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
/-- **Frage:** Sie werden 2026 in Tirol von der Rettung geholt. Es gibt dafür weder eine besondere gesetzliche Regel noch eine
Vereinbarung über die Kosten. Müssen Sie die Kosten des Einsatzes tragen?
**Antwort:** Ja. In Tirol zahlt nach dem Rettungsdienstgesetz, wem der Einsatz zugutekam. -/
theorem frage_tirol_einsatzkosten :
    (kostentraeger ⟨2026, 6, 1⟩ false true .nein).map Kostenfolge.beguenstigteNachAbs1 = some true := by decide

open AustrianLawLean.TRDG.Finanzierung in
/-- **Frage:** Die Rettung benützt bei einem Einsatz in Tirol Ihr Grundstück, und Ihnen entsteht dadurch ein finanzieller
Nachteil. Bekommen Sie dafür eine Vergütung vom Land Tirol?
**Antwort:** Ja. Sie haben Anspruch gegen das Land Tirol. Für die Benützung eines Gebäudes regelt das Tiroler Gesetz keine
Vergütung. -/
theorem frage_tirol_verguetung :
    verguetung ⟨2026, 6, 1⟩ .grundstueck true true = some .gegenLand ∧
    verguetung ⟨2026, 6, 1⟩ .baulicheAnlage true true = some .nichtGeregelt := by decide

open AustrianLawLean.KtnRDG.Beitraege in
/-- **Frage:** In Kärnten beschädigt ein Rettungseinsatz Ihren Zaun, und Sie mussten den Einsatz dulden. Er diente nur
dazu, Ihr eigenes Haus vor Schaden zu schützen. Bekommen Sie eine Entschädigung?
**Antwort:** Nein. In Kärnten gibt es nichts, wenn der Einsatz ausschließlich oder überwiegend Ihrem Schutz oder Interesse
diente. -/
theorem frage_ktn_eigenes_haus :
    entschaedigung ⟨2026, 6, 1⟩ .rettung { musterfall with imEigenenInteresse := true } = some .ausgeschlossen := by decide

open AustrianLawLean.KtnRDG.Beitraege in
/-- **Frage:** Bei einem ordnungsgemäßen Notarzteinsatz in Kärnten entsteht Ihnen ein Schaden, den Sie dulden mussten und den
kein Dritter ersetzen muss. Der Einsatz lag nicht in Ihrem oder Ihrer Hausgenossen Interesse, und Sie haben nicht zugestimmt. Zahlt
das Land die Entschädigung?
**Antwort:** Ja. Beim Notarztdienst und bei der Flugrettung zahlt in Kärnten das Land, sonst die Gemeinde. Ersetzt wird ein
angemessener Betrag, aber kein entgangener Gewinn. -/
theorem frage_ktn_notarzt_zahlerin :
    entschaedigung ⟨2026, 6, 1⟩ .notarztdienst musterfall = some (.gebuehrt .land) ∧
    entschaedigung ⟨2026, 6, 1⟩ .flugrettung musterfall = some (.gebuehrt .land) ∧
    entschaedigung ⟨2026, 6, 1⟩ .rettung musterfall = some (.gebuehrt .gemeinde) ∧
    ersatzfaehigCent 10000 3000 = 7000 := by decide

open AustrianLawLean.NoeRDG.Beitrag in
/-- **Frage:** Sie bekommen in Niederösterreich am 2. März 2026 die Aufforderung, den Kostenersatz für einen Rettungseinsatz zu
zahlen. Am 30. März 2026 haben Sie noch nicht gezahlt. Muss dann schon ein Bescheid ergehen?
**Antwort:** Nein. Die vier Wochen enden in Niederösterreich erst am 30. März 2026. Ab dem 31. März ist der Bescheid zu
erlassen, soweit Sie den Kostenersatz überhaupt schulden. -/
theorem frage_noe_vier_wochen :
    bescheidFaellig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ none = some .nein ∧
    bescheidFaellig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ none = some .ja := by decide +kernel

open AustrianLawLean.NoeRDG.Beitrag in
/-- **Frage:** Die Rettung hat in Niederösterreich Ihrem Kind geholfen, für dessen Unterhalt Sie sorgen müssen. Schulden
auch Sie den Kostenersatz?
**Antwort:** Ja. In Niederösterreich schulden ihn auch Unterhaltspflichtige. Zahlt aber etwa die Sozialversicherung, schulden
Sie nur den Rest. Ist das Kind auf dem Weg ins Krankenhaus gestorben, gibt es keinen Kostenersatz. -/
theorem frage_noe_unterhalt :
    ersatzpflichtig ⟨2026, 6, 1⟩ .unterhaltspflichtig false false = some true ∧
    ersatzpflichtig ⟨2026, 6, 1⟩ .unterhaltspflichtig true false = some false ∧
    ersatzpflichtig ⟨2026, 6, 1⟩ .unterhaltspflichtig false true = some false ∧
    AustrianLawLean.NoeRDG.Rettungsdienst.ersatzBetrag ⟨2026, 6, 1⟩ 10000 4000 false = some 6000 := by decide

open AustrianLawLean.StmkRDG.Verfahren in
/-- **Frage:** Sie vertreten eine steirische Gemeinde, der am 2. März 2026 die Bekanntgabe des Rettungsbeitrags zugestellt wurde.
Können Sie noch am 14. April 2026 beantragen, dass die Landesregierung entscheidet?
**Antwort:** Nein. Die Frist von sechs Wochen endet in diesem Fall am 13. April 2026. Sie kann nicht verlängert werden. -/
theorem frage_stmk_sechs_wochen :
    gemeindeantragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein ∧
    gemeindeantragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja := by decide +kernel

open AustrianLawLean.StmkRDG.Verfahren in
/-- **Frage:** Ihre Bergrettung hat ihren Sitz in der Steiermark und arbeitet nicht auf Gewinn. Steht damit fest, dass sie
anerkannt wird?
**Antwort:** Nein. Es braucht noch mehr, etwa die passende Aufgabe in der Satzung und genug Einsatzstellen in den Bezirken.
Für Graz und einige Bezirke genügt eine gemeinsame. -/
theorem frage_stmk_anerkennung :
    anerkennung ⟨2026, 6, 1⟩ true true .offen = some .offen ∧
    anerkennung ⟨2026, 6, 1⟩ true true .nein = some .nein := by decide

end AustrianLawLean.Fragen.RettungsdienstVertiefung
