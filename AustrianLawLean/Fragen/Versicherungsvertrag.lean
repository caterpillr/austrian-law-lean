import AustrianLawLean.VersVG.Abschluss
import AustrianLawLean.VersVG.Dauer
import AustrianLawLean.VersVG.Faelligkeit
import AustrianLawLean.VersVG.Gesundheitsdaten
import AustrianLawLean.VersVG.RuecktrittAlt
import AustrianLawLean.VersVG.Verjaehrung

/-!
# Fragen: Versicherungsvertrag

Beispielfragen zu `VersVG.Form`, `Abschluss`, `Versicherungsschein`, `RuecktrittAlt`, `Faelligkeit`, `Verjaehrung`, `Dauer` und `Gesundheitsdaten` (§§ 1 bis 15b VersVG).
Die Antworten gelten im Modell; Annahmen und offene Punkte stehen im Kopf dieser Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Versicherungsvertrag

open AustrianLawLean.Grundlagen (Datum)

open VersVG.Versicherungsschein in
/-- **Frage:** In meiner Polizze steht ein höherer Selbstbehalt als im Antrag. Ich habe es erst nach drei Monaten bemerkt. Gilt er? **Antwort:** Nein, wenn der Versicherer nicht auffällig auf genau diese Änderung hingewiesen hat (§ 5 VersVG).
    Dann gilt, was du beantragt hast. Hat er dich richtig gewarnt, dass die Änderung ohne Widerspruch nach einem Monat gilt, ist es zu spät. -/
theorem frage_polizze_weicht_ab :
    let v : Datum := ⟨2026, 11, 2⟩
    wasGilt v .unguenstig ⟨true, true, false⟩ v none ⟨2027, 2, 2⟩ = some .antrag ∧
    wasGilt v .unguenstig ⟨true, false, true⟩ v none ⟨2027, 2, 2⟩ = some .antrag ∧
    wasGilt v .unguenstig ⟨true, true, true⟩ v none ⟨2027, 2, 2⟩ = some .polizze := by
  decide +kernel

open VersVG.Abschluss in
/-- **Frage:** Ich habe gestern eine Haushaltsversicherung beantragt, heute brennt es. Die Polizze ist noch nicht da. Bin ich versichert? **Antwort:** Ja, wenn dich der Versicherer nicht nachweislich gewarnt hat, dass der Schutz erst später beginnt (§ 1a Abs 2 VersVG).
    Du musst noch an den Antrag gebunden sein, und der Versicherer muss solche Risiken sonst auch versichern. Hast du einen späteren Beginn beantragt, gibt es vorher keinen Schutz. -/
theorem frage_schaden_vor_polizze :
    let a : Antrag := ⟨false, false, .nein, ⟨2026, 11, 2⟩, none, none, .nein⟩
    sofortschutz a .ja ⟨2026, 11, 3⟩ = some .ja ∧
    sofortschutz { a with hinweisBewiesen := true } .ja ⟨2026, 11, 3⟩ = some .nein ∧
    sofortschutz a .nein ⟨2026, 11, 3⟩ = some .nein ∧
    sofortschutz { a with nieVersichert := .ja } .ja ⟨2026, 11, 3⟩ = some .nein ∧
    sofortschutz { a with beginn := some ⟨2026, 12, 1⟩ } .ja ⟨2026, 11, 3⟩ = some .nein := by
  decide

open VersVG.Abschluss in
/-- **Frage:** Darf mich eine Versicherung ablehnen, weil ich eine Behinderung habe? **Antwort:** Nein, nicht allein deshalb (§ 1d Abs 2 VersVG). Nur wenn auch ein höherer Preis oder ein Ausschluss keinen brauchbaren Vertrag möglich macht, darf sie ablehnen.
    Ein Zuschlag ist erlaubt, wenn deine Gesundheit das Risiko wesentlich erhöht, und nur so hoch wie errechnet. Die Gründe muss sie schriftlich nennen. -/
theorem frage_behinderung :
    let t : Datum := ⟨2026, 12, 1⟩
    ablehnungErlaubt t .ja .ja .nein .nein = some .nein ∧ ablehnungErlaubt t .ja .nein .ja .nein = some .ja ∧ ablehnungErlaubt t .ja .nein .nein .ja = some .ja ∧
    zuschlagErlaubt t .ja .ja 1200 1200 = some .ja ∧ zuschlagErlaubt t .ja .ja 1300 1200 = some .nein ∧ zuschlagErlaubt t .ja .nein 1200 1200 = some .nein ∧
    offengelegt ⟨true, true, false, false, false⟩ = false := by
  decide

open VersVG.RuecktrittAlt in
/-- **Frage:** Ich habe 2008 eine Unfallversicherung abgeschlossen und die Bedingungen nie bekommen. Auch über ein Rücktrittsrecht hat mir niemand etwas gesagt. Kann ich heute noch zurücktreten? **Antwort:** Ja, das Rücktrittsrecht nach dem alten § 5b VersVG läuft nicht ab, solange Bedingungen und Belehrung fehlen.
    Schick den Rücktritt mit Unterschrift. Bei einer Laufzeit unter sechs Monaten gab es dieses Recht nicht. Für Verträge ab 2019 gilt § 5c. -/
theorem frage_ruecktritt_nach_jahren :
    let a : Ablauf := ⟨⟨2008, 2, 1⟩, ⟨2008, 3, 3⟩, false, none, none, ⟨2026, 11, 2⟩, .unterschrieben⟩
    let m : Mangel := ⟨false, true, false, false⟩
    ruecktritt5b a m = some .wirksam ∧ ruecktritt5b { a with kurz := true } m = some .keinRecht ∧
    ruecktritt5b { a with polizzeUndBelehrung := some ⟨2008, 3, 10⟩ } m = some .zuSpaet ∧
    ruecktritt5b { a with antrag := ⟨2019, 1, 7⟩, vertrag := ⟨2019, 1, 14⟩ } m = none := by
  decide +kernel

