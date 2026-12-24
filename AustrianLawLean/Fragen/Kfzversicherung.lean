import AustrianLawLean.KHVG.Versicherungssumme
import AustrianLawLean.KHVG.Obliegenheit
import AustrianLawLean.KHVG.Direktanspruch
import AustrianLawLean.KHVG.Laufzeit
import AustrianLawLean.KHVG.LaufzeitAllaussagen
import AustrianLawLean.KHVG.VersicherungssummeAllaussagen

/-!
# Fragen: Kfz-Haftpflichtversicherung

Beispielfragen an die Module von AP 63. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kfzversicherung

/-! ## Direktanspruch und Leistungsfreiheit -/

open KHVG.Direktanspruch in
/-- **Frage:** Mein Auto wurde von einem Autofahrer beschädigt und verletzt, der betrunken war. Seine
    Versicherung sagt, sie sei ihm gegenüber leistungsfrei. Muss ich trotzdem selbst zahlen oder
    jahrelang auf den Fahrer warten?
    **Antwort:** Nein, im Modell: Die Leistungsfreiheit gegenüber dem Versicherungsnehmer ändert nichts an
    deiner Forderung. Du kannst den Schaden bei bestehender Versicherung direkt beim Versicherer
    einklagen, bis zur Versicherungssumme (§ 24 Abs 1, § 26 KHVG). Hier: 183 000 Euro Schaden ergeben
    183 000 Euro Anspruch, mit und ohne Leistungsfreiheit. -/
theorem frage_betrunkener_lenker :
    anspruch true true 18300000 779000000 = .versichererHaftetBis 18300000 ∧
    anspruch false true 18300000 779000000 = .versichererHaftetBis 18300000 := by
  decide

open KHVG.Obliegenheit in
/-- **Frage:** Ich habe meinem Bruder mein Auto geliehen, er hatte 1,1 Promille und verursachte einen
    Unfall. Die Versicherung zahlt 50 000 Euro an das Opfer. Kann sie das alles von uns zurückholen?
    **Antwort:** Nein, im Modell: Wenn die Alkoholfahrt in einer rechtskräftigen Entscheidung festgestellt
    wurde und die Versicherung wegen der Obliegenheitsverletzung leistungsfrei ist, kann sie höchstens
    11 000 Euro zurückholen (§ 7 Abs 1 KHVG), und zwar nur von dem, der die Leistungsfreiheit herbeigeführt
    hat (§ 11 Abs 3 KHVG). Ohne Feststellung kann sie gar nichts zurückholen (§ 5 Abs 4 KHVG). -/
theorem frage_regress_alkohol :
    alkoholVerletzt {} (.blut 110) true = true ∧
    pruefe .alkoholSuchtgift true
      { zeitpunkt := .vorVersicherungsfall, verschulden := .groberFahrlaessigkeit,
        kenntnis := ⟨2026, 12, 10⟩, kuendigung := some ⟨2026, 12, 20⟩ } 5000000
      = .leistungsfreiBis 1100000 ∧
    pruefe .alkoholSuchtgift false
      { zeitpunkt := .vorVersicherungsfall, verschulden := .groberFahrlaessigkeit,
        kenntnis := ⟨2026, 12, 10⟩, kuendigung := some ⟨2026, 12, 20⟩ } 5000000
      = .keineLeistungsfreiheit ∧
    KHVG.Direktanspruch.regress 5000000 1100000 true = 1100000 ∧
    KHVG.Direktanspruch.regress 5000000 1100000 false = 0 := by
  decide

open KHVG.Obliegenheit in
/-- **Frage:** Mein Freund wurde mit 0,6 Promille bestraft und hatte danach einen Unfall. Darf die
    Versicherung bei ihm Regress nehmen?
    **Antwort:** Nein, im Modell: Eine Strafe nur nach § 14 Abs 8 FSG (0,5 bis unter 0,8 Promille) ist
    keine Beeinträchtigung im Sinn der Straßenverkehrsvorschriften nach § 5 Abs 1 Z 5 KHVG (OGH
    RS0121823). Ab 0,8 Promille wäre es anders. -/
