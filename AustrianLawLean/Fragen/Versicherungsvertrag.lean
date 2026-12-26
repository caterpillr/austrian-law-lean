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
/-- **Frage:** In Ihrer Polizze steht ein höherer Selbstbehalt als im Antrag. Sie haben es erst nach drei Monaten bemerkt. Gilt er? **Antwort:** Nein, wenn der Versicherer nicht auffällig auf genau diese Änderung hingewiesen hat. Dann gilt, was Sie beantragt haben.
    Hat er Sie richtig gewarnt, dass die Änderung ohne Widerspruch nach einem Monat gilt, ist es zu spät. -/
theorem frage_polizze_weicht_ab :
    let v : Datum := ⟨2026, 11, 2⟩
    wasGilt v .unguenstig ⟨true, true, false⟩ v none ⟨2027, 2, 2⟩ = some .antrag ∧
    wasGilt v .unguenstig ⟨true, false, true⟩ v none ⟨2027, 2, 2⟩ = some .antrag ∧
    wasGilt v .unguenstig ⟨true, true, true⟩ v none ⟨2027, 2, 2⟩ = some .polizze := by
  decide +kernel

open VersVG.Abschluss in
/-- **Frage:** Sie haben gestern auf dem Formular des Versicherers eine Haushaltsversicherung beantragt, heute brennt es. Die Polizze ist noch nicht da. Sind Sie versichert? **Antwort:** Ja, wenn der Versicherer nicht beweisen kann, dass er Sie vor dem späteren Beginn des Schutzes gewarnt hat. Bei einem selbst geschriebenen oder mündlichen Antrag gilt das nicht.
    Sie müssen noch an den Antrag gebunden sein, und der Versicherer muss solche Risiken sonst auch versichern. Haben Sie einen späteren Beginn beantragt, gibt es vorher keinen Schutz. -/
theorem frage_schaden_vor_polizze :
    let a : Antrag := ⟨true, false, false, .nein, ⟨2026, 11, 2⟩, none, none, .nein⟩
    sofortschutz a .ja ⟨2026, 11, 3⟩ = some .ja ∧
    sofortschutz { a with hinweisBewiesen := true } .ja ⟨2026, 11, 3⟩ = some .nein ∧
    sofortschutz { a with formblatt := false } .ja ⟨2026, 11, 3⟩ = some .nein ∧
    sofortschutz a .nein ⟨2026, 11, 3⟩ = some .nein ∧
    sofortschutz { a with nieVersichert := .ja } .ja ⟨2026, 11, 3⟩ = some .nein ∧
    sofortschutz { a with beginn := some ⟨2026, 12, 1⟩ } .ja ⟨2026, 11, 3⟩ = some .nein := by
  decide

open VersVG.Abschluss in
/-- **Frage:** Darf eine Versicherung Sie ablehnen, weil Sie eine Behinderung haben? **Antwort:** Nein, nicht allein deshalb. Nur wenn auch ein höherer Preis oder ein Ausschluss keinen brauchbaren Vertrag möglich macht, darf sie ablehnen.
    Ein Zuschlag ist erlaubt, wenn Ihre Gesundheit das Risiko wesentlich erhöht, und nur so hoch wie errechnet. Die Gründe muss sie schriftlich nennen. -/
theorem frage_versicherung_behinderung :
    let t : Datum := ⟨2026, 12, 1⟩
    ablehnungErlaubt t .ja .ja .nein .nein = some .nein ∧ ablehnungErlaubt t .ja .nein .ja .nein = some .ja ∧ ablehnungErlaubt t .ja .nein .nein .ja = some .ja ∧
    zuschlagErlaubt t .ja .ja 1200 1200 = some .ja ∧ zuschlagErlaubt t .ja .ja 1300 1200 = some .nein ∧ zuschlagErlaubt t .ja .nein 1200 1200 = some .nein ∧
    offengelegt ⟨true, true, false, false, false⟩ = false := by
  decide

open VersVG.RuecktrittAlt in
/-- **Frage:** Sie haben 2008 eine Unfallversicherung abgeschlossen und die Bedingungen nie bekommen. Auch über ein Rücktrittsrecht hat Ihnen niemand etwas gesagt. Können Sie heute noch zurücktreten? **Antwort:** Ja, wenn der Vertrag auf mindestens sechs Monate lief. Das alte Rücktrittsrecht läuft nicht ab, solange Bedingungen und Belehrung fehlen.
    Unsicher ist es, wenn Ihr eigener Makler den Antrag eingereicht hat; kamen die Bedingungen dann mit der Polizze, gibt es dieses Recht nicht. Schicken Sie den Rücktritt mit Unterschrift. Für Verträge ab 2019 gelten andere Regeln. -/
