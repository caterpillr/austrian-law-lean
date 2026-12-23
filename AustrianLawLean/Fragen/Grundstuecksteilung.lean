import AustrianLawLean.LiegTeilG.Abschreibung
import AustrianLawLean.LiegTeilG.Aufforderung
import AustrianLawLean.LiegTeilG.Anlagenverfahren
import AustrianLawLean.LiegTeilG.Teilungsplan
import AustrianLawLean.LiegTeilG.Einspruchsverfahren
import AustrianLawLean.LiegTeilG.Grundkataster
import AustrianLawLean.GBG.Rekursverfahren

/-!
# Fragen: Grundstücksteilung und Pfandrechte (LiegTeilG)

Beispielfragen an `LiegTeilG/Abschreibung.lean`, `LiegTeilG/Aufforderung.lean`, `LiegTeilG/Anlagenverfahren.lean`, `LiegTeilG/Einspruchsverfahren.lean`, `LiegTeilG/Grundkataster.lean` und `LiegTeilG/Teilungsplan.lean`. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Grundstuecksteilung

open AustrianLawLean.LiegTeilG
open AustrianLawLean.Grundlagen.Wertung

/-! ## Ein Streifen Grund an den Nachbarn -/

open Abschreibung in
/-- **Frage:** Ich besitze ein Grundstück mit 10 000 Quadratmetern, auf dem eine Hypothek eingetragen ist. Ich möchte einen Streifen von 200
    Quadratmetern, dessen Verlust den Rest um 1 500 Euro entwertet, dem Nachbarn überlassen, und im Grundbuch ist keine frühere lastenfreie
    Abschreibung eingetragen. Muss die Bank der Abschreibung ohne Hypothek am Streifen zustimmen?
    **Antwort:** Nein, im Modell nicht: Die Voraussetzungen des § 13 Abs 3 und 4 LiegTeilG sind erfüllt (höchstens 2 000 Euro Wertverlust,
    höchstens 5 Prozent der Fläche, keine lastenfreie Abschreibung in den letzten fünf Jahren), sofern der Wert offenbar feststeht und die
    Ausübung einer Dienstbarkeit nicht behindert wird (Annahme des Beispiels). Die Bank wird nur verständigt (§ 13 Abs 2). -/
theorem frage_streifen_ohne_zustimmung : zulaessig beispielBelastet = .ja := by decide

open Abschreibung in
/-- **Frage:** Derselbe Fall, aber der Streifen ist 600 Quadratmeter groß (sechs Prozent der Fläche; der Wertverlust bleibt bei 1 500 Euro).
    Geht es dann noch ohne Zustimmung der Bank?
    **Antwort:** Nein, im Modell nicht: Bei einem belasteten Grundbuchskörper dürfen die Trennstücke zusammen höchstens fünf Prozent der
    Fläche haben (§ 13 Abs 4 Z 2 LiegTeilG). Bei 10 000 Quadratmetern wären 500 Quadratmeter noch in Ordnung. Ohne Zustimmung bleibt der Weg
    über das Aufforderungsverfahren (§ 4). -/
theorem frage_streifen_zu_gross :
    zulaessig { beispielBelastet with trennstuecke := [⟨600, 150000, .ja⟩] } = .nein := by decide

/-! ## Die Aufforderung der Bank -/

open Aufforderung in
/-- **Frage:** Das Gericht hat der Bank eine Aufforderung nach § 4 LiegTeilG zugestellt, am Dienstag, dem 13. Oktober 2026. Die Bank gibt ihren
    Einspruch am 12. November 2026 zur Post, er langt am 13. November 2026 bei Gericht ein. Ist er rechtzeitig?
    **Antwort:** Offen. Die Frist beträgt 30 Tage ab Zustellung und endet am 12. November 2026; eine Wiedereinsetzung gibt es nicht (§ 6 Abs 2 Satz 3 LiegTeilG). Ob die Postaufgabe am letzten Tag genügt, sagt der Wortlaut nicht eindeutig: „die Tage des Postenlaufes dürfen nicht abgerechnet werden“ (§ 6 Abs 2 Satz 2) lässt sich so lesen, dass der Postlauf nicht von der Frist abzuziehen ist (dann zählt das Einlangen bei Gericht, § 7 Abs 1: der Einspruch ist verspätet), oder so, dass er nicht mitgerechnet wird (dann genügt die Postaufgabe: der Einspruch ist rechtzeitig); eine Entscheidung dazu fand sich nicht. Das Modell rechnet beide Lesarten (`einspruch_post_lesarten`) und gibt dazwischen „offen“. -/
