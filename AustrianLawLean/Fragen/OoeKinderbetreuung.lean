import AustrianLawLean.OoeKBBG.Kindergartenpflicht
import AustrianLawLean.OoeKBBG.Gruppen
import AustrianLawLean.OoeKBBG.Betrieb

/-!
# Fragen: Kindergarten und Kinderbetreuung in Oberösterreich

Beispielfragen an die Module `OoeKBBG/Kindergartenpflicht.lean`, `OoeKBBG/Gruppen.lean` und `OoeKBBG/Betrieb.lean` (Oö. Kinderbildungs- und
-betreuungsgesetz). Die Antworten gelten im Modell (siehe Dateikopf der Module). Stand: geltende Fassung am 22. Dezember 2026; ‚Ja‘ und
‚Nein‘ gelten für die genannten Zeitpunkte und bis zu einer Änderung des Gesetzes. Aufnahme, Bewilligung, Aufsicht, Finanzierung und
Strafen sind nicht modelliert. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeKinderbetreuung

/-! ## Kindergartenpflicht -/

open AustrianLawLean.OoeKBBG.Kindergartenpflicht in
/-- **Frage:** Mein Kind ist am 15. März 2021 geboren, wir haben den Hauptwohnsitz in Oberösterreich und es besucht die Schule nicht vorzeitig. Ist es im Arbeitsjahr, das am 1. September 2026 beginnt, kindergartenpflichtig?
    **Antwort:** Ja. Es hat bis zum 31. August 2026 das 5. Lebensjahr vollendet (§ 3a Abs 1 Oö. KBBG); im Arbeitsjahr davor noch nicht, im Arbeitsjahr danach ist die Pflicht beendet. -/
theorem frage_kindergartenpflicht_2026 :
    lage ⟨⟨2021, 3, 15⟩, true, false⟩ 2025 = .nochNichtImPflichtalter ∧ lage ⟨⟨2021, 3, 15⟩, true, false⟩ 2026 = .pflichtig ∧
    lage ⟨⟨2021, 3, 15⟩, true, false⟩ 2027 = .pflichtBeendet := by decide

open AustrianLawLean.OoeKBBG.Kindergartenpflicht in
/-- **Frage:** Mein Kind ist am 1. September 2021 geboren, wir sind in Oberösterreich hauptwohnsitzgemeldet: Ist es schon im Arbeitsjahr ab 1. September 2026 kindergartenpflichtig?
    **Antwort:** Offen. Das Gesetz sagt nicht, ob an diesem Geburtstag das 5. Lebensjahr noch „bis zum 31. August“ vollendet ist. Die neuere Rechtsprechung zum Alter spricht für ja (Vollendung mit Ablauf des Vortags, VwGH 95/08/0240 aus 1996, zu einem anderen Gesetz); ein älteres Erkenntnis (VwGH 2601/77, 1978, zum Verlust der Familienbeihilfe) rechnet den Geburtstag noch mit, dann beginnt die Pflicht ein Jahr später. Zu § 3a ist keine Entscheidung ergangen. Bei einer Geburt am 2. September 2021: Nein, in diesem Arbeitsjahr noch nicht. -/
theorem frage_kindergartenpflicht_stichtag :
    lage ⟨⟨2021, 9, 1⟩, true, false⟩ 2026 = .stichtagOffen ∧
    ersterPflichtjahr ⟨2021, 9, 1⟩ = 2026 ∧ ersterPflichtjahrGeburtstag ⟨2021, 9, 1⟩ = 2027 ∧
    lage ⟨⟨2021, 9, 2⟩, true, false⟩ 2026 = .nochNichtImPflichtalter := by decide

open AustrianLawLean.OoeKBBG.Kindergartenpflicht in
/-- **Frage:** Mein kindergartenpflichtiges Kind soll für einen Urlaub sechs Wochen fehlen, in denen Kindergartenpflicht besteht. Ist das schon durch das Urlaubsbeispiel in § 3a Abs 4 Z 3 gedeckt?
    **Antwort:** Nein. Die Z 3 nennt „höchstens fünf Wochen“; fünf Wochen sind gedeckt. Weil die Aufzählung „insbesondere“ gilt, sagt das noch nicht, dass eine sechste Woche in keinem Fall gerechtfertigt sein kann. -/
theorem frage_urlaub_sechs_wochen :
    urlaubNachZ3Gedeckt 6 = false ∧ urlaubNachZ3Gedeckt 5 = true := by decide

open AustrianLawLean.OoeKBBG.Kindergartenpflicht in
/-- **Frage:** Wir wollen unser Kind vom Kindergartenbesuch abmelden, die Pflicht tritt 2026 ein. Ist die reguläre Frist eingehalten, wenn die Abmeldung erst am 16. Juli 2026 bei der Bildungsdirektion einlangt?
    **Antwort:** Nein. Die Frist läuft „grundsätzlich bis 15. Juli“ (§ 3b Abs 1 Oö. KBBG), 2026 ein Mittwoch. Ob in Ausnahmefällen eine spätere Abmeldung möglich ist, bleibt offen: Das Wort „grundsätzlich“ schließt sie nicht aus, das Gesetz nennt aber keine Ausnahme. -/
