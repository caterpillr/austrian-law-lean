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
/-- **Frage:** Ich habe in Wien am Montag, 1. 3. 2027 Tanzunterricht angezeigt, alle Unterlagen sind vollständig, und die
    Behörde meldet sich nicht. Darf ich am Freitag, 2. 4. 2027 unterrichten?
    **Antwort:** Ja, wenn die persönlichen Voraussetzungen erfüllt sind und der Raum geeignet ist und die
    Behörde nicht binnen einem Monat ab vollständiger Anzeige untersagt hat (§ 2 Abs 1 Wiener
    Tanzschulgesetz 1996): Der Monat endet am Donnerstag, 1. 4. 2027. Am 1. 4. selbst ist es noch offen, weil die Frist läuft; hat die
    Behörde binnen der Frist untersagt, sagt § 2 Abs 1 nichts (offen), nicht „nein“. -/
theorem frage_wien_ohne_untersagung :
    befugnisNachAbs1 true ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ none = some .ja ∧
    befugnisNachAbs1 true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ none = some .offen ∧
    befugnisNachAbs1 true ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ (some ⟨2027, 3, 20⟩) = some .offen := by decide +kernel

open StmkTanzG.Bewilligung in
/-- **Frage:** Ich habe in der Steiermark am 1. 3. 2027 vollständig angezeigt. Die Bezirksverwaltungsbehörde in Graz untersagt
    erst am 1. 8. 2027, nach fünf Monaten. Wirkt das noch?
    **Antwort:** Offen. Die Frist von vier Monaten des § 7 Abs 2 Steiermärkisches Tanzschulgesetz 2014 endete am 1. 7. 2027, die Untersagung kam nach der Frist. Die Behörde hat im Fall der
    Nichterfüllung „binnen vier Monaten nach Erhalt der vollständigen Anzeige mit Bescheid zu untersagen“;
    was eine spätere Untersagung bewirkt, sagt der Text nicht. Das Modell entscheidet es nicht; § 5 („darf nicht erteilt werden“) gilt unabhängig davon. -/
theorem frage_stmk_untersagung_nach_fuenf_monaten :
    untersagungInFrist ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ (some ⟨2027, 8, 1⟩) = some .nein ∧
    berechtigtNachAbs1 true (some ⟨2027, 8, 1⟩) = .offen := by decide +kernel

open OoeTanzG.Bewilligung in
/-- **Frage:** Ich habe in Oberösterreich vollständig angezeigt. Ein Jahr später untersagt mir die
    Landesregierung den Unterricht mit Bescheid. Entfällt meine Berechtigung mit dem Bescheid?
    **Antwort:** Offen. Das Oö. Tanzschulgesetz 2010 (§ 7 Abs 2 und der übrige Text) nennt für die
    Untersagung keine Frist, und § 7 sagt nicht ausdrücklich, was die Untersagung für die Berechtigung bewirkt; das Modell entscheidet es nicht (mit Bescheid `offen`).
    Ohne Bescheid bleibt die Berechtigung bestehen (`ja`). Ob die Untersagung rechtmäßig ist, beantwortet das Modell nicht; ein Ausschluss nach § 4 und die Untersagung
    nach § 4 Abs 1 Satz 2 sind hier nicht geprüft. Dass bloße Zweifel nicht genügen, ist eine Lesart des Textes („im Fall der Nichterfüllung“). -/
theorem frage_ooe_untersagung_spaet :
    berechtigtNachAbs1 true true = .offen ∧ berechtigtNachAbs1 true false = .ja := by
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
    ausschlussNachZ1 (freiheitsFall 3 0) = some false ∧ ausschlussNachZ1 (freiheitsFall 3 1) = some true := by decide

open StmkTanzG.Bewilligung in
/-- **Frage:** In der Steiermark bin ich zu vier Monaten Freiheitsstrafe verurteilt, nicht getilgt. Darf
    ich Tanzunterricht erteilen?
    **Antwort:** Offen, wenn die Tat fahrlässig war oder die Verurteilung nicht rechtskräftig ist. § 5 Abs 1 Z 1 Steiermärkisches Tanzschulgesetz 2014 sagt „verurteilt“ und nennt weder Vorsatz noch Rechtskraft;
    ob sie gemeint sind, ist eine offene Auslegungsfrage, die das Modell nicht entscheidet. War die Tat vorsätzlich und die Verurteilung rechtskräftig, ist man in jeder Lesart nach Z 1 ausgeschlossen
    (Ja); ist Vorsatz nach der Lesart verlangt und die Tat fahrlässig, ist man nicht ausgeschlossen (Nein). Die Antwort betrifft nur den Ausschluss nach Z 1 (Z 2 und Z 3 sind nicht geprüft). -/
