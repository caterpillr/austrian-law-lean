import AustrianLawLean.NOeGO.Vorstand
import AustrianLawLean.OoeGO.Vorstand
import AustrianLawLean.SbgGO.Vorstand
import AustrianLawLean.StmkGO.Vorstand
import AustrianLawLean.TirGO.Vorstand
import AustrianLawLean.BgldGO.Vorstand
import AustrianLawLean.KtnAGO.Vorstand

/-!
# Fragen: Gemeindevorstand und Abberufung des Bürgermeisters in sieben Gemeindeordnungen

Beispielfragen an die Vorstandsmodule. Die Antworten gelten im Modell, mit den dort genannten Lesarten und für die verwendeten
Stichtage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gemeindevorstand

/-- **Frage:** Sie sind Gemeinderätin in einer niederösterreichischen Gemeinde mit 1.500 Einwohnern und 19 Gemeinderäten. Darf der
Gemeindevorstand sieben Mitglieder haben?
**Antwort:** Nein. In einer niederösterreichischen Gemeinde dieser Größe sind höchstens sechs zulässig. -/
theorem frage_noe_sieben_bei_neunzehn :
    AustrianLawLean.NOeGO.Vorstand.vorstandZulaessig ⟨2026, 6, 1⟩ 7 1500 19 = some false ∧
    AustrianLawLean.NOeGO.Vorstand.vorstandZulaessig ⟨2026, 6, 1⟩ 6 1500 19 = some true := by decide +kernel

/-- **Frage:** Sie sind Bürgermeister in Niederösterreich. In geheimer Abstimmung stimmen 12 von 19 Gemeinderäten für das Misstrauen
gegen Sie. Ist es ausgesprochen?
**Antwort:** Nein. In Niederösterreich braucht es dafür zwei Drittel aller Gemeinderäte, hier also 13. -/
theorem frage_noe_zwoelf_von_neunzehn :
    AustrianLawLean.NOeGO.Vorstand.misstrauen ⟨2026, 6, 1⟩ 12 19 true = some .nein ∧
    AustrianLawLean.NOeGO.Vorstand.misstrauen ⟨2026, 6, 1⟩ 13 19 true = some .ja := by decide +kernel

/-- **Frage:** Sie sind direkt gewählte Bürgermeisterin in Oberösterreich. Der Gemeinderat hat Ihnen geheim mit 20 von 30 Stimmen das
Misstrauen ausgesprochen. Sind Sie damit schon abberufen?
**Antwort:** Nein. In Oberösterreich muss erst eine Volksabstimmung den Ausspruch bestätigen. -/
theorem frage_ooe_ohne_volksabstimmung :
    AustrianLawLean.OoeGO.Sitzung.angenommen true 20 30 ⟨2026, 9, 1⟩ = some .ja ∧
    AustrianLawLean.OoeGO.Vorstand.abberufen .ja .ja true none = .nein := by decide +kernel

/-- **Frage:** Sie sind direkt gewählter Bürgermeister in Oberösterreich, und der Gemeinderat hat Ihnen am 3. August 2026 das
Misstrauen ausgesprochen. Kann die Volksabstimmung schon am Sonntag, dem 13. September, sein?
**Antwort:** Nein. In Oberösterreich liegen zwischen Beschluss und Abstimmung mindestens sechs Wochen. -/
theorem frage_ooe_abstimmung_zu_frueh :
    AustrianLawLean.OoeGO.Sitzung.abstimmungstagZulaessig true ⟨2026, 8, 3⟩ ⟨2026, 9, 13⟩ = some .nein ∧
    AustrianLawLean.OoeGO.Sitzung.abstimmungstagZulaessig true ⟨2026, 8, 3⟩ ⟨2026, 9, 20⟩ = some .ja := by decide +kernel

/-- **Frage:** Sie sind Bürgermeisterin in Salzburg. Die Gemeindevertretung hat Ihnen das Misstrauen ausgesprochen, aber in der
Bürgerabstimmung stimmen 400 dafür und 600 dagegen. Bleibt auch die Gemeindevertretung im Amt?
**Antwort:** Nein. In Salzburg gilt die Gemeindevertretung dann als aufgelöst. -/
theorem frage_sbg_gescheiterte_abstimmung :
    AustrianLawLean.SbgGO.Vorstand.folge ⟨2026, 6, 1⟩ 400 600 = some .vertretungAufgeloest := by decide +kernel

/-- **Frage:** Sie sind in einer Salzburger Gemeindevertretung mit 13 Mitgliedern. Die Partei des Bürgermeisters hat keinen Anspruch
auf einen Sitz in der Gemeindevorstehung. Hat diese dann sechs Mitglieder?
**Antwort:** Ja. In Salzburg kommt in diesem Fall zu den sonst fünf Mitgliedern eines dazu. -/
theorem frage_sbg_vorstehung_sechs :
    AustrianLawLean.SbgGO.Vorstand.vorstehung 13 false = some 6 ∧
    AustrianLawLean.SbgGO.Vorstand.vorstehung 13 true = some 5 := by decide

