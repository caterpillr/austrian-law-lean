import AustrianLawLean.ZaDiG.NichtAutorisiert
import AustrianLawLean.StGB.Delikte

/-!
# Fall 4.11: Der Link in der SMS und die 4 800 Euro

## Sachverhalt

Lena, Angestellte, nutzt ihr Girokonto privat. Am Freitagabend kommt eine SMS „Ihr Konto wird
gesperrt, bitte bestätigen Sie hier“. Sie tippt auf den Link, landet auf einer täuschend echten
Seite ihrer Bank und gibt Verfügernummer und PIN ein; die Freigabe, die ihre Banking-App danach
anzeigt (zweites Element: ihr Smartphone), bestätigt sie ebenfalls. Der Unbekannte überweist noch am
Abend 4 800 Euro auf ein ausländisches Konto. Lena bemerkt es am Samstagfrüh und ruft die
Sperrhotline der Bank an; trotzdem geht am Samstag noch eine zweite Abbuchung durch, weil die Bank
die Sperre nicht sofort eingerichtet hat. Die Bank (Geschäftstag 10 ist der Montag, an dem sie von der
Sache erfährt) verlangt den Schaden von Lena zurück und beruft sich auf grobe Fahrlässigkeit, weil
sie ihre Daten preisgegeben habe. Muss die Bank erstatten? Haftet Lena? Wie viel? Und was ändert
sich, wenn die Bank nur ein Element verlangt hätte, wenn Lena nur leicht fahrlässig war, wenn die Bank
keine unterstützenden Beweismittel hat oder wenn Lena erst 14 Monate später reklamiert?

## Was der Fall zeigt

Er verbindet die Bausteine des ZaDiG 2018 mit Schadenersatz- und Strafrecht (`ZaDiG/NichtAutorisiert`,
`ABGB/Schadenersatz`, `StGB/Delikte`).
* **Erst erstatten, dann streiten:** Weil Lena den Vorgang nicht autorisiert hat (Zustimmung fehlt,
  § 58), muss die Bank bis zum Ende des folgenden Geschäftstags erstatten (Geschäftstag 11), gleich ob
  sie Lena grobe Fahrlässigkeit vorwirft (`lena_erstattung`). Nur bei berechtigtem Betrugsverdacht
  gegen Lena entfiele das (§ 67 Abs 2).
* **Grobe Fahrlässigkeit ist die entscheidende Frage, und sie ist Parameter:** Nimmt man sie an (und
  hat die Bank unterstützende Beweismittel), kann die Bank den gesamten Schaden verlangen, die
  Schadensteilung nach § 68 Abs 4 ist aber möglich (`lena_grob`). Bei leichter Fahrlässigkeit höchstens
  50 Euro (`lena_leicht`). Das RIS enthält zu § 68 ZaDiG 2018 keinen Rechtssatz, der das Preisgeben von
  Zugangsdaten auf einer gefälschten Seite einordnet; die Antwort hängt daher an der Einzelfallbeurteilung.
  Auch die Entscheidungen zu ähnlichen Phishing-Fällen (OGH 8 Ob 115/25g: Weitergabe eines QR-Codes,
  Vorinstanzen nahmen grobes Verschulden an, der OGH unterbrach bis zum EuGH-Urteil C-70/25; OGH
  7 Ob 95/24g: Kläger ging selbst von autorisierten Zahlungen aus) geben keinen Maßstab; siehe
  das Modul ZaDiG/NichtAutorisiert, Abschnitt Rechtsprechung. Der EuGH hat in C-70/25 entschieden, dass die Erstattung
  nicht mit dem Vorwurf grober Fahrlässigkeit verweigert werden darf, wie hier (`lena_erstattung`).
* **Die Bank trägt die Beweislast:** Der Nachweis, dass das Zahlungsinstrument benutzt wurde, genügt
  für den Vorwurf grober Fahrlässigkeit nicht; fehlen unterstützende Beweismittel, bleibt es bei
  `.nachweisFehlt` (`lena_ohne_beweismittel`).
* **Drei Wege zu null:** Die Bank verlangte nur ein Element (keine starke Kundenauthentifizierung,
  § 68 Abs 5), die zweite Abbuchung kam nach der Anzeige (§ 68 Abs 6 Satz 1, `lena_nach_anzeige`).
* **Frist:** Die Rüge ist 13 Monate nach der Belastung möglich, im 14. Monat nicht mehr, wenn die Bank
  die Angaben mitgeteilt hat (`lena_ruege`).
