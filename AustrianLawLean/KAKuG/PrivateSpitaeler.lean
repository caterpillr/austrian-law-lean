import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KSchG.Ruecktritt

/-!
# Verträge im Spital: Rechnung im Privatspital, Vertrag am Krankenbett, ungültiges Honorar (§§ 39, 40, 62a, 62b KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 39 (`NOR40161733`), § 40 (`NOR40211933`), § 62a (`NOR40143490`), § 62b (`NOR40143491`).

* **Rechnung:** Ein Privatspital muss nach der Behandlung eine Rechnung ausstellen, wenn weder der Landesgesundheitsfonds noch eine österreichische Kasse zahlt.
* **Vertrag am Krankenbett:** Was Patienten während des Aufenthalts unterschreiben, ist unwirksam, wenn die Umstände einen Rücktritt nach § 3 Konsumentenschutzgesetz rechtfertigen.
* **Ungültiges Honorar:** Wer die Bewilligung ohne Bedarfsprüfung bekommen hat, weil er nur Privatleistungen anbietet, darf für Kassenleistungen kein Honorar verlangen. Dasselbe gilt für alles, was über die Bewilligung hinausgeht.
* **Bund oder Land:** §§ 39 und 40 sind Grundsätze für die Landesgesetze. §§ 62a und 62b gelten unmittelbar.
* **Seit wann:** § 39 gilt in dieser Fassung seit 25. April 2014, § 40 seit 16. Jänner 2019, §§ 62a und 62b seit 14. Dezember 2012. Frühere Zeiten sind nicht geprüft.

Was sonst für private Spitäler gilt, steht bei den einzelnen Themen, etwa in `KAKuG/Aufnahme.lean` und `KAKuG/Gebuehren.lean`.

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu `KAKuG §39`, `§40`, `§62a` und `§62b`, dazu die Entscheidungstexte der Gerichte im Volltext. Zu den hier berechneten Sätzen gab es keinen Treffer.

## Zweifel

* **Verträge nach dem Fern- und Auswärtsgeschäfte-Gesetz:** § 3 Konsumentenschutzgesetz gilt für sie nicht mehr, es ist jünger als § 62a. Ob ein solcher Vertrag am Krankenbett trotzdem unwirksam ist, ist `offen`. Dasselbe gilt für Versicherungsverträge.
* **Ambulatorium laut Strukturplan und verlegtes Haus (§ 62b):** Der heutige Wortlaut spricht für `ja`. § 62b verweist ohne Einschränkung auf § 3 Abs 2a und § 3a Abs 4, und beide erfassen heute auch diese Fälle. Der Zweifel kommt aus der Entstehung: Die Regel stammt aus dem Jahr 2010 (damals § 62g, BGBl. I Nr. 61/2010). Damals nannten § 3 Abs 2a und § 3a Abs 4 in der Fassung dieser Novelle nur Häuser, die ausschließlich Leistungen ohne Kassenerstattung anbieten. Die beiden anderen Fälle kamen später dazu, § 62b blieb gleich. Die Erläuterungen (RV 779 der Beilagen XXIV. GP, zu § 62g) verweisen auf die gleiche Regel für Gruppenpraxen in § 52b Abs 4 Ärztegesetz. Sie soll sicherstellen, »dass die tatsächliche Leistungserbringung in den Gruppenpraxen mit dem durch die Zulassung erlaubten Leistungsangebot bzw. mit den von der Zulassung ausgenommenen Leistungen auch tatsächlich übereinstimmt«. Ein Ambulatorium laut Strukturplan und ein verlegtes Haus dürfen aber auch Kassenleistungen anbieten, wenn ihre Bewilligung sie umfasst. Das Ergebnis ist deshalb `offen`.
* **Einmal jährlich (§ 40 Abs 1 lit e):** Das Modell rechnet ab der letzten Kontrolle. Rechnet man nach Kalenderjahren, wäre auch später rechtzeitig.

## Nicht modelliert

* @nicht-modelliert 10010285/p39/abs1/satz1: Begriff des privaten Spitals. Es ist jedes ohne Öffentlichkeitsrecht.
* @nicht-modelliert 10010285/p39/abs1/satz2: Auch einzelne Personen dürfen ein privates Spital betreiben, Erlaubnis ohne Bedingung.
* @nicht-modelliert 10010285/p39/abs2: Verweis auf das bürgerliche Recht.
* @nicht-modelliert 10010285/p39/abs3: Preise nach objektiven Kriterien ohne Diskriminierung, reine Wertung ohne weitere Merkmale.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 39, 40 Abs 3, 62a, 62b KAKuG: Rechnung im Privatspital, Vertrag am Krankenbett, ungültiges Honorar für Kassenleistungen | `rechnung_im_privatspital`, `vertrag_am_krankenbett`, `honorar_ungueltig`

