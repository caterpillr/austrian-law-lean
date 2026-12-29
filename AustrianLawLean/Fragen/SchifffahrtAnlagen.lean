import AustrianLawLean.SchFG.Anlagen
import AustrianLawLean.SchFG.Treppelwege
import AustrianLawLean.SchFG.Untersuchung
import AustrianLawLean.SchFG.Tauglichkeit

/-!
# Fragen: Treppelweg, Steg und Hafen, Bootsprüfung und Verlängerung

Beispielfragen an die Module `SchFG.Treppelwege`, `SchFG.Anlagen`, `SchFG.Untersuchung` und `SchFG.Tauglichkeit`. Die Antworten
gelten im Modell (siehe Dateikopf der Module) für den Stichtag 1. Juli 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchifffahrtAnlagen

open AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.SchFG.Treppelwege in
/-- **Frage:** Darf ich mit dem Fahrrad auf einem Treppelweg an der Donau fahren? **Antwort:** Offen. Das Gesetz nennt Radfahren
nicht; es braucht eine Verordnung, die es gestattet (§ 36 Abs 1 und 2). -/
theorem frage_radfahren_treppelweg : benuetzungVorgesehen ⟨2026, 7, 1⟩ .anderer .offen .nein = some .offen := by decide

open AustrianLawLean.SchFG.Treppelwege in
/-- **Frage:** Darf die Rettung einen Treppelweg benützen, auch wenn keine Verordnung das erlaubt? **Antwort:** Ja. Rettungs- und
Feuerlöschzwecke stehen im Gesetz selbst (§ 36 Abs 1 Z 3). -/
theorem frage_rettung_treppelweg : benuetzungVorgesehen ⟨2026, 7, 1⟩ .rettungFeuer .nein .nein = some .ja := by decide

/-- Eine Sportanlage, deren Fertigstellungsfrist noch läuft und die noch nicht begonnen ist. -/
def bootsstegImBau : AustrianLawLean.SchFG.Anlagen.Stand :=
  { AustrianLawLean.SchFG.Anlagen.musterStand with
    begonnen := none
    fertig := none
    sportanlage := true
    fristBauvollendung := ⟨2027, 3, 31⟩ }

open AustrianLawLean.SchFG.Anlagen in
/-- **Frage:** Ich baue an der Donau eine bewilligte Sportanlage (etwa einen Bootssteg) und habe noch nicht begonnen. Erlischt die Bewilligung, weil ich
die Frist für den Baubeginn versäumt habe? **Antwort:** Nein. Bei Sportanlagen setzt die Behörde nur eine Frist für die
Fertigstellung (§ 51 Abs 3, § 55 Abs 1 Z 5). Dient der Steg auch gewerblichen Zwecken, ist er keine Sportanlage. -/
theorem frage_sportanlage_baubeginn :
    erloschen ⟨2026, 7, 1⟩ bootsstegImBau .keine {} = some .nein := by decide

open AustrianLawLean.SchFG.Anlagen in
/-- **Frage:** Mein bewilligter Steg an der Donau wurde vor vier Jahren durch Hochwasser zerstört und ist seither unbenützbar. Gilt die Bewilligung noch?
**Antwort:** Nein. Nach mehr als drei Jahren Unterbrechung ist sie erloschen (§ 55 Abs 1 Z 6). -/
theorem frage_zerstoerter_steg :
    erloschen ⟨2026, 7, 1⟩ { musterStand with unterbrochenDurchZerstoerungSeit := some ⟨2022, 6, 1⟩ } .keine {} = some .ja := by
  decide

open AustrianLawLean.SchFG.Untersuchung in
/-- **Frage:** Mein Frachtschiff trägt 20 Tonnen. Brauche ich für die Donau einen Eichschein? **Antwort:** Nein. Bis einschließlich
20 Tonnen Tragfähigkeit ist ein Güterschiff ausgenommen (§ 92 Abs 1 Z 2). -/
theorem frage_eichschein_zwanzig_tonnen :
    eichscheinErforderlich ⟨2026, 7, 1⟩ { musterEichfahrzeug with tragfaehigkeitKg := 20000 } = some false := by decide

open AustrianLawLean.SchFG.Untersuchung in
/-- **Frage:** Ich bin umgezogen. Muss ich das der Schifffahrtsbehörde melden, wenn mein Boot zugelassen ist? **Antwort:** Ja,
unverzüglich, mit den Nachweisen und der Zulassung (§ 105 Abs 1). -/
theorem frage_umzug_melden : anzeigepflichtig ⟨2026, 7, 1⟩ .hauptwohnsitzOderSitz = some true := by decide

open AustrianLawLean.SchFG.Tauglichkeit in
/-- **Frage:** Ich will meinen befristeten Befähigungsausweis (etwa ein Schiffsführerpatent) verlängern. Reicht dafür der Nachweis,
dass ich geistig und körperlich geeignet bin? **Antwort:** Ja, für die Ausweise des 3. Hauptstücks (etwa das Schiffsführerpatent
10 m oder 20 m): auf Antrag mit diesem Nachweis und gegen Rückgabe des alten Ausweises (§ 152). Für Unionsbefähigungszeugnisse gilt
§ 137, für alte Ausweise bleibt § 156 unberührt. -/
theorem frage_ausweis_verlaengern : verlaengerungsnachweis ⟨2026, 7, 1⟩ .sonstigerAusweis = some .eignung := by decide

open AustrianLawLean.SchFG.Tauglichkeit in
/-- **Frage:** Ich habe schon ein entsprechendes Befähigungszeugnis für Schiffsführer. Habe ich Anspruch, noch einmal zur Prüfung
zugelassen zu werden? **Antwort:** Nein (§ 133 Abs 3). -/
theorem frage_schifffahrtanlagen_zweite_pruefung :
    zulassungUnion ⟨2026, 7, 1⟩ .zeugnis musterVoraussetzungen true = some .keinAnspruch := by decide

end AustrianLawLean.Fragen.SchifffahrtAnlagen
