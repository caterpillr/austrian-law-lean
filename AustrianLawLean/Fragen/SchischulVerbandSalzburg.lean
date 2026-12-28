import AustrianLawLean.SbgSSchG.Verband
import AustrianLawLean.SbgSSchG.Snowboard
import AustrianLawLean.SbgSSchG.Kontrolle
import AustrianLawLean.SbgSSchG.Uebergang

/-!
# Fragen: Salzburger Schi- und Snowboardlehrerverband, Snowboardschule und Kontrollen

Beispielfragen an die Module `SbgSSchG/Verband.lean`, `SbgSSchG/Snowboard.lean`, `SbgSSchG/Kontrolle.lean` und `SbgSSchG/Uebergang.lean`.
Bei den Kontrollorganen heißt ein Nein: nach § 32 Abs 4 nicht; andere Befugnisse bleiben unberührt. Die Antworten gelten im Modell (siehe die Dateiköpfe, besonders die als Lesart markierten Rechnungen) und für die Fassung vom 26. Dezember
2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchischulVerbandSalzburg

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung

open SbgSSchG.Verband in
/-- **Frage:** Sie haben in Salzburg bis März 2026 fünf Wochen an einer Schischule unterrichtet und seither nicht mehr. Sind Sie am
    1. Jänner 2027 noch Pflichtmitglied des Verbandes? **Antwort:** Nein. Ihre Mitgliedschaft endet mit Ablauf des Jahres, in dem Ihre letzte
    Tätigkeit von vier Wochen in einer Wintersaison endete, also am 31. Dezember 2026 (§ 29 Abs 1 SSchG). Sie können auf Antrag freiwillig
    Mitglied werden. -/
theorem frage_sbg_mitgliedschaft_ende :
    lehrkraftNochMitglied ⟨2026, 3, 14⟩ ⟨2027, 1, 1⟩ = some false ∧ lehrkraftNochMitglied ⟨2026, 3, 14⟩ ⟨2026, 12, 31⟩ = some true := by
  decide

open SbgSSchG.Verband in
/-- **Frage:** Sie sitzen um 19 Uhr in der Vollversammlung des Salzburger Schilehrerverbandes, und nur 20 von 900 Pflichtmitgliedern sind
    da. Kann die Versammlung um 19:30 Uhr trotzdem beschließen? **Antwort:** Ja. Nach einer halben Stunde Wartezeit ist sie ohne Rücksicht
    darauf, wie viele da sind, beschlussfähig (§ 30 Abs 4 SSchG). -/
theorem frage_sbg_halbe_stunde :
    versammlungBeschlussfaehig ⟨2026, 11, 2⟩ ⟨false, 0, 900, 20, 20, 0⟩ = some false ∧
    versammlungBeschlussfaehig ⟨2026, 11, 2⟩ ⟨false, 30, 900, 20, 20, 0⟩ = some true := by
  decide

open SbgSSchG.Verband in
/-- **Frage:** Sie gehören in Salzburg zum Snowboardkreis des Verbandes, und eine Frage in der Vollversammlung betrifft nur das
    Snowboardschulwesen. Alle stimmen mit 500 zu 4 dafür, vom Snowboardkreis aber nur einer dafür und zwei dagegen. Ist der Beschluss gefasst?
    **Antwort:** Nein. In solchen Angelegenheiten darf nichts gegen die Mehrheit des Snowboardkreises beschlossen werden (§ 30 Abs 4 SSchG). -/
theorem frage_sbg_snowboard_mehrheit : angenommen true ⟨500, 4, 1, 2⟩ = false := by decide

open SbgSSchG.Snowboard in
/-- **Frage:** Sie haben in Salzburg im März 2024 die Prüfung zum Diplom-Snowboardlehrer abgelegt. Kann Ihre 25-wöchige Praxis schon im
    Februar 2027 als abgeschlossen gelten? **Antwort:** Das ist offen. Die Praxis kann „frühestens drei Kalenderjahre“ nach der Prüfung
    abgeschlossen werden (§ 15a Abs 2 SSchG). Ob dafür 2027 genügt oder erst 2028, sagt der Text nicht. -/
