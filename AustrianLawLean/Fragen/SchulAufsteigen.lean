import AustrianLawLean.SchUG.AufsteigenSonderfaelle
import AustrianLawLean.SchUG.Wiederholen
import AustrianLawLean.SchUG.Schuldauer
import AustrianLawLean.SchUG.Schulwechsel

/-!
# Fragen: Aufsteigen, Wiederholen, Schulwechsel

Beispielfragen zum Schulunterrichtsgesetz: Fünfer in der Volksschule, Auslandssemester, Praktikum, Überspringen, freiwillig wiederholen, Höchstdauer, Wechsel der Schule.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchulAufsteigen

open AustrianLawLean.SchUG
open AustrianLawLean.SchUG.Aufsteigen (pg)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-- **Frage:** Ihr Sohn hat am Ende der ersten Klasse Volksschule in Österreich zwei Fünfer. Kommt er trotzdem in die zweite Klasse? **Antwort:** Ja, nach der ersten Klasse steigt jedes Kind auf. Nach der zweiten schadet ein Fünfer auch nicht, ab zwei entscheidet die Schulkonferenz. Für Kinder aus Deutschförderklassen und Deutschförderkursen gelten eigene Regeln. -/
theorem frage_volksschule_fuenfer :
    AufsteigenSonderfaelle.volksschulanfang .erste false 2 .nein .nein = some .ja ∧ AufsteigenSonderfaelle.volksschulanfang .zweite false 1 .nein .nein = some .ja ∧
    AufsteigenSonderfaelle.volksschulanfang .zweite false 2 .ja .ja = some .ja ∧ AufsteigenSonderfaelle.volksschulanfang .zweite false 2 .nein .ja = some .nein ∧
    AufsteigenSonderfaelle.volksschulanfang .erste true 2 .ja .ja = none := by
  decide

/-- **Frage:** Ihre Tochter geht von 1. September 2026 bis 31. Jänner 2027 in Irland in die Schule. Zählt das in Österreich für das Aufsteigen? **Antwort:** Ja, wie ein erfolgreicher Schulbesuch in Österreich. Der Unterricht muss in einer Fremdsprache sein, mindestens fünf Monate und höchstens ein Jahr dauern, und sie muss den Schulbesuch nachweisen. Kommt sie einen Tag früher zurück, reicht es nicht. -/
theorem frage_auslandssemester :
    AufsteigenSonderfaelle.auslandZaehlt true true ⟨2026, 9, 1⟩ ⟨2027, 1, 31⟩ = true ∧ AufsteigenSonderfaelle.auslandZaehlt true true ⟨2026, 9, 1⟩ ⟨2027, 1, 30⟩ = false ∧
    AufsteigenSonderfaelle.auslandZaehlt true true ⟨2026, 9, 1⟩ ⟨2027, 9, 1⟩ = false ∧ AufsteigenSonderfaelle.auslandZaehlt false true ⟨2026, 9, 1⟩ ⟨2027, 1, 31⟩ = false ∧
    AufsteigenSonderfaelle.auslandZaehlt true false ⟨2026, 9, 1⟩ ⟨2027, 1, 31⟩ = false := by
  decide +kernel

/-- **Frage:** Ihr Sohn besucht eine Hotelfachschule und hat trotz vieler Bewerbungen keine Stelle für das Pflichtpraktikum gefunden. Kann er in Österreich trotzdem aufsteigen? **Antwort:** Ja, wenn er glaubhaft macht, dass es keine Stelle gab. Das fehlende Praktikum hindert ihn dann nicht. Hat er sich nicht bemüht, steigt er nicht auf. An einer Höheren Lehranstalt für Pflege und Sozialbetreuung endet ohne Praktikum der Schulbesuch. -/
theorem frage_praktikum_keine_stelle :
    AufsteigenSonderfaelle.praktikum false false true = .keine ∧ AufsteigenSonderfaelle.praktikum false false false = .keinAufstieg ∧
    AufsteigenSonderfaelle.praktikum true false true = .schulbesuchEndet := by
  decide

