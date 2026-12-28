import AustrianLawLean.ASchG.Arbeitsmittel
import AustrianLawLean.ASchG.ArbeitsmittelPruefung
import AustrianLawLean.ASchG.Arbeitsstoffe
import AustrianLawLean.ASchG.ArbeitsstoffeErsetzen
import AustrianLawLean.ASchG.ArbeitsstoffeSchutz
import AustrianLawLean.ASchG.Arbeitsstoffverzeichnis
import AustrianLawLean.ASchG.Grenzwerte

/-!
# Fragen: Maschinen und gefährliche Stoffe

Fragen von Beschäftigten und kleinen Betrieben in Österreich zu Maschinen, Prüfungen, Chemikalien und Grenzwerten (§§ 33 bis 48 ASchG). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `ASchG/`. Helfen können in Österreich das Arbeitsinspektorat und die Arbeiterkammer.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MaschinenUndGefaehrlicheStoffe

/-! ## Maschinen und Werkzeug -/

open ASchG.Arbeitsmittel in
/-- **Frage:** An meiner Säge in der Firma fehlt die Schutzhaube. Darf ich in Österreich damit arbeiten? **Antwort:** Nein, eine Maschine darf nur mit allen vorgesehenen Schutzeinrichtungen benutzt werden. Dafür muss der Arbeitgeber sorgen (§ 35 Abs 1 ASchG). -/
theorem frage_saege_ohne_schutzhaube : benutzungErlaubt ⟨true, true, false, true, .nein, false, false, false, false⟩ = .nein := by decide

open ASchG.Arbeitsmittel in
/-- **Frage:** Wir haben eine Maschine selbst umgebaut. Dürfen wir sie in Österreich weiter verwenden? **Antwort:** Nur nach einer Gefahrenanalyse, wenn der Umbau über das hinausgeht, was der Hersteller vorsieht. Auch die nötigen Maßnahmen müssen umgesetzt sein (§ 35 Abs 2 ASchG). -/
theorem frage_maschine_umgebaut :
    benutzungErlaubt ⟨false, true, true, true, .nein, true, false, true, false⟩ = .ja ∧ benutzungErlaubt ⟨false, true, true, true, .nein, true, false, false, false⟩ = .nein := by decide

open ASchG.Arbeitsmittel in
/-- **Frage:** Darf ein Lehrling in Österreich eine gefährliche Maschine putzen, wenn er nicht besonders unterwiesen ist? **Antwort:** Nein, gefährliche Maschinen dürfen nur befugte und speziell unterwiesene Personen reinigen oder reparieren (§ 36 Abs 2 ASchG). Für Jugendliche gelten zusätzlich eigene Verbote, die hier nicht geprüft sind. -/
theorem frage_gefaehrliche_maschine_putzen : gefaehrlichesErlaubt .ja .reinigung true true false = .nein := by decide

/-! ## Prüfungen -/

open ASchG.ArbeitsmittelPruefung in
/-- **Frage:** Muss ich den Hubstapler in meinem Betrieb in Österreich prüfen lassen? **Antwort:** Ja, mindestens einmal im Kalenderjahr und längstens nach 15 Monaten, wenn für ihn keine Prüfpflicht nach dem Kraftfahrgesetz besteht (§ 37 ASchG, § 8 Arbeitsmittelverordnung). Besteht eine, ist nicht sicher, ob die jährliche Prüfung zusätzlich nötig ist. -/
theorem frage_stapler_pruefen : jaehrlichePruefung (.hubstapler false false) = .ja ∧ jaehrlichePruefung (.hubstapler true false) = .offen := by decide

open ASchG.ArbeitsmittelPruefung in
/-- **Frage:** Unsere Hebebühne wurde zuletzt am 5. November 2026 geprüft. Wann ist die nächste Prüfung in Österreich fällig? **Antwort:** Spätestens am 31. Dezember 2027. Die 15 Monate würden bis Februar 2028 reichen, aber es muss jedes Kalenderjahr eine Prüfung geben (§ 8 Arbeitsmittelverordnung). -/
theorem frage_hebebuehne_naechste_pruefung : jaehrlichePruefung .fahrzeughebebuehne = .ja ∧ naechstePruefungBis ⟨2026, 11, 5⟩ = ⟨2027, 12, 31⟩ := by decide +kernel

open ASchG.ArbeitsmittelPruefung in
/-- **Frage:** Bei der jährlichen Prüfung wurde am Garagentor der Firma ein Mangel gefunden. Muss das Tor in Österreich sofort stillstehen? **Antwort:** Ja, außer der Prüfer erlaubt die weitere Benutzung schriftlich im Prüfbefund und die betroffenen Beschäftigten wissen vom Mangel (§ 37 Abs 8 ASchG). -/
theorem frage_tor_mit_mangel : benutzbar (.maengel true false true) = false ∧ benutzbar (.maengel true true true) = true := by decide

open ASchG.ArbeitsmittelPruefung in
/-- **Frage:** Muss in Österreich jede Bohrmaschine in der Firma jedes Jahr geprüft werden? **Antwort:** Nein, auf der Liste für die jährliche Prüfung steht sie nicht (§ 8 Arbeitsmittelverordnung). Hat sie einen Schutzleiter, kann aber eine elektrische Prüfung nötig sein, in Arbeitsstätten meist spätestens alle fünf Jahre, in manchen Betrieben öfter (§ 9 Elektroschutzverordnung). Baustellen sind hier nicht geprüft. -/
theorem frage_bohrmaschine_pruefen : jaehrlichePruefung .handwerkzeug = .nein ∧ elektrischePruefung true false = true := by decide

/-! ## Chemikalien und andere gefährliche Stoffe -/