theorem frage_sbg_praxis_abschluss :
    fruehesterAbschluss ⟨2024, 3, 1⟩ ⟨2027, 2, 28⟩ = some offen ∧ fruehesterAbschluss ⟨2024, 3, 1⟩ ⟨2028, 1, 1⟩ = some ja := by
  decide

open SbgSSchG.Snowboard in
/-- **Frage:** Sie sind in Salzburg staatlich geprüfter Schilehrer, aber nicht Diplom-Snowboardlehrer, und hätten Gründe für eine Nachsicht.
    Können Sie eine Snowboardschulbewilligung bekommen? **Antwort:** Das ist offen. Von der staatlichen Schilehrerprüfung darf nicht abgesehen
    werden (§ 7 Abs 6 SSchG), aber ob das auch für das Snowboarddiplom gilt, sagt § 15a Abs 2 nicht. Ohne Nachsichtgründe bekommen Sie die
    Bewilligung nicht. -/
theorem frage_sbg_ohne_snowboarddiplom :
    snowboardErteilung ⟨2026, 12, 1⟩
        { allgemein := SbgSSchG.Schischulbewilligung.beispielAbsehen, diplomSnowboard := false, fortbildung := true,
          fuehrerpruefung := true, unternehmer := true, wochen := 25, alpin := true, dreiSaisonen := true,
          zeitregel := ja, keineSnowboardBewilligung := true } = some offen ∧
    snowboardErteilung ⟨2026, 12, 1⟩ { beispielSnowboard with diplomSnowboard := false } = some nein := by
  decide

open SbgSSchG.Kontrolle in
/-- **Frage:** Ein Salzburger Kontrollorgan erwischt Sie beim unbefugten Unterrichten, es kennt Sie nicht, und Ihre Identität ist nicht
    gleich feststellbar. Darf es Ihre Schier beschlagnahmen, wenn Sie die Sicherheit nicht zahlen und sonst nichts vorliegt?
    **Antwort:** Nein, nach dieser Befugnis nicht. Beschlagnahmen darf es nur, wenn die Verfolgung erheblich erschwert oder unverhältnismäßig
    aufwendig sein könnte (§ 32 Abs 4 Z 4 SSchG). Befugnisse aus anderen Vorschriften bleiben unberührt, und festnehmen darf es Sie, solange
    Sie keine Sicherheit erlegen. -/
theorem frage_sbg_schi_beschlagnahme :
    beschlagnahme ⟨2026, 1, 1⟩ .ohneBewilligung true true beispielUnbekannt false true true 50000 = some nein ∧
    festnahme ⟨2026, 1, 1⟩ true true beispielUnbekannt false false = some ja := by
  decide

open SbgSSchG.Kontrolle in
/-- **Frage:** Sie haben am 3. März 2026 in Salzburg bei einer Kontrolle als Schilehrer eine vorläufige Sicherheit gezahlt, und bis 4. März
    2027 ist kein Verfall ausgesprochen. Ist das Geld wieder frei? **Antwort:** Ja. Wird nicht binnen zwölf Monaten der Verfall ausgesprochen,
    wird die Sicherheit frei (§ 32 Abs 4 Z 4 SSchG). Ab wann die zwölf Monate laufen, sagt das Gesetz nicht; gerechnet ist ab der Zahlung. -/
theorem frage_sbg_schi_sicherheit_frei :
    sicherheitFrei ⟨2026, 3, 3⟩ ⟨2027, 3, 4⟩ false false none = some ja := by decide

open SbgSSchG.Uebergang in
/-- **Frage:** Ihre Salzburger Schischulbewilligung stammt aus der Zeit vor Oktober 1998, und Sie haben den Sammelplatz aus Gründen, für die
    Sie nichts können, nicht bis 1. Dezember 2008 nachgewiesen. Muss die Bewilligung entzogen werden? **Antwort:** Das ist offen. Der Entzug
    unterbleibt nur, wenn außerdem der Fortbestand Ihrer Schischule im öffentlichen Interesse notwendig erscheint (§ 36 Abs 6 SSchG). -/
theorem frage_sbg_schi_altbewilligung :
    entziehungPflicht ⟨2009, 1, 1⟩ true true false ja ja offen = offen ∧ entziehungPflicht ⟨2009, 1, 1⟩ true true false ja ja ja = nein := by
  decide

end AustrianLawLean.Fragen.SchischulVerbandSalzburg