theorem frage_abmeldung_16_juli :
    abmeldungFristgerecht ⟨2026, 7, 16⟩ 2026 = .nein ∧ abmeldungFristgerecht ⟨2026, 7, 15⟩ 2026 = .ja := by decide +kernel

/-! ## Gruppengröße -/

open AustrianLawLean.OoeKBBG.Gruppen in
/-- **Frage:** Dürfen in einer Krabbelstubengruppe im Dezember 2026 elf Kinder gleichzeitig ohne Zustimmung der Bildungsdirektion betreut werden?
    **Antwort:** Nein. Die Höchstzahl ist zehn (§ 7 Abs 1 Z 1 Oö. KBBG), und auch beim Teilen von Plätzen dürfen „nicht mehr als zehn Kinder gleichzeitig“ betreut werden (Abs 5 Z 1). Mit Zustimmung ist eine Überschreitung möglich (Abs 6). -/
theorem frage_krabbelstube_elf_gleichzeitig :
    belegung .krabbelstube ⟨2026, 12, 13⟩ true 11 = .ueberHoechstzahl ∧
    teilungErlaubt .krabbelstube ⟨2026, 12, 13⟩ 2 11 .offen = .nein := by decide

open AustrianLawLean.OoeKBBG.Gruppen in
/-- **Frage:** Dürfen in einer Krabbelstubengruppe elf Kinder angemeldet sein, wenn nie mehr als zehn gleichzeitig da sind?
    **Antwort:** Ja, durch Teilen von Plätzen: Zwei Plätze dürfen zwischen jeweils zwei Kindern geteilt werden, solange höchstens zehn Kinder gleichzeitig betreut werden (§ 7 Abs 5 Z 1). Elf Kinder auf zehn Plätzen brauchen dafür einen geteilten Platz. -/
theorem frage_krabbelstube_elf_angemeldet :
    teilungErlaubt .krabbelstube ⟨2026, 12, 13⟩ (11 - Form.hoechst .krabbelstube ⟨2026, 12, 13⟩) 10 .offen = .ja := by decide

open AustrianLawLean.OoeKBBG.Gruppen in
/-- **Frage:** Darf eine Kindergartengruppe mit 22 Kindern im September 2028 ohne Zustimmung und ohne Platzteilung geführt werden?
    **Antwort:** Nein. Im Dezember 2026 wäre das noch möglich; die Höchstzahl sinkt aber von 22 (bis 31. August 2028) auf 21 (§ 7 Abs 1 Oö. KBBG mit der Übergangsbestimmung). -/
theorem frage_kindergartengruppe_22 :
    belegung .kindergarten ⟨2026, 12, 13⟩ false 22 = .regulaer ∧
    belegung .kindergarten ⟨2028, 9, 1⟩ false 22 = .ueberHoechstzahl := by decide

/-! ## Beitrag und Öffnungszeiten -/

open AustrianLawLean.OoeKBBG.Betrieb in
/-- **Frage:** Kostet der Besuch eines weder freien noch betrieblichen Kindergartens (also weder eines Kindergartens ohne die allgemeinen Förderungsvoraussetzungen des § 29, § 2 Abs 1 Z 1b, noch eines Betriebskindergartens für Kinder von Beschäftigten, Z 1a) vor dem Schuleintritt nach 13:00 Uhr etwas, wenn der Besuch nicht der Kindergartenpflicht dient? Gefragt für die Zeit seit 1. September 2024.
    **Antwort:** Ja, es ist ein Nachmittagstarif zu leisten (§ 3 Abs 3a Oö. KBBG); davor ist der Besuch beitragsfrei. Bei unregelmäßigem Besuch ohne Rechtfertigung kann trotzdem ein Beitrag eingehoben werden, außer im verpflichtenden Kindergartenbesuch (§ 27 Abs 1a). Material- und Veranstaltungsbeiträge sind davon nicht erfasst (Abs 1b). -/
theorem frage_beitrag_13_uhr :
    beitragsart ⟨2026, 12, 22⟩ .sonstig .kindergarten true 779 false = .beitragsfrei ∧
    beitragsart ⟨2026, 12, 22⟩ .sonstig .kindergarten true 780 false = .nachmittagstarif := by decide

open AustrianLawLean.OoeKBBG.Betrieb in
/-- **Frage:** Der Kindergarten hat im Arbeitsjahr 2026/27 nur 46 Wochen geöffnet, und in den Schulferien gibt es auch kein übergreifendes Angebot. Genügt das?
    **Antwort:** Nein. Die Zahl der mindestens geöffneten Wochen pro Arbeitsjahr darf 47 nicht unterschreiten (§ 8 Abs 2 Oö. KBBG). Mit einer Woche eines einrichtungs- oder gemeindeübergreifenden Angebots in den Schulferien wäre die Zahl erreicht. -/
theorem frage_46_wochen :
    wochenGeoeffnetGenuegt ⟨2026, 9, 1⟩ 46 0 = .nein ∧ wochenGeoeffnetGenuegt ⟨2026, 9, 1⟩ 46 1 = .ja := by decide

end AustrianLawLean.Fragen.OoeKinderbetreuung
