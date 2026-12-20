import AustrianLawLean.WrTanzG.Bewilligung
import AustrianLawLean.OoeTanzG.Bewilligung
import AustrianLawLean.StmkTanzG.Bewilligung

/-!
# Fragen: Tanzschulen in Wien, Oberösterreich und der Steiermark

Beispielfragen an die Module `WrTanzG`, `OoeTanzG` und `StmkTanzG`. Die Antworten gelten im Modell
(siehe Dateikopf der Module); Tatsachen wie Vorsatz, Rechtskraft und Tilgung sind dort als Eingaben
genannt und hier als Annahme angegeben; unbestimmte Rechtsbegriffe sind Wertungen. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fragen zu den Tanzschulgesetzen von Wien, Oberösterreich und der Steiermark | `frage_wien_drei_monate`, `frage_stmk_untersagung_nach_fuenf_monaten`, `frage_ooe_betrug_ausschluss`

namespace AustrianLawLean.Fragen.Tanzschulen

/-! ## Anzeige und Untersagung -/

open WrTanzG.Bewilligung in
/-- **Frage:** Ich habe in Wien Tanzunterricht angezeigt, alle Unterlagen sind vollständig, und die
    Behörde meldet sich nicht. Darf ich nach einem Monat unterrichten?
    **Antwort:** Ja, wenn die persönlichen Voraussetzungen erfüllt sind und der Raum geeignet ist und die
    Behörde nicht binnen einem Monat ab vollständiger Anzeige untersagt hat (§ 2 Abs 1 Wiener
    Tanzschulgesetz 1996). Angenommen ist, dass das Ausbleiben der Untersagung binnen der Frist feststeht;
    das Fristende ist hier nicht gerechnet. -/
theorem frage_wien_ohne_untersagung : befugnisNachAbs1 true .nein = .ja := by decide

open StmkTanzG.Bewilligung in
/-- **Frage:** Die Bezirksverwaltungsbehörde in Graz untersagt meine vollständig angezeigte Tanzschule
    erst nach fünf Monaten. Wirkt das noch?
    **Antwort:** Offen. § 7 Abs 2 Steiermärkisches Tanzschulgesetz 2014 sagt, die Behörde habe im Fall der
    Nichterfüllung „binnen vier Monaten nach Erhalt der vollständigen Anzeige mit Bescheid zu untersagen“;
    was eine spätere Untersagung bewirkt, sagt der Text nicht. Das Modell entscheidet es nicht
    (`spaete_untersagung_offen`); § 5 („darf nicht erteilt werden“) gilt unabhängig davon. -/
theorem frage_stmk_untersagung_nach_fuenf_monaten : berechtigtNachAbs1 true .nachFrist = .offen := by decide

open OoeTanzG.Bewilligung in
/-- **Frage:** Ich habe in Oberösterreich vollständig angezeigt. Ein Jahr später untersagt mir die
    Landesregierung den Unterricht mit Bescheid. Entfällt meine Berechtigung mit dem Bescheid?
    **Antwort:** Ja, im Modell; ob die Untersagung rechtmäßig ist, beantwortet es nicht (die Überprüfung und
    ihr Ergebnis sind keine Eingabe). Das Oö. Tanzschulgesetz 2010 (§ 7 Abs 2 und der übrige Text) nennt für die
    Untersagung keine Frist; mit Bescheid besteht im Modell keine Berechtigung, ohne Bescheid bleibt sie
    bestehen (ein Ausschluss nach § 4 und die Untersagung nach § 4 Abs 1 Satz 2 sind hier nicht geprüft). Dass bloße
    Zweifel nicht genügen, ist eine Lesart des Textes („im Fall der Nichterfüllung“). -/
theorem frage_ooe_untersagung_spaet :
    berechtigtNachAbs1 true true = .nein ∧ berechtigtNachAbs1 true false = .ja := by
  decide

/-! ## Zuverlässigkeit und Vorstrafen -/

open WrTanzG.Bewilligung in
/-- **Frage:** Ich wurde in Wien wegen einer vorsätzlichen Straftat zu drei Monaten Freiheitsstrafe
    verurteilt, rechtskräftig, und die Verurteilung ist noch nicht getilgt. Schließt mich das von der
    Tanzschule aus?
    **Antwort:** Nein, nicht nach Z 1: Eine Freiheitsstrafe von höchstens drei Monaten schließt die
    Zuverlässigkeit nicht aus; bei drei Monaten und einem Tag wäre es anders (§ 4 Abs 1 Z 1 Wiener
    Tanzschulgesetz 1996). Insolvenz (Z 2) und ausländische Straftaten (Abs 4) sind hier nicht geprüft. -/
theorem frage_wien_drei_monate :
    ausschlussNachZ1 (freiheitsFall 3 0) = false ∧ ausschlussNachZ1 (freiheitsFall 3 1) = true := by decide

open StmkTanzG.Bewilligung in
/-- **Frage:** In der Steiermark bin ich zu vier Monaten Freiheitsstrafe verurteilt, nicht getilgt. Darf
    ich Tanzunterricht erteilen?
    **Antwort:** Nein, nach dem Wortlaut des § 5 Abs 1 Z 1 Steiermärkisches Tanzschulgesetz 2014: Eine nicht
    getilgte Freiheitsstrafe über drei Monate schließt aus, ohne dass der Wortlaut nach dem Vorsatz fragt;
    ob auch eine fahrlässige Tat gemeint ist, ist eine offene Auslegungsfrage, die hier nicht entschieden ist.
    Das Modell hat dafür kein Feld, auch keines für die Rechtskraft; die Antwort gilt für den Wortlaut („gerichtlich
    strafbaren Handlung“); sie betrifft nur den Ausschluss nach Z 1 (Z 2 und Z 3 sind nicht geprüft). -/
