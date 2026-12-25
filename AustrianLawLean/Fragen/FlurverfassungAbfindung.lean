import AustrianLawLean.BgldFLG.Abfindung
import AustrianLawLean.KtnFLG.Abfindung
import AustrianLawLean.OoeFLG.Abfindung

/-!
# Fragen: Flurverfassung, Abfindung (Burgenland, Kärnten und Oberösterreich)

Beispielfragen an die Module `BgldFLG.Abfindung`, `KtnFLG.Abfindung` und `OoeFLG.Abfindung`. Die Antworten gelten im Modell und
für den 25. Dezember 2026 (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FlurverfassungAbfindung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.BgldFLG.Abfindung in
/-- **Frage:** Im Burgenland werden Ihre Grundstücke zusammengelegt. Ihr Anspruch auf neue Grundstücke ist 10 000 Euro
    wert, zugeteilt werden Ihnen Grundstücke im Wert von 10 600 Euro. Ist das erlaubt?
    **Antwort:** Nein. Der Unterschied darf höchstens fünf Prozent betragen, hier also 500 Euro. -/
theorem frage_bgld_fuenf_prozent : unterschiedOk ⟨2026, 12, 25⟩ 1000000 1060000 = .nein := by decide

open AustrianLawLean.BgldFLG.Abfindung in
/-- **Frage:** Im Burgenland sollen die neuen Grundstücke schon vorläufig übernommen werden. Sie sagen dazu nichts. Zählt
    Ihr Schweigen als Nein?
    **Antwort:** Nein, wer nichts erklärt, gilt als einverstanden. Sind alle anderen Voraussetzungen erfüllt, darf die
    Behörde die Übernahme sogar anordnen, wenn alle schweigen. -/
theorem frage_bgld_schweigen : uebernahmeZulaessig ⟨2026, 12, 25⟩ musterUebernahme = .ja := by decide

open AustrianLawLean.KtnFLG.Abfindung in
/-- **Frage:** In Kärnten sollen Sie Grundstücke bekommen, mit denen Sie Ihren Betrieb völlig umstellen müssten. Sie
    stimmen nicht zu. Darf die Behörde sie Ihnen trotzdem zuteilen?
    **Antwort:** Nein. Eine Zuteilung, die den ganzen Betrieb umstellt, braucht Ihre Zustimmung. -/
theorem frage_ktn_umstellung : zuteilbar ⟨2026, 12, 25⟩ .ja false = .nein := by decide

open AustrianLawLean.KtnFLG.Abfindung in
/-- **Frage:** Ihr Zusammenlegungsplan in Kärnten wurde am 1. Juni 2026 rechtskräftig, und Ihre Abfindung war
    gesetzwidrig. Sie schicken die Beschwerde auf Schadenersatz am 30. Juni 2026 ab. Ist das rechtzeitig?
    **Antwort:** Nein. Die Frist von vier Wochen endete am 29. Juni 2026. -/
theorem frage_ktn_schadenersatz_frist : schadenersatz .ja ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .nein := by decide +kernel

open AustrianLawLean.OoeFLG.Abfindung in
/-- **Frage:** In Oberösterreich möchten Sie statt eines neuen Grundstücks Geld. Sie und alle, die Rechte an dem
    Grundstück haben, stimmen schriftlich zu, auch der Höhe. Kann die Behörde das ablehnen?
    **Antwort:** Nein. Dann muss Ihr Anspruch in Geld abgegolten werden. -/
theorem frage_ooe_geld_pflicht : geldabfindungOoe ⟨2026, 12, 25⟩ true true = some .pflicht := by decide

open AustrianLawLean.OoeFLG.Abfindung in
/-- **Frage:** Sie und Ihr Bruder besitzen in Oberösterreich ein Grundstück je zur Hälfte. Nur Sie beantragen, den
    Anspruch auf neue Grundstücke zu teilen. Wird geteilt?
    **Antwort:** Nein. In Oberösterreich müssen alle Miteigentümer die Teilung beantragen. -/
theorem frage_ooe_aufteilung : aufzuteilen ⟨2026, 12, 25⟩ .ja 1 2 = some .nein := by decide

open AustrianLawLean.BgldFLG.Abfindung in
/-- **Frage:** Sie und Ihr Bruder besitzen im Burgenland ein Grundstück je zur Hälfte. Nur Sie beantragen, den Anspruch
    auf neue Grundstücke zu teilen, und die Teilung dient der Zusammenlegung. Wird geteilt?
    **Antwort:** Ja. Im Burgenland genügt der Antrag einer Miteigentümerin oder eines Miteigentümers. -/
theorem frage_bgld_aufteilung : aufzuteilen ⟨2026, 12, 25⟩ .ja 1 = .ja := by decide

open AustrianLawLean.OoeFLG.Abfindung in
/-- **Frage:** Sie haben in Oberösterreich ein Grundstück gepachtet, das bei der Zusammenlegung ersetzt wird. Der Bescheid
    darüber ist am 2. März 2026 rechtskräftig geworden. Können Sie noch am 2. Juni 2026 kündigen?
    **Antwort:** Ja, dafür haben Sie drei Monate. Bei einer Miete wäre es nur ein Monat. -/
theorem frage_ooe_pacht_frist :
    kuendigungsfrist false ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧
    kuendigungsfrist true ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧
    kuendigungsfrist true ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .nein := by decide +kernel

open AustrianLawLean.BgldFLG.Abfindung in
/-- **Frage:** Im Burgenland ordnete die Behörde am 1. März 2016 die vorläufige Übernahme an. Am 1. März 2026 widmete die
    Gemeinde 1 000 Quadratmeter um, die früher Ihnen gehörten. 400 davon haben Sie wieder zugeteilt bekommen, und
    jeder Quadratmeter ist nun 5 Euro mehr wert. Bekommen Sie 3 000 Euro, wenn Sie den Antrag am 1. März 2029 stellen?
    **Antwort:** Ja, für die 600 Quadratmeter, die Sie nicht zurückbekommen haben. Umwidmung und Antrag liegen noch in den
    Fristen von zehn und drei Jahren. -/
theorem frage_bgld_wertausgleich :
    wertausgleich ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ 500 1000 400 = some 300000 := by decide +kernel

end AustrianLawLean.Fragen.FlurverfassungAbfindung
