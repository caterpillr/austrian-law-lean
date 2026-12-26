import AustrianLawLean.NOeGO.Vorstand
import AustrianLawLean.OoeGO.Vorstand
import AustrianLawLean.SbgGO.Vorstand
import AustrianLawLean.StmkGO.Vorstand
import AustrianLawLean.TirGO.Vorstand
import AustrianLawLean.BgldGO.Vorstand
import AustrianLawLean.KtnAGO.Vorstand

/-!
# Fragen: Gemeindevorstand und Abberufung des Bürgermeisters in sieben Gemeindeordnungen

Beispielfragen an die Vorstandsmodule. Die Antworten gelten im Modell, mit den dort genannten Lesarten und für die genannten
Stichtage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gemeindevorstand

/-- **Frage:** Darf der Vorstand einer niederösterreichischen Gemeinde mit 1.500 Einwohnern und 19 Gemeinderäten sieben Mitglieder haben?
**Antwort:** Nein, höchstens ein Drittel der Gemeinderäte, also sechs; der Bürgermeister zählt dabei nicht mit (§ 24 Abs 1 NÖ GO 1973, Stand 2026). -/
theorem frage_noe_sieben_bei_neunzehn :
    AustrianLawLean.NOeGO.Vorstand.vorstandZulaessig ⟨2026, 6, 1⟩ 7 1500 19 = some false := by decide +kernel

/-- **Frage:** In Niederösterreich stimmen 12 von 19 Gemeinderäten für das Misstrauen gegen den Bürgermeister. Verliert er das Amt?
**Antwort:** Nein, auch bei geheimer Abstimmung braucht es zwei Drittel aller Mitglieder, also 13 (§ 112 Abs 3 NÖ GO 1973). -/
theorem frage_noe_zwoelf_von_neunzehn :
    AustrianLawLean.NOeGO.Vorstand.misstrauen ⟨2026, 6, 1⟩ 12 19 true = some .nein := by decide +kernel

/-- **Frage:** Der oberösterreichische Gemeinderat hat dem direkt gewählten Bürgermeister das Misstrauen mit 20 von 30 Stimmen ausgesprochen. Ist er damit abberufen?
**Antwort:** Nein, noch nicht: Die Volksabstimmung muss den Ausspruch bestätigen (§§ 31 Abs 1 und 31a Oö. GemO 1990). -/
theorem frage_ooe_ohne_volksabstimmung :
    AustrianLawLean.OoeGO.Sitzung.angenommen true 20 30 ⟨2026, 9, 1⟩ = some .ja ∧
    AustrianLawLean.OoeGO.Vorstand.abberufen .ja .ja true none = .nein := by decide +kernel

/-- **Frage:** Ein Gemeinderat in Oberösterreich beschließt am 3. August 2026 das Misstrauen gegen den direkt gewählten Bürgermeister. Kann die Volksabstimmung schon am 13. September sein?
**Antwort:** Nein, frühestens sechs Wochen nach dem Beschluss (§ 31 Abs 4 Oö. GemO 1990); der 20. September wäre zulässig. -/
theorem frage_ooe_abstimmung_zu_frueh :
    AustrianLawLean.OoeGO.Sitzung.abstimmungstagZulaessig true ⟨2026, 8, 3⟩ ⟨2026, 9, 13⟩ = some .nein := by decide +kernel

/-- **Frage:** Die Salzburger Bürgerabstimmung geht 400 zu 600 gegen den Misstrauensausspruch aus. Bleibt die Gemeindevertretung im Amt?
**Antwort:** Nein, sie gilt als aufgelöst, das Amt der Bürgermeisterin bleibt (§ 50 Abs 4 Salzburger GemO 2019); die Auflösung wirkt erst mit Ablauf des Tages der Kundmachung des Ergebnisses. -/
theorem frage_sbg_gescheiterte_abstimmung :
    AustrianLawLean.SbgGO.Vorstand.folge ⟨2026, 6, 1⟩ 400 600 = some .vertretungAufgeloest := by decide +kernel

/-- **Frage:** Hat die Salzburger Gemeindevorstehung bei 13 Gemeindevertretern sechs Mitglieder, wenn die Partei des Bürgermeisters keinen Anspruch auf einen Sitz hat?
**Antwort:** Ja, eines mehr als die sonst fünf (§ 39 Abs 1 Salzburger GemO 2019). -/
theorem frage_sbg_vorstehung_sechs :
    AustrianLawLean.SbgGO.Vorstand.vorstehung 13 false = some 6 := by decide

