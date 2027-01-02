import AustrianLawLean.StmkHybridsaatgutG.Vermehrung
import AustrianLawLean.NOeRettungsmedaille.Verleihung
import AustrianLawLean.WrSymbole.Wappen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Fragen: Hybridsaatgut (Steiermark), Rettungsmedaille (Niederösterreich), Wiener Symbole

Beispielfragen an die Module `StmkHybridsaatgutG.Vermehrung`, `NOeRettungsmedaille.Verleihung` und `WrSymbole.Wappen`. Die Antworten gelten im Modell
(Fassung am 2. Jänner 2027; für Vorgänge vor dem 27. Jänner 2026 bei der Steiermark und vor 2015 bei der Rettungsmedaille siehe die Köpfe der Module).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Ehrungen2

open AustrianLawLean.StmkHybridsaatgutG.Vermehrung AustrianLawLean.NOeRettungsmedaille.Verleihung AustrianLawLean.WrSymbole.Wappen
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ich baue als Saatgutvermehrer auf 4 Hektar Mais für eine Vermehrerorganisation Hybridsaatgut in der Steiermark an. Muss ich das der Landeskammer melden?
    **Antwort:** Nein, wenn das Saatgut-Anbaugebiet, zu dem diese Fläche gehört, insgesamt nicht mehr als 4 Hektar hat. Gemeldet wird das Anbaugebiet mit seiner Vermehrungsfläche, und zwar nur, wenn sie das Mindestausmaß überschreitet (§ 1 Abs 2); bei Mais sind das mehr als 4 Hektar. Bei genau 4 Hektar sagt der Wortlaut nein. -/
theorem frage_eh2_stmk_vier_hektar :
    meldepflichtig ⟨2027, 3, 1⟩ .mais 40000 = .nein ∧ meldepflichtig ⟨2027, 3, 1⟩ .mais 40001 = .ja := by
  decide

/-- **Frage:** Ich habe in der Steiermark 25 Hektar Roggen zur Hybridsaatgutvermehrung. Kann ich die Meldung noch am 2. Februar 2027 abgeben?
    **Antwort:** Ja. Für Roggen endet die Meldefrist am 1. Juli, nicht am 1. Februar, der Frist für Mais (§ 1 Abs 2). Gemeldet werden Anbaugebiete mit mehr als 20 Hektar; 25 Hektar überschreiten das. -/
theorem frage_eh2_stmk_roggen_frist :
    meldungRechtzeitig .keine 2027 (Fristende.argKalender .offen) .roggen ⟨2027, 2, 2⟩ = .ja ∧
    meldungRechtzeitig .keine 2027 (Fristende.argKalender .offen) .mais ⟨2027, 2, 2⟩ = .nein := by
  decide

/-- **Frage:** Die Landeskammer in der Steiermark will bei Mais einen Schutzstreifen von 100 Metern festlegen. Darf sie das?
    **Antwort:** Nein. Die Mindestbreite des Schutzstreifens für Mais ist 200 Meter (§ 2 Abs 1); die Kammer darf nicht darunter bleiben. -/
theorem frage_eh2_stmk_schutzstreifen :
    mindestbreiteEingehalten ⟨2027, 3, 1⟩ .mais 100 = .nein ∧ mindestbreiteEingehalten ⟨2027, 3, 1⟩ .mais 200 = .ja := by
  decide

/-- **Frage:** Ich säe in der Steiermark im festgelegten Schutzstreifen sortenfremdes Saatgut aus. Was droht mir?
    **Antwort:** Eine Verwaltungsübertretung mit einer Geldstrafe bis zu 3 500 Euro, im Wiederholungsfall bis zu 7 000 Euro (§ 8 Abs 1, Fassung ab 27. Jänner 2026).
    Ob der Schutzstreifen festgelegt ist, gehört zum Tatbestand. Kommt kein Übereinkommen nach § 3 zustande, hat die Bezirksverwaltungsbehörde außerdem mit Bescheid die Aussaat zu untersagen oder die Entfernung aufzutragen; Beschwerden dagegen haben keine aufschiebende Wirkung (§ 4). Der Ersatz des verursachten Schadens an den Feldbeständen eines anerkannten Saatgutanbaugebietes ist im Zivilrechtsweg geltend zu machen (§ 8 Abs 2). -/
theorem frage_eh2_stmk_strafe :
    StmkHybridsaatgutG.Vermehrung.strafobergrenzeCent ⟨2027, 3, 1⟩ .anbau false = some 350000 ∧ StmkHybridsaatgutG.Vermehrung.strafobergrenzeCent ⟨2027, 3, 1⟩ .anbau true = some 700000 := by
  decide

