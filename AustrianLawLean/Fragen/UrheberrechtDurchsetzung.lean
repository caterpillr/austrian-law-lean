import AustrianLawLean.UrhG.Unterlassung
import AustrianLawLean.UrhG.Geldansprueche
import AustrianLawLean.UrhG.Auskunft
import AustrianLawLean.UrhG.Durchsetzung
import AustrianLawLean.UrhG.Strafen
import AustrianLawLean.UrhG.Bildnis
import AustrianLawLean.ZPO.Kostenersatz41

/-!
# Fragen: Wenn das Urheberrecht verletzt wurde

Beispielfragen zu Ansprüchen, Verjährung und Strafe (§§ 81 bis 93 UrhG). Die Antworten gelten unter den genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UrheberrechtDurchsetzung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge)

open UrhG.Geldansprueche in
/-- **Frage:** Ich habe aus Versehen ein fremdes Foto auf meine Website in Österreich gestellt. Muss ich zahlen?
    **Antwort:** Ja, ein angemessenes Entgelt auch ohne Verschulden, wenn die Nutzung unbefugt war und der Schutz noch läuft (§ 86 UrhG). Ein Versehen schließt Fahrlässigkeit nicht aus: Wer fremde Bilder nutzt, muss sich über die Rechte vergewissern (RS0133246). Bei Verschulden kann statt des einfachen das doppelte Entgelt verlangt werden oder ein nachgewiesener höherer Schaden (§ 87 UrhG). Ob eine freie Werknutzung oder eine Erlaubnis die Nutzung deckt, ist vorher zu prüfen. -/
theorem foto_aus_versehen :
    entgeltGeschuldet .lichtbildOderSchalltraeger heute ja ja .sendungWiedergabeZurVerfuegung nein nein = .besteht ∧
    entgeltGeschuldet .lichtbildOderSchalltraeger heute nein ja .sendungWiedergabeZurVerfuegung nein nein = .nichtAusDieser ∧
    doppeltesEntgelt .besteht ja nein = .nichtAusDieser ∧ doppeltesEntgelt .besteht ja ja = .besteht ∧ schadenersatz ja ja ja = .besteht ∧
    schadenersatz ja ja nein = .nichtAusDieser := by decide +kernel

open UrhG.Geldansprueche in
open ZPO.Kostenersatz41 in
/-- **Frage:** Ich bin Fotograf in Österreich: Gibt es eine Höchstgrenze für das, was ich verlangen kann, wenn das angemessene Entgelt für mein Foto 100 Euro beträgt?
    **Antwort:** Nein. Ohne Verschulden sind es 100 Euro, bei Verschulden ohne höheren Schadensnachweis 200 Euro, und ein höherer nachgewiesener Vermögensschaden geht vor (§ 87 Abs 3 UrhG). Stattdessen kann der Gewinn herausverlangt werden, Schaden daneben nur, soweit er darüber hinausgeht (§ 87 Abs 4 und 5). Dazu kommen bei Verschulden eine Entschädigung für erhebliche Nachteile ohne Vermögensschaden (§ 87 Abs 2) und im Prozess, wenn Sie ganz obsiegen, die Prozesskosten (§ 41 ZPO). -/
theorem hoechstbetrag_foto :
    vermoegensforderung .besteht ja nein 10000 0 = .betrag 10000 ∧ vermoegensforderung .besteht ja ja 10000 0 = .betrag 20000 ∧
    vermoegensforderung .besteht ja ja 10000 500000 = .betrag 500000 ∧ gewinnherausgabe .lichtbild .zurVerfuegungStellen ja ja = .besteht ∧
    schadenNeben 500000 300000 = 200000 ∧ immaterielleEntschaedigung ja ja ja = .besteht ∧ immaterielleEntschaedigung ja ja nein = .nichtAusDieser ∧
    anspruch41 (some .beklagter) (.partei .klaeger) = .besteht := by decide

open UrhG.Strafen in
/-- **Frage:** Ist es in Österreich strafbar, ein fremdes Foto ohne Erlaubnis ins Netz zu stellen?
    **Antwort:** Ja, wenn das Foto geschützt ist, keine freie Werknutzung greift und Sie vorsätzlich handeln; bedingter Vorsatz genügt (§ 91 UrhG, RS0077043). Wer unter 14 ist, wird nicht bestraft (§ 4 Abs 1 JGG). Die Höchststrafe ist sechs Monate Freiheitsstrafe oder 360 Tagessätze, bei gewerbsmäßiger Begehung zwei Jahre. Verfolgt wird nur auf Verlangen der verletzten Person, und nicht, wenn sie verzichtet oder verziehen hat. Bloßes Kopieren zum eigenen Gebrauch ist nicht strafbar, das Hochladen ist mehr als das. -/
theorem foto_strafbar :
    hochladen.strafbar = ja ∧ ({ hochladen with vorsaetzlich := nein } : Tat).strafbar = nein ∧ hochladen.hoechststrafe = .freiheitBisSechsMonateOderGeld ∧
    ({ hochladen with gewerbsmaessig := ja } : Tat).hoechststrafe = .freiheitBisZweiJahre ∧
    ({ hochladen with nutzung := .nurVervielfaeltigen, zumEigenenGebrauch := ja } : Tat).strafbar = nein ∧
    verfolgungAusgeschlossen false false false = .ausgeschlossen ∧ verfolgungAusgeschlossen true true false = .ausgeschlossen := by decide

open UrhG.Auskunft in
/-- **Frage:** Muss mein Internetanbieter in Österreich meinen Namen herausgeben, wenn jemand eine Urheberrechtsverletzung vermutet?
    **Antwort:** Offen. Ein Vermittler schuldet der verletzten Person Name und Anschrift auf schriftliches, konkret begründetes Verlangen gegen Kostenersatz (§ 87b Abs 3 UrhG). Muss er dafür Verkehrsdaten verarbeiten, etwa eine IP-Adresse zuordnen, hängt es zusätzlich davon ab, ob das telekommunikationsrechtlich erlaubt ist; das ist hier nicht beantwortet. -/
