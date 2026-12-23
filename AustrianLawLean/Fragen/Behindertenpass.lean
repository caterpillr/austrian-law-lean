import AustrianLawLean.BBG.Einschaetzung
import AustrianLawLean.BBG.Behindertenpass
import AustrianLawLean.BBG.Zusatzeintragungen
import AustrianLawLean.BBG.Verfahren

/-!
# Fragen: Behindertenpass

Beispielfragen an die Module `BBG/Einschaetzung.lean`, `BBG/Behindertenpass.lean`, `BBG/Zusatzeintragungen.lean` und
`BBG/Verfahren.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module, besonders die als Lesart markierten
Rechnungen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Behindertenpass

/-! ## Behindertenpass -/

open BBG.Einschaetzung in
/-- **Frage:** Im Gutachten stehen zwei Funktionsbeeinträchtigungen mit je 30 vH. Habe ich damit 60 vH?
    **Antwort:** Nein, nicht durch Zusammenzählen. Nach § 3 Abs 1 der Einschätzungsverordnung werden die Werte nicht addiert;
    der Sachverständige geht vom höchsten Wert (30 vH) aus und prüft, ob und wie weit die andere Beeinträchtigung ihn erhöht.
    Ohne Erhöhung bleibt es bei 30 vH. Ob die 50 vH für den Behindertenpass erreicht sind, ist offen, bis das Gutachten das
    entscheidet. -/
theorem frage_zweimal_dreissig :
    gesamtgrad [30, 30] 0 = 30 ∧ summe [30, 30] = 60 ∧ mindestensFuenfzig [30, 30] .offen = .offen := by decide

open BBG.Behindertenpass in
/-- **Frage:** Ich beziehe eine Invaliditätspension, wohne in Österreich, und mein Grad der Behinderung ist mit 40 vH festgestellt.
    Bekomme ich deshalb einen Behindertenpass nach § 40 Abs 1 BBG? **Antwort:** Nein. Die Geldleistung (Z 2) tritt zur Schwelle von
    50 vH hinzu, sie ersetzt sie nicht (VwGH 2007/11/0228). Ob ein Pass nach § 40 Abs 2 möglich ist, hängt an Vereinbarungen, die
    das Modell nicht kennt. -/
theorem frage_invaliditaetspension :
    pruefe { inland := true, grad := 40, grundlagen := [.geldleistung], ermaechtigtAbs2 := .offen } ≠ .ausstellenAbs1 ∧
    pruefe { inland := true, grad := 40, grundlagen := [.geldleistung], ermaechtigtAbs2 := .offen } = .offen := by decide

open BBG.Behindertenpass in
/-- **Frage:** Ich wohne in Österreich, mein Grad der Behinderung ist mit 60 vH festgestellt, und ich beziehe Pflegegeld. Bekomme
    ich einen Behindertenpass? **Antwort:** Ja. Ich gehöre zum Personenkreis des § 40 Abs 1 BBG (Inland, mindestens 50 vH, Pflegegeld
    nach Z 3); auf eine Vereinbarung nach Abs 2 kommt es dann nicht an. -/
theorem frage_pflegegeld_sechzig :
    pruefe { inland := true, grad := 60, grundlagen := [.pflegegeld], ermaechtigtAbs2 := .nein } = .ausstellenAbs1 ∧
    pruefe { inland := true, grad := 60, grundlagen := [.pflegegeld], ermaechtigtAbs2 := .offen } = .ausstellenAbs1 := by decide

open BBG.Verfahren in
/-- **Frage:** Mein Antrag auf Neueinschätzung wurde mit einem Bescheid abgewiesen, der seit 10. März 2025 rechtskräftig ist. Wird ein
    neuer Antrag am 10. März 2026 inhaltlich geprüft? **Antwort:** Nein, im Modell ist er ohne Ermittlungsverfahren zurückzuweisen,
    außer ich mache eine offenkundige Änderung glaubhaft (§ 41 Abs 2 BBG); ab 11. März 2026 wird er geprüft. Dass das Jahr ab dem Tag
    der Rechtskraft läuft und mit dem Ablauf des 10. März 2026 endet, ist eine Lesart (Rechnung nach § 32 Abs 2 AVG). -/
theorem frage_sperrfrist :
    pruefeAntrag .einschaetzung (some ⟨2025, 3, 10⟩) ⟨2026, 3, 10⟩ .offen .nein = .zurueckzuweisen ∧
    pruefeAntrag .einschaetzung (some ⟨2025, 3, 10⟩) ⟨2026, 3, 11⟩ .offen .nein = .inhaltlichZuPruefen := by decide

open BBG.Verfahren AVG.Fristen in
/-- **Frage:** Der Bescheid, der mir die Zusatzeintragung verweigert, wurde mir am Freitag, 4. Dezember 2026 zugestellt. Muss ich
    die Beschwerde wie sonst binnen vier Wochen einbringen, also bis 4. Jänner 2027? **Antwort:** Nein, § 46 BBG gibt sechs Wochen:
    Die Frist endet am Freitag, 15. Jänner 2027; die allgemeine Frist von vier Wochen (§ 7 Abs 4 VwGVG) endete am Montag,
    4. Jänner 2027 (der 1. Jänner ist ein Feiertag). Neue Befunde darf ich in der Beschwerde noch vorlegen, nach der Vorlage an das
    Bundesverwaltungsgericht nicht mehr (VwGH Ra 2023/11/0140). Auch nach der Vorlage darf ich allerdings auf ein vom
    Bundesverwaltungsgericht eingeholtes Sachverständigengutachten noch erwidern, etwa mit einem eigenen Gutachten (VfGH G225/2021);
    das Modell prüft diese Erwiderung nicht. -/
theorem frage_beschwerdefrist :
    VwGVG.Beschwerde.beschwerdefristEnde kalender2026 .bescheid (tagNr 2026 12 4) = tagNr 2027 1 4 ∧
    beschwerdefristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 1 15 ∧
    neuerungenZulaessig .beschwerdeVorVorlage = true ∧ neuerungenZulaessig .nachVorlage = false := by decide

open BBG.Zusatzeintragungen in
/-- **Frage:** Unser Sohn ist acht Jahre alt; für sein Hörvermögen ist nach Position 12.02.01 der Einschätzungsverordnung ein Grad
    von 80 vH festgestellt. Wird „gehörlos“ eingetragen? **Antwort:** Offen. Die Verordnung verlangt bei Kindern bis zum vollendeten
    10. Lebensjahr 90 vH, sagt aber nicht, ob für „gehörlos“, für „schwer hörbehindert“ oder für beide; je nach Lesart besteht
    nach der Mindestliste des § 1 Abs 4 der Verordnung („jedenfalls einzutragen“) Anspruch auf „gehörlos“, auf „schwer
    hörbehindert“ oder auf keine der beiden Eintragungen (ob eine zusätzliche Eintragung nach § 42 Abs 1 Satz 2 BBG möglich ist, ist
    nicht modelliert). -/
theorem frage_hoeren_kind :
    hoereintragung .nurSchwerHoerbehindert .einschaetzungsverordnung 8 80 = .gehoerlos ∧
    hoereintragung .nurGehoerlos .einschaetzungsverordnung 8 80 = .schwerHoerbehindert ∧
    hoereintragung .beide .einschaetzungsverordnung 8 80 = .keine := by decide

open BBG.Zusatzeintragungen in
/-- **Frage:** Unsere Tochter ist zwölf Jahre alt, für ihr Hörvermögen sind nach Position 12.02.01 der Einschätzungsverordnung 60 vH
    festgestellt. Hat sie nach der Mindestliste Anspruch auf die Eintragung „schwer hörbehindert“? **Antwort:** Offen. Gilt der
    Kindersatz der Verordnung nur für „gehörlos“, ja; gilt er für „schwer hörbehindert“ (allein oder für beide), nein, und dann
    hätte nach der Position 12.02.01 kein Kind unter 14 Jahren bei irgendeinem Grad diesen Anspruch (Lesart: „gehörlos“ geht vor,
    ein Grad über der Schwelle für „gehörlos“ führt nicht zusätzlich zu „schwer hörbehindert“). Nach der Position 643 der
    Richtsatzverordnung gilt der Kindersatz nicht. Die Verordnung sagt nicht, welche Lesart gilt; eine zusätzliche Eintragung nach § 42 Abs 1 Satz 2 BBG ist nicht modelliert. -/
theorem frage_hoeren_zwoelf :
    hoereintragung .nurGehoerlos .einschaetzungsverordnung 12 60 = .schwerHoerbehindert ∧
    hoereintragung .nurSchwerHoerbehindert .einschaetzungsverordnung 12 60 = .keine ∧
    hoereintragung .beide .einschaetzungsverordnung 12 60 = .keine ∧
    (∀ l, l ≠ .nurGehoerlos → ∀ alter grad, alter < 14 →
      hoereintragung l .einschaetzungsverordnung alter grad ≠ .schwerHoerbehindert) :=
  ⟨by decide, by decide, by decide, fun l hl alter grad h => schwer_unter_vierzehn_unerreichbar l hl alter grad h⟩

open BBG.Verfahren in
/-- **Frage:** Zur Untersuchung beim Sozialministeriumservice fahre ich genau 50 Straßenkilometer. Bekomme ich die Reisekosten
    ersetzt? **Antwort:** Nein. Nach § 45 Abs 6 Satz 2 BBG entfällt der Ersatz, wenn die Fahrtstrecke (Straßenkilometer) 50 km
    (einfache Strecke) nicht übersteigt; bei 51 km greift dieser Ausschluss nicht. Ob und in welchem Umfang Ersatz zusteht, hängt
    außerdem davon ab, dass ich einer Ladung des Sozialministeriumservice Folge leiste, und vom Umfang nach § 49 des
    Kriegsopferversorgungsgesetzes 1957 (nicht modelliert; die Kilometer rechnet das Modell in ganzen Zahlen). -/
theorem frage_reisekosten : reisekostenersatz 50 = false ∧ reisekostenersatz 51 = true := by decide

end AustrianLawLean.Fragen.Behindertenpass
