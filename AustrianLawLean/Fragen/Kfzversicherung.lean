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
/-- **Frage:** Ein betrunkener Autofahrer hat mein Auto beschädigt und mich verletzt. Seine Versicherung sagt, sie sei ihm gegenüber
    leistungsfrei. Muss ich selbst zahlen oder jahrelang auf den Fahrer warten?
    **Antwort:** Nein, im Modell: Dass die Versicherung gegenüber ihrem Kunden leistungsfrei ist, ändert nichts an Ihrer Forderung. Sie
    können den Schaden bei bestehender Versicherung direkt beim Versicherer einklagen, bis zur Versicherungssumme (§ 24 Abs 1,
    § 26 KHVG). Hier: 183 000 Euro Schaden ergeben 183 000 Euro Anspruch, mit und ohne Leistungsfreiheit. -/
theorem frage_betrunkener_lenker :
    anspruch true true 18300000 779000000 = .versichererHaftetBis 18300000 ∧
    anspruch false true 18300000 779000000 = .versichererHaftetBis 18300000 := by
  decide

open KHVG.Obliegenheit in
/-- **Frage:** Ich habe meinem Bruder mein Auto geliehen, er hatte 1,1 Promille und verursachte einen
    Unfall. Die Versicherung zahlt 50 000 Euro an das Opfer. Kann sie das alles von uns zurückholen?
    **Antwort:** Nein, im Modell: Wenn die Alkoholfahrt in einer rechtskräftigen Entscheidung festgestellt
    wurde und die Versicherung wegen der Verletzung der Pflichten aus dem Vertrag leistungsfrei ist, kann sie höchstens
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
    **Antwort:** Im Modell: Für einen Pkw beträgt die gesetzliche Pauschalversicherungssumme 7 790 000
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
    3 900 000 Euro (§ 9 Abs 3 Z 2 KHVG: „je weitere angefangene fünf Plätze“). Platz 21 bis 24 ändern nichts. Gezählt sind die
    Plätze ohne den Lenkerplatz. -/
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
    **Antwort:** Nach der Auslegung im Modell nein. Das Gesetz sagt „jedenfalls … voll zu decken“; die 6 450 000 Euro sind danach der
    Teil, der innerhalb der Pauschalsumme für Personenschäden mindestens zur Verfügung stehen muss (§ 9 Abs 4 Z 1 lit d KHVG), nicht
    eine Obergrenze. Gedeckt sind Personen- und Sachschäden zusammen bis 7 790 000 Euro (§ 9 Abs 2, 3 Z 4 KHVG). Der Wortlaut sagt das
    nicht ausdrücklich, und eine Entscheidung dazu wurde nicht gefunden. Angenommen ist ein gewöhnlicher Pkw ohne Gefahrgut und ohne
    höhere vereinbarte Summe, und die Summe steht für diesen Fall allein zur Verfügung. -/
theorem frage_personenschaden_ueber_teil :
    personenTeil { art := .sonstiges } < 700000000 ∧
    gedeckt { art := .sonstiges } 700000000 0 0 = 700000000 :=
  ⟨by decide, gedeckt_ohne_teilgrenzen _ _ _ (by decide)⟩

/-! ## Kündigung -/

open KHVG.Laufzeit in
/-- **Frage:** Meine Versicherung hat die Prämie erhöht, mitgeteilt am 10. Jänner 2027. Kann ich am
    10. Februar noch kündigen, und am 11. Februar?
    **Antwort:** Am 10. Februar (einem Mittwoch) ja, im Modell: Sie können binnen eines Monats ab der Mitteilung kündigen
    (§ 14a Abs 1 KHVG; vorausgesetzt ist, dass nicht der Sonderfall des § 17 Abs 2 KHVG gilt). Am 11. Februar ist die Monatsfrist vorbei,
    dann bleibt nur die Kündigung zum Ende des Vertragsjahres, spätestens einen Monat vorher (§ 14 Abs 2 KHVG). Läuft der Vertrag am
    1. April 2027 aus, liest das Modell den 28. Februar als letzten Tag. Das ist ein Sonntag. Die Kündigung muss dem Versicherer zugehen:
    Schicken Sie sie also so früh, dass sie spätestens am Freitag, dem 26. Februar, dort ist. -/
theorem frage_kuendigung_praemienerhoehung :
    kuendigungBeiErhoehung ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ = .ja ∧
    kuendigungBeiErhoehung ⟨2027, 1, 10⟩ ⟨2027, 2, 11⟩ = .nein := by
  decide +kernel