/-- **Frage:** Ihre Tochter ist in der semestrierten Oberstufe und hat in zwei Semesterzeugnissen je einen Fünfer. Darf sie in Österreich aufsteigen? **Antwort:** Ja, wenn die Klassenkonferenz zustimmt. Beide Fächer müssen später noch einmal vorkommen und im Vorjahr positiv gewesen sein. Ob es ein zweites Mal geht, ist offen. Mit einem einzigen Fünfer braucht sie die Zustimmung nicht, mit drei geht es nicht. Hat die Schule die Sonderregel nach § 36a SchUG festgelegt, ist keine Zustimmung nötig, aber in jedem Fach ist nur ein Fünfer erlaubt. -/
theorem frage_semestriert_zwei_offen :
    AufsteigenSonderfaelle.semestriert [⟨true, false, true, false⟩, ⟨false, true, true, false⟩] .ja false = .ja ∧
    AufsteigenSonderfaelle.semestriert [⟨true, false, true, false⟩, ⟨false, true, true, false⟩] .nein false = .nein ∧
    AufsteigenSonderfaelle.semestriert [⟨true, false, true, false⟩, ⟨false, true, true, false⟩] .ja true = .offen ∧
    AufsteigenSonderfaelle.semestriert [⟨true, false, false, false⟩, ⟨false, true, true, false⟩] .ja false = .nein ∧
    AufsteigenSonderfaelle.semestriert [⟨true, false, true, true⟩, ⟨false, true, true, false⟩] .ja false = .nein ∧
    AufsteigenSonderfaelle.semestriert [⟨true, false, true, false⟩] .nein false = .ja ∧
    AufsteigenSonderfaelle.semestriert [⟨true, true, true, false⟩, ⟨false, true, true, false⟩] .ja false = .nein ∧
    AufsteigenSonderfaelle.semestriertMitFestlegung [(1, 0), (1, 0)] = .ja ∧ AufsteigenSonderfaelle.semestriertMitFestlegung [(2, 0)] = .nein := by
  decide

/-- **Frage:** Ihr Sohn hat in der Volksschule eine Klasse übersprungen. Darf er in Österreich in der Unterstufe noch einmal überspringen? **Antwort:** Ja, einmal in der Volksschule, einmal danach bis zur 8. Schulstufe und einmal in der Oberstufe. Er muss dafür reif sein, und es darf ihn nicht überfordern. Ein zweites Mal in der Volksschule geht es nicht. -/
theorem frage_noch_einmal_ueberspringen :
    ({ Wiederholen.beispielSprung with uebersprungeneStufe := 6, schonUebersprungen := [2] }).erlaubt = .ja ∧
    ({ Wiederholen.beispielSprung with uebersprungeneStufe := 10, schonUebersprungen := [2, 6] }).erlaubt = .ja ∧
    ({ Wiederholen.beispielSprung with uebersprungeneStufe := 6, schonUebersprungen := [2], reif := .nein }).erlaubt = .nein ∧
    ({ Wiederholen.beispielSprung with uebersprungeneStufe := 6, schonUebersprungen := [2], ueberforderungZuBefuerchten := .ja }).erlaubt = .nein ∧
    ({ Wiederholen.beispielSprung with uebersprungeneStufe := 3, schonUebersprungen := [2] }).erlaubt = .nein := by
  decide

/-- **Frage:** Ihre Tochter dürfte aufsteigen, war aber lange krank und will die Klasse lieber wiederholen. Geht das in Österreich? **Antwort:** Ja, einmal in der ganzen Schulzeit, wenn sie damit einen Rückstand aufholt, dem Unterricht folgen kann und in die neue Klasse passt. Die Klassenkonferenz muss es bewilligen. In der letzten Klasse einer Schulart geht es nicht, ausgenommen in der Volksschule und der Sonderschule. In der semestrierten Oberstufe geht es öfter und auch in der letzten Klasse. -/
theorem frage_freiwillig_wiederholen :
    Wiederholen.beispielFreiwillig.bewilligen = .ja ∧ ({ Wiederholen.beispielFreiwillig with schonFreiwilligWiederholt := true }).bewilligen = .nein ∧
    ({ Wiederholen.beispielFreiwillig with rueckstandAufholen := .nein }).bewilligen = .nein ∧ ({ Wiederholen.beispielFreiwillig with einordnungZuErwarten := .nein }).bewilligen = .nein ∧
    ({ Wiederholen.beispielFreiwillig with letzteStufe := true }).bewilligen = .nein ∧
    ({ Wiederholen.beispielFreiwillig with kannUnterrichtFolgen := .nein }).bewilligen = .nein ∧
    ({ Wiederholen.beispielFreiwillig with semestrierteOberstufe := true, schonFreiwilligWiederholt := true, letzteStufe := true }).bewilligen = .ja := by
  decide

