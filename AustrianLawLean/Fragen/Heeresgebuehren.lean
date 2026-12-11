import AustrianLawLean.HGG.Bezuege
import AustrianLawLean.HGG.Familienunterhalt

/-!
# Fragen: Heeresgebühren

Beispielfragen an die Module zum Heeresgebührengesetz 2001 (`HGG/Bezuege.lean`, `HGG/Familienunterhalt.lean`). Beträge ab
1. Juli 2026 (Verordnung BGBl. II Nr. 220/2026). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Heeresgebuehren

/-! ## Heeresgebühren -/

open HGG.Bezuege in
/-- **Frage:** Ich leiste ab Juli 2026 den Grundwehrdienst, ohne Prämien und ohne Einsatz. Bekomme ich für einen vollen Kalendermonat mehr als 625 Euro an Monatsgeld und Grundvergütung?
    **Antwort:** Ja, 625,57 Euro: 297,99 Euro Monatsgeld (8,46 vH des Bezugsansatzes, § 3 Abs 1 HGG 2001) und 327,58 Euro Grundvergütung (9,3 vH, § 5 Abs 1 Z 1), so in der Verordnung BGBl. II Nr. 220/2026 festgestellt. -/
theorem frage_monatsbezug :
    625 * 100 < monatsbezug feststellung2026 false .keine ∧ monatsbezug feststellung2026 false .keine = 62557 ∧
    feststellung2026.monatsgeld = 29799 ∧ feststellung2026.grundverguetung = 32758 := by decide

open HGG.Bezuege in
/-- **Frage:** Bekommt ein Zivildiener ab Juli 2026 genau so viel wie ein Grundwehrdiener an Monatsgeld und Grundvergütung?
    **Antwort:** Nein, drei Cent mehr: 625,60 Euro gegen 625,57 Euro. Beide bekommen 17,76 vH des Referenzbetrags (§ 25a Abs 2 Z 1 ZDG; 8,46 und 9,3 vH nach §§ 3 und 5 HGG 2001), aber der Zivildiener bekommt den Betrag auf volle 10 Cent aufgerundet (§ 26 Abs 2 ZDG), der Grundwehrdiener jeden Teil kaufmännisch auf Cent (§ 54 Abs 3 HGG 2001). -/
theorem frage_zivildiener :
    zivildienstGrundverguetung 352235 = 62560 ∧ monatsbezug feststellung2026 false .keine = 62557 := by decide

open HGG.Familienunterhalt in
/-- **Frage:** Ich bin am 6. Juli 2026 eingerückt und habe die Wohnkostenbeihilfe am 7. Oktober 2026 beantragt. Bekomme ich sie für Juli bis Oktober?
    **Antwort:** Nein. Der Antrag kam später als drei Monate nach dem Antritt (die drei Monate endeten am 6. Oktober), daher beginnt der Anspruch erst am 1. November 2026 (§ 23 Abs 2 HGG 2001). Mit einem Antrag am 6. Oktober hätte er ab dem 6. Juli gegolten. Annahme (Lesart): Die Frist endet an dem Tag, der durch seine Zahl dem Antrittstag entspricht. -/
theorem frage_antrag_zu_spaet :
    anspruchsbeginn ⟨2026, 7, 6⟩ ⟨2026, 10, 7⟩ = ⟨2026, 11, 1⟩ ∧
    anspruchsbeginn ⟨2026, 7, 6⟩ ⟨2026, 10, 6⟩ = ⟨2026, 7, 6⟩ := by decide

open HGG.Familienunterhalt HGG.Bezuege in
/-- **Frage:** Ich hatte vor dem Grundwehrdienst kein Einkommen, wohne allein als Hauptmieter und zahle 700 Euro Miete samt Betriebskosten. Ersetzt mir die Wohnkostenbeihilfe ab Juli 2026 die ganze Miete?
    **Antwort:** Nein. Ohne Einkommen gilt die Mindestbemessungsgrundlage von 1 690,73 Euro (§ 29 HGG 2001), und ohne Familie im Haushalt gibt es höchstens 30 vH davon, 507,22 Euro im Monat (§ 32 Abs 3). Annahme: Die Wohnung war schon bei der Einberufung bewohnt und gemeldet. -/
theorem frage_miete_ganz :
    wohnkostenbeihilfe (bemessungsgrundlage feststellung2026 none)
      (kosten feststellung2026 70000 0 0 1 1 0) (.ohneHaushalt 0) = 50722 := by decide

open HGG.Familienunterhalt in
/-- **Frage:** Meine Frau und drei Kinder leben mit mir im Haushalt. Bekommen wir mehr Familienunterhalt, wenn ein viertes Kind dazukommt?
    **Antwort:** Nein. Ehegattin (50 vH) und drei Kinder (je 10 vH) ergeben schon die Obergrenze von 80 vH der Bemessungsgrundlage (§ 30 Abs 1 und 4 HGG 2001); das gilt für jede Bemessungsgrundlage. Annahmen: Die Ehegattin lebt nicht dauernd getrennt, für alle Kinder besteht ein Anspruch auf Familienunterhalt (Familienbeihilfe, § 25 Abs 1 Z 2), und sonst begründet niemand Familienunterhalt. -/
theorem frage_viertes_kind (bg : Nat) :
    familienunterhalt bg (beispielMitPartner 4) = familienunterhalt bg (beispielMitPartner 3) := viertes_kind_bringt_nichts bg

open HGG.Familienunterhalt in
/-- **Frage:** Ich wohne als Untermieter in einer Wohngemeinschaft und teile Küche und Bad. Kann ich Wohnkostenbeihilfe bekommen?
    **Antwort:** Ja, nach dem heutigen Wortlaut: Als eigene Wohnung gelten auch Räumlichkeiten, die man als Untermieter bewohnt (§ 31 Abs 1 Z 1 HGG 2001); die Kosten werden anteilig abgegolten. Vor 2023 war der Untermieter nicht selbst genannt (die Fassung von Dezember 2019 bis 2022 nannte Untermieter nur als Mitbewohner eines Eigentümers oder Hauptmieters); zur Fassung bis 2019 verlangte der VwGH eine abgeschlossene Einheit und verneinte bei gemeinsamer Küche, Bad und WC (VwGH 2012/11/0150); zur heutigen Fassung wurde keine Entscheidung gefunden. Annahmen: gemeldet, bei der Einberufung schon entgeltlich bewohnt, nicht die Wohnung, in der man mit 14 Jahren gemeldet war (sonst kein Anspruch, weil eine Wohngemeinschaft mit geteilter Küche und Bad keine abgeschlossene Einheit ist, § 31 Abs 2 Z 2), die Beibehaltung ist erforderlich und die Kosten sind nachgewiesen. -/
theorem frage_wohngemeinschaft :
    anspruch ⟨2026, 5, 4⟩ { musterWohnung with titel := .untermiete, wohnungMit14 := false } = .ja ∧
    anspruch ⟨2026, 5, 4⟩
      { musterWohnung with titel := .untermiete, wohnungMit14 := true, abgeschlosseneEinheit := .nein } =
      .nein .wohnungMit14 ∧
    eigeneWohnungBis2019 false true = false := by decide

end AustrianLawLean.Fragen.Heeresgebuehren