open KHVG.Laufzeit in
open KHVG.LaufzeitAllaussagen in
/-- **Frage:** Mein Kfz-Haftpflichtvertrag hat am 15. März 2026 begonnen. Ist meine schriftliche Kündigung zum Vertragsende noch
    rechtzeitig, wenn sie am 28. Februar 2027 beim Versicherer ankommt?
    **Antwort:** Offen, weil das ein Sonntag ist. Der Vertrag endet am 1. April 2027 um 0 Uhr (§ 14 Abs 1 Z 2 KHVG). Die Kündigung muss
    spätestens einen Monat vorher zugehen; weil diese Frist vom Vertragsende zurückgerechnet wird, kann sie schon am Werktag davor
    enden, und das sagt weder das Gesetz noch eine gefundene Entscheidung zur Kfz-Versicherung. Samstag, der 27. Februar, ist im Modell
    sicher. Die Kündigung muss dem Versicherer zugehen: Schicken Sie sie also so früh, dass sie spätestens am Freitag, dem 26. Februar,
    dort ist. Beginnt ein Vertrag an einem Monatsersten, etwa am 1. März 2026, ist der letzte Tag schon der 31. Jänner 2027 (auch ein
    Sonntag). Vorausgesetzt ist, dass keine kürzere Laufzeit als ein Jahr vereinbart ist. -/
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
/-- **Frage:** Ich habe den Vertrag vom 15. März 2026 am 1. März 2027 schriftlich gekündigt. War das rechtzeitig?
    **Antwort:** Offen. Nach der strengeren Auslegung im Modell nein: Die Monatsfrist ab der Kündigung endet erst am 1. April, also nicht
    vor dem Vertragsende. Nach der milderen Auslegung ja. Die beiden unterscheiden sich bei jedem Vertrag in genau einem Tag, dem
    Monatsersten im Vormonat vor dem Vertragsende; der 2. März 2027 ist nach beiden zu spät. Eine Entscheidung zu dieser Frage wurde nicht
    gefunden. Wer früher kündigt, vermeidet den Streit. -/
theorem frage_kuendigung_erster_im_vormonat :
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = false ∧
    kuendigungRechtzeitigMilde ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = true ∧
    kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true = false ∧
    kuendigungRechtzeitigMilde ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true = false := by
  decide

open KHVG.Laufzeit in
open KHVG.LaufzeitAllaussagen in
/-- **Frage:** Die Versicherung hat mir am 31. Jänner 2027 eine höhere Prämie mitgeteilt. Habe ich nach der Mitteilung immer mindestens
    vier Wochen Zeit zu kündigen?
    **Antwort:** Ja, im Modell: Die Monatsfrist (§ 14a Abs 1 KHVG) ist nach jeder Mitteilung mindestens 28 und höchstens 31 Tage lang, und
    endet sie an einem freien Tag, verlängert sie sich. Nach einer Mitteilung am 31. Jänner endet sie rechnerisch am 28. Februar 2027,
    einem Sonntag; es genügt dann noch Montag, der 1. März. Nach einer Mitteilung am 16. Jänner endet sie am 16. Februar. Die Kündigung
    muss in dieser Zeit beim Versicherer ankommen. Vorausgesetzt ist, dass die Mitteilung die neue Prämie und den Grund der Erhöhung
    enthält und bei Ihnen angekommen ist. -/
theorem frage_praemienerhoehung_vier_wochen :
    kuendigungBeiErhoehung ⟨2027, 1, 31⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 31⟩ 29) = .ja ∧
    kuendigungBeiErhoehung ⟨2027, 1, 31⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 31⟩ 30) = .nein ∧
    kuendigungBeiErhoehung ⟨2027, 1, 16⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 16⟩ 31) = .ja ∧
    kuendigungBeiErhoehung ⟨2027, 1, 16⟩ (Grundlagen.Datum.plusTage ⟨2027, 1, 16⟩ 32) = .nein := by
  decide +kernel

open KHVG.Laufzeit in
open KHVG.LaufzeitAllaussagen in
/-- **Frage:** Mein Vertrag hat am 29. Februar 2024 begonnen. Darf die Versicherung die Prämie nach einer Anpassungsklausel schon am
    28. Februar 2025 erhöhen?
    **Antwort:** Im Modell ja: Ein Jahr nach dem 29. Februar 2024 ist dort der 28. Februar 2025 (365 Tage später). Ob das Jahr erst mit
    dem 28. Februar endet und die Erhöhung damit erst ab 1. März zulässig ist, sagt das Gesetz nicht ausdrücklich. Am 27. Februar 2025
    wäre sie jedenfalls zu früh (§ 14b Abs 2 KHVG). -/
theorem frage_anpassung_schaltjahr :
    anpassungZulaessig ⟨2024, 2, 29⟩ none ⟨2025, 2, 28⟩ = true ∧
    anpassungZulaessig ⟨2024, 2, 29⟩ none ⟨2025, 2, 27⟩ = false := by
  decide

open KHVG.Direktanspruch AVG.Fristen in
/-- **Frage:** Ich habe am 30. Jänner 2027 erfahren, bei welcher Versicherung der Unfallgegner ist. Reicht meine schriftliche
    Anzeige noch am Montag, dem 1. März 2027?
    **Antwort:** Ja, im Modell: Die vier Wochen (§ 29 Abs 1 KHVG) enden am Samstag, dem 27. Februar, und laufen dann bis zum nächsten
    Werktag. Die Anzeige muss an diesem Tag bei der Versicherung ankommen; schicken Sie sie besser früher. Am 2. März ist es zu spät.
    Vorausgesetzt ist, dass Sie es nicht früher hätten erfahren müssen. Wer zu spät anzeigt, verliert den Anspruch nicht, aber die
    Versicherung haftet dann nur so weit, wie sie bei rechtzeitiger Anzeige hätte zahlen müssen (§ 29 Abs 3 KHVG). Dass sich die Frist
    am Wochenende verlängert, folgt aus der allgemeinen Fristenregel; eine Entscheidung zur Kfz-Versicherung gibt es dazu nicht. -/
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
