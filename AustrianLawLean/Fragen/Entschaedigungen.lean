import AustrianLawLean.KGEG.Hoehe
import AustrianLawLean.KGEG.Anspruch
import AustrianLawLean.PolBEG.Verfahren
import AustrianLawLean.VOEG.Sachschaden
import AustrianLawLean.VOEG.Anspruch

/-!
# Fragen: Entschädigungen des Bundes (Kriegsgefangene, Polizeibefugnis, Verkehrsopfer)

Beispielfragen an die Module KGEG, PolBEG und VOEG. Die Antworten gelten im Modell (siehe Dateikopf der Module), und sie setzen
voraus, dass der Antrag gestellt ist, wo das Gesetz einen Antrag verlangt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Entschaedigungen

/-! ## Entschädigungen des Bundes -/

open AustrianLawLean.KGEG.Anspruch in
/-- **Frage:** Ich war als Österreicherin zwei Jahre in Kriegsgefangenschaft, habe keinen Ausschluss nach § 2 KGEG und einen Antrag
gestellt. Bekomme ich monatlich 26 Euro?
    **Antwort:** Ja, 26,00 Euro im Monat (§ 4 Abs 1 KGEG, Stufe „mindestens zwei Jahre“), zwölfmal im Jahr. -/
theorem frage_kgeg_zwei_jahre : leistungsErgebnis beispielKriegsgefangener .nein 24 = .betrag 2600 := by
  decide

open AustrianLawLean.KGEG.Anspruch in
/-- **Frage:** War meine Gefangenschaft nur zwei Monate, bekomme ich dann irgendeinen Betrag?
    **Antwort:** Offen, der Text nennt für weniger als drei Monate keinen Betrag. Das Modell gibt daher „nicht geregelt“ aus, nicht null
    Euro. -/
theorem frage_kgeg_zwei_monate : leistungsErgebnis beispielKriegsgefangener .nein 2 = .nichtGeregelt := by
  decide

open AustrianLawLean.PolBEG.Verfahren in
/-- **Frage:** Die Polizei hat mir bei einer Zwangsmaßnahme eine Schadloshaltung von 2 500 Euro zuerkannt. Muss das Innenministerium ein
Gutachten der Finanzprokuratur einholen?
    **Antwort:** Ja, weil der Betrag 2 180 Euro übersteigt (§ 8 Abs 2 PolBEG). -/
theorem frage_polbeg_gutachten : gutachtenNoetig 250000 = true := by
  decide

open AustrianLawLean.PolBEG.Verfahren in
/-- **Frage:** Ich habe meinen Antrag beim Innenministerium vor zwei Monaten gestellt, es gibt noch keinen Bescheid, und ich habe nicht
auf eine Klage verzichtet. Kann ich schon gegen den Bund klagen?
    **Antwort:** Nein, erst nach drei vollendeten Monaten oder nach einem Bescheid (§ 9 Abs 1 PolBEG). Ob ein Verzicht nach dem Bescheid die
    Klage ausschließt, ist im Modell offen und hier nicht gefragt. -/
theorem frage_polbeg_klage : klageMoeglichOhneVerzicht false 2 = false := by
  decide

open AustrianLawLean.VOEG.Sachschaden in
/-- **Frage:** Bei einem vorsätzlich herbeigeführten Unfall (§ 4 Abs 1 Z 4 VOEG) habe ich einen Sachschaden von 500 Euro. Ersetzt der
Fachverband ihn in voller Höhe?
    **Antwort:** Nein, 220 Euro werden abgezogen; es bleiben 280 Euro (§ 4 Abs 6 VOEG). -/
theorem frage_voeg_selbstbehalt : sachersatzCent .z4 .nein 50000 = .betrag 28000 := by
  decide

open AustrianLawLean.VOEG.Anspruch in
/-- **Frage:** Ich bin in einem Auto ohne Haftpflichtversicherung mitgefahren, mit meinem Willen, und ich wusste, dass keine Versicherung
bestand. Bekomme ich Entschädigung?
    **Antwort:** Nein, der Mitfahrer ist nicht zu entschädigen, wenn er wusste, dass die Voraussetzungen der Z 1 oder Z 3 zutrafen (§ 4 Abs 5
    VOEG). Der Ausschluss besteht also: „ja“ ist hier der Ausschlussgrund. -/
theorem frage_voeg_mitfahrer : mitfahrerAusschlussW beispielOhneVertrag true .ja = .ja := by
  decide

end AustrianLawLean.Fragen.Entschaedigungen
