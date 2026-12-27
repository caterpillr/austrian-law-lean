import AustrianLawLean.BMSVG.Kontonachricht25
import AustrianLawLean.BMSVG.Kassenkosten26
import AustrianLawLean.BMSVG.KassenZuweisung27a
import AustrianLawLean.BMSVG.KassenInsolvenz34

/-!
# Fragen: Vorsorgekasse

Beispielfragen an die Module zum BMSVG. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Wann und wie viel Abfertigung Sie bekommen, steht im Modul `Fragen.AbfertigungNeu`.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Vorsorgekasse

open AustrianLawLean.BMSVG
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-- **Frage:** Mein Arbeitgeber zahlt die Beiträge nicht. Fehlt mir dann Geld in der Vorsorgekasse?
    **Antwort:** Nein, soweit Ihre Beitragsgrundlage gemeldet ist (Zeiträume ab 2019). Die
    Krankenkasse überweist der Vorsorgekasse den Beitrag aus der gemeldeten Grundlage zur Gänze, auch
    wenn der Arbeitgeber nicht zahlt, am Zehnten des zweitfolgenden Monats nach der Fälligkeit. Was
    nicht gemeldet wurde, deckt diese Regel nicht, und die Kasse haftet nur für das, was bei ihr
    angekommen ist. -/
theorem frage_vorsorgekasse_arbeitgeber_zahlt_nicht :
    Kontonachricht25.abfuhrCent ⟨2026, 6, 30⟩ (some 300000) = some 4590 ∧
    Kontonachricht25.abfuhrCent ⟨2026, 6, 30⟩ none = none ∧
    Kontonachricht25.abfuhrTag ⟨2026, 7, 15⟩ = ⟨2026, 9, 10⟩ ∧
    Kontonachricht25.haftungCent ⟨2026, 6, 30⟩ 4590 0 = some 0 := by decide +kernel

/-- **Frage:** Ist meine Abfertigung weg, wenn die Vorsorgekasse in Konkurs geht?
    **Antwort:** Nicht unbedingt. Das veranlagte Vermögen ist eine Sondermasse, auf die Schulden der
    Kasse, die nicht dafür begründet wurden, nicht greifen können. Schon mit dem Konkursantrag überträgt
    die FMA es auf eine andere Kasse, wenn diese zustimmt. Mit der Konkurseröffnung enden die Verträge,
    und ein Kurator macht Ihren Anspruch nach Ihrem Kontostand geltend. Reicht das Vermögen nicht, geht
    der Ausfall den übrigen Konkursforderungen vor; dass Sie alles bekommen, sagt das Gesetz nicht zu. -/
theorem frage_vorsorgekasse_konkurs :
    KassenInsolvenz34.insolvenzFolge .konkurs = .sondermasse ∧
    KassenInsolvenz34.zugriff false .veranlagungsvermoegen = .nein ∧
    KassenInsolvenz34.uebertragungPflicht .konkursantrag true = .ja ∧
    KassenInsolvenz34.beitrittsvertraegeEnden true = .ja ∧
    KassenInsolvenz34.geltendMachen .anwartschaftsberechtigter = false ∧
    KassenInsolvenz34.verteilungCent 6000 10000 5000 = some 3000 ∧
    KassenInsolvenz34.ausfallCent 6000 10000 5000 = some 3000 := by decide

/-- **Frage:** Kostet mich die Vorsorgekasse etwas?
    **Antwort:** Ja. Von jedem Beitrag behält die Kasse 1 bis 3,5 Prozent (ab 2028 höchstens 2,5) und
    für die Vermögensverwaltung höchstens 0,8 Prozent im Jahr aus den Erträgen (ab 2028 höchstens 0,6).
    Dazu können Barauslagen wie Depotgebühren kommen, wenn sie im Beitrittsvertrag stehen. Auszahlen und
    Übertragen ist frei von Verwaltungskosten, Bank- und Postspesen dürfen aber abgezogen werden. -/
theorem frage_vorsorgekasse_kosten :
    Kassenkosten26.spanneBp ⟨2026, 1, 1⟩ = some (100, 350) ∧
    Kassenkosten26.spanneBp ⟨2028, 1, 1⟩ = some (0, 250) ∧
    Kassenkosten26.vermoegenSatzBp 2026 = some 80 ∧ Kassenkosten26.vermoegenSatzBp 2028 = some 60 ∧
    Kassenkosten26.barauslagenVerrechenbar true = .ja ∧
    Kassenkosten26.verwaltungskostenBeimAuszahlenZulaessig 1 = .nein ∧
    Kassenkosten26.ueberwiesenCent 100000 200 = 99800 := by decide

/-- **Frage:** Mein Arbeitgeber hat keine Vorsorgekasse gewählt. Bekomme ich trotzdem eine?
    **Antwort:** Ja. Ist die Sechsmonatsfrist ohne Vertrag abgelaufen und läuft kein Verfahren vor der
    Schlichtungsstelle, fordert die Krankenkasse den Arbeitgeber auf, binnen drei Monaten abzuschließen.
    Tut er das nicht, wird eine Kasse zugewiesen. Der Vertrag entsteht schon mit dem Zugang des Anbots,
    ohne Unterschrift. -/
theorem frage_vorsorgekasse_keine_gewaehlt :
    KassenZuweisung27a.einleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ none .keines = .ja ∧
    KassenZuweisung27a.aufforderungRechtzeitig argKalender ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ none ⟨2027, 1, 15⟩ =
      some .nein ∧
    KassenZuweisung27a.zuzuweisen .nein = .ja ∧
    KassenZuweisung27a.vertragBesteht (some ⟨2027, 2, 1⟩) ⟨2027, 2, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.Fragen.Vorsorgekasse
