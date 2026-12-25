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
/-- **Frage:** Ich habe eine 70 m² große Neubauwohnung in Wien, gefördert nach §§ 12 oder 15 mit Zusicherung im Jahr 2020.
    Darf der Vermieter 360 Euro Hauptmietzins im Monat verlangen, wenn man mit den Beträgen rechnet, die im Gesetz stehen?
    **Antwort:** Nein, wenn auf die Wohnung nach ihrem Nutzwert genau ihr Flächenanteil entfällt: 70 m² mal 4,97 Euro sind
    347,90 Euro. Bei höherem Nutzwert kann der Anteil höher sein. Gerechnet ohne Hochhaus, Baugruppe und Grundkostenanteil, für
    einen unbefristeten Vertrag während der Förderung. Die heutigen Beträge sind wertgesichert und weichen ab. -/
theorem neubau_360_euro :
    hoechstmietzinsZulaessig { musterLage with miete := 36000 } = some .nein := by decide

open AustrianLawLean.WWFSG.Mietzins in
/-- **Frage:** Dieselbe Wohnung ist auf Zeit vermietet (befristet). Darf der Vermieter dann die vollen 347,90 Euro verlangen?
    **Antwort:** Nein. Bei befristetem Hauptmietvertrag vermindert sich der Mietzins um ein Viertel, hier auf höchstens
    260,92 Euro. Das gilt bei einem Nutzwert im Verhältnis der Fläche und mit den Beträgen aus dem Gesetz; die heutigen sind
    wertgesichert und weichen ab. -/
theorem befristet_voll :
    hoechstmietzinsZulaessig { musterLage with befristung := .befristet } = some .nein ∧
    hoechstmietzinsZulaessig { musterLage with befristung := .befristet, miete := 26092 } = some .ja := by decide

open AustrianLawLean.WWFSG.Mietzins in
/-- **Frage:** Mein befristeter Vertrag wurde in einen unbefristeten umgewandelt, im Vertrag stand aber kein Vergleich der beiden
    Mieten. Zahle ich jetzt wieder die volle Miete? **Antwort:** Nein. Der Abschlag bleibt, wenn er nicht schriftlich und in
    Zahlen ausgewiesen war. -/
theorem umgewandelt_ohne_ausweis :
    hoechstmietzinsZulaessig { musterLage with befristung := .umgewandelt false } = some .nein := by decide

open AustrianLawLean.WWFSG.Mietzins in
/-- **Frage:** In meiner nach einer Sanierung geförderten Wohnung mit vereinbarter Deckungsmiete wird ein Beitrag für künftige
    Erhaltungsarbeiten verlangt, obwohl wir dazu nichts vereinbart haben. Ist dieser Beitrag zulässig? **Antwort:** Nein, dafür
    braucht es eine Vereinbarung (OGH RS0131182); das gilt für Verträge, die nicht dem
    Wohnungsgemeinnützigkeitsgesetz unterliegen. Erhöhungen nach dem Mietrechtsgesetz oder dem Wohnungsgemeinnützigkeitsgesetz
    sind eine andere Frage. -/
theorem evb_ohne_vereinbarung : evbSanierungZulaessig true true false false .unbefristet 2000 7000 1000 1000 = some false := by
  decide

open AustrianLawLean.WWFSG.Darlehenskuendigung in
/-- **Frage:** Die Stadt Wien hat meine geförderte Wohnung angemietet und an eine betreute Person überlassen. Muss ein
    Darlehensvertrag nach heutigem Gesetz dafür eine Kündigung wegen Nichtverwendung vorsehen? **Antwort:** Nein, seit
    1. Jänner 2025 ist das eine Ausnahme. Was in einem älteren Vertrag steht, kann abweichen. -/
theorem stadt_wien_2026 : nichtverwendung ⟨2026, 6, 1⟩ .nein .stadtWien = some .nein := by decide

open AustrianLawLean.WWFSG.Darlehenskuendigung in
/-- **Frage:** Gilt dasselbe auch für einen Sachverhalt im Jahr 2024? **Antwort:** Nein. 2024 gab es die Ausnahme für die Stadt
    Wien noch nicht; damals lag ein Grund vor, den der Vertrag vorsehen musste. -/
theorem stadt_wien_2024 : nichtverwendung ⟨2024, 6, 1⟩ .nein .stadtWien = some .ja := by decide

open AustrianLawLean.WWFSG.Darlehenskuendigung in
/-- **Frage:** Ich habe mein gefördertes Haus ohne Zustimmung des Landes verkauft. Ist das ein Grund, den der Darlehensvertrag als
    Kündigungsgrund vorsehen muss? **Antwort:** Ja. -/
theorem verkauf_ohne_zustimmung : grundVorhanden1 (.uebertragung true false) = .ja := by decide

open AustrianLawLean.WWFSG.Darlehenskuendigung in
/-- **Frage:** Kann das Land das Darlehen ohne Kündigung fällig stellen, wenn mein Haus zwangsversteigert wird und dadurch
    schutzwürdige Interessen der Bewohner gefährdet wären? **Antwort:** Offen. Der Satz sagt nicht eindeutig, ob die Schutzklausel auch für die
    Zwangsversteigerung gilt. -/
theorem zwangsversteigerung_gefaehrdet : faelligstellbar .zwangsverwaltungOderVersteigerung .ja = .offen := by decide

open AustrianLawLean.WWFSG.Veraeusserung in
/-- **Frage:** Das Land bietet mir an, mein Darlehen aus der Wohnbauförderung 1984 für meine Eigentumswohnung um 80 Prozent des
    Restes zu verkaufen. Ist das Entgelt angemessen? **Antwort:** Ja. -/
theorem verkauf_achtzig : jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨2010, 1, 1⟩ .eigentum .wfg1984 0 800000 1000000 = some .ja := by
  decide

open AustrianLawLean.WWFSG.Veraeusserung in
/-- **Frage:** Ist ein Verkauf um 70 Prozent bei derselben Wohnung damit unangemessen? **Antwort:** Offen. Das Gesetz nennt nur,
    was jedenfalls angemessen ist. -/
theorem verkauf_siebzig : jedenfallsAngemessen ⟨2026, 1, 1⟩ ⟨2010, 1, 1⟩ .eigentum .wfg1984 0 700000 1000000 = some .offen := by
  decide

end AustrianLawLean.Fragen.WWFSGMietzins