theorem name_vom_anbieter :
    vermittlerAuskunft ja ja ja ja nein = .geschuldetGegenKostenersatz ∧ vermittlerAuskunft ja ja ja ja ja = .offen ∧ vermittlerAuskunft ja ja nein ja nein = .nichtAusDieser := by decide

open UrhG.Durchsetzung in
/-- **Frage:** Jemand in Österreich verlangt vier Jahre nach der Verwendung eines Fotos Geld von mir, obwohl er damals davon und von mir wusste. Ist das verjährt?
    **Antwort:** Ja, wenn die Nutzung damals einmalig war und beendet ist, nicht geklagt wurde und nichts die Frist gehemmt oder unterbrochen hat (§ 90 Abs 1 UrhG, § 1489 ABGB). Bei behaupteter Hemmung oder Anerkenntnis ist es offen, und eine gewerbsmäßige Tat kann eine längere Frist begründen. Auf die Verjährung muss man sich im Verfahren berufen. -/
theorem nach_vier_jahren :
    klageWegenNutzungen fotofall .entgelt .selbst false (.beendet ⟨2026, 3, 5⟩) ⟨2030, 3, 5⟩ = .alleVerjaehrt ∧
    klageNach90Rechtzeitig fotofall .entgelt .selbst true ⟨2030, 3, 5⟩ = offen ∧
    klageNach90Rechtzeitig { fotofall with vorsatzstraftat := true } .schadenersatz .selbst false ⟨2030, 3, 5⟩ = ja := by decide +kernel

open UrhG.Durchsetzung UrhG.Unterlassung in
/-- **Frage:** Mein Foto steht seit mehr als vier Jahren ohne Erlaubnis auf einer Website in Österreich, und ich wusste das von Anfang an. Ist alles verjährt?
    **Antwort:** Nein. Solange das Foto online ist, bleiben Unterlassung und Beseitigung möglich (§§ 81, 82 UrhG). Geld kann für die Nutzungen der letzten drei Jahre noch verlangt werden, für die älteren nicht (§ 90 Abs 1 UrhG, § 1489 ABGB). Dass jede weitere Nutzung eine neue Frist auslöst, folgt aus der Rechtsprechung zur fortgesetzten Schädigung (RS0034536), die nicht zum Urheberrecht ergangen ist. -/
theorem foto_noch_online :
    klageWegenNutzungen fotofall .entgelt .selbst false .dauertAn ⟨2030, 3, 5⟩ = .nurJuengere ∧
    unterlassung .verwertung ja ja nein nein nein = .besteht ∧ beseitigung .verwertung ja ja = .besteht := by decide +kernel

open UrhG.Unterlassung UrhG.Geldansprueche in
/-- **Frage:** Ein Mitarbeiter hat ohne mein Wissen ein fremdes Foto auf unsere Firmenwebsite in Österreich gestellt. Haftet die Firma?
    **Antwort:** Ja, der Inhaber kann auf Unterlassung geklagt werden und schuldet das angemessene Entgelt, auch ohne davon zu wissen (§§ 81, 88 Abs 1 UrhG). Schadenersatz und Gewinnherausgabe treffen ihn nur, wenn er von der Zuwiderhandlung wusste oder wissen musste (§ 88 Abs 2). -/
theorem firma_haftet :
    klageGegen .besteht heute (.unternehmensinhaber ja) = .besteht ∧ inhaberSchuldetEntgelt ja ja ja = .besteht ∧
    inhaberHaftetSchaden ja ja ja nein nein = .nichtAusDieser ∧ inhaberHaftetSchaden ja ja ja nein ja = .besteht ∧
    inhaberSchuldetGewinn ja ja ja ja nein nein = .nichtAusDieser := by decide +kernel

open UrhG.Unterlassung UrhG.Geldansprueche in
open UrhG.Bildnis in
/-- **Frage:** Jemand in Österreich hat ein Foto von mir ohne Zustimmung veröffentlicht. Kann ich verlangen, dass es verschwindet, und Geld bekommen?
    **Antwort:** Ja, wenn die Veröffentlichung Ihre berechtigten Interessen verletzt und keine Ausnahme greift: dann können Sie Unterlassung und Beseitigung verlangen (§§ 78, 81, 82 UrhG). Ein Entgelt nach § 86 gibt es für das Recht am eigenen Bild nicht, aber bei Verschulden eine Entschädigung für erhebliche Nachteile ohne Vermögensschaden (§ 87 Abs 2). Wer Ihren Bekanntheitswert ausnützt, schuldet zusätzlich nach § 1041 ABGB (RS0019890). -/
theorem eigenes_bild_veroeffentlicht :
    pruefe ⟨true, true, nein, true, false, false, false, false⟩ = .verboten ∧ pruefe ⟨true, true, nein, false, false, false, false, false⟩ = .keineVerletzungBerechtigterInteressen ∧
    unterlassung .bildnis ja ja nein nein nein = .besteht ∧ beseitigung .bildnis ja ja = .besteht ∧ unterlassung .bildnis ja nein nein nein nein = .nichtAusDieser ∧
    entgeltGeschuldet .persoenlichkeitOderTitel heute ja ja .sendungWiedergabeZurVerfuegung nein nein = .nichtAusDieser ∧
    immaterielleEntschaedigung ja ja ja = .besteht ∧ verwendungsanspruchNach1041 ja ja = .besteht := by decide +kernel

end AustrianLawLean.Fragen.UrheberrechtDurchsetzung