theorem frage_einspruch_post :
    einspruchRechtzeitigNach .einlangen .offen ⟨2026, 10, 13⟩ ⟨2026, 11, 12⟩ ⟨2026, 11, 13⟩ = .nein ∧
    einspruchRechtzeitigNach .postaufgabe .offen ⟨2026, 10, 13⟩ ⟨2026, 11, 12⟩ ⟨2026, 11, 13⟩ = .ja ∧
    einspruchRechtzeitigPost .offen ⟨2026, 10, 13⟩ ⟨2026, 11, 12⟩ ⟨2026, 11, 13⟩ = .offen := by decide

open Aufforderung in
/-- **Frage:** Ein Servitutsrecht steht allen drei Miteigentümern der herrschenden Liegenschaft gemeinsam zu; zwei sind mit der
    lastenfreien Abschreibung einverstanden, einer widerspricht im Aufforderungsverfahren. Kann das Trennstück lastenfrei abgeschrieben werden?
    **Antwort:** Nein: Nach OGH RS0122077 reicht der Widerspruch eines einzelnen Mit- oder Wohnungseigentümers, die lastenfreie Abschreibung
    zur Gänze zu verhindern (der Rechtssatz betrifft das Servitutsrecht aller Mit- und Wohnungseigentümer der herrschenden Liegenschaft). -/
theorem frage_gemeinschaft : nichtVerhindert [[false, true, false]] = false := by decide

/-! ## Der Ersatzanspruch -/

open Aufforderung in
/-- **Frage:** In einem Verfahren nach den §§ 15 ff LiegTeilG wurde ein Grundstück ohne Einvernehmen und ohne Enteignungsverfahren abgeschrieben.
    Der Eigentümer erfährt davon am 13. Dezember 2026, die Eintragung ist seit 1. Juni 2026 rechtskräftig, der Schaden ist am 1. Mai 2026
    entstanden. Ist der Ersatzanspruch nach § 20 Abs 2 LiegTeilG am 14. Dezember 2029 verjährt?
    **Antwort:** Ja, im Modell: Er verjährt in drei Jahren nach Ablauf des Tages, an dem der Schaden bekannt wurde, also mit Ablauf des 13.
    Dezember 2029 (ein Donnerstag, kein freier Tag; ein Jahr nach der Rechtskraft wäre früher). Am 13. Dezember 2029 ist er noch nicht verjährt. Fiele das Ende auf einen Samstag, Sonntag oder Feiertag, rückte es auf den nächsten Werktag (Annahme 3 des Moduls, Analogie zu RS0017550). -/
theorem frage_ersatz_verjaehrt :
    verjaehrt .offen (some ⟨2026, 12, 13⟩) ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ false ⟨2029, 12, 14⟩ = .ja ∧
    verjaehrt .offen (some ⟨2026, 12, 13⟩) ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ false ⟨2029, 12, 13⟩ = .nein := by decide

/-! ## Straße und Plan -/