theorem frage_sechs_promille :
    alkoholVerletzt {} (.blut 60) true = false ∧ alkoholVerletzt {} (.blut 80) true = true := by
  decide

/-! ## Versicherungssumme -/

open KHVG.Versicherungssumme in
/-- **Frage:** Wie hoch muss die Haftpflichtversicherung für meinen Pkw mindestens sein, und deckt das auch
    Schäden an anderen Autos?
    **Antwort:** Ja, im Modell: Für einen Pkw beträgt die gesetzliche Pauschalversicherungssumme 7 790 000
    Euro für Personen- und Sachschäden zusammen, davon sind Sachschäden bis 1 340 000 Euro voll zu decken;
    dazu kommen 80 000 Euro für bloße Vermögenschäden (§ 9 Abs 3 bis 5 KHVG). -/
theorem frage_summe_pkw :
    pauschal { art := .sonstiges } = 779000000 ∧ sachTeil = 134000000 ∧
    gesamtsumme { art := .sonstiges } = 787000000 := by
  decide

open KHVG.Versicherungssumme in
open KHVG.VersicherungssummeAllaussagen in
/-- **Frage:** Wird die gesetzliche Versicherungssumme eines Reisebusses mit jedem zusätzlichen Platz (Sitz- oder Stehplatz außer dem Lenkerplatz) höher?
    **Antwort:** Nein, im Modell: Sie wird nie kleiner, steigt aber erst ab dem 20. Platz und dann nur bei Platz 20, 25, 30, … um je
    3 900 000 Euro (§ 9 Abs 3 Z 2 KHVG: „je weitere angefangene fünf Plätze“). Platz 21 bis 24 ändern nichts
    (`pauschal_monoton_plaetze`, `pauschal_omnibus_schritt`; Plätze ohne den Lenkerplatz). -/
theorem frage_summe_bus_plaetze :
    (∀ p q : Nat, p ≤ q →
      pauschal { art := .omnibus, plaetze := p } ≤ pauschal { art := .omnibus, plaetze := q }) ∧
    (∀ p : Nat, pauschal { art := .omnibus, plaetze := p + 1 } = pauschal { art := .omnibus, plaetze := p } +
      (if 19 ≤ p ∧ (p - 19) % 5 = 0 then 390000000 else 0)) ∧
    pauschal { art := .omnibus, plaetze := 21 } = pauschal { art := .omnibus, plaetze := 20 } ∧
    pauschal { art := .omnibus, plaetze := 25 } = pauschal { art := .omnibus, plaetze := 24 } + 390000000 := by
  refine ⟨fun p q h => pauschal_monoton_plaetze .omnibus p q false h,
    fun p => pauschal_omnibus_schritt p false, by decide, by decide⟩

open KHVG.Versicherungssumme in
open KHVG.VersicherungssummeAllaussagen in
/-- **Frage:** Bei einem Unfall mit einem Pkw hat das Opfer 7 000 000 Euro Personenschaden, sonst nichts. Zahlt die Versicherung nur bis 6 450 000 Euro?
    **Antwort:** Im Modell (Lesart): nein; offen, denn der Wortlaut sagt es nicht ausdrücklich. Das Gesetz sagt „jedenfalls … voll zu decken“ (Mindestgarantie); das Modell liest die
    6 450 000 Euro als den Teil, der innerhalb der Pauschalsumme für Personenschäden voll zu decken ist
    (§ 9 Abs 4 Z 1 lit d KHVG), und nicht als Obergrenze. Gedeckt sind Personen- und Sachschäden zusammen bis 7 790 000 Euro (§ 9 Abs 2, 3 Z 4 KHVG). Das ist die
    **Lesart** des Moduls `Versicherungssumme`; Rechtsprechung dazu ist nicht gefunden (`gedeckt_ohne_teilgrenzen`, `gedeckt_voll_gdw`). Angenommen: ein Pkw als „alle anderen Fahrzeuge“, kein Gefahrgut, keine höhere vereinbarte Summe, die Summe steht für den Fall allein zur Verfügung. -/
