import AustrianLawLean.FinStrG.Eingangsabgaben
import AustrianLawLean.FinStrG.Hinterziehung
import AustrianLawLean.FinStrG.Monopol
import AustrianLawLean.FinStrG.Ordnungswidrigkeiten
import AustrianLawLean.FinStrG.Qualifikation
import AustrianLawLean.FinStrG.Verfallsdrohung

/-!
# Fragen: Finanzstrafrecht, einzelne Finanzvergehen

Beispielfragen zu §§ 33 bis 52 FinStrG. Die Antworten gelten im Modell (siehe Kopf der Module in `FinStrG/`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FinanzstrafrechtDelikte

open FinStrG

/-- **Frage:** Ich habe unverzollte Zigaretten gekauft und wusste das. Der Schmuggler ist unbekannt. Kann ich trotzdem bestraft werden?
    **Antwort:** Ja, wegen Abgabenhehlerei (§ 37 Finanzstrafgesetz). Dass der Schmuggler nicht bestraft werden kann, hilft Ihnen nicht. Die Geldstrafe geht bis zum Doppelten der Abgaben auf die Ware, bei 500 Euro also bis 1 000 Euro, und die
    Zigaretten verfallen. Eine Strafe wegen Monopolhehlerei kann dazukommen (§ 46), wenn Sie nicht schon am verbotenen Handel selbst beteiligt waren. Haben Sie nur grob fahrlässig nicht nachgedacht, geht die Strafe bis zum Einfachen; bei leichter Unachtsamkeit gibt es keine. -/
theorem frage_geschmuggelte_zigaretten :
    let kauf := Eingangsabgaben.musterKauf
    Eingangsabgaben.hehlerei ⟨2026, 3, 2⟩ kauf = .vorsaetzlich ∧ ((Eingangsabgaben.hehlerei ⟨2026, 3, 2⟩ kauf).delikt 50000).map (Strafrahmen.geldstrafeHoechstCent · 50000) = some 100000 ∧
    ((Eingangsabgaben.hehlerei ⟨2026, 3, 2⟩ { kauf with schuld := .grobFahrlaessig }).delikt 50000).map (Strafrahmen.geldstrafeHoechstCent · 50000) = some 50000 ∧ Eingangsabgaben.hehlerei ⟨2026, 3, 2⟩ { kauf with schuld := .leichtFahrlaessig } = .keine ∧
    Verfallsdrohung.drohung (.abgabenhehlerei false) .hehlerei false .sache = true ∧ Monopol.monopolhehlerei ⟨2026, 3, 2⟩ .ja .nein .gekauft .vorsatz = .vorsaetzlich := by
  decide +kernel

/-- **Frage:** Ich habe an der Grenze vergessen, mein Bargeld anzumelden. Was droht mir?
    **Antwort:** Wenn Sie es hätten anmelden müssen, eine Geldstrafe bis 10 000 Euro, auch bei bloßer Unachtsamkeit. Haben Sie es absichtlich verschwiegen, bis 100 000 Euro (§ 48b Finanzstrafgesetz). Das Geld selbst verfällt nach diesem Gesetz nicht;
    andere Gesetze sind hier nicht geprüft. -/
theorem frage_bargeld_nicht_angemeldet :
    Ordnungswidrigkeiten.hoechstBeispiel ⟨2026, 3, 2⟩ .barmittelAnmeldung .leichtFahrlaessig = some 1000000 ∧ Ordnungswidrigkeiten.hoechstBeispiel ⟨2026, 3, 2⟩ .barmittelAnmeldung .vorsatz = some 10000000 ∧
    Verfallsdrohung.drohung (.barmittel true) .andere false .sache = false := by
  decide +kernel

/-- **Frage:** Ich habe 2026 in der Steuererklärung meiner GmbH für 2025 einen Verlust von 100 000 Euro erfunden, aber noch keine Steuer gespart. Ist das schon strafbar?
    **Antwort:** Ja. Seit 2026 ist die Tat vollendet, sobald der Bescheid mit dem falschen Verlust bekanntgegeben ist, auch ohne Steuerersparnis (§ 33 Abs 3a Finanzstrafgesetz). Die Strafe richtet sich nach der Steuer, die auf einen gleich hohen Gewinn anfiele:
    23 % sind 23 000 Euro, die Geldstrafe geht bis 46 000 Euro. Ist der Bescheid noch nicht da, kann es ein strafbarer Versuch sein. Ob Sie straffrei werden, wenn Sie die Erklärung richtigstellen, hängt von den Voraussetzungen für den Rücktritt und die Selbstanzeige ab (§§ 14 und 29); ist die Tat schon entdeckt,
    kann es zu spät sein. Für Erklärungen, die Sie vor 2026 abgegeben haben, gilt
    diese Regel nicht. -/
theorem frage_erfundener_verlust :
    Hinterziehung.bewirktAm ⟨2026, 9, 1⟩ (.verlustAusgewiesen (some ⟨2026, 8, 3⟩)) = .am ⟨2026, 8, 3⟩ ∧ Hinterziehung.bewirktAm ⟨2026, 9, 1⟩ (.verlustAusgewiesen none) = .nichtBewirkt ∧
    (Hinterziehung.verlustWertbetragCent 2025 true 10000000).map (Strafrahmen.geldstrafeHoechstCent .hinterziehung) = some 4600000 ∧ Hinterziehung.verlusteStrafbar ⟨2025, 12, 31⟩ = false := by
  decide +kernel

/-- **Frage:** Ich habe meine Umsatzsteuer nicht rechtzeitig bezahlt, weil das Konto leer war. Ist das strafbar?
    **Antwort:** Nicht, wenn Sie dem Finanzamt spätestens am fünften Tag nach der Fälligkeit bekanntgeben, wie viel Sie schulden, etwa mit der Voranmeldung (§ 49 Finanzstrafgesetz). Tun Sie das nicht und zahlen Sie absichtlich zu spät
    oder nehmen Sie das in Kauf, droht eine Geldstrafe bis zur Hälfte des Betrags, bei 10 000 Euro also bis 5 000 Euro. Geldmangel entschuldigt das nicht. Haben Sie auch die vorgeschriebene Voranmeldung nicht abgegeben und wissen Sie, dass die Umsatzsteuer dadurch
    verkürzt wird, kann es Steuerhinterziehung sein (§ 33 Abs 2). Dann geht die Geldstrafe bis zum Doppelten, hier also bis 20 000 Euro. -/
theorem frage_umsatzsteuer_zu_spaet :
    Tatbestand.finanzordnungswidrigkeit49 true 100 106 true = false ∧ Tatbestand.finanzordnungswidrigkeit49 true 100 106 false = true ∧ Tatbestand.finanzordnungswidrigkeit49 true 100 105 false = false ∧
    Strafrahmen.geldstrafeHoechstCent .finanzordnungswidrigkeit49 1000000 = 500000 ∧ Tatbestand.ergebnis { weg := .voranmeldung, schuld := .wissentlich } = .hinterziehung ∧ Strafrahmen.geldstrafeHoechstCent .hinterziehung 1000000 = 2000000 := by
  decide

/-- **Frage:** Ab wann wird Steuerhinterziehung zum Abgabenbetrug?
    **Antwort:** Wenn das Gericht zuständig ist, meist also ab mehr als 150 000 Euro, und Sie zusätzlich gefälschte Belege, Scheingeschäfte, ein Manipulationsprogramm oder erfundene Vorsteuer verwenden (§ 39 Finanzstrafgesetz). Eine bloß falsche Steuererklärung
    reicht nicht. Auf Abgabenbetrug steht immer eine Freiheitsstrafe, bis zu fünf Jahre; über 500 000 Euro sind es ein bis zehn Jahre. -/
theorem frage_abgabenbetrug :
    Qualifikation.abgabenbetrug ⟨2026, 3, 2⟩ .hinterziehung true .falscheBeweismittel = true ∧ Qualifikation.abgabenbetrug ⟨2026, 3, 2⟩ .hinterziehung true .nurUnrichtigeErklaerung = false ∧
    Qualifikation.abgabenbetrug ⟨2026, 3, 2⟩ .hinterziehung false .falscheBeweismittel = false ∧ Strafrahmen.freiheitsstrafeHoechstMonate (.abgabenbetrug false) .gericht = some 60 ∧
    Strafrahmen.freiheitsstrafeMindestMonate (.abgabenbetrug true) = 12 ∧ Strafrahmen.freiheitsstrafeHoechstMonate (.abgabenbetrug true) .gericht = some 120 := by
  decide +kernel

/-- **Frage:** Ich habe absichtlich keine Steuererklärung abgegeben. Ist das strafbar, auch wenn das Finanzamt die Steuer richtig geschätzt hat?
    **Antwort:** Ja, zumindest als Finanzordnungswidrigkeit mit Geldstrafe bis 5 000 Euro (§ 51 Finanzstrafgesetz). Wollten Sie so der Steuer entgehen, kann es auch bei richtiger Schätzung versuchte Hinterziehung sein (§§ 13 und 33). Dafür droht dasselbe wie für die
    vollendete: eine Geldstrafe bis zum Doppelten der Steuer, um die es ging, bei hohen Beträgen auch Freiheitsstrafe. Wollten Sie nur später zahlen und rechneten Sie mit einer richtigen Festsetzung, ist das kein Versuch. Ist die Steuer wegen der fehlenden
    Erklärung zu niedrig ausgefallen, kann die Hinterziehung vollendet sein. In beiden Fällen tritt die Ordnungswidrigkeit zurück. -/
theorem frage_keine_steuererklaerung :
    Ordnungswidrigkeiten.beurteile ⟨2026, 3, 2⟩ .offenlegung .vorsatz .keines = .vergehen .finanzordnungswidrigkeit51 ∧ Strafrahmen.geldstrafeHoechstCent .finanzordnungswidrigkeit51 0 = 500000 ∧
    Ordnungswidrigkeiten.beurteile ⟨2026, 3, 2⟩ .offenlegung .vorsatz (.anderes true) = .verdraengt ∧
    Tatbestand.standBeiNichtabgabe true true = some .versucht ∧ Tatbestand.ergebnis { schuld := .vorsatz, verkuerzungBewirkt := false } = .hinterziehungsversuch ∧ Strafrahmen.geldstrafeHoechstCent .hinterziehung 1000000 = 2000000 := by
  decide +kernel

end AustrianLawLean.Fragen.FinanzstrafrechtDelikte