theorem frage_ruecktritt_nach_jahren :
    let a : Ablauf := ⟨⟨2008, 2, 1⟩, ⟨2008, 3, 3⟩, false, none, none, ⟨2026, 11, 2⟩, .unterschrieben⟩
    let m : Mangel := ⟨false, true, false, false, false⟩
    ruecktritt5b a m = some .wirksam ∧ ruecktritt5b { a with kurz := true } m = some .keinRecht ∧
    ruecktritt5b a { m with unmoeglich := true } = some .offen ∧ ruecktritt5b a { m with unmoeglich := true, mitPolizze := true } = some .keinRecht ∧
    ruecktritt5b { a with polizzeUndBelehrung := some ⟨2008, 3, 10⟩ } m = some .zuSpaet ∧
    ruecktritt5b { a with antrag := ⟨2019, 1, 7⟩, vertrag := ⟨2019, 1, 14⟩ } m = none := by
  decide +kernel

open VersVG.Faelligkeit in
/-- **Frage:** Die Versicherung prüft Ihren Schaden seit Monaten und meldet sich nicht. Können Sie etwas tun? **Antwort:** Ja. Fragen Sie zwei Monate nach Ihrer Forderung schriftlich, warum die Prüfung so lange dauert; endet diese Zeit an einem freien Tag, warten Sie sicherheitshalber den nächsten Werktag ab.
    Antwortet sie einen Monat lang nicht, ist das Geld fällig und Sie können klagen. Schon einen Monat nach der Schadensmeldung können Sie eine Teilzahlung verlangen, wenn feststeht, dass sie zahlen muss. -/
theorem frage_versicherung_schweigt :
    let f : Forderung := ⟨⟨2026, 3, 2⟩, none, none, some ⟨2026, 5, 5⟩, none⟩
    faellig f ⟨2026, 6, 5⟩ = some .nein ∧ faellig f ⟨2026, 6, 8⟩ = some .ja ∧
    faellig { f with geantwortet := some ⟨2026, 5, 20⟩ } ⟨2026, 6, 8⟩ = some .nein ∧
    faellig { f with gefragt := some ⟨2026, 4, 20⟩ } ⟨2026, 6, 8⟩ = some .nein ∧
    teilzahlung ⟨2026, 3, 2⟩ 0 true .ja ⟨2026, 4, 3⟩ = some .ja ∧ teilzahlung ⟨2026, 3, 2⟩ 0 true .nein ⟨2026, 4, 3⟩ = some .nein := by
  decide +kernel

open VersVG.Verjaehrung in
/-- **Frage:** Die Versicherung hat Ihren Schaden vor 13 Monaten abgelehnt. Können Sie noch klagen? **Antwort:** Nein, wenn sie die Ablehnung begründet und deutlich gewarnt hat, dass Sie binnen eines Jahres klagen müssen. Fehlt die Warnung oder die Begründung, haben Sie mindestens drei Jahre ab Fälligkeit.
    Das Jahr steht still, solange Sie über einen Vergleich verhandeln oder ohne Ihr Verschulden nicht klagen können; dann kann es noch reichen. Für Ablehnungen ab Juni 2027 gibt es die Jahresfrist nicht mehr. -/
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
/-- **Frage:** Darf die Versicherung bei Ihrem Arzt oder im Spital anrufen und Befunde verlangen? **Antwort:** Nein, nicht ohne Ihre Zustimmung. Bei direkter Abrechnung der Krankenversicherung mit dem Spital genügt aber Ihr Auftrag dazu.
    Haben Sie vorher allgemein zugestimmt, darf sie nur bei einem konkreten Schaden nach Diagnose, Art und Dauer der Behandlung fragen. Sie muss Ihnen jede solche Abfrage ankündigen, und Sie können 14 Tage lang widersprechen. Einen Gentest darf sie nie verwenden. -/
theorem frage_arzt_auskunft :
    let t : Datum := ⟨2026, 11, 17⟩; let z : Zustimmung := ⟨true, .text true, true, false⟩
    let a : Abfrage := ⟨true, true, some ⟨2026, 11, 2⟩, none, t⟩
    erlaubterWeg t (.dritte false) = some .nein ∧ erlaubterWeg t (.dritte true) = some .ja ∧
    erlaubterWeg t (.arzt z a) = some .ja ∧ erlaubterWeg t (.arzt z { a with verstaendigt := none }) = some .nein ∧
    erlaubterWeg t (.arzt z { a with widerspruch := some ⟨2026, 11, 16⟩ }) = some .nein ∧
    erlaubterWeg t (.arzt z { a with nurDiagnoseUndBehandlung := false }) = some .nein ∧
    direktHolen true true false true .leistungen = true ∧ direktHolen false true false true .leistungen = false ∧
    darfVerwenden t .anspruch .ja true = some .nein := by
  decide +kernel

open VersVG.Dauer in
/-- **Frage:** Ihre Versicherung ist in Konkurs. Sind Sie noch versichert? **Antwort:** Ja, noch einen Monat ab der Eröffnung des Konkurses, dann endet der Vertrag. Suchen Sie in dieser Zeit einen neuen Versicherer.
    Eine Lebensversicherung endet schon mit der Eröffnung. -/
theorem frage_versicherer_konkurs :
    let k : Datum := ⟨2026, 3, 2⟩
    bestehtNoch k false ⟨2026, 4, 2⟩ = some .ja ∧ bestehtNoch k false ⟨2026, 4, 3⟩ = some .nein ∧ bestehtNoch k true ⟨2026, 3, 3⟩ = some .nein := by
  decide

end AustrianLawLean.Fragen.Versicherungsvertrag