/-- **Frage:** Ihr Sohn hat die erste Klasse HTL mit vier Fünfern abgeschlossen. Darf er sie in Österreich wiederholen? **Antwort:** Nur, wenn an seiner Schule alle Bewerber für die erste Klasse einen Platz bekommen (§ 82a SchUG). Fragen Sie deshalb in der Schule nach. Sonst ist sein Schulbesuch dort zu Ende, und keine andere Schule derselben Fachrichtung darf ihn aufnehmen, eine mit anderer Fachrichtung, etwa eine Handelsakademie, schon. Mit drei Fünfern dürfte er die Klasse einmal wiederholen. Ist er noch schulpflichtig, läuft die Schulpflicht weiter. -/
theorem frage_vier_fuenfer_htl :
    Schuldauer.endetNachErsterStufe true true 4 .ja = .nein ∧ Schuldauer.endetNachErsterStufe true true 4 .nein = .ja ∧ Schuldauer.aufnahmeAnderswo ⟨2027, 7, 5⟩ .vierFuenferInDerErsten (.berufsbildend true) = false ∧
    Schuldauer.aufnahmeAnderswo ⟨2027, 7, 5⟩ .vierFuenferInDerErsten (.berufsbildend false) = true ∧
    Schuldauer.endetNachErsterStufe true true 3 .nein = .nein ∧ Schuldauer.ersteStufeNochmals true 1 = true ∧ Schuldauer.ersteStufeNochmals true 2 = false := by
  decide

/-- **Frage:** Ihre Tochter ist seit sechs Jahren in der HTL und hat die vierte Klasse nicht geschafft. Darf sie die Klasse in Österreich wiederholen? **Antwort:** Nein, außer der Schulleiter bewilligt ihr ein weiteres Jahr. Für die fünf Klassen hat sie höchstens sieben Jahre, und mit der Wiederholung wären es acht. Das weitere Jahr gibt es auf Ansuchen, wenn der Grund Krankheit, eine freiwillige Wiederholung oder etwas Gleichwertiges ist. -/
theorem frage_hoechstdauer_htl :
    Schuldauer.hoechstdauer 5 false = some 7 ∧ Schuldauer.hoechstdauerReicht 5 false 6 4 = some false ∧ Schuldauer.hoechstdauerReicht 5 true 6 4 = some true ∧
    Schuldauer.verlaengerungMoeglich 5 true .ja = .ja ∧ Schuldauer.verlaengerungMoeglich 5 true .nein = .nein ∧ Schuldauer.verlaengerungMoeglich 5 false .ja = .nein := by
  decide

/-- **Frage:** Ihre Tochter hat sonderpädagogischen Förderbedarf und hat zehn Schuljahre hinter sich. Darf sie in Österreich noch zwei Jahre in der Pflichtschule bleiben? **Antwort:** Ja, wenn der Schulerhalter zustimmt und die Bildungsdirektion es bewilligt. Ohne Zustimmung lehnt die Bildungsdirektion ab. Gegen den Bescheid können Sie sich wehren; das Gericht kann den Schulbesuch auch ohne Zustimmung bewilligen. Nach dem Verfassungsgerichtshof (G 259/2023) genügt ein bloßer Hinweis auf Platzmangel nicht, der Schulerhalter muss die Gründe im Einzelfall nachweisen. -/
theorem frage_foerderbedarf_zwoelf_jahre :
    [11, 12, 13].map (Schuldauer.pflichtschuleInHoechstdauer · (.foerderbedarf true true)) = [.ja, .ja, .nein] ∧
    Schuldauer.pflichtschuleInHoechstdauer 11 (.foerderbedarf false false) = .offen ∧ Schuldauer.pflichtschuleInHoechstdauer 11 (.foerderbedarf false true) = .ja := by
  decide