theorem frage_personenschaden_ueber_teil :
    personenTeil { art := .sonstiges } < 700000000 ∧
    gedeckt { art := .sonstiges } 700000000 0 0 = 700000000 :=
  ⟨by decide, gedeckt_ohne_teilgrenzen _ _ _ (by decide)⟩

/-! ## Kündigung -/

open KHVG.Laufzeit in
/-- **Frage:** Meine Versicherung hat die Prämie erhöht, mitgeteilt am 10. Jänner 2027. Kann ich am
    10. Februar noch kündigen, und am 11. Februar?
    **Antwort:** Ja, im Modell für den 10. Februar (einen Mittwoch): Du kannst binnen eines Monats ab Mitteilung kündigen
    (§ 14a Abs 1 KHVG; vorausgesetzt ist, dass nicht der Sonderfall des § 17 Abs 2 KHVG gilt). Am 11. Februar wäre die Monatsfrist vorbei, dann bleibt nur die Kündigung zum
    Ablauf des Vertragsjahres (§ 14 Abs 2 KHVG), spätestens einen Monat vorher; das Modell liest das streng
    (bei Ablauf am 1. April 2027 spätestens am 28. Februar, siehe `KHVG/Laufzeit.lean`, Annahme 2; das ist ein Sonntag, sicher ist Samstag, der 27.). -/
theorem frage_kuendigung_praemienerhoehung :
    kuendigungBeiErhoehung ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ = .ja ∧
    kuendigungBeiErhoehung ⟨2027, 1, 10⟩ ⟨2027, 2, 11⟩ = .nein := by
  decide +kernel

