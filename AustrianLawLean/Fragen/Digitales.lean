import AustrianLawLean.NISG.Meldung
import AustrianLawLean.NISG.Strafen
import AustrianLawLean.EGovG.Identifikation
import AustrianLawLean.EGovG.Verkehr
import AustrianLawLean.KDDG.Strafen
import AustrianLawLean.KDDG.StrafenAllaussagen

/-!
# Fragen: Digitales Recht

Beispielfragen an die Module von AP 158 (NISG 2026, E-Government-Gesetz, KDD-G; das KoPl-G ist seit 17. Februar 2024 außer Kraft). Die Antworten gelten im Modell (siehe Dateikopf der Module);
die Verordnungen der Union (NIS-2-Richtlinie, DSA) sind nicht modelliert. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Digitales

/-! ## Meldung eines Sicherheitsvorfalls -/

/-- **Frage:** Wir sind eine wesentliche Einrichtung und haben am Montag, dem 1. März 2027, um 10:00 Uhr einen erheblichen Cybersicherheitsvorfall bemerkt. Müssen wir die Frühwarnung spätestens am Dienstag um 10:00 Uhr abgeben?
    **Antwort:** Ja, die Frühwarnung ist nach § 34 Abs 2 Z 1 NISG 2026 innerhalb von 24 Stunden nach Kenntnisnahme fällig; um 10:01 Uhr wäre sie um eine Minute verspätet. Die Meldung über den Vorfall folgt erst nach 72 Stunden ab Kenntnisnahme (Donnerstag, 4. März 2027,
    10:00 Uhr), nicht ab der Frühwarnung. Ein Vertrauensdiensteanbieter, dessen Vertrauensdienste betroffen sind, hat auch für die Meldung nur 24 Stunden. Ob der Vorfall „erheblich“ ist, wertet das Modell nicht; die Fristen sind eine Lesart der Stundenzählung (das Gesetz sagt „innerhalb von“). -/
theorem frage_fruehwarnung_24_stunden :
    NISG.Meldung.pruefeSchritt NISG.Meldung.beispielVorfall .fruehwarnung (NISG.Meldung.Zeitpunkt.um ⟨2027, 3, 2⟩ 10 0) = .rechtzeitig ∧
    NISG.Meldung.pruefeSchritt NISG.Meldung.beispielVorfall .fruehwarnung (NISG.Meldung.Zeitpunkt.um ⟨2027, 3, 2⟩ 10 1) = .verspaetet 1 ∧
    NISG.Meldung.pruefeSchritt NISG.Meldung.beispielVorfall .meldung (NISG.Meldung.Zeitpunkt.um ⟨2027, 3, 4⟩ 10 0) = .rechtzeitig := by
  decide +kernel

/-! ## Höchststrafe -/

open NISG.Strafen in
/-- **Frage:** Unsere Gruppe (eine wesentliche Einrichtung) hat einen weltweiten Jahresumsatz von 300 Millionen Euro und hat einen erheblichen Cybersicherheitsvorfall nicht gemeldet. Beträgt die Höchststrafe 2 % des Umsatzes, also 6 Millionen Euro?
    **Antwort:** Nein, sie beträgt bis zu 10 Millionen Euro: § 45 Abs 2 NISG 2026 nennt „bis zu 10 000 000 EUR oder bis zu 2 %“ des weltweiten Umsatzes, „je nachdem, welcher Betrag höher ist“; 2 % von 300 Millionen Euro sind nur 6 Millionen Euro. Erst ab einem Umsatz über 500 Millionen Euro
    ist der Prozentsatz höher (bei 800 Millionen Euro: 16 Millionen Euro). Das ist der Höchstbetrag, nicht die Strafe selbst; sie wird nach den Umständen des § 39 Abs 7 bemessen (nicht modelliert). -/