open ASchG.ArbeitsstoffeSchutz in
/-- **Frage:** In unserer Putzkammer steht eine Flasche mit Säure ohne Etikett. Darf ich sie in Österreich verwenden? **Antwort:** Nein, gefährliche Stoffe ohne die vorgeschriebene Kennzeichnung dürfen nicht verwendet werden (§ 44 Abs 5 ASchG). -/
theorem frage_flasche_ohne_etikett : verwendungErlaubt false true false = .nein := by decide

open ASchG.ArbeitsstoffeErsetzen in
/-- **Frage:** Mein Betrieb verwendet einen krebserzeugenden Stoff, obwohl es einen harmlosen Ersatz gibt. Ist das in Österreich erlaubt? **Antwort:** Nein, wenn der Ersatz ein gleichwertiges Ergebnis bringt. Dass er teurer ist, ändert daran nichts (§ 42 Abs 1 ASchG). -/
theorem frage_krebserzeugender_stoff_ersatz : verbotenWegenErsatz .krebserzeugend .ja .nein = .ja := by decide

open ASchG.ArbeitsstoffeErsetzen in
/-- **Frage:** Wir wollen in Österreich ab 1. März 2027 erstmals mit krank machenden Bakterien der Risikogruppe 2 in einem Forschungslabor arbeiten. Bis wann müssen wir das melden? **Antwort:** Spätestens am 30. Jänner 2027, das sind 30 Tage vorher, schriftlich beim Arbeitsinspektorat (§ 42 Abs 6 ASchG). -/
theorem frage_bakterien_im_labor_melden : meldung (.biologisch .zwei) true = .dreissigTageVorher ∧ meldenBis ⟨2027, 3, 1⟩ = ⟨2027, 1, 30⟩ := by decide +kernel

open ASchG.ArbeitsstoffeErsetzen in
/-- **Frage:** Unsere Firma soll in Österreich alte Asbestplatten entfernen. Müssen wir das vorher melden? **Antwort:** Ja, schriftlich beim Arbeitsinspektorat, vor jedem solchen Auftrag. Eine Ausnahme gibt es nur, wenn die Beschäftigten selten und wenig Staub ausgesetzt sind, der Grenzwert eingehalten wird und die Platten unbeschädigt sind und bleiben (§ 22 Grenzwerteverordnung). -/
theorem frage_asbestplatten_melden : asbestMelden .nein .ja .ja = .ja ∧ asbestMelden .ja .ja .ja = .nein := by decide

open ASchG.ArbeitsstoffeSchutz in
/-- **Frage:** Mein Chef gibt uns nur Masken gegen die Dämpfe, statt sie abzusaugen. Genügt das in Österreich? **Antwort:** Nein, wenn sich die Dämpfe dort absaugen lassen, wo sie entstehen. Masken kommen erst dazu, wenn Absaugen und Lüften nicht reichen (§ 43 Abs 2 ASchG). -/
theorem frage_maske_statt_absaugung : zuTreffen ⟨.ja, .ja, .ja, .ja⟩ .absaugen = .ja ∧ zuTreffen ⟨.ja, .ja, .ja, .ja⟩ .schutzausruestung = .nein := by decide

open ASchG.ArbeitsstoffeSchutz in
/-- **Frage:** Ich arbeite in Österreich in der Pflege und kann mich mit Hepatitis B anstecken. Muss der Arbeitgeber mir eine Impfung anbieten? **Antwort:** Ja, wenn die Gefahrenermittlung ein Risiko ergibt und es einen wirksamen Impfstoff gibt (§ 43 Abs 4 ASchG, § 5 Verordnung biologische Arbeitsstoffe). -/
theorem frage_impfung_in_der_pflege : impfungAnbieten .ja true = .ja := by decide

open ASchG.Grenzwerte in
/-- **Frage:** Bei uns wurde ein Grenzwert in der Luft überschritten. Was muss der Betrieb in Österreich tun? **Antwort:** Er muss sofort die Ursache suchen, sie beheben und danach neu messen (§ 46 Abs 7 ASchG). -/
theorem frage_grenzwert_ueberschritten : belastungOk (.mak 20) 21 .nein = .nein ∧ nachMessung 21 20 = .abhilfeUndNeuMessen := by decide

open ASchG.Arbeitsstoffverzeichnis in
/-- **Frage:** Ich habe in Österreich jahrelang mit krebserzeugenden Stoffen gearbeitet. Gibt es darüber Unterlagen? **Antwort:** Ja, der Betrieb muss ein Verzeichnis führen und Ihnen auf Verlangen eine Kopie Ihrer Daten geben. Danach hebt es die Unfallversicherung mindestens 40 Jahre auf (§ 47 ASchG). -/
theorem frage_krebserzeugende_stoffe_unterlagen :
    insVerzeichnis .krebserzeugend .keiner false = true ∧ kopieGeben true true = true ∧ nochBeiUnfallversicherung ⟨2027, 3, 10⟩ ⟨2060, 1, 1⟩ = some .ja := by decide +kernel

open ASchG.Arbeitsstoffe in
/-- **Frage:** Ist ein Stoff in Österreich auch dann gefährlich, wenn er nur nach dem alten Chemikalienrecht als giftig gilt? **Antwort:** Ja, aber nur bis 31. Mai 2027. Danach zählen die Gefahrenklassen der EU-Verordnung (§ 40 ASchG). Meist passt der Stoff auch dort hinein. -/
theorem frage_altes_chemikalienrecht :
    gefahr ⟨2027, 5, 31⟩ (.nurAltesRecht .gesundheitsgefaehrdend) = some .gesundheitsgefaehrdend ∧ gefahr ⟨2027, 6, 1⟩ (.nurAltesRecht .gesundheitsgefaehrdend) = none := by decide

end AustrianLawLean.Fragen.MaschinenUndGefaehrlicheStoffe
