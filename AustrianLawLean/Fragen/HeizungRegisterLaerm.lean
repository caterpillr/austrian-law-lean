import AustrianLawLean.BgldHKG.Laerm
import AustrianLawLean.BgldHKV.Laerm
import AustrianLawLean.BgldHKG.Registrierung
import AustrianLawLean.OoeLuftEG.Register
import AustrianLawLean.OoeLuftEG.Gasanlagen
import AustrianLawLean.OoeLuftEG.Datenbank

/-!
# Fragen: Heizung, Wärmepumpe und Gasanlage im Burgenland und in Oberösterreich (Lärm, Register, Überprüfung)

Keine Rechtsauskunft. Siehe README.

Die Fassungen sind die vom 31. Dezember 2026. Die Antworten zu Oberösterreich setzen voraus, dass die
Anlage keine Industrieanlage nach der Richtlinie 2010/75/EU ist (§ 2 Abs 5). Wo ein Gesetz schweigt oder zwei Lesarten hat, steht „Offen“.
-/

namespace AustrianLawLean.Fragen.HeizungRegisterLaerm

open AustrianLawLean

/-! ## Burgenland: Lärm -/

/-- **Frage:** Ihre Wärmepumpe im Burgenland heizt auch Ihr Warmwasser und ist zu laut. Setzt Ihnen die Behörde eine Frist, sie zu reparieren oder stillzulegen?
    **Antwort:** Nein. Die Frist von längstens acht Wochen gibt es nicht bei einer Wärmepumpe, die auch das Warmwasser bereitet (§ 35a Abs 4 des Burgenländischen Heizungs- und Klimaanlagengesetzes). Die Lärmwerte müssen Sie trotzdem beachten. Läuft Ihre Pumpe schon seit vor dem 13. Oktober 2021, müssen Sie dafür nur zumutbare und angemessene Maßnahmen setzen (§ 39a Abs 2 der Heizungs- und Klimaanlagenverordnung). -/
example : (BgldHKG.Laerm.sanierungsfrist ⟨2027, 1, 15⟩ ⟨.nein, .nein, .waermepumpeMitWarmwasser, some ⟨2023, 1, 1⟩, .nein, .nein, some 3000, .nein⟩).map (·.frist) = some .nein := by decide

/-- **Frage:** Ihre Wärmepumpe im Burgenland läuft schon seit 2018 und ist zu laut. Darf die Behörde verlangen, dass Sie sie stilllegen?
    **Antwort:** Nein. Bei Wärmepumpen, die schon vor dem 13. Oktober 2021 betrieben wurden, darf die Behörde die dauerhafte Stilllegung nicht vorschreiben. Sie müssen nur solche Umbauten setzen, deren Kosten zum Alter und Zustand der Pumpe passen und die Ihnen zumutbar sind (§ 39a Abs 2 der Burgenländischen Heizungs- und Klimaanlagenverordnung). Halten Sie aber eine Frist nicht ein, die Ihnen die Behörde für die Reparatur gesetzt hat, muss sie die Benützung verbieten (§ 35a Abs 5 des Heizungs- und Klimaanlagengesetzes). Ab dem 13. Oktober 2021 neu in Betrieb genommene Pumpen haben diesen Schutz nicht. -/
example : (BgldHKG.Laerm.sanierungsfrist ⟨2027, 1, 15⟩ ⟨.nein, .nein, .waermepumpeNurHeizen, some ⟨2018, 1, 1⟩, .ja, .ja, some 3000, .nein⟩).map (·.stilllegung) = some .nein := by decide

/-- **Frage:** Wie laut darf die Wärmepumpe Ihres Nachbarn im Burgenland nachts sein, wenn Sie im Bauland-Wohngebiet wohnen?
    **Antwort:** Zwischen 22 und 6 Uhr liegt der Wert für Dauergeräusche an der Grundstücksgrenze bei 30 dB; tiefe Töne (C-bewertet) dürfen höchstens 20 dB mehr sein. Hält die Pumpe das ein, ist sie nicht unzumutbar laut. Mehr ist nur erlaubt, wenn der Grundpegel um höchstens 3 dB steigt; sonst muss Ihr Nachbar die Pumpe leiser machen. Lief die Pumpe schon vor dem 13. Oktober 2021, muss nur umgebaut werden, was zumutbar und angemessen ist (§§ 24c, 39a Abs 2 der Burgenländischen Heizungs- und Klimaanlagenverordnung, § 35a Abs 3 des Heizungs- und Klimaanlagengesetzes). -/
example : BgldHKV.Laerm.grenzwertZehntel (.bauland .wohngebiet) 1380 = some 300 := by decide

/-- **Frage:** Die Behörde im Burgenland hat Ihnen wegen einer lauten Anlage eine Frist zur Reparatur gesetzt. Wie lang darf sie höchstens sein?
    **Antwort:** Höchstens acht Wochen. Die Behörde setzt sie mit Bescheid (§ 35a Abs 4 des Burgenländischen Heizungs- und Klimaanlagengesetzes). -/
example : BgldHKG.Laerm.fristZulaessig 56 = true ∧ BgldHKG.Laerm.fristZulaessig 57 = false := by decide

