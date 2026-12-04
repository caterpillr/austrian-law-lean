import AustrianLawLean.NAG.Titel
import AustrianLawLean.NAG.Voraussetzungen
import AustrianLawLean.NAG.RWRKarte
import AustrianLawLean.NAG.DauerFamilie
import AustrianLawLean.AuslBG.Punkte

/-!
# Fragen: Aufenthalt und Rot-Weiß-Rot – Karte

Beispielfragen an die Module von AP 36. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Aufenthalt

/-! ## Arbeiten in Österreich als Drittstaatsangehörige -/

open AuslBG.Punkte in
/-- **Frage:** Ich bin 33, Elektrikerin mit Lehrabschluss und vier Jahren Berufserfahrung im Ausland, spreche
    Deutsch auf B1 und Englisch auf A2. Mein Beruf steht auf der Mangelberufsliste. Reichen meine Punkte
    für die Zulassung als Fachkraft?
    **Antwort:** Ja, nach Anlage B zum AuslBG sind es 68 Punkte (30 für die Berufsausbildung, 8 für acht
    Halbjahre Erfahrung, 20 für die Sprachen, 10 fürs Alter), gefordert sind 55 (§ 12a AuslBG). Dazu
    brauchen Sie das Mindestentgelt zuzüglich Überzahlung und die übrigen Voraussetzungen. -/
theorem frage_fachkraft_punkte :
    punkteB { berufsausbildung := true, erfahrung := { ausland := 8 },
              sprachen := { deutsch := .b1, englisch := .a2 }, alter := 33 } = 68 ∧
    mindestpunkteB ≤ 68 := by
  decide

open AuslBG.Punkte in
/-- **Frage:** Ich soll als sonstige Schlüsselkraft 3 400 Euro brutto im Monat verdienen, dazu 13. und 14.
    Gehalt. Reicht das 2026 für die Zulassung?
    **Antwort:** Nein, das Bruttoentgelt muss mindestens die Hälfte der monatlichen Höchstbeitragsgrundlage
    betragen, 2026 sind das 3 465 Euro (§ 12b Z 1 AuslBG); die Sonderzahlungen kommen zu diesem
    Betrag dazu und zählen nach dem Modell nicht mit. Mit 3 465 Euro wäre das Entgelt genug. -/
theorem frage_mindestentgelt_schluesselkraft :
    entgeltSchluesselkraftOk hoechstbeitragsgrundlageMonat2026 340000 = false ∧
    entgeltSchluesselkraftOk hoechstbeitragsgrundlageMonat2026 346500 = true := by
  decide

/-! ## Verlängerung und Daueraufenthalt -/

open NAG.Titel in
/-- **Frage:** Mein Aufenthaltstitel ist vor einer Woche abgelaufen. Ich lag im Spital und konnte keinen
    Antrag stellen; jetzt stelle ich ihn, eine Woche nach meiner Entlassung. Gilt das noch als
    Verlängerungsantrag?
    **Antwort:** Ja, wenn Sie das unvorhergesehene oder unabwendbare Ereignis glaubhaft machen (kein oder nur
    ein minderer Grad des Versehens) und den Antrag binnen zwei Wochen nach Wegfall des Hindernisses stellen
    (§ 24 Abs 2 NAG). Ohne Hindernis wäre es ein Erstantrag. -/
theorem frage_verlaengerung_nach_ablauf :
    antragsart .nachAblauf true true = .verlaengerung ∧
    antragsart .nachAblauf false true = .erstantrag := by
  decide

open NAG.DauerFamilie in
/-- **Frage:** Ich lebe seit fünf Jahren in Österreich, war aber bei Besuchen und einer Reise zusammen elf
    Monate im Ausland, nie länger als fünf Monate am Stück. Ist die Frist für „Daueraufenthalt – EU“
    unterbrochen?
    **Antwort:** Ja, die Fünfjahresfrist wird durchbrochen, wenn man innerhalb dieser Frist insgesamt länger
    als zehn Monate oder durchgehend mehr als sechs Monate außerhalb des Bundesgebietes war (§ 45 Abs 4 NAG);
    zehn Monate insgesamt wären noch erlaubt. Zeiten beruflicher Tätigkeit im Ausland zählen nicht mit
    (§ 45 Abs 7). -/
theorem frage_daueraufenthalt_auslandszeit :
    durchbrochen { gesamtMonate := 11, laengsteMonate := 5 } = true ∧
    durchbrochen { gesamtMonate := 10, laengsteMonate := 5 } = false := by
  decide

/-! ## Familie holen -/

open NAG.Voraussetzungen in
/-- **Frage:** Wir sind zu dritt (Ehepaar mit einem Kind). Mein Mann hat eine „Rot-Weiß-Rot – Karte“ und
    verdient netto 2 400 Euro, wir zahlen 600 Euro Miete und Kredit. Reicht das 2026 für den Nachweis der
    Unterhaltsmittel beim Nachzug?
    **Antwort:** Nein, der Richtsatz nach § 293 ASVG ist 2026 für ein Ehepaar mit einem Kind 2 266 Euro
    (2 064,12 Euro plus 201,88 Euro); nach Abzug der regelmäßigen Aufwendungen bleiben 1 800 Euro (§ 11
    Abs 5 NAG). Erst bei 2 866 Euro Einkünften (netto, vor Abzug der 600 Euro) reicht es. -/
theorem frage_nachzug_unterhalt :
    richtsatz { mitEhegatte := true, kinder := 1 } = 226600 ∧
    unterhaltGesichert 226600 240000 60000 0 = false ∧
    unterhaltGesichert 226600 286600 60000 0 = true ∧
    unterhaltGesichert 226600 286599 60000 0 = false := by
  decide

end AustrianLawLean.Fragen.Aufenthalt
