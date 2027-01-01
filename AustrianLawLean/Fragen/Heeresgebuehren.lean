import AustrianLawLean.HGG.Bezuege
import AustrianLawLean.HGG.Familienunterhalt
import AustrianLawLean.HGG.Besoldung
import AustrianLawLean.HGG.Entschaedigung
import AustrianLawLean.HGG.Einkommen
import AustrianLawLean.HGG.Verjaehrung

/-!
# Fragen: Heeresgebühren

Beispielfragen an die Module zum Heeresgebührengesetz 2001 (`HGG/Bezuege.lean`, `HGG/Familienunterhalt.lean`, `HGG/Besoldung.lean`,
`HGG/Entschaedigung.lean`, `HGG/Einkommen.lean`, `HGG/Verjaehrung.lean`). Beträge ab
1. Juli 2026 (Verordnung BGBl. II Nr. 220/2026). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Heeresgebuehren

/-! ## Heeresgebühren -/

open HGG.Bezuege in
/-- **Frage:** Ich leiste ab Juli 2026 den Grundwehrdienst, ohne Prämien und ohne Einsatz. Bekomme ich für einen vollen Kalendermonat mehr als 625 Euro an Monatsgeld und Grundvergütung?
    **Antwort:** Ja, 625,57 Euro: 297,99 Euro Monatsgeld (8,46 vH des Bezugsansatzes, § 3 Abs 1 HGG 2001) und 327,58 Euro Grundvergütung (9,3 vH, § 5 Abs 1 Z 1), so in der Verordnung BGBl. II Nr. 220/2026 festgestellt. Ab 2027 erstmals Taugliche bekommen mehr (§ 61 Abs 21 HGG 2001). -/
theorem frage_monatsbezug :
    monatsbezug ⟨2026, 3, 2⟩ feststellung2026 false .keine = some 62557 ∧ 625 * 100 < 62557 ∧
    feststellung2026.monatsgeld = 29799 ∧ feststellung2026.grundverguetung = 32758 := by decide +kernel

open HGG.Bezuege in
/-- **Frage:** Bekommt ein Zivildiener ab Juli 2026 genau so viel wie ein Grundwehrdiener an Monatsgeld und Grundvergütung?
    **Antwort:** Nein, drei Cent mehr: 625,60 Euro gegen 625,57 Euro. Beide bekommen 17,76 vH des Referenzbetrags (§ 25a Abs 2 Z 1 ZDG; 8,46 und 9,3 vH nach §§ 3 und 5 HGG 2001), aber der Zivildiener bekommt den Betrag auf volle 10 Cent aufgerundet (§ 26 Abs 2 ZDG), der Grundwehrdiener jeden Teil kaufmännisch auf Cent (§ 54 Abs 3 HGG 2001). -/
theorem frage_zivildiener :
    zivildienstGrundverguetung 352235 = 62560 ∧ monatsbezug ⟨2026, 3, 2⟩ feststellung2026 false .keine = some 62557 := by decide +kernel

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

open HGG.Besoldung in
/-- **Frage:** Ich bin in Österreich wehrpflichtig, seit 1. März 2027 im Ausbildungsdienst und höre am 15. November 2027 auf, ohne eine Ausnahme nach § 6 Abs 5 HGG 2001. Muss ich Geld zurückzahlen?
    **Antwort:** Ja, wie viel, hängt davon ab, wann Sie erstmals für tauglich befunden wurden (§ 61 Abs 21 HGG 2001): vor 2027 sind es 3.442,88 Euro (57 Prozent von sechs Monatsprämien zu je 28,58 Prozent des Bezugsansatzes), ab 2027 3.907,11 Euro (acht volle und eine halbe Monatsprämie, je die Differenz zur Grundvergütung). Beides ist mit dem Bezugsansatz von Juli 2026 gerechnet (3 522,35 Euro, gilt bis Juli 2027; ab August 2027 3 564,79 Euro, BGBl. II Nr. 402/2026). Der Betrag ist wie ein Übergenuss hereinzubringen (§ 6 Abs 4 Z 3): Raten und Stundung sind möglich (§ 55 Abs 2 und 3), und bei besonderer Härte kann ganz oder teilweise davon Abstand genommen werden (Ermessen). Auf guten Glauben beim Empfang kommt es nicht an (VwGH 2006/11/0124). -/
theorem frage_wehrdienst_erstattung :
    erstattung ⟨2026, 6, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 11, 15⟩ .sonstig 6 0 30 352235 = .betrag 344288 ∧
    erstattung ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ ⟨2027, 11, 15⟩ .sonstig 8 15 30 352235 = .betrag 390711 := by decide +kernel

open HGG.Besoldung in
/-- **Frage:** Ich leiste eine Milizübung und bin Unteroffizier. Bekomme ich während eines Einsatzes nach § 2 Abs 1 lit. a WG 2001 die Milizprämie?
    **Antwort:** Nein. Während des Einsatzes und seiner unmittelbaren Vorbereitung gebührt keine Milizprämie (§ 9a HGG 2001); außerhalb sind es für einen vollen Monat 646,70 Euro. -/
theorem frage_milizpraemie :
    milizpraemie ⟨2026, 9, 1⟩ .unteroffiziere true 30 30 352235 = .kein ∧
    milizpraemie ⟨2026, 9, 1⟩ .unteroffiziere false 30 30 352235 = .betrag 64670 := by decide

open HGG.Besoldung in
/-- **Frage:** Ich habe 2021 zwölf Tage Milizübung geleistet und seit September 2024 nur vier Tage. Bekomme ich eine Milizausbildungsvergütung?
    **Antwort:** Nach unserer Lesart nein; anders gelesen ja. Nötig sind Milizübungen von mindestens fünf Tagen nach dem Inkrafttreten, hier gelesen als ab 1. September 2024, also der Novelle von 2024 (§ 61 Abs 20 HGG 2001); mit fünf Tagen zählten alle 17 Tage. Meint das Gesetz sein eigenes Inkrafttreten 2001, zählen 16 Tage. -/
