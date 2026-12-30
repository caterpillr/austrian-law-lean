import AustrianLawLean.WrTBG.Gesetz
import AustrianLawLean.BgldJFG.Gesetz
import AustrianLawLean.VbgFFG.Gesetz

/-!
# Fragen: Tagesbetreuung in Wien, Jugendförderung im Burgenland, Familienförderung in Vorarlberg

Beispielfragen an die Module `WrTBG.Gesetz`, `BgldJFG.Gesetz` und `VbgFFG.Gesetz`. Die Antworten gelten im Modell (Fassung des
RIS am 28. Dezember 2026, Stand 29. Dezember 2026; Geltungsbeginn je Regel im Kopf des Moduls). Wo der Wortlaut zwei Lesarten
zulässt, sagt die Antwort es.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FamilieJugendRest

open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie betreuen in Wien gegen Entgelt und regelmäßig für einen Teil des Tages Kinder anderer Eltern in Ihrer Wohnung.
    Eines der Kinder wird heute 16. Ist seine Betreuung noch Tagesbetreuung nach dem Wiener Tagesbetreuungsgesetz?
    **Antwort:** Nein. Mit dem vollendeten 16. Lebensjahr endet die Tagesbetreuung für dieses Kind (§ 1 Abs 1 WrTBG). Für die
    jüngeren Kinder ändert sich dadurch nichts. -/
theorem frage_fjr_wien_sechzehn :
    AustrianLawLean.WrTBG.Gesetz.einordnung ⟨2010, 6, 15⟩ ⟨2026, 6, 15⟩ true false false false false false .ja .ja =
      AustrianLawLean.WrTBG.Gesetz.Einordnung.keineTagesbetreuung ∧
    AustrianLawLean.WrTBG.Gesetz.einordnung ⟨2010, 6, 15⟩ ⟨2026, 6, 14⟩ true false false false false false .ja .ja =
      AustrianLawLean.WrTBG.Gesetz.Einordnung.tagesbetreuung := by
  decide

/-- **Frage:** Beim Träger Ihrer Wiener Kindergruppe scheint ein Insolvenzverfahren in der Insolvenzdatei auf. Bekommt die
    Kindergruppe trotzdem eine Bewilligung?
    **Antwort:** Nein. Ein solcher Eintrag, auch eine Nichteröffnung mangels kostendeckenden Vermögens, schließt die Bewilligung
    einer Kindergruppe aus (§ 3 Abs 3 WrTBG). Alle anderen Voraussetzungen helfen dann nicht. -/
theorem frage_fjr_wien_insolvenz :
    AustrianLawLean.WrTBG.Gesetz.bewilligungAm ⟨2026, 6, 1⟩ true .nein .ja = .nein ∧
    AustrianLawLean.WrTBG.Gesetz.bewilligungAm ⟨2026, 6, 1⟩ false .nein .ja = .ja := by
  decide

/-- **Frage:** Ihr Kind, geboren am 20. August 2022, kommt am 1. September 2026 mit vier Jahren erstmals in eine Wiener
    Kindergruppe. Reicht es, wenn die Sprachstandsfeststellung am 31. Oktober 2026 gemacht wird?
    **Antwort:** Ja, bis zu diesem Tag ist sie zu machen (§ 1a Abs 3 WrTBG). Der 31. Oktober 2026 ist ein Samstag; ob auch der
    Montag danach reicht, sagt das Gesetz nicht. Bei einer Tagesmutter oder einem Tagesvater gilt diese Frist nicht. -/
theorem frage_fjr_wien_sprachstand :
    AustrianLawLean.WrTBG.Gesetz.sprachstandFrist ⟨2022, 8, 20⟩ ⟨2026, 9, 1⟩ true true =
      AustrianLawLean.WrTBG.Gesetz.SprachstandFrist.bis ⟨2026, 10, 31⟩ := by
  decide

/-- **Frage:** Ihr Kind, geboren am 20. August 2022, kommt erst am 15. Jänner 2027 mit vier Jahren erstmals in eine Wiener
    Kindergruppe. Gibt es dafür eine Frist für die Sprachstandsfeststellung?
    **Antwort:** Das ist offen. Das Gesetz nennt für einen Eintritt nach dem 31. Oktober des Kindergartenjahres keine Frist
    (§ 1a Abs 3 WrTBG). Fragen Sie in der Kindergruppe nach dem Termin. -/
theorem frage_fjr_wien_sprachstand_spaet :
    AustrianLawLean.WrTBG.Gesetz.sprachstandFrist ⟨2022, 8, 20⟩ ⟨2027, 1, 15⟩ true true =
      AustrianLawLean.WrTBG.Gesetz.SprachstandFrist.offen := by
  decide