open KHVG.Laufzeit in
open KHVG.LaufzeitAllaussagen in
/-- **Frage:** Mein Kfz-Haftpflichtvertrag hat am 15. März 2026 begonnen. Ist meine schriftliche Kündigung zum Vertragsende noch
    rechtzeitig, wenn ich sie am 28. Februar 2027 erkläre? **Antwort:** Offen, weil das ein Sonntag ist; sicher ist Samstag, der 27. Februar (Issue #77, `KHVG/Laufzeit.lean`, Annahmen 2 und 5). Das Vertragsende ist
    der 1. April 2027, 0 Uhr (§ 14 Abs 1 Z 2 KHVG); der 28. Februar 2027 ist, ohne Rücksicht auf freie Tage, nach der strengeren Lesart des
    Modells der letzte rechtzeitige Tag; für den 1. März 2027 siehe die nächste Frage. Allgemein (`kuendigung_zum_ablauf_gdw`): Beginnt der Vertrag nicht an einem Monatsersten,
    ist der letzte Tag das Ende des elften Monats nach dem Beginnmonat (Beginn im März 2026: Ende Februar 2027; Beginn im Jänner 2026: Ende
    Dezember 2026); beginnt er an einem Monatsersten, etwa am 1. März 2026, das Ende des zehnten Monats (31. Jänner 2027; auch ein Sonntag).
    Weil die Frist vom Ablauf zurückgerechnet ist, kann sie schon am vorangehenden Werktag enden, hier am 27. Februar. Weder der Text noch
    eine gefundene Entscheidung zum KHVG sagt das (`kuendigungZumAblaufW`). Vorausgesetzt ist, dass die Kündigung dem Versicherer an diesem Tag zugeht
    (das Modell setzt Erklärung und Zugang gleich) und keine kürzere Laufzeit als ein Jahr vereinbart ist (§ 14 Abs 1 am Ende). -/
theorem frage_kuendigung_letzter_tag :
    ersteLaufzeitEnde ⟨2026, 3, 15⟩ = ⟨2027, 4, 1⟩ ∧
    kuendigungZumAblaufW (ersteLaufzeitEnde ⟨2026, 3, 15⟩) ⟨2027, 2, 27⟩ true = .ja ∧
    kuendigungZumAblaufW (ersteLaufzeitEnde ⟨2026, 3, 15⟩) ⟨2027, 2, 28⟩ true = .offen ∧
    kuendigungRechtzeitig (ersteLaufzeitEnde ⟨2026, 3, 15⟩) ⟨2027, 2, 27⟩ true = true ∧
    kuendigungRechtzeitig (ersteLaufzeitEnde ⟨2026, 3, 15⟩) ⟨2027, 2, 28⟩ true = true ∧
    kuendigungRechtzeitigMilde (ersteLaufzeitEnde ⟨2026, 3, 15⟩) ⟨2027, 2, 28⟩ true = true ∧
    kuendigungRechtzeitig (ersteLaufzeitEnde ⟨2026, 3, 15⟩) ⟨2027, 3, 1⟩ true = false ∧
    kuendigungRechtzeitig (ersteLaufzeitEnde ⟨2026, 3, 1⟩) ⟨2027, 1, 31⟩ true = true ∧
    kuendigungRechtzeitig (ersteLaufzeitEnde ⟨2026, 3, 1⟩) ⟨2027, 2, 1⟩ true = false := by
  decide +kernel

open KHVG.Laufzeit in
open KHVG.LaufzeitAllaussagen in
/-- **Frage:** Ich habe den Vertrag vom 15. März 2026 am 1. März 2027 schriftlich gekündigt. War das rechtzeitig? **Antwort:** Offen.
    Nach der strengeren Lesart des Modells nein (Monatsfrist ab der Erklärung endet erst am 1. April, nicht vor dem Ablauf), nach der milderen
    Gegenlesart ja. Die beiden Lesarten unterscheiden sich für jeden Vertrag in genau einem Tag, dem Monatsersten des Vormonats vor dem
    Ablauf (`milde_gewinnt_genau_einen_tag`); der 2. März 2027 ist nach beiden zu spät. Keine Rechtsprechung zu § 14 KHVG gefunden. -/
theorem frage_kuendigung_erster_im_vormonat :
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = false ∧
    kuendigungRechtzeitigMilde ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = true ∧
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true = false ∧
    kuendigungRechtzeitigMilde ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true = false := by
  decide

open KHVG.Laufzeit in
open KHVG.LaufzeitAllaussagen in
/-- **Frage:** Die Versicherung hat mir am 31. Jänner 2027 eine höhere Prämie mitgeteilt. Habe ich nach der Mitteilung immer mindestens
    vier Wochen Zeit zu kündigen? **Antwort:** Ja, im Modell: Die Monatsfrist des § 14a Abs 1 KHVG ist für jede Mitteilung rechnerisch mindestens
    28 Tage lang (`erhoehung_fenster_mind`) und höchstens 31 Tage (`Datum.monatsfrist_laenge`; ein freier Tag am Ende verlängert); bei Mitteilung am 31. Jänner endet
    sie rechnerisch am 28. Februar 2027, also nach 28 Tagen; das ist ein Sonntag, darum genügt noch Montag, der 1. März (§ 903 Satz 3
    ABGB, Art 5 EuFrÜb, Lesart des Moduls), bei Mitteilung am 16. Jänner am 16. Februar nach 31 Tagen. Vorausgesetzt ist, dass die Mitteilung die erhöhte Prämie und den Grund enthält und
    zugegangen ist (§ 14a Abs 1 Satz 2); das Modell zählt den Mitteilungstag nicht mit. -/
theorem frage_praemienerhoehung_vier_wochen :
    kuendigungBeiErhoehung ⟨2027, 1, 31⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 31⟩ 29) = .ja ∧
    kuendigungBeiErhoehung ⟨2027, 1, 31⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 31⟩ 30) = .nein ∧
    kuendigungBeiErhoehung ⟨2027, 1, 16⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 16⟩ 31) = .ja ∧
    kuendigungBeiErhoehung ⟨2027, 1, 16⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 16⟩ 32) = .nein := by
  decide +kernel