/-- **Frage:** Im steirischen Gemeinderat mit 15 Mitgliedern sind 12 anwesend und 8 stimmen für das Misstrauen. Ist es ausgesprochen?
**Antwort:** Offen, § 36 Abs 2 sagt nicht, wovon die Zweidrittelmehrheit zu rechnen ist. -/
theorem frage_stmk_acht_von_zwoelf :
    AustrianLawLean.StmkGO.Vorstand.misstrauen ⟨2026, 6, 1⟩ 8 12 15 true false = some .offen := by decide +kernel

/-- **Frage:** Hat der Gemeindevorstand einer steirischen Gemeinde mit 5.000 Einwohnern fünf Mitglieder?
**Antwort:** Ja, Bürgermeister, zwei Vizebürgermeister, Gemeindekassier und ein weiteres Mitglied (§ 18 Abs 1 StGO 1967). -/
theorem frage_stmk_fuenftausend :
    AustrianLawLean.StmkGO.Vorstand.vorstandsgroesse ⟨2026, 6, 1⟩ 5000 = some 5 := by decide +kernel

/-- **Frage:** Kann eine Tiroler Gemeinde mit 800 Einwohnern zwei Bürgermeister-Stellvertreter wählen?
**Antwort:** Nein, bis 1.000 Einwohner gibt es genau einen (§ 23 Abs 3 TGO 2001). -/
theorem frage_tirol_zwei_stellvertreter :
    AustrianLawLean.TirGO.Vorstand.stellvertreterZulaessig ⟨2026, 6, 1⟩ 2 800 .ja = some .nein := by decide +kernel

/-- **Frage:** Ein Tiroler Gemeinderat mit 17 Mitgliedern hat 11 Anwesende, die mit 8 zu 3 für die Selbstauflösung stimmen, die in der Einladung stand. Ist sie beschlossen?
**Antwort:** Ja, mehr als die Hälfte ist anwesend und zwei Drittel sind erreicht (§§ 27 Abs 2, 35 Abs 3, 45 Abs 2 TGO 2001). -/
theorem frage_tirol_selbstaufloesung :
    AustrianLawLean.TirGO.Vorstand.selbstaufloesung ⟨2026, 6, 1⟩ 11 17 8 3 true = some .ja := by decide +kernel

/-- **Frage:** Im Burgenland nehmen 399 von 1.000 Wahlberechtigten an der Abstimmung über die Absetzung des Bürgermeisters teil, alle stimmen mit Ja. Ist er abgesetzt?
**Antwort:** Nein, es braucht mindestens 40 % Teilnahme (§ 26 Abs 2 Bgld. GemO 2003). -/
theorem frage_bgld_beteiligung :
    AustrianLawLean.BgldGO.Vorstand.abgesetzt ⟨2026, 6, 1⟩ 399 1000 399 399 = some .nein := by decide +kernel

/-- **Frage:** Kann ein burgenländischer Misstrauensantrag gegen den vom Gemeinderat gewählten Bürgermeister von vier der fünfzehn Gemeinderäte unterfertigt werden?
**Antwort:** Ja, es genügt ein Viertel der Mitglieder (§ 26 Abs 3 Bgld. GemO 2003). -/
theorem frage_bgld_vier_von_fuenfzehn :
    AustrianLawLean.BgldGO.Vorstand.antragUnterfertigt ⟨2026, 6, 1⟩ 4 15 = some .ja := by decide +kernel

/-- **Frage:** Kann der Kärntner Gemeinderat mit 19 Mitgliedern bei 15 Anwesenden mit 10 zu 5 Stimmen den Volksentscheid über die Absetzung des Bürgermeisters einleiten?
**Antwort:** Ja, drei Viertel sind anwesend und zwei Drittel erreicht (§ 66 Abs 1 K-AGO). -/
theorem frage_ktn_absetzung_einleiten :
    AustrianLawLean.KtnAGO.Vorstand.absetzungEingeleitet ⟨2026, 6, 1⟩ 15 19 10 5 = some .ja := by decide +kernel

/-- **Frage:** Die Kärntner Gemeinderatspartei hat sieben Mitglieder, drei stimmen ab und alle wollen das auf ihren Vorschlag gewählte Vorstandsmitglied abwählen. Reicht das bei beschlussfähigem Gemeinderat?
**Antwort:** Nein, es braucht mehr als die Hälfte aller Mitglieder der Partei, also vier (§ 67 Abs 4 lit a K-AGO). -/
theorem frage_ktn_drei_von_sieben :
    AustrianLawLean.KtnAGO.Vorstand.abwahlDurchPartei ⟨2026, 6, 1⟩ 3 7 19 23 true false = some .nein := by decide +kernel

end AustrianLawLean.Fragen.Gemeindevorstand