theorem frage_hoechststrafe_300_mio :
    ausgang ⟨.wesentlich, false, .abs1 .z4Meldung, NISG.Einstufung.euro 300000000, false, false, false⟩ = .hoechstens (NISG.Einstufung.euro 10000000) ∧
    ausgang ⟨.wesentlich, false, .abs1 .z4Meldung, NISG.Einstufung.euro 800000000, false, false, false⟩ = .hoechstens (NISG.Einstufung.euro 16000000) := by
  decide

/-! ## E-ID -/

open EGovG.Identifikation in
/-- **Frage:** Meine Tochter wird am 3. März 2027 vierzehn. Kann ihr E-ID schon am 2. März 2027 von Amts wegen registriert werden, wenn sie an diesem Tag einen Personalausweis beantragt?
    **Antwort:** Nein, die Registrierung ist für Staatsbürger erst ab dem vollendeten 14. Lebensjahr vorgesehen (§ 4a Abs 1 E-GovG); am 2. März 2027 ist sie noch zu jung, am 3. März 2027 ist sie nach dem Modell vierzehn (das Modell lässt das vollendete Lebensjahr mit dem Beginn des Geburtstags eintreten; das ist eine Lesart,
    der Gerichtshof hat das für das E-GovG nicht entschieden). Ein Widerspruch verhindert nur die amtswegige Registrierung, nicht die Registrierung auf Verlangen. Das Alter 14 begrenzt nur die Registrierung, nicht den elektronischen Verkehr mit Behörden überhaupt. -/
theorem frage_eid_vor_14 :
    registrierung ⟨true, ⟨2013, 3, 3⟩, ⟨2027, 3, 2⟩, true, false, true, false, false⟩ = .zuJung ∧
    registrierung ⟨true, ⟨2013, 3, 3⟩, ⟨2027, 3, 3⟩, true, false, true, false, false⟩ = .vonAmtsWegen := by
  decide

/-! ## Elektronische Zustellung -/

open EGovG.Verkehr in
/-- **Frage:** Unsere GmbH hat der Teilnahme an der elektronischen Zustellung widersprochen und ist ordentlich zur Abgabe von Umsatzsteuervoranmeldungen verpflichtet. Muss sie im Dezember 2026 teilnehmen?
    **Antwort:** Ja, § 1b Abs 4 E-GovG lässt den Widerspruch seit 1. Jänner 2020 nur noch für Unternehmen gelten, die wegen Unterschreitens der Umsatzgrenze keine Umsatzsteuervoranmeldungen abgeben müssen. Die Teilnahme ist nur dann unzumutbar, wenn die technischen Voraussetzungen
    oder der Internet-Anschluss fehlen (Abs 2). Ob die GmbH unter die Umsatzgrenze fällt, rechnet das Modell nicht (Eingabe). -/
theorem frage_zustellung_widerspruch :
    teilnahme ⟨true, true, true, true, false, true, false⟩ ⟨2026, 12, 9⟩ = .pflicht ∧
    teilnahme ⟨true, true, true, true, false, true, true⟩ ⟨2026, 12, 9⟩ = .widerspruch ∧
    teilnahme ⟨true, true, false, true, false, false, false⟩ ⟨2026, 12, 9⟩ = .unzumutbar := by
  decide

/-! ## Plattformen -/

open KDDG.Strafen in
/-- **Frage:** Ein Anbieter einer Online-Plattform (Weltumsatz 2 Milliarden Euro) hat keine Kontaktstelle nach Art 11 der Verordnung (EU) 2022/2065 benannt. Ist die Höchststrafe dafür 20 Millionen Euro (1 % des Umsatzes)?
    **Antwort:** Nein, der Höchstbetrag ist höher: Der Rahmen von 1 % gilt nur für unrichtige Informationen, unterlassene Antworten und nicht geduldete Nachprüfungen (§ 6 Abs 1 Z 1 KDD-G); die fehlende Kontaktstelle (§ 5 Abs 1 Z 5) ist ein „anderer Fall“ mit bis zu 6 % des weltweiten Jahresumsatzes, hier bis zu
    120 Millionen Euro. Eine Geldstrafe von 20 Millionen Euro liegt damit im Rahmen, ist aber nicht der Höchstbetrag. Das ist wieder nur der Höchstbetrag; die Bemessung folgt § 6 Abs 4 (nicht modelliert). Das KoPl-G gilt nicht mehr (seit 17. Februar 2024). -/