/-- **Frage:** Ihre Klimaanlage im Burgenland überschreitet die Lärmwerte um 8 Prozent, und Unterlagen belegen, dass Abhilfe nur mit unverhältnismäßig großem Aufwand möglich wäre. Muss die Behörde Ihnen trotzdem eine Sanierungsfrist setzen?
    **Antwort:** Nein. Bei höchstens 10 Prozent Überschreitung und diesem Nachweis hat die Behörde davon abzusehen (§ 35a Abs 6 des Burgenländischen Heizungs- und Klimaanlagengesetzes). -/
example : (BgldHKG.Laerm.sanierungsfrist ⟨2027, 1, 15⟩ ⟨.nein, .nein, .klimaanlage, none, .nein, .nein, some 800, .ja⟩).map (·.frist) = some .nein := by decide

/-! ## Burgenland: Feuerungsanlagen -/

/-- **Frage:** Sie nehmen 2027 im Burgenland eine neue Feuerungsanlage mit 2 MW Brennstoffwärmeleistung in Betrieb, die keine Genehmigung nach Gewerbe-, Abfall- oder Elektrizitätsrecht braucht. Genügt es, sie ein paar Tage danach zu registrieren?
    **Antwort:** Nein. Eine neue mittelgroße Anlage ist vor der Inbetriebnahme im Onlineregister zu registrieren, außer sie ist schon nach Bundesrecht registriert (§ 45 Abs 1 und 5 des Burgenländischen Heizungs- und Klimaanlagengesetzes). -/
example : BgldHKG.Registrierung.neueRechtzeitig false 2000 ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ false = some .nein := by decide +kernel

/-- **Frage:** Ihre Feuerungsanlage im Burgenland hat 2 MW, läuft seit 2015 und braucht keine Genehmigung nach Gewerbe-, Abfall- oder Elektrizitätsrecht. Ist es im Jänner 2027 noch rechtzeitig, sie zu registrieren?
    **Antwort:** Ja. Bestehende Anlagen mit höchstens 5 MW sind bis 31. Dezember 2028 zu registrieren (§ 45 Abs 4 des Burgenländischen Heizungs- und Klimaanlagengesetzes). -/
example : BgldHKG.Registrierung.bestehendeRechtzeitig false 2000 ⟨2027, 1, 15⟩ = some .ja := by decide +kernel

/-! ## Oberösterreich -/

/-- **Frage:** Sie bauen 2027 in Oberösterreich eine Wärmepumpe mit 40 kW neu ein. Muss sie in der Anlagendatenbank erfasst werden?
    **Antwort:** Ja. Ausgenommen sind bei Wärmepumpen bis 70 kW nur bestehende, nicht neu errichtete oder wesentlich geänderte (§ 49a Abs 2 des Oö. Luftreinhalte- und Energietechnikgesetzes 2002). -/
example : OoeLuftEG.Datenbank.erfassungspflichtig ⟨2027, 1, 4⟩ ⟨.waermepumpe, true, true, 40⟩ = some true := by decide

/-- **Frage:** Sie lagern in Oberösterreich zwei Flüssiggasflaschen, die zusammen höchstens 22 kg fassen. Brauchen Sie dafür eine Bewilligung als sonstige Gasanlage?
    **Antwort:** Nein, nicht wegen der Menge: Die Grenze liegt bei mehr als 35 kg verflüssigter Gase (§ 38 Abs 2 des Oö. Luftreinhalte- und Energietechnikgesetzes 2002). Andere Vorschriften über die Lagerung bleiben davon unberührt. -/
example : OoeLuftEG.Gasanlagen.bewilligungspflichtig ⟨2027, 1, 4⟩ ⟨0, 22000, 0, 0, 0⟩ = some false := by decide

/-- **Frage:** Ihre bewilligungspflichtige Gasanlage in Oberösterreich hat weniger als 1 MW. Wie oft ist sie zu überprüfen, wenn der Bescheid nichts anderes sagt: genügt alle sechs Jahre?
    **Antwort:** Ja, unter 1 MW Brennstoffwärmeleistung ist alle sechs Jahre zu überprüfen (§ 38 Abs 3 des Oö. Luftreinhalte- und Energietechnikgesetzes 2002). -/
example : OoeLuftEG.Gasanlagen.ueberpruefungsAbstand ⟨2027, 1, 4⟩ true 500 none = some 6 := by decide

/-- **Frage:** Sie betreiben in Oberösterreich eine neu anzeigepflichtig gewordene Altanlage mit 2 MW und haben sie nie angezeigt. Dürfen Sie sie im Februar 2029 weiterbetreiben?
    **Antwort:** Nein. Bei höchstens 5 MW musste die Anzeige bis 31. Dezember 2028 eingebracht sein (§ 52 Abs 12 des Oö. Luftreinhalte- und Energietechnikgesetzes 2002). Diese Frist ist im Februar 2029 vorbei. -/
example : OoeLuftEG.Register.altanlageWeiterbetrieb 2000 none ⟨2029, 2, 1⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.HeizungRegisterLaerm
