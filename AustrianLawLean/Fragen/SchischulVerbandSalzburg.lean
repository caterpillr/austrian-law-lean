import AustrianLawLean.SbgSSchG.Verband
import AustrianLawLean.SbgSSchG.Snowboard
import AustrianLawLean.SbgSSchG.Kontrolle
import AustrianLawLean.SbgSSchG.Uebergang

/-!
# Fragen: Salzburger Schi- und Snowboardlehrerverband, Snowboardschule und Kontrollen

Beispielfragen an die Module `SbgSSchG/Verband.lean`, `SbgSSchG/Snowboard.lean`, `SbgSSchG/Kontrolle.lean` und `SbgSSchG/Uebergang.lean`.
Die Antworten gelten im Modell (siehe die Dateiköpfe, besonders die als Lesart markierten Rechnungen) und für die Fassung vom 26. Dezember
2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchischulVerbandSalzburg

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung

open SbgSSchG.Verband in
/-- **Frage:** Eine Lehrkraft hat in Salzburg bis März 2026 fünf Wochen an einer Schischule unterrichtet und seither nicht mehr. Ist sie am
    1. Jänner 2027 noch Pflichtmitglied des Verbandes? **Antwort:** Nein (eine freiwillige Aufnahme auf Antrag nach § 29 Abs 2 bleibt möglich). Die Mitgliedschaft der Lehrkraft endet mit Ablauf des Kalenderjahres, in das das Ende der
    letzten vierwöchigen Tätigkeit in einer Wintersaison fällt (§ 29 Abs 1 SSchG), also mit dem 31. Dezember 2026. -/
theorem frage_sbg_mitgliedschaft_ende :
    lehrkraftNochMitglied ⟨2026, 3, 14⟩ ⟨2027, 1, 1⟩ = some false ∧ lehrkraftNochMitglied ⟨2026, 3, 14⟩ ⟨2026, 12, 31⟩ = some true := by
  decide

open SbgSSchG.Verband in
/-- **Frage:** Zur Vollversammlung des Salzburger Schilehrerverbandes sind um 19 Uhr nur 20 von 900 Pflichtmitgliedern gekommen. Kann sie um 19:30 Uhr trotzdem beschließen?
    **Antwort:** Ja. Nach einer halben Stunde ist sie ohne Rücksicht auf die Anwesenden beschlussfähig (§ 30 Abs 4 SSchG). -/
theorem frage_sbg_halbe_stunde :
    versammlungBeschlussfaehig ⟨2026, 11, 2⟩ ⟨false, 0, 900, 20, 20, 0⟩ = some false ∧
    versammlungBeschlussfaehig ⟨2026, 11, 2⟩ ⟨false, 30, 900, 20, 20, 0⟩ = some true := by
  decide

open SbgSSchG.Verband in
/-- **Frage:** Eine Frage in der Vollversammlung des Salzburger Verbandes betrifft nur das Snowboardschulwesen. Die Vollversammlung stimmt mit 500 zu 4 dafür, aber vom Snowboardkreis stimmt
    nur einer dafür und zwei dagegen. Ist der Beschluss gefasst? **Antwort:** Nein. In solchen Angelegenheiten kann kein Beschluss gegen die
    einfache Mehrheit des Snowboardkreises zustande kommen (§ 30 Abs 4 SSchG). -/
theorem frage_sbg_snowboard_mehrheit : angenommen true ⟨500, 4, 1, 2⟩ = false := by decide

open SbgSSchG.Snowboard in
/-- **Frage:** Nach der Prüfung zum Diplom-Snowboardlehrer im März 2024: Kann die 25-wöchige Praxis für eine Salzburger Snowboardschule
    schon im Februar 2027 als abgeschlossen gelten? **Antwort:** Offen. Sie kann „frühestens drei Kalenderjahre“ nach der Prüfung
    abgeschlossen werden (§ 15a Abs 2 SSchG); ob 2027 dafür genügt oder erst 2028, sagt der Text nicht. -/