theorem frage_stmk_vier_monate :
    ausschlussNachZ1 .offen .offen (freiheitsFall 4 0) = some .ja ∧
    ausschlussNachZ1 .offen .offen
      { getilgt := false, strafe := .freiheit 4 0, vorsaetzlich := false, rechtskraeftig := true } = some .offen ∧
    ausschlussNachZ1 .ja .offen
      { getilgt := false, strafe := .freiheit 4 0, vorsaetzlich := false, rechtskraeftig := true } = some .nein := by
  decide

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

open Tanzschulen.Gemeinsam in
/-- **Frage:** Die Tanzschule meiner Mutter in Wien übernehme ich als Kind. Ich bin am 1. 3. 2003 geboren und habe den 24. Geburtstag erst vor einem Tag gehabt (Stichtag 2. 3. 2027). Darf
    ich sie fortführen?
    **Antwort:** Nein, soweit das Alter betroffen ist: Das Fortführungsrecht der Kinder endet mit der Vollendung des 24. Lebensjahres
    (§ 13 Abs 1 Z 3 Wiener Tanzschulgesetz 1996), und bei der Lesart, dass die Altersgrenze für alle genannten Gruppen gilt, ist das Alter überschritten. Am 24. Geburtstag selbst (1. 3. 2027)
    ist es offen, am Tag davor (28. 2. 2027) in Ordnung; die übrigen Bedingungen des § 13 sind hier nicht geprüft. -/
theorem frage_wien_kind_24 :
    WrTanzG.Bewilligung.fortfuehrungAlter .ja .kind ⟨2003, 3, 1⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    WrTanzG.Bewilligung.fortfuehrungAlter .ja .kind ⟨2003, 3, 1⟩ ⟨2027, 3, 1⟩ = some .offen ∧
    WrTanzG.Bewilligung.fortfuehrungAlter .ja .kind ⟨2003, 3, 1⟩ ⟨2027, 2, 28⟩ = some .ja := by decide +kernel

open Tanzschulen.Gemeinsam in
/-- **Frage:** In der Steiermark führe ich die Tanzschule meines Vaters nach dessen Tod fort. Ich bin am 1. 3. 2004 geboren (Stichtag 1. 3. 2027, 23 vollendete Jahre), und die Fortführung ist
    der Behörde angezeigt. Bin ich dazu berechtigt?
    **Antwort:** Ja nach dem Alter: Kinder und Enkel können bis zur Vollendung des 24. Lebensjahres
    fortführen (§ 15 Abs 1 Z 3 Steiermärkisches Tanzschulgesetz 2014); mit 23 Jahren ist man im Alter. Die übrigen Voraussetzungen des
    § 15 (Z 2, Anzeige, Ende nach Abs 5) sind hier nicht geprüft. -/
theorem frage_stmk_kind_23 : fortfuehrungAlter .ja .kind ⟨2004, 3, 1⟩ ⟨2027, 3, 1⟩ = some .ja := by decide +kernel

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
          strafe := .geld 181 } = some true ∧
    AustrianLawLean.StmkTanzG.Bewilligung.ausschlussNachZ1 .offen .offen
        { getilgt := false, strafe := .geld 181, vorsaetzlich := true, rechtskraeftig := true } = some .ja ∧
    AustrianLawLean.WrTanzG.Bewilligung.ausschlussNachZ1
        { vorsaetzlich := true, rechtskraeftig := true, getilgt := false,
          strafe := .geld 180 } = some false ∧
    AustrianLawLean.StmkTanzG.Bewilligung.ausschlussNachZ1 .offen .offen
        { getilgt := false, strafe := .geld 180, vorsaetzlich := true, rechtskraeftig := true } = some .nein := by
  decide

end AustrianLawLean.Fragen.Tanzschulen
