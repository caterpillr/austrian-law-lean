import AustrianLawLean.VbgKJHRGO.Sitzungen
import AustrianLawLean.VbgKJHUebertragung.Zustaendigkeit
import AustrianLawLean.TirKJHBeirat.Verguetung

/-!
# Fragen: Kinder- und Jugendhilfe-Gremien (Vorarlberg und Tirol)

Beispielfragen an die Module `VbgKJHRGO` (Geschäftsordnung des Kinder- und Jugendhilferates Vorarlberg),
`VbgKJHUebertragung` (Zuständigkeiten an die Bezirkshauptmannschaften, Vorarlberg) und `TirKJHBeirat`
(Vergütung des Kinder- und Jugendhilfebeirates Tirol). Die Antworten gelten im Modell und nach dem Text
in der Fassung vom 2. 1. 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderJugendhilfeGremien

open AustrianLawLean.Grundlagen

/-! ## Vorarlberg: Geschäftsordnung des Kinder- und Jugendhilferates -/

open AustrianLawLean.VbgKJHRGO in
/-- **Frage:** Ich bin Mitglied des Kinder- und Jugendhilferates in Vorarlberg. Wir sind 15 Mitglieder, sieben
    sind bei der Sitzung anwesend, die Einladung war ordnungsgemäß. Kann der Rat Beschlüsse fassen?
    **Antwort:** Nein. Beschlussfähig ist der Rat erst, wenn mindestens die Hälfte der Mitglieder anwesend ist,
    bei 15 also acht (§ 4 Abs 1 der Geschäftsordnung, Beispiel `quorum_15`). -/
theorem gremien_frage_beschlussfaehig :
    beschlussfaehig 15 7 true false = false ∧ beschlussfaehig 15 8 true false = true := by
  decide

open AustrianLawLean.VbgKJHRGO in
/-- **Frage:** Bei einer Abstimmung des Kinder- und Jugendhilferates in Vorarlberg steht es vier zu vier.
    Entscheidet dann die Vorsitzende?
    **Antwort:** Ja. Bei Stimmengleichheit gibt die Stimme der vorsitzenden Person den Ausschlag (§ 4 Abs 2 Satz 3).
    Stimmenthaltung gibt es nicht. -/
theorem gremien_frage_gleichstand : beschlussMitVorsitz 4 4 true = true := by
  decide

open AustrianLawLean.VbgKJHRGO in
/-- **Frage:** Ich möchte einen Punkt auf die Tagesordnung des Kinder- und Jugendhilferates in Vorarlberg bringen.
    Den schriftlichen Antrag stelle ich zwölf Tage vor der Sitzung. Geht das?
    **Antwort:** Nein. Der Antrag muss spätestens drei Wochen vor der Sitzung schriftlich verlangt werden (§ 5 Abs 1).
    Mit 21 Tagen Vorlauf ist er rechtzeitig, mit zwölf nicht. -/
theorem gremien_frage_antrag_vorlauf :
    antragRechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 22⟩ = .nein ∧ antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .ja := by
  decide

open AustrianLawLean.VbgKJHRGO in
/-- **Frage:** Im Kinder- und Jugendhilferat in Vorarlberg soll unter „Allfälliges“ ein Beschluss gefasst werden.
    Ist das zulässig?
    **Antwort:** Nein. Unter „Allfälliges“ dürfen keine Beschlüsse gefasst werden (§ 5 Abs 4). -/
theorem gremien_frage_allfaelliges : beschlussZulaessig .allfaelliges = false := by
  decide

open AustrianLawLean.VbgKJHRGO in
/-- **Frage:** Ich bin Landesbediensteter und im Kinder- und Jugendhilferat Vorarlberg, weil mein Amt es vorsieht.
    Bekomme ich Fahrtauslagen und eine Entschädigung für Zeitversäumnis?
    **Antwort:** Nein. Wer kraft seiner beruflichen Funktion bestellt ist, bekommt nach § 7 Abs 2 keine
    Entschädigung. Für andere Mitglieder gebührt sie nach § 7 Abs 1; die Höhe steht in der Verordnung, die hier nicht
    geprüft ist. -/
