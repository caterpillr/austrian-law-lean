import AustrianLawLean.OoeAufzG.Verfahren
import AustrianLawLean.TirAufzHG.Verfahren
import AustrianLawLean.NOeAufzO.Verfahren

/-!
# Fragen zum Einbau und Umbau von Aufzügen in Wien, Oberösterreich, Tirol und Niederösterreich

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AufzuegeVerfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** In einem Wiener Haus wird 2027 die Förderhöhe eines Aufzugs um einen Meter verkürzt. Ist das schon wegen der
    Förderhöhe eine wesentliche Änderung?
    **Antwort:** Nein. Die Ziffer über die Förderhöhe nennt nur die Erhöhung um mehr als 25 cm. Andere Ziffern des § 3 Abs 4 Wiener
    Aufzugsgesetz können trotzdem zutreffen. -/
theorem wien_foerderhoehe_verkuerzt :
    WrAufzG.Verfahren.wesentlich ⟨2027, 1, 1⟩ (.foerderhoehe 9000 8000) = some false := by decide

/-- **Frage:** Ein Wiener Aufzug soll ohne Wartefrist in Betrieb gehen. Genügt die vollständig belegte Anzeige mit dem Gutachten
    über die Abnahmeprüfung?
    **Antwort:** Ja, was § 8 betrifft. Daneben braucht der Aufzug eine Aufzugswärterin, einen Aufzugswärter oder ein
    Betreuungsunternehmen; fehlt das, ist er zu sperren (§ 12 Abs 1, § 13 Abs 3 Z 4 Wiener Aufzugsgesetz). -/
theorem wien_betrieb_mit_anzeige : WrAufzG.Verfahren.betriebZulaessig ⟨2027, 1, 1⟩ true true = some true := by decide

/-- **Frage:** Ihre Anzeige für einen neuen Aufzug in Oberösterreich war am Montag, 4. Jänner 2027, vollständig. Die Behörde
    untersagt nichts. Dürfen Sie am Dienstag, 2. März 2027, mit dem Bau beginnen?
    **Antwort:** Ja. Die acht Wochen sind am 1. März abgelaufen, und ohne Untersagung darf begonnen werden (§ 5 Abs 2 Oö.
    Aufzugsgesetz; vorausgesetzt ist, dass nichts anderes dagegen spricht). -/
theorem ooe_baubeginn_nach_frist :
    OoeAufzG.Verfahren.baubeginn ⟨2027, 1, 4⟩ ⟨2027, 3, 2⟩ false false = some .ja := by decide +kernel

/-- **Frage:** Sie bauen in Oberösterreich einen handbetriebenen Aufzug nur für Güter mit 25 kg Tragkraft ein. Entfällt die
    Anzeige? Er ist nicht Teil der Einreichunterlagen eines Bauvorhabens am Gebäude.
    **Antwort:** Nein. Die Ausnahme für kleine Güteraufzüge reicht nur bis 20 kg (§ 6). Eine eigene Anzeige entfiele nur, wenn
    der Aufzug in den Einreichunterlagen eines Gebäudebauvorhabens mitberücksichtigt wäre (§ 4 Abs 4). -/
theorem ooe_gueteraufzug_25kg :
    OoeAufzG.Verfahren.verfahren ⟨2027, 1, 1⟩ true true 25 false = some .anzeige := by decide

/-- **Frage:** In Tirol wird die Geschwindigkeit eines Aufzugs um 20 Prozent gesenkt. Ist das eine wesentliche Änderung?
    **Antwort:** Ja. § 4 Abs 2 lit d Tiroler Aufzugs- und Hebeanlagengesetz nennt jede Änderung um mehr als 10 Prozent. -/
theorem tir_langsamer :
    TirAufzHG.Verfahren.wesentlich ⟨2027, 1, 1⟩ (.geschwindigkeit 1000 800) = some .ja := by decide

/-- **Frage:** Sie ändern in Tirol etwas am Aufzug, das in der Liste des § 4 Abs 2 nicht vorkommt. Ist die Änderung dann
    jedenfalls unwesentlich?
    **Antwort:** Offen. Die Liste gilt ‚insbesondere‘, sie ist also nicht abschließend. -/
theorem tir_nicht_genannt : TirAufzHG.Verfahren.wesentlich ⟨2027, 1, 1⟩ .sonstige = some .offen := by decide

/-- **Frage:** In Niederösterreich wird 2027 ein Aufzug in einer gewerblichen Betriebsanlage eingebaut, die dem Gewerberecht
    unterliegt. Braucht er eine Baubewilligung nach der Aufzugsordnung?
    **Antwort:** Nein (§ 15 Abs 1 NÖ Aufzugsordnung 2016, seit 1. Jänner 2026). Bis Ende 2025 war sie nötig. -/
theorem noe_betriebsanlage :
    NOeAufzO.Verfahren.bewilligungspflichtig ⟨2027, 1, 1⟩ true .einbau = some .nein := by decide

/-- **Frage:** Bei der Abnahme eines Aufzugs in Niederösterreich findet sich ein Mangel, der die Betriebssicherheit gefährdet.
    Geht die Prüfung einfach weiter?
    **Antwort:** Nein. Sie ist zu unterbrechen und erst nach der Behebung fortzusetzen (§ 6 Abs 1). -/
theorem noe_abnahme_mangel : NOeAufzO.Verfahren.abnahme ⟨2027, 1, 1⟩ true true false = some .unterbrochen := by decide

end AustrianLawLean.Fragen.AufzuegeVerfahren
