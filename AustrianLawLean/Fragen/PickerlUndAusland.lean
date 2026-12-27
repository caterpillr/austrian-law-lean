import AustrianLawLean.KFG.Verwendung
import AustrianLawLean.KFG.Pickerlpruefung
import AustrianLawLean.KFG.Pruefstellen
import AustrianLawLean.KFG.Ueberpruefung
import AustrianLawLean.KFG.Plakettendatenbank
import AustrianLawLean.KFG.Versicherungsanzeige
import AustrianLawLean.KFG.AuslaendischesKennzeichen
import AustrianLawLean.KFG.InsAusland

/-!
# Fragen: Pickerl, Polizeikontrolle, ausländische Kennzeichen

Alltagsfragen zu den §§ 56 bis 62 und 79 bis 86 KFG in Österreich. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Wann das Pickerl fällig ist, steht in `Fragen/Pickerl.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PickerlUndAusland

open AustrianLawLean.KFG

open Pickerlpruefung in
/-- **Frage:** Mein Auto ist am 10. März 2027 in Österreich mit einem schweren Mangel durch das Pickerl gefallen. Mein altes Pickerl ist mit Juni 2027 gelocht. Darf ich noch damit fahren?
    **Antwort:** Ja, höchstens zwei Monate, hier bis 10. Mai 2027 (§ 57a Abs 5a KFG). Das gilt nur, solange das alte Pickerl noch gilt. Ist dort schon der März gelocht, dürfen Sie sicher nur bis 31. März fahren; ob danach die Nachfrist hilft, ist nicht geklärt. Bei Gefahr im Verzug gibt es die zwei Monate nicht. -/
theorem frage_durchgefallen_weiterfahren :
    weiterfahren .schwererMangel ⟨2027, 3, 10⟩ ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ ⟨2027, 5, 10⟩ = some .ja ∧ weiterfahren .schwererMangel ⟨2027, 3, 10⟩ ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ ⟨2027, 5, 11⟩ = some .nein ∧
    weiterfahren .schwererMangel ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ ⟨2027, 7, 31⟩ ⟨2027, 3, 31⟩ = some .ja ∧ weiterfahren .schwererMangel ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ ⟨2027, 7, 31⟩ ⟨2027, 4, 1⟩ = some .offen ∧
    weiterfahren .gefahrImVerzug ⟨2027, 3, 10⟩ ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 11⟩ = some .nein := by decide +kernel

open Pickerlpruefung in
/-- **Frage:** Mein Pickerl ist in Österreich unlesbar geworden. Muss ich das Auto neu prüfen lassen?
    **Antwort:** Nein, solange die nächste Begutachtung noch nicht fällig ist und Sie das nachweisen (§ 57a Abs 5 KFG). Dann bekommen Sie ein Ersatzpickerl ohne Prüfung. Ist die Begutachtung schon fällig, geht es nicht ohne Prüfung. -/
theorem frage_pickerl_unlesbar : ohnePruefung true true = true ∧ ohnePruefung true false = false := by decide

open Pickerlpruefung in
/-- **Frage:** Mein Auto steht ohne gültiges Pickerl in meiner Garage in Österreich. Ist das strafbar?
    **Antwort:** Nein. Strafbar ist erst, wenn Sie es auf einer Straße mit öffentlichem Verkehr verwenden (VwGH 2485/77). Dazu zählt auch das Parken. Das Pickerl nur mitzuführen genügt nicht, es muss am Auto sein (VwGH 92/03/0099). -/
theorem frage_ohne_pickerl_in_garage : strafbar pkw false false = false ∧ strafbar pkw false true = true ∧ strafbar pkw true true = false ∧ Verwendung.erlaubt .parken .oeffentlicheStrasse { Verwendung.meinAuto with status := .keine } = .nein := by decide

open Pickerlpruefung in
/-- **Frage:** Braucht mein Moped in Österreich ein Pickerl?
    **Antwort:** Ja. § 57a Abs 1 KFG nimmt nur bestimmte langsame Fahrzeuge aus, und Mopeds gehören nicht dazu. Ohne Pickerl kommen Traktoren, Motorkarren und Anhänger bis 25 km/h aus, Arbeitsmaschinen bis 30 km/h. -/
theorem frage_moped_pickerl :
    pruefer ⟨.sonstiges, 45, 250, false⟩ false = .ermaechtigteStelle ∧ pruefer ⟨.zugmaschine, 25, 5000, false⟩ false = .niemand ∧ pruefer ⟨.motorkarren, 25, 900, false⟩ false = .niemand ∧
    pruefer ⟨.anhaenger, 25, 600, false⟩ false = .niemand ∧ pruefer ⟨.arbeitsmaschine, 30, 900, false⟩ false = .niemand := by decide

open Pruefstellen in
/-- **Frage:** Eine Werkstatt in Österreich hat meinem Auto ein falsches Pickerl-Gutachten ausgestellt, und ich habe einen Schaden. Kann ich sie direkt klagen?
    **Antwort:** Nein. Die Werkstatt prüft hier für den Staat, daher gilt das Amtshaftungsgesetz (§ 57b KFG). Sie verlangen den Ersatz vom Rechtsträger, wenn die Werkstatt rechtswidrig und schuldhaft gehandelt hat. Dieser kann sich das Geld bei Vorsatz oder grober Fahrlässigkeit von der Werkstatt zurückholen. -/
theorem frage_falsches_gutachten :
    haftung true true true = .rechtstraeger ∧ haftung true false true = .keine ∧ rueckersatzMoeglich true false = true ∧ rueckersatzMoeglich false true = true ∧ rueckersatzMoeglich false false = false := by decide

open Plakettendatenbank in
/-- **Frage:** Ich möchte in Österreich ein gebrauchtes Auto kaufen. Kann ich alte Pickerl-Gutachten abfragen?
    **Antwort:** Nicht sicher. Das Gesetz erlaubt den Betreibern der Datenbank, so eine Abfrage anzubieten, verpflichtet sie aber nicht dazu (§ 57c Abs 10 KFG). Gibt es sie, brauchen Sie das Datum der ersten Zulassung und dazu das Kennzeichen oder die Fahrgestellnummer. Das Kennzeichen allein genügt nicht. -/
theorem frage_gebrauchtwagen_gutachten : abfrageFuerAlle true true false = true ∧ abfrageFuerAlle true false true = true ∧ abfrageFuerAlle false true false = false := by decide

open Ueberpruefung in
/-- **Frage:** Darf mich die Polizei in Österreich bei einer Kontrolle zu einer Prüfstelle schicken?
    **Antwort:** Ja, wenn das Auto zu laut ist, zu viel Abgas ausstößt oder wichtige Teile beeinträchtigt scheinen (§ 58 Abs 3 KFG). Die Prüfstelle darf höchstens zehn Kilometer von Ihrem Weg zum Ziel entfernt sein. Die Kennzeichen nimmt die Polizei bei einem gewöhnlichen Mangel nicht ab. Bei Unfallgefahr und Gefahr im Verzug schon. -/
theorem frage_kontrolle_pruefstelle :
    mussZumPruefort true true 10000 = true ∧ mussZumPruefort true true 10001 = false ∧ mussZumPruefort false true 10000 = false ∧ sofortAbnehmen .mangel = false ∧ sofortAbnehmen .unfallgefahr = true := by decide

open Ueberpruefung in
/-- **Frage:** Ich habe in Österreich einen Termin zur Überprüfung meines Autos vereinbart und kann nicht kommen. Was kostet das?
    **Antwort:** Nichts, wenn Sie mindestens drei Werktage vorher absagen (§ 56 Abs 6 KFG). Sagen Sie später oder gar nicht ab, ist ein Kostenersatz zu zahlen. Wie viel das ist, beantwortet diese Seite nicht. -/
theorem frage_termin_absagen : versaeumterTerminKostet (some 3) = false ∧ versaeumterTerminKostet (some 2) = true ∧ versaeumterTerminKostet none = true := by decide

open Versicherungsanzeige in
/-- **Frage:** Der Unfallgegner in Österreich hat seine Autoversicherung nicht bezahlt. Bekomme ich trotzdem Geld?
    **Antwort:** Ja, die unbezahlte Prämie schadet Ihnen als Geschädigtem nicht. Auch wenn der Vertrag beendet ist, sind Sie noch drei Monate ab der Meldung an die Behörde geschützt (§ 61 Abs 4 KFG, § 24 Abs 2 KHVG). Beispiel: Vertrag zu Ende am 1. März 2027, gemeldet am 10. März, Schutz bis 10. Juni. Ohne Meldung endet der Schutz nicht. -/
theorem frage_gegner_nicht_versichert (g : Option Grundlagen.Datum) (t : Grundlagen.Datum) :
    opferGeschuetzt none g t = true ∧ opferGeschuetzt (some ⟨2027, 3, 1⟩) (some ⟨2027, 3, 10⟩) ⟨2027, 6, 10⟩ = true ∧ opferGeschuetzt (some ⟨2027, 3, 1⟩) (some ⟨2027, 3, 10⟩) ⟨2027, 6, 11⟩ = false ∧ opferGeschuetzt (some ⟨2027, 3, 1⟩) none ⟨2030, 1, 1⟩ = true :=
  ⟨rfl, by decide +kernel⟩

open AuslaendischesKennzeichen in
/-- **Frage:** Ich wohne in Österreich und habe am 10. März 2027 ein Auto mit deutschem Kennzeichen hergebracht. Wie lange darf ich damit fahren?
    **Antwort:** Einen Monat, also bis 10. April 2027 (§ 82 Abs 8 KFG). Ein weiterer Monat kommt nur dazu, wenn Sie glaubhaft machen, dass die Zulassung in Österreich nicht früher möglich war. Danach müssen Sie Zulassungsschein und Kennzeichen abliefern. Anders ist es, wenn Sie beweisen, dass das Auto seinen Standort im Ausland hat: Dann ist es ein Jahr. -/
theorem frage_auslandsauto_wie_lange :
    darfFahren .wohntHier .nein auto false ⟨2027, 4, 10⟩ = some .ja ∧ darfFahren .wohntHier .nein auto false ⟨2027, 4, 11⟩ = some .nein ∧ darfFahren .wohntHier .nein auto true ⟨2027, 5, 10⟩ = some .ja ∧
    abliefern auto false ⟨2027, 4, 11⟩ = some .ja ∧ darfFahren .wohntHier .nein auto true ⟨2027, 5, 11⟩ = some .nein ∧ darfFahren .wohntHier .ja auto false ⟨2028, 3, 10⟩ = some .ja ∧ darfFahren .wohntHier .ja auto false ⟨2028, 3, 11⟩ = some .nein := by decide +kernel

open AuslaendischesKennzeichen in
/-- **Frage:** Ich wohne in Österreich und fahre ein Auto mit ausländischem Kennzeichen. Beginnt der Monat neu, wenn ich kurz über die Grenze fahre?
    **Antwort:** Nein. Der Monat läuft ab dem Tag, an dem das Auto zum ersten Mal nach Österreich kam (§ 82 Abs 8 KFG, VwGH Ra 2024/02/0164). Wer im Ausland wohnt, hat ein Jahr Zeit, und dieses Jahr beginnt mit einer neuen Einreise neu (VwGH 2011/16/0221). -/
theorem frage_ueber_die_grenze :
    darfFahren .wohntHier .nein { auto with letzteEinbringung := ⟨2027, 4, 9⟩ } false ⟨2027, 4, 11⟩ = some .nein ∧ darfFahren .wohntImAusland .nein { auto with letzteEinbringung := ⟨2028, 2, 1⟩ } false ⟨2029, 2, 1⟩ = some .ja := by decide +kernel

open AuslaendischesKennzeichen in
/-- **Frage:** Ich bin aus der Ukraine geflüchtet und fahre in Österreich seit 2022 mein ukrainisches Auto. Darf ich das weiter?
    **Antwort:** Ja, aber nicht mehr unbegrenzt. Haben Sie Ihren Hauptwohnsitz in Österreich, ist der 30. Mai 2027 der letzte sichere Tag, sonst der 30. Juli 2027 (§ 132 Abs 38 KFG). Um sicherzugehen, lassen Sie das Auto bis 30. Mai in Österreich zu. Das gilt, wenn Sie ein Aufenthaltsrecht als Vertriebene haben und das Auto vor dem 30. Juli 2026 hier war. Kam es später, rechnen Sie sicherheitshalber mit den gewöhnlichen Fristen von einem Monat oder einem Jahr. -/
theorem frage_ukrainisches_auto :
    darfFahren .wohntHier .nein ukrainischesAuto false ⟨2027, 5, 30⟩ = some .ja ∧ darfFahren .wohntHier .nein ukrainischesAuto false ⟨2027, 5, 31⟩ = some .nein ∧ darfFahren .wohntHier .nein ukrainischesAuto true ⟨2027, 5, 31⟩ = some .offen ∧
    darfFahren .wohntImAusland .nein ukrainischesAuto false ⟨2027, 7, 30⟩ = some .ja ∧ darfFahren .wohntImAusland .nein ukrainischesAuto false ⟨2027, 7, 31⟩ = some .nein ∧
    monatsende ⟨true, ⟨2026, 7, 31⟩, ⟨2026, 7, 31⟩⟩ = ⟨2026, 8, 31⟩ ∧ jahresende ⟨true, ⟨2026, 7, 31⟩, ⟨2026, 7, 31⟩⟩ = ⟨2027, 7, 31⟩ ∧ monatsende stichtagsauto = ⟨2026, 8, 30⟩ := by decide +kernel

open AuslaendischesKennzeichen in
/-- **Frage:** Ich wohne in Österreich und arbeite für eine Firma in Deutschland. Darf ich ihren Firmenwagen mit deutschem Kennzeichen hier fahren?
    **Antwort:** Nur einen Monat ab dem ersten Tag in Österreich, wenn Sie auch privat über das Auto verfügen können (§ 82 Abs 8 KFG, VwGH Ra 2024/15/0001). Anders ist es, wenn Sie beweisen, dass das Auto seinen Standort im Ausland hat: Dann ist es ein Jahr. Dafür genügt es, dass das Auto weitaus überwiegend im Ausland gefahren wird. Fahren Sie es nur dienstlich, ist nicht geklärt, ob der Monat gilt. -/
theorem frage_firmenwagen_ausland :
    darfFahren .wohntHier .nein auto false ⟨2027, 4, 10⟩ = some .ja ∧ darfFahren .wohntHier .nein auto false ⟨2027, 4, 11⟩ = some .nein ∧ darfFahren .wohntHier .ja auto false ⟨2028, 3, 10⟩ = some .ja ∧
    darfFahren .halterUnklar .nein auto false ⟨2027, 4, 11⟩ = some .offen := by decide +kernel

open InsAusland in
/-- **Frage:** Brauche ich für eine Fahrt ins Ausland ein „A“ auf meinem österreichischen Auto?
    **Antwort:** Nein, wenn auf Ihrem Kennzeichen links das blaue Feld mit dem „A“ ist (§ 80 KFG). Fehlt das Feld, müssen Sie beim Verlassen Österreichs hinten ein „A“ führen. Ob ein Land außerhalb der EU das Zeichen trotzdem verlangt, sagt das KFG nicht. -/
theorem frage_a_schild : aNoetig true true = false ∧ aNoetig false true = true ∧ aNoetig false false = false := by decide

end AustrianLawLean.Fragen.PickerlUndAusland