theorem frage_stmk_vier_monate : ausschlussNachZ1 (freiheitsFall 4 0) = true := by decide

open OoeTanzG.Bewilligung in
/-- **Frage:** Ich wurde wegen Betrugs verurteilt, der Eintrag steht noch in der beschränkten Auskunft.
    Darf ich in Oberösterreich Tanzunterricht anbieten?
    **Antwort:** Offen, solange nicht feststeht, ob der Betrug „aus Gewinnsucht begangen“ wurde (§ 4 Abs 1
    Oö. Tanzschulgesetz 2010); das ist eine Wertung. Angenommen ist, dass die Sittlichkeit nicht verletzt ist. Gilt die Tat als aus Gewinnsucht begangen, ist man
    ausgeschlossen, solange die Verurteilung in der beschränkten Auskunft steht; ist der Eintrag dort nicht
    mehr zu sehen, schließt Satz 1 nicht mehr aus. -/
theorem frage_ooe_betrug_ausschluss :
    ausschlussNachSatz1 { gewinnsucht := .offen, sittlichkeit := .nein } true = .offen ∧
    ausschlussNachSatz1 { gewinnsucht := .ja, sittlichkeit := .nein } true = .ja ∧
    ausschlussNachSatz1 { gewinnsucht := .ja, sittlichkeit := .nein } false = .nein := by decide

/-! ## Kinder -/

open WrTanzG.Bewilligung in
/-- **Frage:** Die Tanzschule meiner Mutter in Wien übernehme ich als Kind. Ich bin 24 Jahre alt. Darf
    ich sie fortführen?
    **Antwort:** Nein, das Fortführungsrecht der Kinder endet mit der Vollendung des 24. Lebensjahres
    (§ 13 Abs 1 Z 3 Wiener Tanzschulgesetz 1996). Mit 23 vollendeten Jahren, also im 24. Lebensjahr, wäre
    das Alter noch in Ordnung; die übrigen Bedingungen des § 13 sind hier nicht geprüft. -/
theorem frage_wien_kind_24 : kindFortfuehrungAlter 24 = false ∧ kindFortfuehrungAlter 23 = true := by decide

open StmkTanzG.Bewilligung in
/-- **Frage:** In der Steiermark führe ich die Tanzschule meines Vaters nach dessen Tod fort. Ich bin
    23 Jahre alt, und die Fortführung ist der Behörde angezeigt. Bin ich dazu berechtigt?
    **Antwort:** Offen, nach dem Alter ja: Kinder und Enkel können bis zur Vollendung des 24. Lebensjahres
    fortführen (§ 15 Abs 1 Z 3 Steiermärkisches Tanzschulgesetz 2014). Die übrigen Voraussetzungen des
    § 15 (Z 2, Anzeige, Ende nach Abs 5) sind hier nicht geprüft. -/
theorem frage_stmk_kind_23 : fortbetriebAlterErfuellt 23 = true := by decide

/-! ## Gleiche Grenzen in mehreren Ländern -/

/-- **Frage:** Gilt die Grenze von 180 Tagessätzen für den Ausschluss von der Tanzschule in Wien und in
    der Steiermark gleich?
    **Antwort:** Ja für die Zahl: In beiden Ländern schließt nach Z 1 eine nicht getilgte Geldstrafe über
    180 Tagessätze aus, nicht aber 180 selbst (§ 4 Abs 1 Z 1 Wiener Tanzschulgesetz 1996; § 5 Abs 1 Z 1
    Steiermärkisches Tanzschulgesetz 2014). Sonst sind die Voraussetzungen verschieden: Wien nennt
    zusätzlich Vorsatz und Rechtskraft (hier angenommen), die Steiermark nennt sie im Wortlaut nicht
    (ob sie gemeint sind, ist offen und im Modell nicht entschieden); in der Steiermark gilt bei
    nicht in Tagessätzen bemessenen Geldstrafen die Ersatzfreiheitsstrafe (§ 5 Abs 1 Z 1 Satz 2, nicht
    modelliert). -/
theorem frage_gleiche_180_grenze :
    AustrianLawLean.WrTanzG.Bewilligung.ausschlussNachZ1
        { vorsaetzlich := true, rechtskraeftig := true, getilgt := false,
          strafe := .geld 181 } = true ∧
    AustrianLawLean.StmkTanzG.Bewilligung.ausschlussNachZ1
        { getilgt := false, strafe := .geld 181 } = true ∧
    AustrianLawLean.WrTanzG.Bewilligung.ausschlussNachZ1
        { vorsaetzlich := true, rechtskraeftig := true, getilgt := false,
          strafe := .geld 180 } = false ∧
    AustrianLawLean.StmkTanzG.Bewilligung.ausschlussNachZ1
        { getilgt := false, strafe := .geld 180 } = false := by
  decide

end AustrianLawLean.Fragen.Tanzschulen
