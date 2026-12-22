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
/-- **Frage:** Ich bin Österreicherin und war zwei Jahre in Kriegsgefangenschaft, habe keinen Ausschluss nach § 2 KGEG und einen Antrag
gestellt. Bekomme ich monatlich 26 Euro?
    **Antwort:** Ja, 26,00 Euro im Monat (§ 4 Abs 1 KGEG, Stufe ‚mindestens zwei Jahre‘), zwölfmal jährlich. -/
theorem frage_kgeg_zwei_jahre : leistungsErgebnis beispielKriegsgefangener .nein 24 = .betrag 2600 := by
  decide

open AustrianLawLean.KGEG.Anspruch in
/-- **Frage:** War meine Gefangenschaft nur zwei Monate, bekomme ich dann irgendeinen Betrag?
    **Antwort:** Nein. § 4 Abs 1 KGEG gewährt eine Leistung nur, ‚sofern‘ die Gefangenschaft mindestens drei Monate dauerte. -/
theorem frage_kgeg_zwei_monate : leistungsErgebnis beispielKriegsgefangener .nein 2 = .keineLeistung := by
  decide

open AustrianLawLean.PolBEG.Verfahren in
/-- **Frage:** Das Innenministerium will mir nach einer polizeilichen Zwangsmaßnahme eine Schadloshaltung von 2 500 Euro zuerkennen. Muss es
vorher ein Gutachten der Finanzprokuratur einholen?
    **Antwort:** Ja, weil der Betrag 2 180 Euro übersteigt (§ 8 Abs 2 PolBEG). -/
theorem frage_polbeg_gutachten : gutachtenNoetig 250000 = true := by
  decide

open AustrianLawLean.PolBEG.Verfahren in
/-- **Frage:** Ich habe meinen Antrag am 2. 3. 2026 beim Innenministerium eingebracht, es gibt noch keinen Bescheid. Kann ich am
4. 5. 2026 schon gegen den Bund klagen?
    **Antwort:** Nein, nach dem OLG Wien (14 R 110/25m, 6. 11. 2025, zweite Instanz): Ohne Bescheid ist der Rechtsweg bis zum Ablauf
    der drei Monate unzulässig. Der Wortlaut des § 9 Abs 1 PolBEG sagt allein nicht ‚nur‘; liest man ihn ohne diese Rechtsprechung,
    bleibt es offen. Das Gericht stellte auf den Schluss der Verhandlung ab; ob eine verfrühte Klage zulässig wird, wenn die drei
    Monate während des Verfahrens ablaufen, sagt das Modell nicht. -/
theorem frage_polbeg_klage :
    klageOhneVerzichtW false ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ .ja = .nein ∧
    klageOhneVerzichtW false ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ .offen = .offen := by
  decide

open AustrianLawLean.VOEG.Sachschaden in
/-- **Frage:** Bei einem vorsätzlich herbeigeführten Unfall (§ 4 Abs 1 Z 4 VOEG) habe ich einen Sachschaden von 500 Euro. Ersetzt der
Fachverband ihn in voller Höhe?
    **Antwort:** Nein, 220 Euro werden abgezogen; es bleiben 280 Euro (§ 4 Abs 6 VOEG). -/
theorem frage_voeg_selbstbehalt : sachersatzCent .z4 false .nein 50000 = .betrag 28000 := by
  decide

open AustrianLawLean.VOEG.Anspruch in
/-- **Frage:** Ich bin in einem Auto ohne Haftpflichtversicherung mitgefahren, mit meinem Willen, und ich wusste, dass keine Versicherung
bestand. Bekomme ich Entschädigung vom Fachverband?
    **Antwort:** Nein, Mitfahrer sind nach § 4 Abs 5 VOEG nicht zu entschädigen, wenn sie wussten, dass die Voraussetzungen der Z 1
    oder Z 3 zutrafen. Der Satz zeigt, dass dieser Ausschluss vorliegt. -/
theorem frage_voeg_mitfahrer : mitfahrerAusschlussW beispielOhneVertrag true .ja = .ja := by
  decide

end AustrianLawLean.Fragen.Entschaedigungen