namespace AustrianLawLean.KAKuG.PrivateSpitaeler

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Wer die Behandlung bezahlt. -/
inductive Zahler where
  | landesgesundheitsfonds
  /-- Österreichische Sozialversicherung oder Krankenfürsorge. -/
  | oesterreichischeKasse
  /-- Der Patient selbst oder jemand anderer, etwa eine Privatversicherung oder eine ausländische Kasse. -/
  | andere
  deriving DecidableEq, Repr

/-- § 40 Abs 3: Muss das Spital nach der Behandlung eine Rechnung darüber ausstellen? Der Absatz steht bei den privaten Spitälern. Zahlt eine Kasse oder der Fonds, verlangt er keine.
    * @key 10010285/p40/abs3 -/
def rechnungNoetig (privat : Bool) (z : Zahler) : Wertung :=
  if privat && z == .andere then .ja else .offen

/-- **Rechnung im Privatspital:** Wer selbst zahlt, bekommt eine Rechnung über die Leistungen. -/
theorem rechnung_im_privatspital :
    rechnungNoetig true .andere = .ja ∧ rechnungNoetig true .oesterreichischeKasse = .offen ∧ rechnungNoetig true .landesgesundheitsfonds = .offen ∧ rechnungNoetig false .andere = .offen := by decide

/-- § 40 Abs 1 lit e: Ist die letzte Kontrolle des Arzneivorrats in einem privaten Ambulatorium noch frisch genug? `haeufigerNoetig`: Wegen der Aufgabe des Ambulatoriums sind kürzere Abstände nötig, und dieser Abstand ist schon überschritten. Liegt `heute` vor der letzten Kontrolle, stimmen die Daten nicht, das Ergebnis ist `offen`.
    * @key 10010285/p40/abs1/lite -/
def vorratKontrolliert (zuletzt heute : Datum) (haeufigerNoetig : Wertung) : Wertung :=
  if !zuletzt.le heute then .offen else und (ofBool (heute.le (zuletzt.plusJahre 1))) haeufigerNoetig.nicht

/-- **Arzneivorrat im Ambulatorium:** mindestens einmal im Jahr zu kontrollieren, bei Bedarf öfter. -/
theorem vorrat_im_ambulatorium_jaehrlich :
    vorratKontrolliert ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ .nein = .ja ∧ vorratKontrolliert ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ .nein = .nein ∧ vorratKontrolliert ⟨2026, 3, 10⟩ ⟨2026, 10, 1⟩ .ja = .nein ∧
    vorratKontrolliert ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ .nein = .ja ∧ vorratKontrolliert ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ .nein = .offen := by decide

/-- § 62a: Ist der Vertrag unwirksam, den ein Patient unterschrieben hat? `imSpital`: Er hat während seines Aufenthalts im Spital unterschrieben. `g`: das Geschäft nach § 3 Konsumentenschutzgesetz. `nein` heißt nur, dass § 62a nicht greift.
    * @key 10010285/p62a/t1 -/
def vertragUnwirksam (imSpital : Bool) (g : KSchG.Ruecktritt.Geschaeft) : Wertung :=
  if !imSpital then .nein
  else if KSchG.Ruecktritt.hatRuecktrittsrecht g then .ja
  else if KSchG.Ruecktritt.hatRuecktrittsrecht { g with unterFaggOderVersVG := false } then .offen
  else .nein

