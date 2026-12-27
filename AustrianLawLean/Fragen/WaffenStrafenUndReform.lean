import AustrianLawLean.WaffG.Strafen
import AustrianLawLean.WaffG.DurchsuchungUndVerfall
import AustrianLawLean.WaffG.Waffenregister
import AustrianLawLean.WaffG.AlteWaffenBehalten

/-!
# Fragen: Strafen, alte Waffen nach der Reform 2026, Waffenregister

Fragen zu den §§ 50 bis 58 des Waffengesetzes 1996. Die Antworten gelten im Modell; Fassungen und Grenzen stehen in den Köpfen der verwendeten Module.
Zum Erben und Finden siehe `Fragen.WaffenErbenUndFinden`, zum Weitergeben `Fragen.WaffenWeitergeben`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaffenStrafenUndReform

open Grundlagen.Wertung.Wertung
open WaffG
open Strafen (pistoleOhnePapier)
open AlteWaffenBehalten (besitzerinSeit2015 besitzerinSeit2024)

/-- **Frage:** Sie haben eine Pistole zu Hause, aber keine Waffenbesitzkarte und keinen Waffenpass. Ist das strafbar? **Antwort:** Ja. In Österreich drohen vor Gericht bis zu zwei Jahre Freiheitsstrafe oder eine Geldstrafe bis zu 720 Tagessätzen, auch wenn Sie nur fahrlässig handeln. Für ein Gewehr der Kategorie C ohne Berechtigung zahlen Sie 900 bis 5 000 Euro Verwaltungsstrafe, im Wiederholungsfall 1 800 bis 7 000 Euro. Haben Sie ein Waffenverbot, kommt auch das Gewehr vor Gericht. Nach einem Fund oder einer Erbschaft dürfen Sie eine Waffe für eine begrenzte Zeit auch ohne Papier haben. -/
theorem frage_pistole_ohne_papier :
    pistoleOhnePapier.folge = .gericht 2 ∧ Strafen.tagessaetze 2 = 720 ∧ { pistoleOhnePapier with sache := .kategorieC }.folge = .hoheVerwaltungsstrafe ∧ Strafen.Folge.hoheVerwaltungsstrafe.euro false = some (900, 5000) ∧ Strafen.Folge.hoheVerwaltungsstrafe.euro true = some (1800, 7000) ∧
    { pistoleOhnePapier with sache := .kategorieC, waffenverbot := true }.folge = .gericht 1 := by
  decide

/-- **Frage:** Sie haben seit Jahren eine Pistole ohne Papier und wollen sie loswerden. Bleiben Sie straffrei, wenn Sie sie abgeben? **Antwort:** Ja, wenn Sie sie in Österreich freiwillig der Waffenbehörde abliefern, bevor eine Strafverfolgungsbehörde von Ihrem Verschulden weiß. Das gilt für den Besitz und die Strafen nach dem Waffengesetz. Die Pistole ist dann weg, und Sie bekommen kein Geld dafür. Nur wenn Sie binnen sechs Monaten die nötige Bewilligung nachweisen, erhalten Sie sie zurück. Fragen Sie vorher bei der Behörde nach, wie Sie die Pistole übergeben sollen. -/
theorem frage_pistole_freiwillig_abgeben :
    pistoleOhnePapier.straffrei true ja false = ja ∧ pistoleOhnePapier.straffrei true ja true = nein ∧ pistoleOhnePapier.straffrei false ja false = nein ∧ Strafen.entschaedigung true true = false ∧
    Strafen.zurueckbekommen ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = ja ∧ Strafen.zurueckbekommen ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = nein := by
  decide +kernel