theorem gremien_frage_entschaedigung : anspruch true = .ausgenommen := by
  decide

/-! ## Vorarlberg: Zuständigkeit der Bezirkshauptmannschaften -/

open AustrianLawLean.VbgKJHUebertragung in
/-- **Frage:** Ich beantrage in Vorarlberg Pflegekindergeld. Ist für den Antrag ab 2027 die Bezirkshauptmannschaft
    zuständig?
    **Antwort:** Ja für den Grundsatz des § 27 Abs 1 des Kinder- und Jugendhilfegesetzes. Nein für Absatz 2: Der bleibt
    bei der Landesregierung (§ 1 Abs 1 der Übertragungsverordnung). -/
theorem gremien_frage_pflegekindergeld :
    zustaendigkeit ⟨2027, 2, 1⟩ 27 1 = .bezirkshauptmannschaft ∧
      zustaendigkeit ⟨2027, 2, 1⟩ 27 2 = .beiLandesregierung := by
  decide

open AustrianLawLean.VbgKJHUebertragung in
/-- **Frage:** Eine Entscheidung über Hilfe zur Erziehung in Vorarlberg ist für den 31. 12. 2026 zu treffen. Welche
    Behörde ist zuständig?
    **Antwort:** Offen. Bis 31. 12. 2026 galt eine andere Liste, die hier nicht geprüft ist. Ab 1. 1. 2027 ist es
    die Bezirkshauptmannschaft (§ 17 ist als Gefährdungsabklärung genannt; § 1 Abs 1 der Übertragungsverordnung). -/
theorem gremien_frage_hilfe_vor_2027 :
    zustaendigkeit ⟨2026, 12, 31⟩ 17 1 = .andereFassung ∧
      zustaendigkeit ⟨2027, 1, 1⟩ 17 1 = .bezirkshauptmannschaft := by
  decide

/-! ## Tirol: Vergütung des Kinder- und Jugendhilfebeirates -/

open AustrianLawLean.TirKJHBeirat in
/-- **Frage:** Ich bin in Tirol Kinder- und Jugendanwältin und Mitglied des Kinder- und Jugendhilfebeirates.
    Bekomme ich dafür die Sitzungsvergütung?
    **Antwort:** Nein. Nach § 1 der Verordnung bekommen die Gruppen e bis j und l die Vergütung, die Kinder- und
    Jugendanwältin (§ 10 Abs 2 lit k des Tiroler Kinder- und Jugendhilfegesetzes) gehört nicht dazu. -/
theorem gremien_frage_anwaltschaft_tirol : verguetung .k false true 90 = .keineVerguetung := by
  decide

open AustrianLawLean.TirKJHBeirat in
/-- **Frage:** Ich bin in Tirol gewählte Vorsitzende des Kinder- und Jugendhilfebeirates und habe an einer Sitzung von
    zwei Stunden teilgenommen. Wie viel bekomme ich?
    **Antwort:** Ja, 40,00 Euro für die Sitzung (§ 1 der Verordnung). Ob das die 28,00 Euro ersetzt oder dazukommt,
    sagt der Wortlaut nicht ausdrücklich; das Modell nimmt „ersetzt“ an. -/
theorem gremien_frage_vorsitz_tirol : verguetung .f true true 120 = .betrag 4000 := by
  decide

open AustrianLawLean.TirKJHBeirat in
/-- **Frage:** Eine Sitzung des Tiroler Kinder- und Jugendhilfebeirates hat drei Stunden gedauert, ich habe
    teilgenommen. Bekomme ich die Vergütung?
    **Antwort:** Offen. § 1 nennt die Vergütung „im Ausmaß von längstens 2,5 Stunden“. Ob dann nur 2,5 Stunden
    vergütet werden oder die Sitzung gar nicht, sagt der Wortlaut nicht. -/
theorem gremien_frage_dauer_tirol : verguetung .e false true 180 = .offen := by
  decide

end AustrianLawLean.Fragen.KinderJugendhilfeGremien