theorem frage_plattform_kontaktstelle :
    hoechststrafe .sonstigerVerstoss (NISG.Einstufung.euro 2000000000) = NISG.Einstufung.euro 120000000 ∧
    hoechststrafe .unrichtigeInformation (NISG.Einstufung.euro 2000000000) = NISG.Einstufung.euro 20000000 ∧
    koplGGilt ⟨2024, 2, 17⟩ = false := by
  decide

open KDDG.Strafen KDDG.StrafenAllaussagen in
/-- **Frage:** Die KommAustria hat einem Anbieter (Weltumsatz im vorangegangenen Geschäftsjahr 10 Milliarden Euro, Geschäftsjahr mit 366 Tagen) einen Bescheid nach § 6 Abs 2 KDD-G zugestellt und ein Zwangsgeld angedroht. Der Anbieter befolgt den Bescheid 366 Tage lang nicht (so viele Tage, wie das Geschäftsjahr hatte). Beträgt das Zwangsgeld höchstens 5 % des Jahresumsatzes, also 500 Millionen Euro?
    **Antwort:** Ja, im Modell: Das Gesetz nennt „bis zu 5 % des durchschnittlichen weltweiten Tagesumsatzes […] für jeden Tag der Nichtbefolgung“; nimmt man als Tagesumsatz den Jahresumsatz geteilt durch die Tage des Geschäftsjahrs (Lesart, das Gesetz sagt es nicht), sind 366 Tage ebenso 500 Millionen Euro wie 365 Tage (`zwangsgeld_ganzes_jahr`). Bei weniger Tagen der Nichtbefolgung ist es entsprechend weniger (bei 365 Tagen und 366 Tagen Geschäftsjahr etwas unter 500 Millionen Euro); für 30 Tage sind es im Beispiel bei 366 Tagen Geschäftsjahr weniger als bei 365. Das ist der Höchstbetrag, nicht die Strafe selbst; die Bemessung folgt § 6 Abs 4 (nicht modelliert). Das Gesetz nennt neben dem Tagesumsatz auch die „durchschnittlichen weltweiten Tageseinnahmen“; das Modell rechnet nur mit dem Umsatz. -/
theorem frage_zwangsgeld_ganzes_jahr :
    zwangsgeldHoechstens (NISG.Einstufung.euro 10000000000) 366 366 = NISG.Einstufung.euro 500000000 ∧
    zwangsgeldHoechstens (NISG.Einstufung.euro 10000000000) 366 30 < zwangsgeldHoechstens (NISG.Einstufung.euro 10000000000) 365 30 := by
  decide

open KDDG.Strafen in
/-- **Frage:** Der Bescheid nennt den 1. März 2027 als Tag, von dem an Zwangsgeld für jeden Tag der Nichtbefolgung droht. Zählt der 1. März selbst als Tag der Nichtbefolgung, sodass am 3. März 2027 schon drei Tage zu rechnen sind?
    **Antwort:** Im Modell ja: „von einem in diesem Bescheid genannten Datum an“ wird so gelesen, dass der genannte Tag mitzählt (Lesart, das Gesetz regelt das nicht ausdrücklich; keine Rechtsprechung zum KDD-G). Zählte der genannte Tag nicht mit, wären es am 3. März zwei Tage. -/
theorem frage_zwangsgeld_tage :
    tageDerNichtbefolgung ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ = 3 := by
  decide +kernel

end AustrianLawLean.Fragen.Digitales