open VersVG.Faelligkeit in
/-- **Frage:** Die Versicherung prüft meinen Schaden seit Monaten und meldet sich nicht. Was kann ich tun? **Antwort:** Frag zwei Monate nach deiner Forderung schriftlich, warum die Prüfung so lange dauert (§ 11 Abs 1 VersVG). Antwortet sie einen Monat lang nicht, ist das Geld fällig und du kannst klagen.
    Schon einen Monat nach der Schadensmeldung kannst du eine Teilzahlung verlangen, wenn feststeht, dass sie zahlen muss. -/
theorem frage_versicherung_schweigt :
    let f : Forderung := ⟨⟨2026, 3, 2⟩, none, none, some ⟨2026, 5, 4⟩, none⟩
    faellig f ⟨2026, 6, 5⟩ = some .nein ∧ faellig f ⟨2026, 6, 8⟩ = some .ja ∧
    faellig { f with geantwortet := some ⟨2026, 5, 20⟩ } ⟨2026, 6, 8⟩ = some .nein ∧
    faellig { f with gefragt := some ⟨2026, 4, 20⟩ } ⟨2026, 6, 8⟩ = some .nein ∧
    teilzahlung ⟨2026, 3, 2⟩ 0 true .ja ⟨2026, 4, 3⟩ = some .ja ∧ teilzahlung ⟨2026, 3, 2⟩ 0 true .nein ⟨2026, 4, 3⟩ = some .nein := by
  decide +kernel

open VersVG.Verjaehrung in
/-- **Frage:** Die Versicherung hat meinen Schaden vor 13 Monaten abgelehnt. Kann ich noch klagen? **Antwort:** Nein, wenn sie die Ablehnung begründet und deutlich gewarnt hat, dass du binnen eines Jahres klagen musst (§ 12 Abs 3 VersVG). Fehlt die Warnung oder die Begründung, gilt diese Frist nicht.
    Dann hast du mindestens drei Jahre ab Fälligkeit. Haben Vergleichsgespräche die Frist angehalten, kann es noch reichen. Für Ablehnungen ab Juni 2027 gibt es die Jahresfrist nicht mehr. -/
theorem frage_klage_nach_ablehnung :
    let e : Ablehnung := ⟨⟨2025, 11, 3⟩, .text true, true, true, true⟩
    let f : Klagefrist := ⟨⟨2020, 1, 1⟩, true, e, 0, true, false⟩
    klageZuSpaet f ⟨2026, 12, 3⟩ = some .ja ∧ klageZuSpaet { f with ablehnung := { e with warnung := false } } ⟨2026, 12, 3⟩ = some .nein ∧
    klageZuSpaet { f with ablehnung := { e with tatsache := false } } ⟨2026, 12, 3⟩ = some .nein ∧
    klageZuSpaet { f with gehemmteTage := 60 } ⟨2026, 12, 3⟩ = some .nein ∧
    klageZuSpaet { f with ablehnung := { e with zugang := ⟨2027, 6, 1⟩ } } ⟨2028, 7, 3⟩ = some .nein ∧
    verjaehrt ⟨⟨2020, 1, 1⟩, false, ⟨2025, 11, 3⟩, some ⟨2025, 10, 1⟩, some { e with warnung := false }, false⟩ ⟨2028, 11, 3⟩ = some .nein := by
  decide +kernel

open VersVG.Gesundheitsdaten in
/-- **Frage:** Darf die Versicherung bei meinem Arzt anrufen und Befunde verlangen? **Antwort:** Nein, nicht ohne deine ausdrückliche Zustimmung (§ 11a VersVG). Entweder stimmst du für diesen einen Fall zu, oder du hast vorher allgemein zugestimmt.
    Bei einer allgemeinen Zustimmung muss sie dir jede Abfrage ankündigen, und du kannst 14 Tage lang widersprechen. Einen Gentest darf sie nie verwenden. -/
theorem frage_arzt_auskunft :
    let t : Datum := ⟨2026, 11, 17⟩; let z : Zustimmung := ⟨true, .text true, true, false⟩
    let a : Abfrage := ⟨true, some ⟨2026, 11, 2⟩, none, t⟩
    erlaubterWeg t (.dritte false) = some .nein ∧ erlaubterWeg t (.dritte true) = some .ja ∧
    erlaubterWeg t (.arzt z a) = some .ja ∧ erlaubterWeg t (.arzt z { a with verstaendigt := none }) = some .nein ∧
    erlaubterWeg t (.arzt z { a with widerspruch := some ⟨2026, 11, 16⟩ }) = some .nein ∧
    darfVerwenden t .anspruch .ja true = some .nein := by
  decide +kernel

open VersVG.Dauer in
/-- **Frage:** Meine Versicherung ist in Konkurs. Bin ich noch versichert? **Antwort:** Ja, noch einen Monat ab der Eröffnung des Konkurses, dann endet der Vertrag (§ 13 VersVG). Such dir in dieser Zeit einen neuen Versicherer.
    Eine Lebensversicherung endet sofort mit der Eröffnung (§ 311 VAG 2016). -/
theorem frage_versicherer_konkurs :
    let k : Datum := ⟨2026, 3, 2⟩
    bestehtNoch k false ⟨2026, 4, 2⟩ = some .ja ∧ bestehtNoch k false ⟨2026, 4, 3⟩ = some .nein ∧ bestehtNoch k true ⟨2026, 3, 3⟩ = some .nein := by
  decide

end AustrianLawLean.Fragen.Versicherungsvertrag