/-- **Vertrag am Krankenbett:** Kommt ein Vertreter ans Bett, ist der Vertrag unwirksam, soweit § 3 Konsumentenschutzgesetz passt. Ein Rücktritt ist dann nicht nötig. Hat der Patient den Vertreter selbst wegen dieses Vertrags bestellt, greift § 62a meist nicht. Dasselbe gilt, wenn es vorher kein Gespräch gab, und bei sofort erfüllten Kleingeschäften. In diesen drei Fällen greift er aber doch, wenn der Vertreter gegen §§ 54, 57 oder 59 Gewerbeordnung verstoßen hat (§ 3 Abs 5 KSchG). Hat der Patient ohne den Vertreter unterschrieben und ohne dass dieser ihn gedrängt hat, hilft auch ein solcher Verstoß nicht. -/
theorem vertrag_am_krankenbett :
    vertragUnwirksam true KSchG.Ruecktritt.haustuer = .ja ∧ vertragUnwirksam false KSchG.Ruecktritt.haustuer = .nein ∧
    vertragUnwirksam true { KSchG.Ruecktritt.haustuer with verbraucherAnbahnung := true } = .nein ∧ vertragUnwirksam true { KSchG.Ruecktritt.haustuer with ort := .geschaeftsraeume } = .nein ∧
    vertragUnwirksam true { KSchG.Ruecktritt.haustuer with verbraucherAnbahnung := true, gewOVerstoss := true } = .ja ∧
    vertragUnwirksam true { KSchG.Ruecktritt.haustuer with keineBesprechungen := true } = .nein ∧ vertragUnwirksam true { KSchG.Ruecktritt.haustuer with keineBesprechungen := true, gewOVerstoss := true } = .ja ∧
    vertragUnwirksam true { KSchG.Ruecktritt.haustuer with sofortigeLeistungen := true, ueblichAusserhalb := true, entgeltCent := 2500 } = .nein ∧ vertragUnwirksam true { KSchG.Ruecktritt.haustuer with sofortigeLeistungen := true, ueblichAusserhalb := true, entgeltCent := 2500, gewOVerstoss := true } = .ja ∧
    vertragUnwirksam true { KSchG.Ruecktritt.haustuer with unternehmerAbwesend := true, gewOVerstoss := true } = .nein ∧ vertragUnwirksam true { KSchG.Ruecktritt.haustuer with unternehmerAbwesend := true, gedraengt := true } = .ja ∧
    vertragUnwirksam true { KSchG.Ruecktritt.haustuer with unterFaggOderVersVG := true } = .offen := by decide

/-- Wie das Haus zu seiner Bewilligung gekommen ist. -/
inductive Bewilligung where
  /-- Ohne Bedarfsprüfung, weil es nur Leistungen anbietet, die keine Kasse bezahlt (§ 3 Abs 2a, § 3a Abs 4 Z 2). -/
  | nurPrivatleistungen
  /-- Ambulatorium ohne Bedarfsprüfung, weil der Strukturplan Leistungen und Gebiet regelt (§ 3a Abs 4 Z 1). -/
  | ambulatoriumLautPlan
  /-- Ohne Bedarfsprüfung, weil es nur im selben Einzugsgebiet verlegt wurde (§ 3 Abs 2a, § 3a Abs 4 Z 3). -/
  | verlegung
  /-- Jede andere Bewilligung, etwa nach einer Bedarfsprüfung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 62b: Ist die Vereinbarung über das Honorar nichtig? `kassenleistung`: Die Sozialversicherung erstattet diese Leistung. `ueberBewilligung`: Sie geht über das bewilligte Angebot hinaus. Ist sie nichtig, muss das Haus den Patienten vorher nachweislich darüber aufklären. `nein` heißt nur, dass § 62b nicht greift.
    * @key 10010285/p62b/t1/satz1
    * @key 10010285/p62b/t1/satz2 -/
def honorarNichtig (b : Bewilligung) (kassenleistung ueberBewilligung : Wertung) : Wertung :=
  oder ueberBewilligung (match b with
    | .nurPrivatleistungen => kassenleistung
    | .ambulatoriumLautPlan | .verlegung => und kassenleistung .offen
    | .andere => .nein)

/-- **Ungültiges Honorar:** Ein reines Privathaus darf für Kassenleistungen kein Honorar vereinbaren. Kein Haus darf es für Leistungen, die nicht bewilligt sind. -/
theorem honorar_ungueltig :
    honorarNichtig .nurPrivatleistungen .ja .nein = .ja ∧ honorarNichtig .nurPrivatleistungen .nein .nein = .nein ∧ honorarNichtig .andere .ja .nein = .nein ∧
    [Bewilligung.nurPrivatleistungen, .ambulatoriumLautPlan, .verlegung, .andere].all (fun b => honorarNichtig b .nein .ja == .ja) = true ∧
    [Bewilligung.ambulatoriumLautPlan, .verlegung].all (fun b => honorarNichtig b .ja .nein == .offen && honorarNichtig b .nein .nein == .nein) = true := by decide

end AustrianLawLean.KAKuG.PrivateSpitaeler
