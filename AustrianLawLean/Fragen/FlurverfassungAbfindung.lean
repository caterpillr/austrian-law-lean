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
/-- **Frage:** Im Burgenland hat Ihr Abfindungsanspruch (Wert, den Ihre neuen Grundstücke haben sollen) 10 000 Euro. Die neuen
Grundstücke sind 10 600 Euro wert. Geht das?
    **Antwort:** Nein, der Unterschied darf höchstens fünf Prozent sein, also 500 Euro (§ 21 Abs 2). -/
theorem frage_bgld_fuenf_prozent : unterschiedOk ⟨2026, 12, 25⟩ 1000000 1060000 = .nein := by decide

open AustrianLawLean.BgldFLG.Abfindung in
/-- **Frage:** Ihre Grundstücke im Burgenland werden zusammengelegt. Sie melden sich zur vorläufigen Übernahme nicht. Zählt das
als Nein, wenn alle anderen Voraussetzungen erfüllt sind?
    **Antwort:** Nein, wer keine Erklärung abgibt, gilt als zustimmend; im Modellfall mit drei Schweigenden darf die Behörde die
    Übernahme anordnen (§ 26 Abs 1 lit e). -/
theorem frage_bgld_schweigen : uebernahmeZulaessig ⟨2026, 12, 25⟩ musterUebernahme = .ja := by decide

open AustrianLawLean.KtnFLG.Abfindung in
/-- **Frage:** In Kärnten sollen Sie Grundstücke bekommen, mit denen Sie Ihren Betrieb ganz umstellen müssten. Sie sind nicht
einverstanden. Darf die Behörde sie Ihnen trotzdem zuteilen?
    **Antwort:** Nein, eine vollständige Umstellung braucht Ihre Zustimmung (§ 25 Abs 2); ob eine vorliegt, ist hier mit Ja
    angenommen. -/
theorem frage_ktn_umstellung : zuteilbar ⟨2026, 12, 25⟩ .ja false = .nein := by decide

open AustrianLawLean.KtnFLG.Abfindung in
/-- **Frage:** Der Zusammenlegungsplan in Kärnten ist am Montag, 1. Juni 2026, rechtskräftig geworden. Ihre Abfindung war
gesetzwidrig. Ist eine Beschwerde auf Schadenersatz, die Sie erst am 30. Juni zur Post geben, noch rechtzeitig?
    **Antwort:** Nein, die vier Wochen enden am 29. Juni 2026 (§ 28a Abs 1). -/
theorem frage_ktn_schadenersatz_frist : schadenersatz .ja ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .nein := by decide +kernel

open AustrianLawLean.OoeFLG.Abfindung in
/-- **Frage:** In Oberösterreich wollen Sie statt eines Grundstücks Geld. Sie und alle, die daran ein Recht haben, stimmen schriftlich zu, auch der Höhe.
Kann die Behörde das ablehnen?
    **Antwort:** Nein, nach § 19 Abs 2 ist der Anspruch dann in Geld abzugelten. -/
theorem frage_ooe_geld_pflicht : geldabfindungOoe ⟨2026, 12, 25⟩ true true = some .pflicht := by decide

open AustrianLawLean.OoeFLG.Abfindung in
/-- **Frage:** Sie und Ihr Bruder sind je zur Hälfte Miteigentümer eines Grundstücks in Oberösterreich. Nur Sie beantragen, dass
der gemeinsame Abfindungsanspruch aufgeteilt wird. Wird aufgeteilt?
    **Antwort:** Nein, in Oberösterreich müssen alle Miteigentümer beantragen (§ 19 Abs 5). -/
theorem frage_ooe_aufteilung : aufzuteilen ⟨2026, 12, 25⟩ .ja 1 2 = .nein := by decide

open AustrianLawLean.BgldFLG.Abfindung in
/-- **Frage:** Wie die vorige Frage, aber im Burgenland. Wird aufgeteilt, wenn es dem Zweck des Verfahrens dient?
    **Antwort:** Ja, ein Antrag einer Miteigentümerin oder eines Miteigentümers genügt (§ 20 Abs 5). -/
theorem frage_bgld_aufteilung : aufzuteilen ⟨2026, 12, 25⟩ .ja 1 = .ja := by decide

open AustrianLawLean.OoeFLG.Abfindung in
/-- **Frage:** Sie haben in Oberösterreich ein Grundstück gepachtet, das bei der Zusammenlegung ersetzt wird. Der Bescheid über
die Ersatzgrundstücke ist am 2. März 2026 rechtskräftig. Können Sie noch am 2. Juni kündigen?
    **Antwort:** Ja, die Frist beträgt drei Monate (§ 25 Abs 2); für Mieter wäre sie einen Monat. -/
theorem frage_ooe_pacht_frist : kuendigungsfrist false ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja := by decide +kernel

open AustrianLawLean.BgldFLG.Abfindung in
/-- **Frage:** Im Burgenland hat die Behörde am 1. März 2016 die vorläufige Übernahme angeordnet. Am 1. März 2026 widmet die Gemeinde
eine Fläche um, deren früherer Eigentümer Sie sind: 1 000 Quadratmeter, davon 400 bei Ihnen abgefunden, je 5 Euro mehr wert.
Bekommen Sie 3 000 Euro, wenn Sie den Antrag am 1. März 2029 stellen?
    **Antwort:** Ja, für die 600 nicht abgefundenen Quadratmeter (§ 26 Abs 5 und 6); die Umwidmung liegt noch innerhalb der zehn
    Jahre und der Antrag innerhalb der drei Jahre. -/
theorem frage_bgld_wertausgleich :
    wertausgleich ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ 500 1000 400 = some 300000 := by decide +kernel

end AustrianLawLean.Fragen.FlurverfassungAbfindung