theorem frage_milizausbildung :
    anrechenbareTage [⟨⟨2021, 5, 3⟩, 12, true⟩, ⟨⟨2024, 10, 7⟩, 4, true⟩] = 0 ∧
    anrechenbareTage [⟨⟨2021, 5, 3⟩, 12, true⟩, ⟨⟨2024, 10, 7⟩, 5, true⟩] = 17 ∧
    anrechenbareTageGegenlesart [⟨⟨2021, 5, 3⟩, 12, true⟩, ⟨⟨2024, 10, 7⟩, 4, true⟩] = 16 := by decide

open HGG.Entschaedigung in
/-- **Frage:** Ich verliere durch eine Milizübung im August 2026 in einem Monat 2.000 Euro. Bekomme ich auf Antrag nur 1.690,73 Euro?
    **Antwort:** Nein, 2.000 Euro: die Pauschalentschädigung von 1.690,73 Euro (§ 36 Abs 1) und den Rest als Entschädigung (Abs 2), sofern diese für den ganzen Wehrdienst nach Lohnsteuer ein Viertel des Kleinbetrages übersteigt (hier mit 1 Euro angenommen). Annahme: Die 2.000 Euro sind der Entgang, wie er nach § 37 oder § 38 bemessen wird, nicht bloß der tatsächliche Verlust im Monat. Der Rest über der Pauschale braucht einen Antrag binnen sechs Monaten nach der Entlassung (§ 43 Abs 1); wer seine Bezüge fortgezahlt bekommt, für den gilt anderes (§§ 40, 41). -/
theorem frage_milizentschaedigung :
    entschaedigung ⟨2026, 8, 1⟩ true true 200000 30000 100 352235 = .betrag 200000 := by decide

open HGG.Entschaedigung in
/-- **Frage:** Ich wurde am 30. April 2027 entlassen, und mein Antrag auf Entschädigung langt erst am 3. November 2027 ein. Ist er rechtzeitig?
    **Antwort:** Offen, wenn Sie ihn spätestens am 2. November zur Post gegeben haben, sonst nein. Die sechs Monate enden am Samstag, 30. Oktober, verschoben auf Dienstag, 2. November 2027 (§ 43 Abs 1 HGG 2001; der 1. November ist Feiertag). Nach § 33 Abs 3 AVG wird der Postlauf nicht eingerechnet, die Aufgabe am letzten Tag genügt dann; ob das für diese Frist gilt, ist nicht entschieden. Sicher ist, den Antrag rechtzeitig einlangen zu lassen. Eine Wiedereinsetzung ist zulässig (§ 43 Abs 3), aber nur unter den Voraussetzungen des § 71 AVG. -/
theorem frage_heeresantragsfrist :
    lage (antragsEnde ⟨2027, 4, 30⟩) ⟨2027, 11, 3⟩ (.aufDemWeg ⟨2027, 11, 2⟩) = .unklar ∧
    lage (antragsEnde ⟨2027, 4, 30⟩) ⟨2027, 11, 3⟩ (.aufDemWeg ⟨2027, 11, 3⟩) = .versaeumtWiedereinsetzungZulaessig ∧
    lage (antragsEnde ⟨2027, 4, 30⟩) ⟨2027, 11, 3⟩ .ohnePostlauf = .versaeumtWiedereinsetzungZulaessig := by decide

open HGG.Einkommen in
/-- **Frage:** Ich bin selbständig, erstmals im Jahr vor der Einberufung veranlagt, und habe weder Bescheid noch Steuererklärung. Bekomme ich Entschädigung sofort?
    **Antwort:** Nein. Über den Antrag auf Entschädigung wird erst nach Vorlage der Steuererklärung entschieden (§ 38 Abs 3 HGG 2001); für den Familienunterhalt wird dagegen zunächst die Mindestbemessungsgrundlage herangezogen (§ 27 Abs 3). -/
theorem frage_selbstaendig :
    basis ⟨2026, 9, 1⟩ .entschaedigung .erstmalsVorjahr true ⟨none, none, none, none⟩ = .wartenAufErklaerung ∧
    basis ⟨2026, 9, 1⟩ .familienunterhalt .erstmalsVorjahr true ⟨none, none, none, none⟩ = .mindestbemessung := by decide

open HGG.Verjaehrung in
/-- **Frage:** Ich habe am 1. März 2018 zu viel Geld bekommen und gutgläubig war ich nicht. Kann der Bund es im Juni 2021 noch zurückverlangen?
    **Antwort:** Nein, im Modell: Die Rückforderung verjährt drei Jahre ab Auszahlung (damals § 55 Abs 4, heute § 56a Abs 2 HGG 2001); ohne Hemmung oder Unterbrechung war sie nach Ablauf des 1. März 2021 verjährt. -/
theorem frage_uebergenuss_verjaehrt :
    rueckforderungRechtzeitig ⟨2018, 3, 1⟩ ⟨2021, 6, 1⟩ 0 = .nein := by decide

open Grundlagen.Wertung HGG.Verjaehrung in
/-- **Frage:** Muss ich einen Betrag zurückzahlen, den ich zu Unrecht, aber in gutem Glauben bekommen habe?
    **Antwort:** Nein (§ 55 Abs 1 HGG 2001). Ob man in gutem Glauben war, ist eine Wertung, die das Modell nicht trifft. -/
theorem frage_guter_glaube : ersatzpflichtig true Wertung.ja = Wertung.nein := by decide

end AustrianLawLean.Fragen.Heeresgebuehren