open Anlagenverfahren Aufforderung Einspruchsverfahren Grundkataster AustrianLawLean.GBG.Rekursverfahren in
/-- **Frage:** Die Gemeinde hat einen Streifen meines Grundes für eine neue Straße verwendet. Kann sie ihn im Grundbuch ohne meine Zustimmung abschreiben lassen?
    **Antwort:** Für die Eintragung ja, im Modell (Stand 22. Dezember 2026; Annahme: die Straße ist wirklich gebaut und die Vermessungsbehörde hat das beurkundet): Im Sonderverfahren für Straßen-, Weg-, Eisenbahn- und
    Wasserbauanlagen ist Ihre Zustimmung nicht nachzuweisen (§ 18 LiegTeilG, § 15, § 16). Sie sind aber nicht schutzlos:
    1. **Einspruch:** innerhalb von 30 Tagen nach Zustellung des Beschlusses, wenn weder Einvernehmen über die Abtretung besteht noch enteignet wurde. Nur dieser Grund trägt den Einspruch (§ 20 Abs 1 LiegTeilG; OGH RS0127270).
    2. **Rekurs:** gegen den Beschluss nach § 18, nach den Regeln des Grundbuchsgesetzes (§ 32 LiegTeilG), bei Zustellung im Inland binnen 30 Tagen (§ 123 GBG). Damit können Sie andere Fehler rügen als beim Einspruch.
       Hat er Erfolg, wird der frühere Stand nur für das Grundstück mit Ihren Rechten wiederhergestellt.
    3. **Ersatz:** Wurde der Antrag ohne Einvernehmen und ohne Enteignung gestellt und trifft den Antragsteller ein Verschulden, haftet er für Ihren Schaden (§ 20 Abs 2 LiegTeilG; ob es auch ohne Verschulden geht, ist offen).
       Der Anspruch verjährt drei Jahre nach dem Tag, an dem Sie den Schaden kennen, frühestens ein Jahr nach Rechtskraft der Eintragung, ohne Kenntnis zehn Jahre nach dem Schaden.
    Ob die Gemeinde den Grund überhaupt nehmen darf, regelt nicht dieses Gesetz. -/
theorem frage_strasse_ohne_zustimmung :
    sonderverfahrenAnwendbar ⟨2026, 12, 22⟩ (.verwendet .strasseWegEisenbahn) .ja = .ja ∧ nachweisNoetig ⟨2026, 12, 22⟩ .zustimmungEigentuemer = .nein ∧
    einspruch20Traegt .fehlendesEinvernehmen = true ∧ rechtsmittelRegime ⟨2026, 12, 22⟩ .vomVermessungsamtBeurkundet = some .gbg122 ∧ rekursTage123 .inland = 30 ∧
    haftet true false false .ja = .ja ∧ haftet true false false .nein = .offen := by decide

open Teilungsplan in
/-- **Frage:** Brauche ich für die Teilung meines Grundstücks im Grundbuch einen Plan vom Geometer?
    **Antwort:** Einen Plan ja, aber nicht unbedingt vom Geometer: Ohne Plan geht es nicht (§ 1 Abs 1 LiegTeilG). Ihn darf ein Ingenieurkonsulent für Vermessungswesen (der Geometer), eine Vermessungsbehörde,
    eine Agrarbehörde oder eine Dienststelle von Bund oder Land mit passend ausgebildetem Personal verfassen, die beiden letzten aber nur innerhalb ihres Wirkungsbereiches; andere Verfasser genügen nicht (VwGH 96/06/0155).
    Außer bei Plänen der Vermessungsbehörde braucht es außerdem die Bescheinigung der Vermessungsbehörde nach § 39 Vermessungsgesetz, also Bundesrecht (VwGH Ro 2016/06/0015). Ob das Landesrecht die Teilung
    bewilligt, ist eine eigene Frage, die hier nicht geprüft ist. Der Plan allein macht die Teilung also noch nicht möglich. -/
theorem frage_plan_vom_geometer :
    durchfuehrbarGrund ⟨2026, 12, 22⟩ none = .nein ∧ durchfuehrbarGrund ⟨2026, 12, 22⟩ (some .ingenieurkonsulent) = .offen ∧
    durchfuehrbarGrund ⟨2026, 12, 22⟩ (some .vermessungsbehoerde) = .offen ∧ durchfuehrbarGrund ⟨2026, 12, 22⟩ (some (.agrarbehoerde false)) = .nein ∧
    durchfuehrbarGrund ⟨2026, 12, 22⟩ (some (.agrarbehoerde true)) = .offen ∧ durchfuehrbarGrund ⟨2026, 12, 22⟩ (some .sonstige) = .nein := by decide

end AustrianLawLean.Fragen.Grundstuecksteilung