/-- **Frage:** Muss der Magistrat der Stadt Wien die Daten zur Inklusion Ihres Kindes, geboren am 15. Mai 2020, über das Jahr
    2026 hinaus aufbewahren, wenn das Kind nach § 6a betreut wird?
    **Antwort:** Ja, bis zum 31. Dezember 2027, also bis zum Ende des Jahres, in dem das Kind das siebte Lebensjahr vollendet
    (§ 7a Abs 9 WrTBG). Bei einem Geburtstag am 1. Jänner ist offen, welches Jahr das ist. -/
theorem frage_fjr_wien_inklusion_daten :
    AustrianLawLean.WrTBG.Gesetz.inklusionsdatenAufbewahrungBis ⟨2020, 5, 15⟩ = some ⟨2027, 12, 31⟩ := by
  decide

/-- **Frage:** Sie betreuen in Wien Tageskinder und haben nach 2001 gegen das Tagesbetreuungsgesetz verstoßen. Kann die Strafe
    über 2.100 Euro liegen?
    **Antwort:** Nein, 2.100 Euro sind die Obergrenze für diese Verwaltungsübertretungen (§ 8 Abs 1 und § 12 Abs 2 WrTBG). -/
theorem frage_fjr_wien_strafe :
    AustrianLawLean.WrTBG.Gesetz.hoechststrafeCent ⟨2002, 1, 1⟩ = some 210000 := by
  decide

/-- **Frage:** Erfüllen Sie an Ihrem 30. Geburtstag im Burgenland noch die Altersgrenze für die Jugendförderung nach dem
    Burgenländischen Jugendförderungsgesetz 2007?
    **Antwort:** Das ist offen. Das Gesetz sagt „bis zum 30. Lebensjahr“ (§ 2 Abs 1 Z 1 Bgld. JFG), und vom 29. Geburtstag bis zum
    Tag vor dem 31. lässt der Wortlaut das offen. Fragen Sie vor dem Antrag beim Land nach. -/
theorem frage_fjr_bgld_jfg_dreissig :
    AustrianLawLean.BgldJFG.Gesetz.altersgrenzeAm ⟨2026, 6, 1⟩ ⟨1996, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen := by
  decide

/-- **Frage:** Erfüllen Sie mit 28 Jahren im Burgenland die Altersgrenze für die Jugendförderung nach dem Burgenländischen
    Jugendförderungsgesetz 2007?
    **Antwort:** Ja, die Altersgrenze ist erfüllt (§ 2 Abs 1 Z 1 Bgld. JFG). Förderungen können gewährt werden, ein Anspruch besteht
    nicht (§ 3 Abs 3). Sie beantragen sie schriftlich bei der Landesregierung mit Projektbeschreibung und Finanzierungsplan. -/
theorem frage_fjr_bgld_jfg_achtundzwanzig :
    AustrianLawLean.BgldJFG.Gesetz.altersgrenzeAm ⟨2026, 6, 1⟩ ⟨1996, 1, 1⟩ ⟨2024, 12, 31⟩ = .ja := by
  decide

/-- **Frage:** Ist der Jugendbeirat im Burgenland mit vier von sieben Mitgliedern beschlussfähig?
    **Antwort:** Ja. Mindestens die Hälfte der Mitglieder muss anwesend sein (§ 5 Abs 9 Bgld. JFG); drei von sieben reichen nicht.
    Beschlüsse brauchen dann die einfache Mehrheit. -/
theorem frage_fjr_bgld_jfg_beirat :
    AustrianLawLean.BgldJFG.Gesetz.beschlussfaehig 7 4 = true ∧
    AustrianLawLean.BgldJFG.Gesetz.beschlussfaehig 7 3 = false := by
  decide

/-- **Frage:** Gilt ein Ehepaar in Vorarlberg mit einem unversorgten Kind im gemeinsamen Haushalt als Familie im Sinn des
    Familienförderungsgesetzes?
    **Antwort:** Ja (§ 2 Abs 1 Vlbg. FFG). Was „unversorgt“ heißt, bestimmt das Gesetz nicht näher. Ohne Kind im gemeinsamen
    Haushalt liegt keine Familie im Sinn des Gesetzes vor. -/
theorem frage_fjr_vbg_familie :
    AustrianLawLean.VbgFFG.Gesetz.familieAm ⟨2026, 6, 1⟩ true false true .ja = .ja ∧
    AustrianLawLean.VbgFFG.Gesetz.familieAm ⟨2026, 6, 1⟩ true false false .ja = .nein := by
  decide

/-- **Frage:** Müssen Sie in Vorarlberg für Amtshandlungen nach dem Familienförderungsgesetz Landes- oder
    Gemeindeverwaltungsabgaben zahlen?
    **Antwort:** Nein, Amtshandlungen aufgrund dieses Gesetzes sind davon befreit (§ 9 Vlbg. FFG). -/
theorem frage_fjr_vbg_abgaben :
    AustrianLawLean.VbgFFG.Gesetz.abgabenbefreiungAm ⟨2026, 6, 1⟩ true = .befreit := by
  decide

end AustrianLawLean.Fragen.FamilieJugendRest