* **Der Täter:** Ob und wie er bestraft wird, hängt vom Tatbestand ab; als Betrug (§ 146 StGB)
  wären es bis zu sechs Monate, weil 4 800 Euro nicht über 5 000 Euro liegen; werden die ausgespähten Daten
  eines unbaren Zahlungsmittels verwendet, trägt aber § 147 Abs 1 Z 1 StGB (bis zu drei Jahre) unabhängig
  vom Betrag (`taeter_strafrahmen`); der betrügerische Datenverarbeitungsmissbrauch (§ 148a Abs 3 StGB)
  reicht ebenfalls bis zu drei Jahre.

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
ZaDiG 2018 §§ 4 (`NOR40201147`), 55 (`NOR40201198`), 58 (`NOR40201201`), 63 (`NOR40201206`), 64
(`NOR40201207`), 65 (`NOR40201208`), 66 (`NOR40201209`), 67 (`NOR40201210`), 68 (`NOR40201211`);
StGB § 146 (`NOR12029690`), § 147 (`NOR40239799`); ABGB § 1304 (Teilung, `ABGB/Schadenersatz`).

## Nicht modelliert

* Ob Lenas Verhalten grob fahrlässig war (hier als Fallvarianten durchgespielt), die Höhe der
  Schadensteilung nach § 68 Abs 4 (das Beispiel nimmt halbe-halbe an, nur zur Veranschaulichung) und
  das Mitverschulden der Bank nach § 1304 ABGB.
* Die strafrechtliche Einordnung des Täters (Betrug nach § 146 StGB oder betrügerischer
  Datenverarbeitungsmissbrauch nach § 148a StGB; hier nur der Strafrahmen des § 146 als Annahme, mit und ohne § 147 Abs 1 Z 1), die
  Rückholung des Geldes beim Empfänger und die Pflichten der Empfängerbank.
* Dass die Zusendung der SMS und die Preisgabe der Daten das Zahlungsinstrument im Sinn des § 4 Z 14
  ZaDiG betrifft (hier angenommen: missbräuchliche Verwendung nach § 68 Abs 1) und die Unabhängigkeit
  der Authentifizierungselemente.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 4.11: Der Link in der SMS und die 4 800 Euro (ZaDiG 2018 §§ 58, 63 bis 68, StGB § 146) | `lena_erstattung`, `lena_grob`, `lena_leicht`, `lena_nach_anzeige`

namespace AustrianLawLean.Faelle.Phishing

open ZaDiG.NichtAutorisiert StGB

/-- Der Vorgang bei Lena: 4 800 Euro (480 000 Cent), nicht zugestimmt, Bank verlangt starke
    Kundenauthentifizierung, Lena hat grob fahrlässig gehandelt (Annahme, Parameter) und die Bank hat
    unterstützende Beweismittel. -/
def lena : ZaDiG.NichtAutorisiert.Sachverhalt :=
  { schadenCent := 480000, verletzung63 := .grob, nachweis := { unterstuetzendeBeweismittel := true } }

/-- Teil 1: PIN und App-Freigabe (Wissen und Besitz) sind eine starke Kundenauthentifizierung. Weil
    Lena nicht zugestimmt hat, ist der Vorgang nicht autorisiert, und die Bank muss bis zum Ende des
    Geschäftstags 11 erstatten, bei Geschäftstag 10 als Tag der Kenntnis. Der Verdacht der groben
    Fahrlässigkeit ändert das nicht. -/
theorem lena_erstattung :
    starkeKundenauthentifizierung true true false = true ∧
    autorisiert lena = false ∧
    erstattungFuer lena false 10 = .erstattenBis 11 ∧
    erstattungFuer { lena with verletzung63 := .leicht } false 10 = .erstattenBis 11 := by
  decide

/-- Teil 2: Bei grober Fahrlässigkeit mit unterstützenden Beweismitteln haftet Lena für den gesamten
    Schaden, eine Schadensteilung nach den Umständen ist möglich (§ 68 Abs 3 und 4). Teilen sich Bank
    und Lena den Schaden etwa je zur Hälfte (Annahme, reines Beispiel), kann die Bank 2 400 Euro
    verlangen (der Teilungsmaßstab kommt aus `ABGB/Schadenersatz`). -/
theorem lena_grob :
    haftung lena = .mitTeilung ∧
    (haftung lena).obergrenze lena.schadenCent = 480000 ∧
    ABGB.Schadenersatz.ersatz lena.schadenCent (some (1, 2)) = 240000 := by
  decide