/-- **Frage:** Sie haben seit 2015 ein registriertes Gewehr der Kategorie C, aber weder Jagdkarte noch Waffenbesitzkarte. Dürfen Sie es nach der Reform behalten? **Antwort:** Ja, auf Dauer, wenn Sie am 28. April 2026 mindestens 21 waren und das Gewehr damals rechtmäßig hatten. Es muss vor dem 16. Oktober 2023 auf Sie registriert worden sein. Ein weiteres Gewehr bekommen Sie in Österreich ohne Papier nicht mehr. Haben Sie ein Waffenverbot, dürfen Sie auch das alte nicht behalten. -/
theorem frage_altes_gewehr_behalten :
    besitzerinSeit2015.weg = .aufDauer ∧ { besitzerinSeit2015 with alter := 20 }.weg = .antragOderWeitergeben ∧ { besitzerinSeit2015 with seit := ⟨2023, 10, 15⟩ }.weg = .aufDauer ∧ { GewehreKategorieC.mitJagdkarte with papiere := [], darfBehalten := true }.darfErwerben = nein ∧
    besitzerinSeit2015.darfBehalten Besitzverbot.erwachsen false ⟨2040, 1, 9⟩ none = ja ∧ besitzerinSeit2015.darfBehalten { Besitzverbot.erwachsen with waffenverbot := true } false ⟨2027, 1, 11⟩ none = nein := by
  decide +kernel

/-- **Frage:** Sie haben 2024 ein Gewehr der Kategorie C gekauft und haben weder Jagdkarte noch Waffenbesitzkarte. Müssen Sie etwas tun? **Antwort:** Ja, wenn es Ihr erstes war oder Sie am 28. April 2026 unter 21 waren. Beantragen Sie dann in Österreich bis 28. April 2028 eine Waffenbesitzkarte, oder geben Sie das Gewehr jemandem, der es haben darf. Mit rechtzeitigem Antrag dürfen Sie es bis zur Entscheidung behalten, nach einer Ablehnung noch zwei Wochen ab Rechtskraft. Waren Sie mindestens 21 und hatten Sie schon vor dem 16. Oktober 2023 ein anderes Gewehr registriert, das Sie nicht mehr haben, passt keine Übergangsregel. Der Ausschussbericht hält den Besitz auch dann bis 28. April 2028 für erlaubt, im Gesetz steht das nicht; kümmern Sie sich bald um ein Papier. -/
theorem frage_neues_gewehr_nach_reform :
    besitzerinSeit2024.weg = .antragOderWeitergeben ∧ besitzerinSeit2024.darfBehalten Besitzverbot.erwachsen false ⟨2028, 4, 28⟩ none = ja ∧ besitzerinSeit2024.darfBehalten Besitzverbot.erwachsen false ⟨2028, 4, 29⟩ none = nein ∧
    besitzerinSeit2024.darfBehalten Besitzverbot.erwachsen false ⟨2029, 1, 8⟩ (some (⟨2028, 4, 28⟩, .laeuft)) = ja ∧ besitzerinSeit2024.darfBehalten Besitzverbot.erwachsen false ⟨2027, 6, 15⟩ (some (⟨2027, 2, 1⟩, .abgewiesen ⟨2027, 6, 1⟩)) = ja ∧ besitzerinSeit2024.darfBehalten Besitzverbot.erwachsen false ⟨2027, 6, 16⟩ (some (⟨2027, 2, 1⟩, .abgewiesen ⟨2027, 6, 1⟩)) = nein ∧
    { besitzerinSeit2024 with alter := 20, ersteRegistrierung := ⟨2021, 5, 4⟩ }.weg = .antragOderWeitergeben ∧ { besitzerinSeit2024 with ersteRegistrierung := ⟨2015, 5, 4⟩ }.weg = .ungeregelt ∧ AlteWaffenBehalten.Lesart.wortlaut.besitzInDerLuecke ⟨2028, 4, 28⟩ none = nein ∧ AlteWaffenBehalten.Lesart.ausschussbericht.besitzInDerLuecke ⟨2028, 4, 28⟩ none = ja := by
  decide +kernel