open KHVG.Laufzeit in
open KHVG.LaufzeitAllaussagen in
/-- **Frage:** Mein Vertrag hat am 29. Februar 2024 begonnen. Darf die Versicherung die Prämie nach einer Anpassungsklausel schon am
    28. Februar 2025 erhöhen? **Antwort:** Ja, nach der Lesart des Modells: Es rechnet das Jahr des § 14b Abs 2 KHVG mit `Grundlagen.Datum.plusJahre`; der
    29. Februar 2024 plus ein Jahr ist der 28. Februar 2025, 365 Tage später. Ließe man das Jahr erst mit dem 28. Februar 2025 enden,
    wäre die Erhöhung erst am 1. März 2025 zulässig; das Gesetz sagt es nicht ausdrücklich (`KHVG/LaufzeitAllaussagen.lean`, Dateikopf). Früher, am 27. Februar 2025, nicht; nie weniger als
    365 Tage nach Beginn (`anpassung_abstand_beginn`) oder der letzten Erhöhung (`anpassung_abstand`, `anpassung_abstand_scharf`). -/
theorem frage_anpassung_schaltjahr :
    anpassungZulaessig ⟨2024, 2, 29⟩ none ⟨2025, 2, 28⟩ = true ∧
    anpassungZulaessig ⟨2024, 2, 29⟩ none ⟨2025, 2, 27⟩ = false := by
  decide

open KHVG.Direktanspruch AVG.Fristen in
/-- **Frage:** Ich habe am 30. Jänner 2027 erfahren, bei welcher Versicherung der Unfallgegner ist. Reicht meine schriftliche
    Anzeige noch am Montag, dem 1. März 2027? **Antwort:** Ja, im Modell: Die vier Wochen des § 29 Abs 1 KHVG enden am Samstag,
    dem 27. Februar, und rücken auf den nächsten Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb; Anwendung der allgemeinen Regel, keine
    Entscheidung zum KHVG). Am 2. März ist es zu spät. Vorausgesetzt ist, dass die Anzeige an diesem Tag zugeht und dass du
    nichts früher hättest erfahren müssen. Folge der Verspätung ist nicht der Verlust des Anspruchs, sondern die Beschränkung der
    Haftung des Versicherers nach § 29 Abs 3. -/
theorem frage_anzeige_montag :
    anzeigeGeschaedigter (tagNr 2027 1 30) (tagNr 2027 3 1) = .ja ∧
    anzeigeGeschaedigter (tagNr 2027 1 30) (tagNr 2027 3 2) = .nein := by
  decide +kernel

open KHVG.Direktanspruch AVG.Fristen in
/-- **Frage:** Der Unfall war am 6. März 2028. Verjährt mein Anspruch gegen die Haftpflichtversicherung spätestens schon am
    Samstag, dem 6. März 2038? **Antwort:** Nein, im Modell erst mit Montag, dem 8. März: § 27 Abs 1 KHVG begrenzt auf zehn Jahre,
    und ein Ende an einem freien Tag rückt nach § 903 Satz 3 ABGB und Art 5 EuFrÜb auf den Werktag (Anwendung von OGH RS0017550 auf
    diese Höchstfrist). Vorausgesetzt ist, dass der Anspruch dem Versicherer nicht gemeldet wurde (sonst ist die Verjährung nach
    § 27 Abs 2 gehemmt, was diese Rechnung nicht berücksichtigt), dass gegenüber dem Versicherten nichts gehemmt oder
    unterbrochen wurde, was auch gegen den Versicherer wirkt, und dass die Verjährung gegen den Versicherten später endet; endet sie früher, gilt das
    frühere Datum. -/
theorem frage_zehn_jahre_samstag :
    verjaehrungEnde (tagNr 2050 1 1) ⟨2028, 3, 6⟩ = .am (tagNr 2038 3 8) := by
  decide +kernel

end AustrianLawLean.Fragen.Kfzversicherung
