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

/-- **Frage:** Ich betreue in Wien gegen Entgelt und regelmäßig, für einen Teil des Tages, Kinder anderer Eltern in meiner Wohnung.
    Eines der Kinder wird heute 16 Jahre alt. Ist seine Betreuung noch eine Tagesbetreuung nach dem Wiener Tagesbetreuungsgesetz?
    **Antwort:** Nein. Mit dem vollendeten 16. Lebensjahr endet die Tagesbetreuung für dieses Kind (§ 1 Abs 1 WrTBG). Die anderen Kinder,
    die noch jünger sind, bleiben davon unberührt. -/
theorem frage_fjr_wien_sechzehn :
    AustrianLawLean.WrTBG.Gesetz.einordnung ⟨2010, 6, 15⟩ ⟨2026, 6, 15⟩ true false false false false .ja .ja =
      AustrianLawLean.WrTBG.Gesetz.Einordnung.keineTagesbetreuung ∧
    AustrianLawLean.WrTBG.Gesetz.einordnung ⟨2010, 6, 15⟩ ⟨2026, 6, 14⟩ true false false false false .ja .ja =
      AustrianLawLean.WrTBG.Gesetz.Einordnung.tagesbetreuung := by
  decide

/-- **Frage:** Über den Träger meiner Wiener Kindergruppe ist ein Insolvenzverfahren eröffnet. Bekommt die Kindergruppe trotzdem eine
    Bewilligung?
    **Antwort:** Nein. Ein Insolvenzverfahren oder die Nichteröffnung mangels kostendeckenden Vermögens schließt die Bewilligung einer
    Kindergruppe aus (§ 3 Abs 3 WrTBG); die übrigen Voraussetzungen spielen dann keine Rolle. -/
theorem frage_fjr_wien_insolvenz :
    AustrianLawLean.WrTBG.Gesetz.bewilligungAm ⟨2026, 6, 1⟩ true .ja .ja = .nein := by
  decide

/-- **Frage:** Mein Kind kommt am 1. September 2026 mit vier Jahren erstmals in eine Wiener Kindergruppe und wurde am 20. August 2022
    geboren. Reicht es, wenn die Sprachstandsfeststellung am 2. November 2026 gemacht wird?
    **Offen:** Die Frist endet am 31. Oktober 2026, einem Samstag (§ 1a Abs 3 WrTBG). Ob sie auf Montag, den 2. November 2026,
    verschoben wird, sagt das Gesetz nicht; das Modell rechnet keine Verschiebung. -/
theorem frage_fjr_wien_sprachstand :
    AustrianLawLean.WrTBG.Gesetz.sprachstandFrist ⟨2022, 8, 20⟩ ⟨2026, 9, 1⟩ =
      AustrianLawLean.WrTBG.Gesetz.SprachstandFrist.bis ⟨2026, 10, 31⟩ := by
  decide

/-- **Frage:** Mein Kind, geboren am 20. August 2022, kommt erst am 15. Jänner 2027 mit vier Jahren in die Wiener Kindergruppe.
    Gibt es dafür eine Frist für die Sprachstandsfeststellung?
    **Offen:** Der Wortlaut nennt für einen Eintritt nach dem 31. Oktober des Kindergartenjahres keine Frist (§ 1a Abs 3 WrTBG). -/
theorem frage_fjr_wien_sprachstand_spaet :
    AustrianLawLean.WrTBG.Gesetz.sprachstandFrist ⟨2022, 8, 20⟩ ⟨2027, 1, 15⟩ =
      AustrianLawLean.WrTBG.Gesetz.SprachstandFrist.offen := by
  decide

/-- **Frage:** Muss der Magistrat der Stadt Wien die Daten zur Inklusion meines Kindes, geboren am 15. Mai 2020, über den 31. Dezember
    2026 hinaus aufbewahren, wenn das Kind nach § 6a betreut wird?
    **Antwort:** Ja, bis zum 31. Dezember 2027: die Daten sind bis zum Ende des Jahres aufzubewahren, in dem das Kind das siebte
    Lebensjahr vollendet (§ 7a Abs 9 WrTBG). Bei einem Geburtstag am 1. Jänner hängt das Jahr an der Lesart; dann gibt das Modell keine Antwort. -/
theorem frage_fjr_wien_inklusion_daten :
    AustrianLawLean.WrTBG.Gesetz.inklusionsdatenAufbewahrungBis ⟨2020, 5, 15⟩ = some ⟨2027, 12, 31⟩ := by
  decide