/-- **Frage:** Sie haben den Beitrag für die Nachmittagsbetreuung trotz Mahnung seit mehr als drei Monaten nicht bezahlt. Darf Ihr Kind in Österreich an der Schule bleiben? **Antwort:** Ja, wenn die Betreuung erst nach dem Unterricht beginnt; dann endet nur die Betreuung. Wechseln Unterricht und Betreuung einander ab, endet der ganze Schulbesuch an dieser Schule. Die Schulpflicht läuft weiter, das Kind muss dann in eine andere Schule. Ob die drei Monate ab der Fälligkeit oder erst ab der Mahnung zählen, ist offen. -/
theorem frage_betreuungsbeitrag :
    Schuldauer.betreuungEndet ⟨2027, 10, 1⟩ (some ⟨2027, 11, 2⟩) ⟨2028, 2, 3⟩ = .ja ∧ Schuldauer.betreuungEndet ⟨2027, 10, 1⟩ (some ⟨2027, 11, 2⟩) ⟨2028, 1, 10⟩ = .offen ∧
    Schuldauer.bleibtImUnterricht .getrennt .ja = .ja ∧ Schuldauer.bleibtImUnterricht .verschraenkt .ja = .nein := by
  decide +kernel

/-- **Frage:** Ihre Tochter hat in der 4. Klasse Gymnasium nur in Latein einen Fünfer und will in eine HTL. Verhindert der Fünfer das in Österreich? **Antwort:** Nein. Latein, die zweite lebende Fremdsprache und Geometrisches Zeichnen zählen für die achte Schulstufe nicht. Ein Fünfer in Mathematik wäre ein Hindernis. In die 5. Klasse Gymnasium kommt sie mit dem Fünfer in Latein nur, wenn die Klassenkonferenz zustimmt und sie in Latein nicht schon im Vorjahr einen Fünfer hatte. -/
theorem frage_latein_htl :
    (Schulwechsel.Nachweis8.jahreszeugnis false [(.gewoehnlich, pg "Mathematik" .genuegend), (.lateinOderZweiteFremdsprache, pg "Latein" .nichtGenuegend)]).reicht = true ∧
    (Schulwechsel.Nachweis8.jahreszeugnis false [(.gewoehnlich, pg "Mathematik" .genuegend), (.geometrischesZeichnen, pg "Geometrisches Zeichnen" .nichtGenuegend)]).reicht = true ∧
    (Schulwechsel.Nachweis8.jahreszeugnis false [(.gewoehnlich, pg "Mathematik" .nichtGenuegend), (.lateinOderZweiteFremdsprache, pg "Latein" .gut)]).reicht = false ∧
    Aufsteigen.aufsteigen Aufsteigen.ahs [pg "Mathematik" .genuegend, pg "Latein" .nichtGenuegend] true = .berechtigtMitEinemNG ∧
    Aufsteigen.aufsteigen Aufsteigen.ahs [pg "Mathematik" .genuegend, pg "Latein" .nichtGenuegend] false = .nichtBerechtigt ∧
    Aufsteigen.aufsteigen Aufsteigen.ahs [pg "Mathematik" .genuegend, { pg "Latein" .nichtGenuegend with ngImVorjahr := true }] true = .nichtBerechtigt := by
  decide

/-- **Frage:** Ihr Sohn hat im Herbst 2027 eine Handelsakademie begonnen, und es gefällt ihm nicht. Kann er in Österreich noch im selben Schuljahr in die Polytechnische Schule wechseln? **Antwort:** Ja, aber nur bis 31. Dezember, hier also bis Freitag, 31. Dezember 2027. Danach geht es während dieses Schuljahres nicht mehr. -/
theorem frage_wechsel_polytechnische :
    Schulwechsel.polytechnischeNochMoeglich 2027 ⟨2027, 12, 31⟩ = .ja ∧ Schulwechsel.polytechnischeNochMoeglich 2027 ⟨2028, 1, 3⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.SchulAufsteigen
