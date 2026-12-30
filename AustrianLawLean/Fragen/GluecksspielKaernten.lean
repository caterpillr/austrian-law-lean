import AustrianLawLean.KrntSpAG.Salon
import AustrianLawLean.KrntSpAG.Ausspielbewilligung
import AustrianLawLean.KrntSpAG.Massnahmen
import AustrianLawLean.KrntSpAG.Strafen

/-!
# Fragen: Spielautomaten in Kärnten

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GluecksspielKaernten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.KrntSpAG

/-- **Frage:** Sie sind in Kärnten 17 Jahre alt und wollen mit einem Freund in einen Automatensalon gehen, nur zum Zuschauen. Dürfen
    Sie das?
    **Antwort:** Nein. Minderjährigen ist auch der Aufenthalt in einem Automatensalon für Glücksspielautomaten verboten
    (§ 14 Abs 2 K-SGAG). -/
theorem siebzehn_nur_zuschauen :
    (Salon.Besucher.mk ⟨2009, 6, 1⟩ .ja false .nein .nein .nein .nein).zutrittNichtEntgegen ⟨2026, 6, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie sind Polizistin in Kärnten und gehen nach Dienstschluss in Uniform in einen Automatensalon. Ist Ihnen das erlaubt?
    **Antwort:** Nein, in Dienstuniform ist der Zutritt nur im Dienst gestattet. Die Geschäftsleitung darf in begründeten
    Einzelfällen eine Ausnahme machen (§ 14 Abs 5 K-SGAG). -/
theorem uniform_nach_dienst :
    (Salon.Besucher.mk ⟨1990, 1, 1⟩ .ja true .nein .nein .ja .nein).zutrittNichtEntgegen ⟨2026, 5, 31⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie haben in einem Kärntner Automatensalon am 5. Mai 2025 Geld verloren, weil der Betreiber seine
    Spielerschutzpflichten verletzt hat. Können Sie den Verlust am 5. Mai 2028 noch gerichtlich geltend machen?
    **Antwort:** Ja, die Frist von drei Jahren läuft ab jedem Verlust, und der 5. Mai 2028 ist ein Freitag (§ 14 Abs 14 K-SGAG). -/
theorem verlust_noch_rechtzeitig :
    Salon.klageRechtzeitig (argKalender .offen) ⟨2025, 5, 5⟩ ⟨2028, 5, 5⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Sie haben bei der Befragung im Kärntner Automatensalon offensichtlich falsche Angaben zu Ihrem Einkommen gemacht und
    dann viel verloren. Haftet der Betreiber trotzdem?
    **Antwort:** Das ist offen. Der Gesetzeswortlaut zu falschen Angaben lässt sich in zwei Richtungen lesen (§ 14 Abs 14 K-SGAG). -/
theorem falsche_angaben_offen :
    (Salon.Verlust.mk ⟨2025, 5, 5⟩ .ja .ja .offensichtlichUnrichtig).haftet = some .offen := by
  decide +kernel

/-- **Frage:** Ihre Gesellschaft will in Kärnten zehn Glücksspielautomaten betreiben. Genügt ein eingezahltes Kapital von 80 000 Euro
    mit einer Sicherstellung von 16 000 Euro?
    **Antwort:** Ja, was Kapital und Sicherstellung betrifft: verlangt sind mindestens 8 000 Euro Kapital je Automat und 20 Prozent
    davon als Sicherstellung. Die übrigen Voraussetzungen müssen zusätzlich erfüllt sein (§ 9 Abs 2 K-SGAG). -/
theorem zehn_automaten_kapital :
    (Ausspielbewilligung.Bewerber.mk .ja .ja 8000000 1600000 10 .ja).nichtEntgegen ⟨2026, 3, 1⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Darf die Kärntner Landesregierung eine Ausspielbewilligung für Glücksspielautomaten auf fünfzehn Jahre erteilen?
    **Antwort:** Nein, die Dauer darf zehn Jahre nicht übersteigen (§ 9 Abs 5 K-SGAG). -/
theorem fuenfzehn_jahre_nein : Ausspielbewilligung.dauerZulaessig ⟨2026, 3, 1⟩ 180 = some false := by
  decide +kernel

/-- **Frage:** Ein Spielautomat von Ihnen wurde in Kärnten beschlagnahmt, und Sie wurden vor drei Jahren deswegen bestraft. Bekommen
    Sie den Automaten nach dem Spielautomatengesetz zurück?
    **Antwort:** Nein. Herausgegeben wird nur, wenn Sie in den letzten fünf Jahren nicht wegen einer Übertretung nach § 34 Abs 1
    bestraft wurden (§ 27 Abs 1 K-SGAG). -/
theorem automat_nach_strafe :
    (Massnahmen.Automat.mk false .nein (some ⟨2023, 3, 1⟩)).herauszugeben ⟨2026, 3, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage:** In einem in Kärnten beschlagnahmten Automaten liegen 500 Euro. Sie schulden dem Land 300 Euro Abgaben und 400 Euro
    Strafe. Bekommen Sie etwas von dem Geld zurück?
    **Antwort:** Nein. Zuerst werden die fälligen Abgaben getilgt, dann die offenen Strafen; von den 400 Euro Strafe sind damit 200
    Euro bezahlt und nichts bleibt übrig (§ 27 Abs 3 K-SGAG). -/
theorem geld_im_automaten :
    Massnahmen.geldVerwenden 50000 30000 40000 = ⟨30000, 20000, 0⟩ := by
  decide

/-- **Frage:** Sie überlassen in einem Kärntner Automatensalon Ihre Spielerkarte einer Freundin. Kann die Strafe 15 000 Euro betragen?
    **Antwort:** Nein, für das Überlassen oder die Benützung einer fremden Spielerkarte sind höchstens 10 000 Euro vorgesehen
    (§ 34 Abs 4a K-SGAG). -/
theorem spielerkarte_verleihen :
    Strafen.geldstrafeZulaessig ⟨2026, 3, 1⟩ .spielerkarte 1500000 = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.GluecksspielKaernten