/-- **Frage:** Darf eine Betreuerin in Wien für eine Verwaltungsübertretung der Tagesbetreuung eine Strafe von mehr als 2.100 Euro
    bekommen, wenn die Tat nach dem 1. Jänner 2002 begangen wurde?
    **Antwort:** Nein. Der Höchstbetrag beträgt 2.100 Euro (§ 8 Abs 1 WrTBG mit § 12 Abs 2). -/
theorem frage_fjr_wien_strafe :
    AustrianLawLean.WrTBG.Gesetz.hoechststrafeCent ⟨2002, 1, 1⟩ = some 210000 := by
  decide

/-- **Frage:** Bin ich als junger Mensch im Burgenland am Tag meines 30. Geburtstags noch für die Jugendförderung nach dem Burgenländischen
    Jugendförderungsgesetz 2007 förderfähig?
    **Offen:** Das Gesetz sagt „bis zum 30. Lebensjahr“ (§ 2 Abs 1 Z 1 Bgld. JFG). Ob der Tag des 30. Geburtstags noch dazugehört,
    lässt der Wortlaut offen. -/
theorem frage_fjr_bgld_jfg_dreissig :
    AustrianLawLean.BgldJFG.Gesetz.altersgrenzeAm ⟨2026, 6, 1⟩ ⟨1996, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen := by
  decide

/-- **Frage:** Bin ich im Burgenland mit 29 Jahren als junger Mensch für die Jugendförderung nach dem Burgenländischen
    Jugendförderungsgesetz 2007 förderfähig?
    **Antwort:** Ja, die Altersgrenze ist erfüllt (§ 2 Abs 1 Z 1 Bgld. JFG). Wer am 1. Jänner 1996 geboren ist, hat am 31. Dezember
    2025 29 Jahre vollendet. Ob die Förderung gewährt wird, entscheiden die persönliche und sachliche Förderungswürdigkeit (§ 3 Abs 2);
    einen Anspruch gibt es nicht (§ 3 Abs 3). -/
theorem frage_fjr_bgld_jfg_neunundzwanzig :
    AustrianLawLean.BgldJFG.Gesetz.altersgrenzeAm ⟨2026, 6, 1⟩ ⟨1996, 1, 1⟩ ⟨2025, 12, 31⟩ = .ja := by
  decide

/-- **Frage:** Ist der Jugendbeirat im Burgenland mit vier von sieben Mitgliedern beschlussfähig?
    **Antwort:** Ja. Mindestens die Hälfte der Mitglieder muss anwesend sein (§ 5 Abs 9 Bgld. JFG); vier von sieben sind mehr als die
    Hälfte. Drei von sieben reichen nicht. Der Beschluss braucht danach die einfache Mehrheit. -/
theorem frage_fjr_bgld_jfg_beirat :
    AustrianLawLean.BgldJFG.Gesetz.beschlussfaehig 7 4 = true ∧
    AustrianLawLean.BgldJFG.Gesetz.beschlussfaehig 7 3 = false := by
  decide

/-- **Frage:** Gilt im Vorarlberger Familienförderungsgesetz ein Ehepaar mit einem unversorgten Kind im gemeinsamen Haushalt als Familie?
    **Antwort:** Ja (§ 2 Abs 1 Vlbg. FFG), wenn das Kind unversorgt ist. Was „unversorgt“ heißt, sagt das Gesetz nicht; das Modell
    nimmt es als Eingabe. Ohne Kind im gemeinsamen Haushalt ist es keine Familie im Sinn des Gesetzes. -/
theorem frage_fjr_vbg_familie :
    AustrianLawLean.VbgFFG.Gesetz.familieAm ⟨2026, 6, 1⟩ true false true .ja = .ja ∧
    AustrianLawLean.VbgFFG.Gesetz.familieAm ⟨2026, 6, 1⟩ true false false .ja = .nein := by
  decide

/-- **Frage:** Muss ich in Vorarlberg für Amtshandlungen nach dem Familienförderungsgesetz Landes- oder Gemeindeverwaltungsabgaben zahlen?
    **Antwort:** Nein. Amtshandlungen aufgrund dieses Gesetzes sind davon befreit (§ 9 Vlbg. FFG). -/
theorem frage_fjr_vbg_abgaben :
    AustrianLawLean.VbgFFG.Gesetz.abgabenbefreiungAm ⟨2026, 6, 1⟩ true = .befreit := by
  decide

end AustrianLawLean.Fragen.FamilieJugendRest
