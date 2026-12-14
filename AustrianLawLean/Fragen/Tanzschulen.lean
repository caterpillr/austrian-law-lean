import AustrianLawLean.WrTanzG.Bewilligung
import AustrianLawLean.OoeTanzG.Bewilligung
import AustrianLawLean.StmkTanzG.Bewilligung

/-!
# Fragen: Tanzschulen in Wien, Oberösterreich und der Steiermark

Beispielfragen an die Module `WrTanzG`, `OoeTanzG` und `StmkTanzG`. Die Antworten gelten im Modell
(siehe Dateikopf der Module); Tatsachen wie Vorsatz, Rechtskraft und Tilgung sind dort als Eingaben
genannt und hier als Annahme angegeben. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Tanzschulen

/-! ## Anzeige und Untersagung -/

open WrTanzG.Bewilligung in
/-- **Frage:** Ich habe in Wien Tanzunterricht angezeigt, alle Unterlagen sind vollständig, und die
    Behörde meldet sich nicht. Darf ich nach einem Monat unterrichten?
    **Antwort:** Ja, wenn die persönlichen Voraussetzungen erfüllt sind und der Raum geeignet ist; die
    Befugnis gilt, sofern die Behörde nicht binnen eines Monats ab vollständiger Anzeige untersagt (§ 2
    Abs 1 Wiener Tanzschulgesetz 1996). -/
theorem frage_wien_ohne_untersagung : tanzlehrbefugt true none = true := by decide

open StmkTanzG.Bewilligung in
/-- **Frage:** Die Bezirksverwaltungsbehörde in Graz untersagt meine vollständig angezeigte Tanzschule
    erst nach fünf Monaten. Darf sie das noch?
    **Antwort:** Nein, die Frist für die Untersagung läuft in der Steiermark vier Monate ab vollständiger
    Anzeige (§ 7 Abs 2 Steiermärkisches Tanzschulgesetz 2014). Eine spätere Untersagung kommt zu spät, die
    Berechtigung bleibt. -/
theorem frage_stmk_untersagung_nach_fuenf_monaten : berechtigt true (some 5) = true := by decide

open OoeTanzG.Bewilligung in
/-- **Frage:** Ich habe in Oberösterreich vollständig angezeigt. Ein Jahr später untersagt mir die
    Landesregierung den Unterricht mit Bescheid, nachdem sie überprüft und die Nichterfüllung festgestellt
    hat. Ist das zulässig? Angenommen ist, dass die Überprüfung die Nichterfüllung ergeben hat.
    **Antwort:** Ja, das Gesetz setzt für die Untersagung keine Frist (§ 7 Abs 2 Oö. Tanzschulgesetz 2010).
    Bloße Zweifel hätten dafür nicht gereicht. Ohne Bescheid bleibt die Berechtigung bestehen. -/
theorem frage_ooe_untersagung_spaet : berechtigt true true = false ∧ berechtigt true false = true := by
  decide

/-! ## Zuverlässigkeit und Vorstrafen -/

open WrTanzG.Bewilligung in
/-- **Frage:** Ich wurde in Wien wegen einer vorsätzlichen Straftat zu drei Monaten Freiheitsstrafe
    verurteilt, rechtskräftig, und die Verurteilung ist noch nicht getilgt. Schließt mich das von der
    Tanzschule aus?
    **Antwort:** Nein, eine Freiheitsstrafe von höchstens drei Monaten schließt die Zuverlässigkeit nicht
    aus (§ 4 Abs 1 Z 1 Wiener Tanzschulgesetz 1996). Bei vier Monaten wäre es anders. -/
theorem frage_wien_drei_monate : zuverlaessigkeitAusgeschlossen (freiheitsFall 3) = false := by decide

open StmkTanzG.Bewilligung in
/-- **Frage:** In der Steiermark bin ich zu vier Monaten Freiheitsstrafe verurteilt, nicht getilgt. Ich
    habe die Tat fahrlässig begangen. Darf ich eine Tanzschule anzeigen?
    **Antwort:** Nein, nach dem Wortlaut des § 5 Abs 1 Z 1 Steiermärkisches Tanzschulgesetz 2014 schließt
    eine nicht getilgte Freiheitsstrafe über drei Monate aus, ohne dass es auf den Vorsatz ankommt. Ob
    das Gesetz fahrlässige Taten meint, ist eine offene Auslegungsfrage, die hier nicht entschieden ist. -/
theorem frage_stmk_fahrlaessig_vier_monate : ausgeschlossen (freiheitsFall 4) = true := by decide