/-- **Frage:** In Ihrer Werkstatt liegt seit Jahren das Griffstück einer Pistole. Müssen Sie es melden? **Antwort:** Ja, wenn es erst seit der Reform als wesentlicher Bestandteil zählt. Melden Sie es in Österreich bis 28. April 2027 der Waffenbehörde, oder geben Sie es jemandem, der es haben darf. Haben Sie schon ein Waffenpapier, bewilligt die Behörde das Griffstück zusätzlich. Sonst gilt die Meldung als Antrag auf eine Waffenbesitzkarte; das Mindestalter von 25 zählt dabei nicht. Ist es ein Teil für ein Gewehr der Kategorie C, lassen Sie es in derselben Frist beim ermächtigten Waffenhändler registrieren. -/
theorem frage_griffstueck_melden :
    AlteWaffenBehalten.teilRechtzeitig ⟨2027, 4, 28⟩ = ja ∧ AlteWaffenBehalten.teilRechtzeitig ⟨2027, 4, 29⟩ = nein ∧ AlteWaffenBehalten.Teil.kategorieB.meldestelle = .waffenbehoerde ∧ AlteWaffenBehalten.Teil.kategorieB.bewilligung true nein = some ja ∧ AlteWaffenBehalten.Teil.kategorieB.bewilligung false nein = some nein ∧
    AlteWaffenBehalten.Teil.kategorieC.meldestelle = .haendler := by
  decide +kernel

/-- **Frage:** Sie sind 23 und haben seit 2025 eine Waffenbesitzkarte für Ihre Pistole. Gilt sie noch, obwohl man jetzt 25 sein muss? **Antwort:** Ja, im bisherigen Umfang, wenn Sie die Pistole am 28. April 2026 schon rechtmäßig hatten. Hatten Sie damals nur die Karte und noch keine Waffe, ist offen, ob Sie damit weiter kaufen dürfen; fragen Sie vorher die Behörde. Haben Sie die Karte in Österreich ab 1. Juni 2025 beantragt und keine gültige Jagdkarte, müssen Sie bis zur nächsten Überprüfung ein psychologisches Gutachten bringen. Fehlt es dann oder fällt es schlecht aus, entzieht Ihnen die Behörde die Karte. -/
theorem frage_besitzkarte_unter_25 :
    AlteWaffenBehalten.papierGiltWeiter true true = ja ∧ AlteWaffenBehalten.papierGiltWeiter false true = offen ∧ AlteWaffenBehalten.gutachtenNachbringen ⟨2025, 6, 1⟩ false false = true ∧ AlteWaffenBehalten.gutachtenNachbringen ⟨2025, 5, 31⟩ false false = false ∧ AlteWaffenBehalten.gutachtenNachbringen ⟨2025, 9, 1⟩ false true = false ∧
    AlteWaffenBehalten.papierEntzogen true none = true ∧ AlteWaffenBehalten.papierEntzogen true (some false) = true := by
  decide

/-- **Frage:** Darf die Polizei bei einer Verkehrskontrolle Ihr Auto nach Waffen durchsuchen? **Antwort:** Ja, aber nach dem Waffengesetz nur, wenn ein konkreter Hinweis oder andere bestimmte Tatsachen den Verdacht begründen, dass jemand verbotenerweise eine Waffe hat, führt, einführt oder ausführt. Eine Durchsuchung ohne Anlass erlaubt es in Österreich nicht. Besteht so ein Verdacht, darf die Polizei auch Ihre Kleidung und Ihre Tasche durchsuchen, nicht aber Ihre Wohnung. Andere Gesetze können eine Durchsuchung aus anderen Gründen erlauben. -/
theorem frage_auto_nach_waffen_durchsuchen :
    DurchsuchungUndVerfall.verdacht nein ja = nein ∧ DurchsuchungUndVerfall.Ziel.fahrzeug.durchsuchen nein nein ja .andererPolizist = nein ∧ DurchsuchungUndVerfall.Ziel.fahrzeug.durchsuchen ja nein ja .andererPolizist = ja ∧ DurchsuchungUndVerfall.Ziel.mitgefuehrteTasche.durchsuchen ja nein ja .andererPolizist = ja ∧
    (DurchsuchungUndVerfall.Ziel.mensch .kleidung).durchsuchen ja nein ja .andererPolizist = ja ∧ DurchsuchungUndVerfall.Ziel.wohnung.durchsuchen ja nein ja .andererPolizist = nein := by
  decide