/-- Teil 3: War Lena nur leicht fahrlässig, kann die Bank höchstens 50 Euro verlangen (§ 68 Abs 1);
    war ihr Missbrauch unbemerkbar (etwa bei einer Täuschung, die sie nicht bemerken konnte), nichts.
    Seit AP 177 ist die Wertung, ob die Vorgänge auf einem missbräuchlich verwendeten Zahlungsinstrument
    beruhen (`instrumentMissbraucht`), eine `Wertung` mit Voreinstellung `offen`: Hier ist sie mit `.ja`
    angenommen (Annahme, die Zahlung beruht auf den abgegriffenen Zugangsdaten); ohne diese Annahme ist die
    Haftung bei leichter Fahrlässigkeit `.selbstbehaltOffen`. -/
theorem lena_leicht :
    haftung { lena with verletzung63 := .leicht, instrumentMissbraucht := .ja } = .bis 5000 ∧
    haftung { lena with verletzung63 := .leicht } = .selbstbehaltOffen ∧
    haftung { lena with verletzung63 := .leicht, nichtBemerkbar := true } = .keine ∧
    haftung { lena with verletzung63 := .keines } = .keine := by
  decide

/-- Teil 4: Hat die Bank keine unterstützenden Beweismittel (nur den Nachweis der Nutzung), ist die
    grobe Fahrlässigkeit nicht nachgewiesen (§ 66 Abs 3). Fehlt schon der Nachweis der
    Authentifizierung (§ 66 Abs 1 Z 1), gilt dasselbe. -/
theorem lena_ohne_beweismittel :
    haftung { lena with nachweis := {} } = .nachweisFehlt ∧
    haftung { lena with nachweis := { authentifiziert := false, unterstuetzendeBeweismittel := true } }
      = .nachweisFehlt := by
  decide

/-- Teil 5: Hätte die Bank nur ein Element verlangt (etwa Kartendaten ohne Freigabe), haftet Lena
    nicht (§ 68 Abs 5); ebenso nicht für die zweite Abbuchung nach ihrer Anzeige (§ 68 Abs 6). Nur
    betrügerische Absicht würde das ändern. Die Zustimmung zur ersten Abbuchung hätte sie
    selbst autorisiert: dann gilt § 68 nicht. -/
theorem lena_nach_anzeige :
    starkeKundenauthentifizierung true false false = false ∧
    haftung { lena with starkeKundenauthentifizierungVerlangt := false } = .keine ∧
    haftung { lena with nachAnzeige := true } = .keine ∧
    haftung { lena with pdlPflichtNach64Verletzt := true } = .keine ∧
    haftung { lena with nachAnzeige := true, betruegerischeAbsicht := true } = .gesamterSchaden ∧
    haftung { lena with zustimmung := true } = .autorisiert := by
  decide

/-- Teil 6: Hat die Bank die Angaben mitgeteilt und wurde am 4. Jänner 2027 abgebucht, kann Lena die Berichtigung bis
    4. Februar 2028 verlangen, am 5. Februar nicht mehr. Sie ist Verbraucherin, also bleibt es
    bei der gesetzlichen Frist, auch wenn die AGB eine kürzere nennen. -/
theorem lena_ruege :
    ruegefristMonate true (some 6) = 13 ∧
    ruegeVersaeumt true (ruegefristMonate true (some 6)) ⟨2027, 1, 4⟩ ⟨2028, 2, 4⟩ = .nein ∧
    ruegeVersaeumt true (ruegefristMonate true (some 6)) ⟨2027, 1, 4⟩ ⟨2028, 2, 5⟩ = .ja := by
  decide +kernel

/-- Teil 7: Für den Täter nur als Annahme: Bei Betrug (§ 146 StGB) mit 4 800 Euro Schaden bis zu
    sechs Monate; ab 5 000,01 Euro bis zu drei Jahre (§ 147); mit ausgespähten Daten eines unbaren
    Zahlungsmittels (§ 147 Abs 1 Z 1, zweites Argument `true`) schon bei 4 800 Euro bis zu drei Jahre. -/
theorem taeter_strafrahmen :
    Delikte.strafrahmenBetrug 480000 false = .freiheitsstrafeMonate 0 6 ∧
    Delikte.strafrahmenBetrug 480000 true = .freiheitsstrafeMonate 0 36 ∧
    Delikte.strafrahmenBetrug 500001 false = .freiheitsstrafeMonate 0 36 := by
  decide

end AustrianLawLean.Faelle.Phishing
