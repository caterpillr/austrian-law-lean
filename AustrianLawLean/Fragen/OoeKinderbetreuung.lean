import AustrianLawLean.OoeKBBG.Kindergartenpflicht
import AustrianLawLean.OoeKBBG.Gruppen
import AustrianLawLean.OoeKBBG.Betrieb

/-!
# Fragen: Kindergarten und Kinderbetreuung in Oberösterreich

Beispielfragen an die Module `OoeKBBG/Kindergartenpflicht.lean`, `OoeKBBG/Gruppen.lean` und `OoeKBBG/Betrieb.lean` (Oö. Kinderbildungs- und
-betreuungsgesetz). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeKinderbetreuung

/-! ## Kindergartenpflicht -/

open AustrianLawLean.OoeKBBG.Kindergartenpflicht in
/-- **Frage:** Mein Kind ist am 15. März 2021 geboren, wir haben den Hauptwohnsitz in Oberösterreich und es besucht die Schule nicht vorzeitig. Ist es im Arbeitsjahr, das am 1. September 2026 beginnt, kindergartenpflichtig?
    **Antwort:** Ja. Es hat bis zum 31. August 2026 das 5. Lebensjahr vollendet (§ 3a Abs 1 Oö. KBBG); davor, im Arbeitsjahr ab September 2025, noch nicht, danach, im Arbeitsjahr ab September 2027, ist die Pflicht beendet. -/
theorem frage_kindergartenpflicht_2026 :
    lage ⟨⟨2021, 3, 15⟩, true, false⟩ 2026 = .pflichtig := by decide

open AustrianLawLean.OoeKBBG.Kindergartenpflicht in
/-- **Frage:** Mein Kind wird am 1. September 2021 geboren sein, wir sind in Oberösterreich hauptwohnsitzgemeldet: Ist es schon im Arbeitsjahr ab 1. September 2026 kindergartenpflichtig, und wie ist es bei einer Geburt am 2. September 2021?
    **Antwort:** Ja für den 1. September 2021, Nein für den 2. September 2021 (dort erst ab 2027). Das beruht auf der Ablaufregel für „bis zum 31. August“ (Vollendung mit Ablauf des Vortags des Geburtstags); das Gesetz sagt es nicht ausdrücklich. -/
theorem frage_kindergartenpflicht_stichtag :
    lage ⟨⟨2021, 9, 1⟩, true, false⟩ 2026 = .pflichtig ∧
    lage ⟨⟨2021, 9, 2⟩, true, false⟩ 2026 = .nochNichtImPflichtalter := by decide

open AustrianLawLean.OoeKBBG.Kindergartenpflicht in
/-- **Frage:** Darf mein kindergartenpflichtiges Kind sechs Wochen urlaubsbedingt fehlen, an denen Kindergartenpflicht besteht, ohne die Mindestanwesenheit zu verletzen?
    **Antwort:** Nein. Urlaubsbedingte Abwesenheit ist nur für „höchstens fünf Wochen“ zulässig (§ 3a Abs 4 Z 3 Oö. KBBG); fünf Wochen gehen noch. Andere gerechtfertigte Verhinderungen (Erkrankung, außergewöhnliche Ereignisse) sind davon unabhängig und hier nicht gemeint. -/
theorem frage_urlaub_sechs_wochen :
    urlaubZulaessig 6 = false ∧ urlaubZulaessig 5 = true := by decide

open AustrianLawLean.OoeKBBG.Kindergartenpflicht in
/-- **Frage:** Wir wollen unser Kind im Jahr 2026 vom Kindergartenbesuch abmelden (Betreuung zu Hause). Reicht es, wenn die Abmeldung am 16. Juli 2026 bei der Bildungsdirektion einlangt?
    **Antwort:** Nein, nicht ohne weiteres. Die Frist „grundsätzlich bis 15. Juli“ des Jahres, in dem die Kindergartenpflicht eintritt, ist am 16. Juli 2026 abgelaufen (§ 3b Abs 1 Oö. KBBG); ob das Gesetz eine spätere Abmeldung zulässt, sagt es mit „grundsätzlich“ nicht. -/
theorem frage_abmeldung_16_juli :
    abmeldungFristgerecht ⟨2026, 7, 16⟩ 2026 = false ∧ abmeldungFristgerecht ⟨2026, 7, 15⟩ 2026 = true := by decide

/-! ## Gruppengröße -/

open AustrianLawLean.OoeKBBG.Gruppen in
/-- **Frage:** Dürfen in einer Krabbelstubengruppe im Dezember 2026 elf Kinder ohne Zustimmung der Bildungsdirektion betreut werden?
    **Antwort:** Nein. Die Höchstzahl ist zehn (§ 7 Abs 1 Z 1 Oö. KBBG); elf Kinder gehen nur mit Zustimmung nach Abs 6 (Überschreitung um bis zu zwei), eine Aufteilung auf zwei Gruppen ergäbe 6 und 5 Kinder, die kleinere unter der Mindestzahl 6. -/
theorem frage_krabbelstube_elf_kinder :
    belegung .krabbelstube ⟨2026, 12, 13⟩ 11 ≠ .regulaer ∧ belegung .krabbelstube ⟨2026, 12, 13⟩ 5 = .unterMindestzahl := by decide

open AustrianLawLean.OoeKBBG.Gruppen in
/-- **Frage:** Darf eine Kindergartengruppe mit 22 Kindern im Dezember 2026 ohne Zustimmung geführt werden, und im September 2028?
    **Antwort:** Ja im Dezember 2026, Nein im September 2028. Die Höchstzahl sinkt von 23 (bis 31. August 2025) über 22 (bis 31. August 2028) auf 21 (§ 7 Abs 1 Oö. KBBG mit der Übergangsbestimmung). -/
theorem frage_kindergartengruppe_22 :
    belegung .kindergarten ⟨2026, 12, 13⟩ 22 = .regulaer ∧ belegung .kindergarten ⟨2028, 9, 1⟩ 22 ≠ .regulaer := by decide

/-! ## Beitrag und Öffnungszeiten -/

open AustrianLawLean.OoeKBBG.Betrieb in
/-- **Frage:** Kostet der Kindergarten vor dem Schuleintritt um 12:59 Uhr etwas, und ab 13:00 Uhr?
    **Antwort:** Nein bis 12:59 Uhr (beitragsfrei), Ja ab 13:00 Uhr: dann ist ein Nachmittagstarif zu leisten (§ 3 Abs 3a Oö. KBBG); im verpflichtenden Kindergartenbesuch wird nie ein Elternbeitrag eingehoben (§ 27 Abs 1a Satz 2). -/
theorem frage_beitrag_13_uhr :
    beitragsart .kindergarten true 779 false = .beitragsfrei ∧ beitragsart .kindergarten true 780 false = .nachmittagstarif := by decide

open AustrianLawLean.OoeKBBG.Betrieb in
/-- **Frage:** Der Kindergarten hat im Arbeitsjahr nur 46 Wochen geöffnet. Genügt das?
    **Antwort:** Nein. Die Zahl der mindestens geöffneten Wochen pro Arbeitsjahr darf 47 nicht unterschreiten (§ 8 Abs 2 Oö. KBBG). -/
theorem frage_46_wochen :
    wochenGeoeffnetGenuegt 46 = false ∧ wochenGeoeffnetGenuegt 47 = true := by decide

end AustrianLawLean.Fragen.OoeKinderbetreuung
