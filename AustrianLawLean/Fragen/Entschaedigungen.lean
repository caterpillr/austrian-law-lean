import AustrianLawLean.KGEG.Hoehe
import AustrianLawLean.KGEG.Anspruch
import AustrianLawLean.PolBEG.Verfahren
import AustrianLawLean.PolBEG.Anspruch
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
    **Antwort:** Ja, 26,00 Euro im Monat (§ 4 Abs 1 KGEG, Stufe ‚mindestens zwei Jahre‘), zwölfmal jährlich; der Betrag gilt seit
    1. 1. 2017. -/
theorem frage_kgeg_zwei_jahre : leistungsErgebnis beispielKriegsgefangener .nein 24 = .betrag 2600 := by
  decide

open AustrianLawLean.KGEG.Anspruch in
/-- **Frage:** War meine Gefangenschaft nur zwei Monate, bekomme ich dann irgendeinen Betrag?
    **Antwort:** Nein. § 4 Abs 1 KGEG gewährt eine Leistung nur, ‚sofern‘ die Gefangenschaft mindestens drei Monate dauerte. -/
theorem frage_kgeg_zwei_monate : leistungsErgebnis beispielKriegsgefangener .nein 2 = .keineLeistung := by
  decide

open AustrianLawLean.KGEG.Hoehe in
/-- **Frage:** Ich habe den Antrag auf die Kriegsgefangenenentschädigung im Juni 2001 gestellt. Gebührt sie mir schon für Jänner 2001?
    **Antwort:** Ja, nach § 21 KGEG wirkt ein bis 30. 6. 2001 eingebrachter Antrag bis zum Inkrafttreten am 1. 1. 2001 zurück. Das gilt
    nicht für die erst durch BGBl. I Nr. 40/2002 begünstigten Personen (§ 21a, ab 1. 1. 2002). Die Höhe für 2001 rechnet das Modell
    nicht. -/
theorem frage_kgeg_antrag_2001 :
    gebuehrtIm (2001 * 12 + 6) false none (2001 * 12 + 1) = true ∧
    gebuehrtIm (2001 * 12 + 6) true none (2001 * 12 + 1) = false := by
  decide

open AustrianLawLean.PolBEG.Anspruch AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Die Polizei hat meine Sache beschädigt (Schaden 1 000 Euro), 600 Euro zahlt die Versicherung, und mich trifft zur Hälfte
ein Verschulden. Bekomme ich 200 Euro vom Bund?
    **Antwort:** Offen. § 2 Abs 1 und 2 PolBEG sagen nicht, in welcher Reihenfolge Deckung und Quote abgezogen werden; je nach Lesart
    sind es 200, 0 oder 400 Euro. -/
theorem frage_polbeg_reihenfolge :
    ergebnis { beispielSachschaden with gedecktCent := 60000, verschulden := .anteil 50 } = .offen := ohne_lesart_offen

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
    **Antwort:** Nein, 220 Euro werden abgezogen; es bleiben 280 Euro (§ 4 Abs 6 VOEG). Die Antwort gilt für Unfälle ab 1. 7. 2007
    (§ 19 Abs 1 VOEG). -/
theorem frage_voeg_selbstbehalt : sachersatzCent .z4 false .nein 50000 = .betrag 28000 := by
  decide

open AustrianLawLean.VOEG.Anspruch in
/-- **Frage:** Ich bin in einem Auto ohne Haftpflichtversicherung mitgefahren, mit meinem Willen, und ich wusste, dass keine Versicherung
bestand. Bekomme ich Entschädigung vom Fachverband?
    **Antwort:** Nein, Mitfahrer sind nach § 4 Abs 5 VOEG nicht zu entschädigen, wenn sie wussten, dass die Voraussetzungen der Z 1
    oder Z 3 zutrafen. Der Satz zeigt, dass dieser Ausschluss vorliegt. Die Antwort gilt für Unfälle ab 1. 7. 2007
    (§ 19 Abs 1 VOEG). -/
theorem frage_voeg_mitfahrer : mitfahrerAusschlussW beispielOhneVertrag true .ja = .ja := by
  decide

open AustrianLawLean.VOEG.Anspruch AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ein Lenker hat mich angefahren, seine Haftpflichtversicherung lehnt ab, weil er es vorsätzlich getan habe, obwohl sie mir
über den Halter vielleicht doch zahlen müsste. Kann ich mich an den Fachverband wenden?
    **Antwort:** Ja. Nach § 4 Abs 2 Satz 2 VOEG und 2 Ob 185/12p genügt die Ablehnung mit dieser Begründung; der Fachverband kann nicht
    einwenden, der Versicherer habe zu zahlen. Die Antwort gilt für Unfälle im Inland ab 1. 7. 2007 (§ 19 Abs 1 VOEG) und setzt
    einen berechtigten Schadenersatzanspruch voraus. -/
theorem frage_voeg_bestrittene_deckung :
    fallNachAbs1W { beispielOhneVertrag with keinVertrag := false, deckungBestritten := true } = ja :=
  bestritten_genuegt _ rfl rfl rfl rfl

end AustrianLawLean.Fragen.Entschaedigungen