/-- **Frage:** Gilt in der Steiermark dieselbe Strafe für einen Anbau im Juni 2025?
    **Antwort:** Nach der früheren Fassung bis 26. Jänner 2026 war das Anbauen sortenfremden Saatguts im Schutzstreifen eines anerkannten Anbaugebietes mit einer Geldstrafe bis zu 220 Euro bedroht, im Fall der Uneinbringlichkeit mit Arrest bis zu 2 Wochen, ohne eigenen Wiederholungsrahmen, und eine Entfernungspflicht gab es nicht. -/
theorem frage_eh2_stmk_alt :
    StmkHybridsaatgutG.Vermehrung.strafobergrenzeCent ⟨2025, 6, 1⟩ .anbau false = some 22000 ∧ StmkHybridsaatgutG.Vermehrung.strafobergrenzeCent ⟨2025, 6, 1⟩ .anbau true = some 22000 ∧
    StmkHybridsaatgutG.Vermehrung.strafobergrenzeCent ⟨2025, 6, 1⟩ .nichtEntfernt false = none := by
  decide

/-- **Frage:** Darf ich den Wiener Adler (Wappen mit dem Brustschild) auf meiner Firmenwebseite verwenden?
    **Antwort:** Nein. Diese Form ist den Organen der Gemeinde und des Landes Wien vorbehalten (§ 1 Abs 2). Ohne Organ ist die Verwendung eine Verwaltungsübertretung,
    mit Geldstrafe bis zu 3 500 Euro (§ 6 Nr 1), sofern die Tat nicht gerichtlich strafbar ist. -/
theorem frage_eh2_wien_adler :
    verstoss .wappenForm2 false .offen = .ja ∧ verwaltungsuebertretung .wappenForm2 false .offen false = .ja ∧
    AustrianLawLean.WrSymbole.Wappen.strafobergrenzeCent ⟨2026, 3, 1⟩ = some 350000 := by
  decide

/-- **Frage:** Darf ich das Wiener Siegel für meinen Verein verwenden?
    **Antwort:** Nein. Das Siegel darf nur von den Organen der Gemeinde oder des Landes Wien verwendet werden (§ 2 Abs 2, § 6 Nr 2). -/
theorem frage_eh2_wien_siegel :
    verwaltungsuebertretung .siegel false .offen false = .ja ∧ verwaltungsuebertretung .siegel true .offen false = .nein := by
  decide

/-- **Frage:** Darf ich das Wiener Wappen in der Form des roten Schildes mit dem weißen Kreuz für meinen Verein verwenden?
    **Antwort:** Offen. Jedermann darf es verwenden, aber nicht, soweit es geeignet ist, eine öffentliche Berechtigung vorzutäuschen oder das Ansehen der Stadt zu
    beeinträchtigen (§ 1 Abs 1, § 5). Das hängt vom Einzelfall ab. -/
theorem frage_eh2_wien_rotes_wappen :
    verwaltungsuebertretung .wappenForm1 false .offen false = .offen ∧ verwaltungsuebertretung .wappenForm1 false .nein false = .nein := by
  decide

/-- **Frage:** Kann ich die Rettungsmedaille des Landes Niederösterreich für eine Rettung am 1. Jänner 1953 bekommen?
    **Antwort:** Nein. Das Ehrenzeichen wird nur für Rettungstaten verliehen, die nach dem 1. Jänner 1953 vollbracht wurden (§ 9). -/
theorem frage_eh2_noe_1953 :
    verleiht ⟨1953, 1, 1⟩ true true .offen = .nein ∧ verleiht ⟨1953, 1, 2⟩ true true .offen = .offen := by
  decide

/-- **Frage:** Kann ich die Rettungsmedaille für eine Rettung in Wien bekommen?
    **Antwort:** Nein. Betracht kommen nur Personen, die im Bundesland Niederösterreich eine Rettung aus Lebensgefahr durchgeführt haben (§ 3 Abs 1). -/
theorem frage_eh2_noe_wien :
    verleiht ⟨2026, 5, 5⟩ false true .offen = .nein := by
  decide

/-- **Frage:** Schließt eine Verurteilung wegen Betrugs die Verleihung der Rettungsmedaille in Niederösterreich aus?
    **Antwort:** Offen. Die Landesregierung kann Personen mit einer solchen Verurteilung ausnehmen (§ 4), muss es aber nicht. Wie schwer die Tat war, wie lange sie
    zurückliegt und der Leumund zählen dabei. Ohne Verurteilung gibt es diesen Grund nicht. -/
theorem frage_eh2_noe_verurteilung :
    ausgeschlossen true = .offen ∧ ausgeschlossen false = .nein := by
  decide

end AustrianLawLean.Fragen.Ehrungen2
