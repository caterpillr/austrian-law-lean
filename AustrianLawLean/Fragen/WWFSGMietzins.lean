import AustrianLawLean.WWFSG.Mietzins
import AustrianLawLean.WWFSG.Darlehenskuendigung
import AustrianLawLean.WWFSG.Veraeusserung

/-!
# Fragen zu Mietzins, Darlehenskündigung und Darlehensverkauf nach dem WWFSG

Beispielfragen an die Module `WWFSG/Mietzins`, `WWFSG/Darlehenskuendigung` und `WWFSG/Veraeusserung`. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.WWFSGMietzins

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

open AustrianLawLean.WWFSG.Mietzins in
open AustrianLawLean.WWFSG.Mietzins in
/-- **Frage:** Sie mieten in Wien eine 70 m² große geförderte Neubauwohnung, deren Förderung 2020 zugesichert wurde. Darf Ihr
    Vermieter 2026 360 € Hauptmiete im Monat verlangen?
    **Antwort:** Ja, wenn Ihr Vertrag unbefristet ist: Die Stadt Wien nennt für 2026 höchstens 6,55 € je Quadratmeter, also
    458,50 €, wenn auf Ihre Wohnung genau ihr Flächenanteil entfällt. Bei befristetem Vertrag sind es um ein Viertel weniger,
    rund 343,87 €, und 360 € sind zu viel. Steht in der Förderungszusicherung ein niedrigerer Betrag, gilt dieser. -/
theorem neubau_360_euro :
    hoechstmietzinsZulaessig { musterLage2026 with miete := 36000 } = some .ja ∧
    hoechstmietzinsZulaessig { musterLage2026 with befristung := .befristet, miete := 36000 } = some .nein := by decide

open AustrianLawLean.WWFSG.Mietzins in
/-- **Frage:** Sie mieten in Wien eine geförderte Wohnung, Ihr befristeter Vertrag wurde unbefristet, und die beiden Mieten
    standen nicht schriftlich nebeneinander. Darf Ihr Vermieter jetzt wieder die volle Miete verlangen?
    **Antwort:** Nein, der Abschlag von einem Viertel bleibt dann während der Förderung. Er fällt nur weg, wenn der Vertrag beide
    Beträge in Zahlen gegenübergestellt hat. -/
theorem umgewandelt_ohne_ausweis :
    hoechstmietzinsZulaessig { musterLage2026 with befristung := .umgewandelt false, miete := 45850 } = some .nein := by decide

open AustrianLawLean.WWFSG.Mietzins in
/-- **Frage:** Sie mieten in Wien eine nach Sanierung geförderte Wohnung mit kostendeckender Miete, und während der Förderung
    soll ein Beitrag für künftige Erhaltungsarbeiten eingehoben werden, obwohl nichts vereinbart ist. Ist das zulässig?
    **Antwort:** Nein, dafür braucht es eine Vereinbarung, so der Oberste Gerichtshof. Für Verträge, die dem
    Wohnungsgemeinnützigkeitsgesetz unterliegen, gelten andere Regeln. -/
theorem evb_ohne_vereinbarung : evbSanierungZulaessig ⟨2026, 1, 1⟩ true true false false .unbefristet 2000 7000 1000 1000 = some false := by
  decide

open AustrianLawLean.WWFSG.Darlehenskuendigung in
/-- **Frage:** Die Stadt Wien mietet 2026 Ihre geförderte Wohnung, deren Förderung 2020 zugesichert wurde, und überlässt sie
    einer betreuten Person. Muss der Darlehensvertrag dafür eine Kündigung vorsehen?
    **Antwort:** Ja, für vor 2025 zugesicherte Förderungen gilt die neue Ausnahme für die Stadt Wien nicht. Wurde die Förderung ab
    2025 zugesichert, ist es kein Kündigungsgrund. -/
theorem stadt_wien_zusicherung :
    nichtverwendung ⟨2026, 6, 1⟩ ⟨2020, 5, 1⟩ .nein .stadtWien = some .ja ∧
    nichtverwendung ⟨2026, 6, 1⟩ ⟨2025, 5, 1⟩ .nein .stadtWien = some .nein := by decide

open AustrianLawLean.WWFSG.Darlehenskuendigung in
/-- **Frage:** Sie haben Ihr in Wien gefördertes Haus ohne Zustimmung des Landes verkauft. Muss der Darlehensvertrag dafür eine
    Kündigung des Förderungsdarlehens vorsehen?
    **Antwort:** Ja, der Verkauf ohne Zustimmung gehört zu den Kündigungsgründen. Die Kündigungsfrist beträgt mindestens sechs
    Monate. -/
theorem verkauf_ohne_zustimmung : grundVorhanden1 (.uebertragung true false) = .ja := by decide

open AustrianLawLean.WWFSG.Darlehenskuendigung in
/-- **Frage:** Ihr in Wien gefördertes Haus wird zwangsversteigert, und die Bewohner wären dabei gefährdet. Kann das Land das
    Förderungsdarlehen sofort ohne Kündigung zurückverlangen?
    **Antwort:** Offen, weil das Gesetz nicht klar sagt, ob der Schutz der Bewohner auch bei einer Versteigerung gilt. Holen Sie
    Rechtsberatung ein, bevor Sie etwas unternehmen. -/
theorem zwangsversteigerung_gefaehrdet : faelligstellbar .zwangsverwaltungOderVersteigerung .ja = .offen := by decide

open AustrianLawLean.WWFSG.Veraeusserung in
/-- **Frage:** Das Land Wien bietet Ihnen an, Ihr Wohnbaudarlehen aus 1984 für Ihre Eigentumswohnung um 80 Prozent der
    Restschuld zu erwerben. Ist das angemessen?
    **Antwort:** Ja, ein Preis von 80 Prozent gilt nach dem Gesetz jedenfalls als angemessen. Ob ein niedrigerer Preis, etwa
    70 Prozent, auch angemessen ist, ist offen, weil das Gesetz dazu nichts sagt. -/
theorem verkauf_achtzig : jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨2010, 1, 1⟩ .eigentum .wfg1984 0 800000 1000000 = some .ja ∧
    jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨2010, 1, 1⟩ .eigentum .wfg1984 0 700000 1000000 = some .offen := by decide

end AustrianLawLean.Fragen.WWFSGMietzins
