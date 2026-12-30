import AustrianLawLean.VlbgSAG.Ablosung
import AustrianLawLean.TirWWSG.Ablosung

/-!
# Fragen: Wald- und Weidenutzungsrechte (Vorarlberg und Tirol)

Beispielfragen an die Module zur Ablösung von Wald- und Weiderechten in Vorarlberg (Servituten-Ablösungsgesetz) und Tirol
(Wald- und Weideservitutengesetz). Die Antworten gelten nur für die modellierten Sätze (siehe Dateikopf der Module), mit
ihren Fassungen ab 1. April 2017 (Vorarlberg) und 5. September 2007 (Tirol). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaldWeide

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VlbgSAG.Ablosung (Ausloesung zulaessig kapitalAusJahreswert deckel)
open AustrianLawLean.TirWWSG.Ablosung (Fall wert)

/-! ## Vorarlberg -/

/-- **Frage:** Ich bin Eigentümer eines Grundstücks in Vorarlberg, das mit einem Weiderecht eines benachbarten Gutes belastet ist.
Der Berechtigte will das Recht in Geld ablösen lassen, aber die Ablösung würde den Wirtschaftsbetrieb seines Gutes gefährden.
Ist die Ablösung dann zulässig?
    **Antwort:** Nein. Nach § 2 Satz 1 des Servituten-Ablösungsgesetzes ist die Ablösung nur zulässig, wenn der Wirtschaftsbetrieb
    des berechtigten Gutes nicht gefährdet wird; ist die Gefährdung festgestellt, ist sie ausgeschlossen. -/
theorem frage_vlbg_gefaehrdung :
    zulaessig .ja .ja ⟨.ja, .nein, .nein, .nein⟩ = .nein := rfl

/-- **Frage:** In der Ablösungsurkunde in Vorarlberg ist als Gegenleistung ein Betrag von 1 000 Euro im Jahr festgelegt. Was ist das Kapital, das dafür gezahlt wird?
    **Antwort:** Ja, es sind 25 000 Euro: Nach § 8 Abs 6 des Servituten-Ablösungsgesetzes wird der Jahreswert mit vier Prozent
    kapitalisiert, also mit dem 25-fachen. -/
theorem frage_vlbg_kapital : kapitalAusJahreswert 100000 = 2500000 := by decide

/-- **Frage:** In Vorarlberg tritt der Verpflichtete Grund ab, auf dem mehr Nutzungen möglich sind als in der Urkunde festgelegt.
Der Wert der abgelösten Rechte ist 2 000 Euro. Darf der Verpflichtete als Entschädigung mehr als 1 000 Euro bekommen?
    **Antwort:** Nein, wenn die Berechtigten keiner höheren Ausgleichung zustimmen: Nach § 8 Abs 3 des Servituten-Ablösungsgesetzes soll
    die Entschädigung die Hälfte des Wertes nicht übersteigen, also höchstens 1 000 Euro. Stimmen die Berechtigten zu, gilt diese Grenze
    nicht. Ob „soll“ hier eine feste Grenze ist, sagt der Text nicht. -/
theorem frage_vlbg_halb : deckel 200000 .ja .nein = .halb 100000 := rfl

/-- **Frage:** Ich will als Berechtigter in Vorarlberg eine Erbabfindung meiner Geschwister aus dem Ablösungskapital bezahlen lassen,
obwohl der Grund der Ablösung nur darin liegt, dass das Grundstück dauernd den Bezug nicht decken kann.
    **Antwort:** Nein. Wenn die Ablösung auf § 5 Punkt 1 oder 4 beruht, darf das Kapital nur für Grundstücke, Meliorationen oder
    einen anderen dauernden Ersatz verwendet werden (§ 15 Abs 2 Z 2); die Erbabfindung ist ausgeschlossen. -/
theorem frage_vlbg_erbabfindung :
    AustrianLawLean.VlbgSAG.Ablosung.verwendung .punkt14 .erbabfindung = .nein := rfl

/-! ## Tirol -/

/-- **Frage:** Ich bin Eigentümer eines Waldes in Tirol. Die Erträge des belasteten Grundes reichen nicht, weil ein Elementarereignis
(Lawine) den Bestand zerstört hat, und ich habe daran keine Schuld. Kann der Berechtigte die Ablösung in Geld verlangen?
    **Antwort:** Nein. Nach § 26 Abs 2 des Wald- und Weideservitutengesetzes kann die Ablösung nicht begehrt werden, wenn die Unfähigkeit
    des Grundes ausschließlich auf Ursachen beruht, die der Verpflichtete nicht verschuldet hat, zum Beispiel auf Elementarereignisse. -/
theorem frage_tirol_elementar :
    AustrianLawLean.TirWWSG.Ablosung.zulaessig .nein .ja ⟨.ja, .nein, .nein⟩ = .nein := rfl

/-- **Frage:** Der Jahresertrag eines Weiderechts in Tirol ist 1 000 Euro, der Aufwand für die Ausübung 200 Euro. Wie viel ist das
Recht wert, wenn man mit vier Prozent kapitalisiert?
    **Antwort:** Ja, das Recht ist 20 000 Euro wert, wenn der Zinsfuß vier Prozent ist. Vorbehalte: Der Wert nach § 27 Abs 1 gilt nur ohne
    Übereinkommen, der Zinsfuß richtet sich nach den allgemeinen wirtschaftlichen Verhältnissen, und abweichende Kriterien (§ 27 Abs 2 Satz 2) sind nicht berücksichtigt: Nach § 27 Abs 2 zählt der Jahresertrag abzüglich des Aufwands (800 Euro), kapitalisiert
    mit dem Zinsfuß. Das Gesetz nennt keinen Zinsfuß; der Wert ist hier nur für vier Prozent berechnet. -/
theorem frage_tirol_wert : wert 100000 20000 400 = some 2000000 := by decide

end AustrianLawLean.Fragen.WaldWeide