/-- **Frage:** Kann Ihr Nachbar oder Vermieter bei der Behörde erfahren, ob Sie Waffen haben? **Antwort:** Nein, das Waffengesetz erlaubt solche Auskünfte an Private in Österreich nicht. Daten aus dem Waffenregister bekommen etwa Polizei, Gerichte und Jagdbehörden für ihre Aufgaben. Sie selbst können einen Auszug über Ihre eigenen Schusswaffen verlangen; online mit ID Austria ist er kostenlos, soweit das technisch schon möglich ist. -/
theorem frage_nachbar_waffenregister :
    Waffenregister.Empfaenger.privat.bekommtDaten true = false ∧ Waffenregister.Empfaenger.behoerde.bekommtDaten true = true ∧ Waffenregister.Empfaenger.behoerde.bekommtDaten false = false ∧ Waffenregister.Eintrag.imAuszug ⟨true, true⟩ = true ∧ Waffenregister.Eintrag.imAuszug ⟨false, true⟩ = false ∧ Waffenregister.auszugKostenlos true = ja := by
  decide

/-- **Frage:** Darf Ihre Krankenkasse der Waffenbehörde etwas über Ihre Gesundheit sagen? **Antwort:** Ja, wenn die Behörde es braucht, um Ihre Verlässlichkeit zu prüfen. Fragt sie nach, muss die Kasse in Österreich antworten, sonst darf sie es von sich aus tun. Dasselbe gilt für Behörden. Für Ihre Hausärztin gilt diese Bestimmung nicht. -/
theorem frage_krankenkasse_waffenbehoerde :
    Waffenregister.Stelle.sozialversicherung.gibtDaten true true = some true ∧ Waffenregister.Stelle.sozialversicherung.gibtDaten true false = some false ∧ Waffenregister.Stelle.sozialversicherung.gibtDaten false true = none ∧ Waffenregister.Stelle.behoerde.gibtDaten true true = some true ∧ Waffenregister.Stelle.andere.gibtDaten true true = none := by
  decide

/-- **Frage:** Ihr Gewehr lehnt unversperrt im Vorzimmer. Kann Sie das etwas kosten? **Antwort:** Ja, wenn das keine sichere Verwahrung ist. Dafür zahlen Sie in Österreich 900 bis 5 000 Euro, im Wiederholungsfall 1 800 bis 7 000 Euro. Ist es nötig, um Gefahren abzuwehren, nimmt Ihnen die Behörde das Gewehr auch endgültig weg. Außerdem kann sie prüfen, ob Sie noch verlässlich sind. -/
theorem frage_gewehr_unversperrt :
    Strafen.Verstoss.schusswaffeUnsicherVerwahrt.folge = .hoheVerwaltungsstrafe ∧ Strafen.Folge.hoheVerwaltungsstrafe.euro false = some (900, 5000) ∧ Strafen.Folge.hoheVerwaltungsstrafe.euro true = some (1800, 7000) ∧
    DurchsuchungUndVerfall.unversperrtesGewehr.verfaellt = ja ∧ { DurchsuchungUndVerfall.unversperrtesGewehr with geboten := nein }.verfaellt = nein := by
  decide

/-- **Frage:** Ihr fünfzehnjähriger Sohn hat ohne Bewilligung ein Luftdruckgewehr mit 4,5 mm. Kann er dafür bestraft werden? **Antwort:** Offen. Haben darf er es in Österreich nicht. Das Gesetz nimmt solche schwachen Waffen aber vom allgemeinen Straftatbestand aus. Ein Landesverwaltungsgericht hat 2023 trotzdem 50 Euro Strafe bei einer Federdruckpistole bestätigt, ohne diese Ausnahme zu erwähnen. Trägt er das Gewehr griffbereit durch den Ort, drohen 900 bis 5 000 Euro, auch wenn es nicht geladen ist. -/
theorem frage_luftdruckgewehr_strafe :
    { pistoleOhnePapier with sache := .minderwirksam }.folge = .offen ∧ { Besitzverbot.erwachsen with alter := 15 }.verboten .minderwirksam = ja ∧ { pistoleOhnePapier with sache := .minderwirksam, handlung := .fuehren }.folge = .hoheVerwaltungsstrafe ∧ Strafen.Folge.hoheVerwaltungsstrafe.euro false = some (900, 5000) := by
  decide

end AustrianLawLean.Fragen.WaffenStrafenUndReform