theorem frage_sbg_praxis_abschluss :
    fruehesterAbschluss ⟨2024, 3, 1⟩ ⟨2027, 2, 28⟩ = some offen ∧ fruehesterAbschluss ⟨2024, 3, 1⟩ ⟨2028, 1, 1⟩ = some ja := by
  decide

open SbgSSchG.Snowboard in
/-- **Frage:** Jemand ist in Salzburg staatlich geprüfter Schilehrer, aber nicht Diplom-Snowboardlehrer, und die Gründe für eine
    Nachsicht liegen vor. Ist eine Snowboardschulbewilligung möglich? **Antwort:** Offen. Von der staatlichen Schilehrerprüfung kann
    nach § 7 Abs 6 SSchG nicht abgesehen werden; ob das sinngemäß auch für das Snowboarddiplom gilt, sagt § 15a Abs 2 nicht. Ohne
    Nachsichtgründe lautet die Antwort Nein. -/
theorem frage_sbg_ohne_snowboarddiplom :
    snowboardErteilung ⟨2026, 12, 1⟩
        { allgemein := SbgSSchG.Schischulbewilligung.beispielAbsehen, diplomSnowboard := false, fortbildung := true,
          fuehrerpruefung := true, unternehmer := true, wochen := 25, alpin := true, dreiSaisonen := true,
          zeitregel := ja, keineSnowboardBewilligung := true } = some offen ∧
    snowboardErteilung ⟨2026, 12, 1⟩ { beispielSnowboard with diplomSnowboard := false } = some nein := by
  decide

open SbgSSchG.Kontrolle in
/-- **Frage:** Ein Salzburger Kontrollorgan betritt eine unbekannte Person beim unbefugten Unterrichten auf frischer Tat, und ihre Identität ist
    auch sonst nicht sofort feststellbar. Darf es die Schier beschlagnahmen, wenn die Sicherheit nicht gezahlt wird und sonst nichts vorliegt? **Antwort:** Nein. Beschlagnahmen darf es nur, wenn die
    Verfolgung oder Vollstreckung erheblich erschwert sein oder unverhältnismäßigen Aufwand verursachen könnte (§ 32 Abs 4 Z 4 lit c oder d
    SSchG). Festnehmen darf es dagegen nach Z 5, solange keine Sicherheit erlegt ist. -/
theorem frage_sbg_schi_beschlagnahme :
    beschlagnahme ⟨2026, 1, 1⟩ .ohneBewilligung true beispielUnbekannt false true true 50000 = some nein ∧
    festnahme ⟨2026, 1, 1⟩ true beispielUnbekannt false false = some ja := by
  decide

open SbgSSchG.Kontrolle in
/-- **Frage:** Am 3. März 2026 wurde in Salzburg von einem Schilehrer eine vorläufige Sicherheit eingehoben, und bis 4. März 2027 ist kein Verfall ausgesprochen. Ist sie frei?
    **Antwort:** Ja. Wird nicht binnen zwölf Monaten der Verfall ausgesprochen, wird sie frei (§ 32 Abs 4 Z 4 SSchG; die zwölf Monate laufen im
    Modell ab der Einhebung). -/
theorem frage_sbg_schi_sicherheit_frei :
    sicherheitFrei ⟨2026, 3, 3⟩ ⟨2027, 3, 4⟩ false false none = some ja := by decide

open SbgSSchG.Uebergang in
/-- **Frage:** Eine Salzburger Schischulbewilligung stammt aus der Zeit vor Oktober 1998, und der Sammelplatz wurde nicht bis 1. Dezember 2008
    nachgewiesen. War sie zu entziehen, wenn der Nachweis aus Gründen unmöglich war, die nicht in der Person lagen? **Antwort:** Offen. Der
    Entzug unterbleibt nur, wenn außerdem der Fortbestand im öffentlichen Interesse notwendig erscheint (§ 36 Abs 6 SSchG). -/
theorem frage_sbg_schi_altbewilligung :
    entziehungPflicht ⟨2009, 1, 1⟩ true true false ja ja offen = offen ∧ entziehungPflicht ⟨2009, 1, 1⟩ true true false ja ja ja = nein := by
  decide

end AustrianLawLean.Fragen.SchischulVerbandSalzburg