/-- **Frage:** Sie sind Bürgermeister in der Steiermark. Von 15 Gemeinderäten sind 12 da, und 8 stimmen geheim für das Misstrauen
gegen Sie. Ist es ausgesprochen?
**Antwort:** Offen. Das steirische Gesetz sagt nicht, ob zwei Drittel der Anwesenden oder aller Gemeinderäte nötig sind. -/
theorem frage_stmk_acht_von_zwoelf :
    AustrianLawLean.StmkGO.Vorstand.misstrauen ⟨2026, 6, 1⟩ 8 12 15 true false = some .offen := by decide +kernel

/-- **Frage:** Sie wohnen in einer steirischen Gemeinde mit 5.000 Einwohnern. Hat Ihr Gemeindevorstand fünf Mitglieder?
**Antwort:** Ja. In der Steiermark sind es bei dieser Größe fünf, den Bürgermeister mitgezählt. -/
theorem frage_stmk_fuenftausend :
    AustrianLawLean.StmkGO.Vorstand.vorstandsgroesse ⟨2026, 6, 1⟩ 5000 = some 5 := by decide +kernel

/-- **Frage:** Sie sind Gemeinderat in einer Tiroler Gemeinde mit 800 Einwohnern. Darf der Gemeinderat zwei
Bürgermeister-Stellvertreter wählen?
**Antwort:** Nein. In Tirol gibt es bei dieser Größe genau einen. -/
theorem frage_tirol_zwei_stellvertreter :
    AustrianLawLean.TirGO.Vorstand.stellvertreterZulaessig ⟨2026, 6, 1⟩ 2 800 .ja = some .nein ∧
    AustrianLawLean.TirGO.Vorstand.stellvertreterZulaessig ⟨2026, 6, 1⟩ 1 800 .ja = some .ja := by decide +kernel

/-- **Frage:** Sie sind in einem Tiroler Gemeinderat mit 17 Mitgliedern. Die Selbstauflösung steht in der Einladung, 11 sind da, und 8
stimmen dafür, 3 dagegen. Ist sie beschlossen?
**Antwort:** Ja. In Tirol reicht das, weil mehr als die Hälfte da ist und zwei Drittel zustimmen. -/
theorem frage_tirol_selbstaufloesung :
    AustrianLawLean.TirGO.Vorstand.selbstaufloesung ⟨2026, 6, 1⟩ 11 17 8 3 true = some .ja := by decide +kernel

/-- **Frage:** Sie sind Bürgermeisterin im Burgenland. An der Abstimmung über Ihre Absetzung nehmen 399 von 1.000 Wahlberechtigten
teil, und alle stimmen gültig mit Ja. Sind Sie abgesetzt?
**Antwort:** Nein. Im Burgenland müssen dafür mindestens 40 Prozent teilnehmen. -/
theorem frage_bgld_beteiligung :
    AustrianLawLean.BgldGO.Vorstand.abgesetzt ⟨2026, 6, 1⟩ 399 1000 399 399 = some .nein ∧
    AustrianLawLean.BgldGO.Vorstand.abgesetzt ⟨2026, 6, 1⟩ 400 1000 400 400 = some .ja := by decide +kernel

/-- **Frage:** Sie sind im Burgenland Gemeinderätin und wollen dem vom Gemeinderat gewählten Bürgermeister das Misstrauen aussprechen.
Reichen für den Antrag vier von fünfzehn Unterschriften?
**Antwort:** Ja. Im Burgenland genügt dafür ein Viertel der Gemeinderäte. -/
theorem frage_bgld_vier_von_fuenfzehn :
    AustrianLawLean.BgldGO.Vorstand.antragUnterfertigt ⟨2026, 6, 1⟩ 4 15 = some .ja ∧
    AustrianLawLean.BgldGO.Vorstand.antragUnterfertigt ⟨2026, 6, 1⟩ 3 15 = some .nein := by decide +kernel

/-- **Frage:** Sie sind in einem Kärntner Gemeinderat mit 19 Mitgliedern. 15 sind da, darunter der Bürgermeister, und 10 stimmen für
eine Volksabstimmung über seine Absetzung, 5 dagegen. Ist sie damit eingeleitet?
**Antwort:** Ja. In Kärnten reicht das, weil drei Viertel da sind und zwei Drittel zustimmen. -/
theorem frage_ktn_absetzung_einleiten :
    AustrianLawLean.KtnAGO.Vorstand.absetzungEingeleitet ⟨2026, 6, 1⟩ 15 19 10 5 true = some .ja := by decide +kernel

/-- **Frage:** Sie sind in einer Kärntner Gemeinderatspartei mit sieben Mitgliedern. Drei stimmen ab, und alle drei wollen das von der
Partei vorgeschlagene Vorstandsmitglied abwählen. Reicht das?
**Antwort:** Nein. In Kärnten braucht es mehr als die Hälfte aller sieben Mitglieder, also vier. -/
theorem frage_ktn_drei_von_sieben :
    AustrianLawLean.KtnAGO.Vorstand.abwahlDurchPartei ⟨2026, 6, 1⟩ 3 7 19 23 true true false = some .nein ∧
    AustrianLawLean.KtnAGO.Vorstand.abwahlDurchPartei ⟨2026, 6, 1⟩ 4 7 19 23 true true false = some .ja := by decide +kernel

end AustrianLawLean.Fragen.Gemeindevorstand