open OoeTanzG.Bewilligung in
/-- **Frage:** Ich wurde wegen Betrugs verurteilt, der Eintrag steht noch in der beschränkten Auskunft.
    Darf ich in Oberösterreich Tanzunterricht anbieten?
    **Antwort:** Nein, wer wegen einer Tat aus Gewinnsucht vorbestraft ist, ist ausgeschlossen, solange
    die Verurteilung in der beschränkten Auskunft steht (§ 4 Abs 1 Oö. Tanzschulgesetz 2010). Ist der
    Eintrag getilgt, gilt das nicht mehr. -/
theorem frage_ooe_betrug_ausschluss :
    ausgeschlossen { gewinnsucht := true, sittlichkeit := false } true = true ∧
    ausgeschlossen { gewinnsucht := true, sittlichkeit := false } false = false := by decide

/-! ## Kinder und Nachfolge -/

open WrTanzG.Bewilligung in
/-- **Frage:** Die Tanzschule meiner Mutter in Wien übernehme ich als Kind. Ich bin 24 Jahre alt. Darf
    ich sie fortführen?
    **Antwort:** Nein, das Fortführungsrecht der Kinder endet mit der Vollendung des 24. Lebensjahres
    (§ 13 Abs 1 Z 3 Wiener Tanzschulgesetz 1996). Im 23. Lebensjahr wäre das Alter noch in Ordnung, die
    übrigen Bedingungen des § 13 sind hier nicht geprüft. Mit 23 Jahren wäre das Alter noch in Ordnung. -/
theorem frage_wien_kind_24 : kindFortfuehrungAlter 24 = false := by decide

open StmkTanzG.Bewilligung in
/-- **Frage:** In der Steiermark führe ich die Tanzschule meines Vaters nach dessen Tod fort. Ich bin
    23 Jahre alt, und die Fortführung ist der Behörde angezeigt. Bin ich dazu berechtigt?
    **Antwort:** Ja, nach dem Alter: Kinder und Enkel können bis zur Vollendung des 24. Lebensjahres
    fortführen (§ 15 Abs 1 Z 3 Steiermärkisches Tanzschulgesetz 2014). Die übrigen Voraussetzungen des
    § 15 sind hier nicht geprüft. -/
theorem frage_stmk_kind_23 : fortbetriebKind 23 = true := by decide

open OoeTanzG.Bewilligung in
/-- **Frage:** Nach dem Tod meines Vaters soll ich als minderjähriger Nachkomme seine Tanzschule in
    Oberösterreich weiterführen. Die Anzeige erstatte ich drei Monate nach seinem Tod. Ist das
    rechtzeitig?
    **Antwort:** Nein, die Anzeige nach dem Tod muss innerhalb von zwei Monaten erfolgen (§ 10 Abs 1 Oö.
    Tanzschulgesetz 2010). Angenommen ist, dass die Lesart „Monate“ als Kalendermonate gilt und kein
    Stellvertreter fehlt. -/
theorem frage_ooe_nachfolge_drei_monate : nachfolgeAnzeigeRechtzeitig 3 = false := by decide

/-! ## Gleiche Grenzen in mehreren Ländern -/

/-- **Frage:** Gilt die Grenze von 180 Tagessätzen für den Ausschluss von der Tanzschule in Wien und in
    der Steiermark gleich?
    **Antwort:** Ja, in beiden Ländern schließt eine nicht getilgte Geldstrafe über 180 Tagessätze aus
    (§ 4 Abs 1 Z 1 Wiener Tanzschulgesetz 1996; § 5 Abs 1 Z 1 Steiermärkisches Tanzschulgesetz 2014),
    nicht aber 180 selbst. Die Vorsatzfrage ist dagegen verschieden geregelt, deshalb ist dieser Fall in
    Wien mit „vorsätzlich“ und „rechtskräftig“ angenommen. -/
theorem frage_gleiche_180_grenze :
    AustrianLawLean.WrTanzG.Bewilligung.zuverlaessigkeitAusgeschlossen
        { vorsaetzlich := true, rechtskraeftig := true, getilgt := false,
          strafe := .geld 181 } = true ∧
    AustrianLawLean.StmkTanzG.Bewilligung.ausgeschlossen
        { getilgt := false, strafe := .geld 181 } = true ∧
    AustrianLawLean.WrTanzG.Bewilligung.zuverlaessigkeitAusgeschlossen
        { vorsaetzlich := true, rechtskraeftig := true, getilgt := false,
          strafe := .geld 180 } = false ∧
    AustrianLawLean.StmkTanzG.Bewilligung.ausgeschlossen
        { getilgt := false, strafe := .geld 180 } = false := by
  decide

end AustrianLawLean.Fragen.Tanzschulen
