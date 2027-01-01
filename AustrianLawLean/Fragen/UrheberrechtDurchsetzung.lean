import AustrianLawLean.UrhG.Unterlassung
import AustrianLawLean.UrhG.Geldansprueche
import AustrianLawLean.UrhG.Auskunft
import AustrianLawLean.UrhG.Durchsetzung
import AustrianLawLean.UrhG.Strafen

/-!
# Fragen: Wenn das Urheberrecht verletzt wurde

Beispielfragen zu Ansprüchen, Verjährung und Strafe (§§ 81 bis 93 UrhG). Die Antworten gelten unter den genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UrheberrechtDurchsetzung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)

open UrhG.Geldansprueche in
/-- **Frage:** Ich habe aus Versehen ein fremdes Foto auf meine Website in Österreich gestellt. Muss ich zahlen?
    **Antwort:** Ja, ein angemessenes Entgelt auch ohne Verschulden, wenn die Nutzung unbefugt war und der Schutz noch läuft (§ 86 UrhG). Schadenersatz und das doppelte Entgelt setzen Verschulden voraus (§ 87). Ob eine freie Werknutzung oder eine Erlaubnis die Nutzung deckt, ist vorher zu prüfen. -/
theorem foto_aus_versehen :
    entgeltGeschuldet .lichtbildOderSchalltraeger ja ja .sendungWiedergabeZurVerfuegung nein nein = .besteht ∧
    entgeltGeschuldet .lichtbildOderSchalltraeger nein ja .sendungWiedergabeZurVerfuegung nein nein = .nichtAusDieser ∧
    doppeltesEntgelt .lichtbildOderSchalltraeger ja nein = .nichtAusDieser ∧ schadenersatz ja ja nein = .nichtAusDieser := by decide

open UrhG.Geldansprueche in
/-- **Frage:** Was kann in Österreich höchstens verlangt werden, wenn das angemessene Entgelt für ein Foto 100 Euro beträgt?
    **Antwort:** Offen. Ohne Verschulden nur die 100 Euro, bei Verschulden mindestens 200 Euro, und ein höherer nachgewiesener Vermögensschaden geht vor (§ 87 Abs 3 UrhG). Dazu kann bei Verschulden eine Entschädigung für Nachteile ohne Vermögensschaden kommen, wenn sie über bloßen Ärger hinausgehen (§ 87 Abs 2). -/
theorem hoechstbetrag_foto :
    vermoegensforderung .lichtbildOderSchalltraeger nein 10000 0 = some 10000 ∧ vermoegensforderung .lichtbildOderSchalltraeger ja 10000 0 = some 20000 ∧
    vermoegensforderung .lichtbildOderSchalltraeger ja 10000 500000 = some 500000 ∧ immaterielleEntschaedigung ja ja ja = .besteht ∧
    immaterielleEntschaedigung ja ja nein = .nichtAusDieser := by decide

open UrhG.Strafen in
/-- **Frage:** Ist es in Österreich strafbar, ein fremdes Foto ohne Erlaubnis ins Netz zu stellen?
    **Antwort:** Offen. Strafbar ist das nur bei Vorsatz; bedingter Vorsatz genügt (§ 91 UrhG, RS0077043). Verfolgt wird nur auf Verlangen der verletzten Person, und nicht, wenn sie verzichtet oder verziehen hat. Bloßes Kopieren zum eigenen Gebrauch ist nicht strafbar, das Hochladen ist mehr als das. -/
theorem foto_strafbar :
    hochladen.strafbar = ja ∧ ({ hochladen with vorsaetzlich := nein } : Tat).strafbar = nein ∧ ({ hochladen with vorsaetzlich := offen } : Tat).strafbar = offen ∧
    ({ hochladen with nutzung := .nurVervielfaeltigen, zumEigenenGebrauch := ja } : Tat).strafbar = nein ∧
    verfolgungAusgeschlossen false false false = .ausgeschlossen ∧ verfolgungAusgeschlossen true true false = .ausgeschlossen := by decide

open UrhG.Auskunft in
/-- **Frage:** Muss mein Internetanbieter in Österreich meinen Namen herausgeben, wenn jemand eine Urheberrechtsverletzung vermutet?
    **Antwort:** Offen. Ein Vermittler schuldet der verletzten Person Name und Anschrift auf schriftliches, konkret begründetes Verlangen gegen Kostenersatz (§ 87b Abs 3 UrhG). Muss er dafür Verkehrsdaten auswerten, etwa eine IP-Adresse zuordnen, lässt das Modell die Frage offen. -/
theorem name_vom_anbieter :
    vermittlerAuskunft ja ja ja ja nein = .geschuldetGegenKostenersatz ∧ vermittlerAuskunft ja ja ja ja ja = .offen ∧ vermittlerAuskunft ja ja nein ja nein = .nichtAusDieser := by decide

open UrhG.Durchsetzung in
/-- **Frage:** Jemand in Österreich verlangt vier Jahre nach der Verwendung eines Fotos Geld von mir, obwohl er damals davon und von mir wusste. Ist das verjährt?
    **Antwort:** Ja, wenn bis dahin nicht geklagt wurde und nichts die Frist gehemmt oder unterbrochen hat: Die Frist beträgt drei Jahre ab Kenntnis (§ 90 Abs 1 UrhG, § 1489 ABGB). Bei behaupteter Hemmung oder Anerkenntnis ist es offen, und eine gewerbsmäßige Tat kann eine längere Frist begründen. Auf die Verjährung muss man sich im Verfahren berufen. -/
theorem nach_vier_jahren :
    klageNach90Rechtzeitig fotofall .entgelt .selbst false ⟨2030, 3, 5⟩ = nein ∧ klageNach90Rechtzeitig fotofall .entgelt .selbst true ⟨2030, 3, 5⟩ = offen ∧
    klageNach90Rechtzeitig { fotofall with vorsatzstraftat := true } .schadenersatz .selbst false ⟨2030, 3, 5⟩ = ja := by decide +kernel

open UrhG.Unterlassung UrhG.Geldansprueche in
/-- **Frage:** Jemand in Österreich hat ein Foto von mir ohne Zustimmung veröffentlicht. Kann ich verlangen, dass es verschwindet, und Geld bekommen?
    **Antwort:** Offen. Unterlassung setzt voraus, dass die Veröffentlichung Ihre berechtigten Interessen verletzt (§§ 78, 81 UrhG). Ein Entgelt nach § 86 gibt es für das Recht am eigenen Bild nicht; eine Entschädigung kann bei Verschulden und erheblicher Kränkung zustehen (§ 87 Abs 2). -/
theorem eigenes_bild_veroeffentlicht :
    unterlassung .bildnis ja offen nein nein nein = .offen ∧ unterlassung .bildnis ja ja nein nein nein = .besteht ∧
    unterlassung .bildnis ja nein nein nein nein = .nichtAusDieser ∧
    entgeltGeschuldet .persoenlichkeitOderTitel ja ja .sendungWiedergabeZurVerfuegung nein nein = .nichtAusDieser ∧
    immaterielleEntschaedigung ja ja ja = .besteht := by decide

end AustrianLawLean.Fragen.UrheberrechtDurchsetzung
