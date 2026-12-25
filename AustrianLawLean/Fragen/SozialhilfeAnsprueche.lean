import AustrianLawLean.NOeSHAG.Ansprueche
import AustrianLawLean.BgldSHG.Ansprueche
import AustrianLawLean.SbgSHG.Ansprueche

/-!
# Fragen: Rückzahlung, Übergang von Ansprüchen und Hilfe durch Dritte in der Sozialhilfe

Beispielfragen an die Module `NOeSHAG.Ansprueche`, `BgldSHG.Ansprueche` und `SbgSHG.Ansprueche`. Die Antworten gelten im Modell
(siehe Dateiköpfe). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeAnsprueche

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Niederösterreich -/

/-- **Frage:** Ich beziehe in Niederösterreich Sozialhilfe und habe am 2. März 2026 eine Arbeit begonnen. Reicht es, wenn ich das am
    30. März 2026 melde?
    **Antwort:** Nein. Sie müssen das unverzüglich melden, spätestens binnen zwei Wochen (§ 29 Abs 1 NÖ SAG). Gezählt ab dem Beginn der
    Arbeit endete diese Frist am 16. März. -/
theorem meldung_nach_vier_wochen :
    NOeSHAG.Ansprueche.anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ .offen = some .nein ∧
      NOeSHAG.Ansprueche.anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .ja = some .ja := by decide +kernel

/-- **Frage:** Ich habe 2021 in Niederösterreich Sozialhilfe bezogen und mein Einkommen verschwiegen. Kann das Land das Geld auch noch
    2030 zurückverlangen, obwohl Ersatzansprüche nach drei Jahren erlöschen?
    **Antwort:** Vielleicht, die Drei-Jahres-Frist schützt Sie nicht. Wer Einkommen verschweigt, muss zurückzahlen oder Ersatz leisten
    (§ 29 Abs 2 NÖ SAG). Die Frist gilt nur für den Kostenersatz, nicht für diese Rückzahlung (§ 35 Abs 4). Bei besonderer Härte darf die
    Behörde stunden oder nachsehen (§ 29 Abs 4). -/
theorem rueckforderung_2030 :
    NOeSHAG.Ansprueche.rueckerstattung ⟨2021, 5, 1⟩ true false false true = some .ja ∧
      NOeSHAG.Ansprueche.dreijahresfristLaesstZu .rueckerstattung false ⟨2021, 5, 1⟩ 2030 = some .ja ∧
      NOeSHAG.Ansprueche.dreijahresfristLaesstZu .ersatz false ⟨2021, 5, 1⟩ 2030 = some .nein ∧
      NOeSHAG.Ansprueche.nachsichtBefugnis ⟨2021, 5, 1⟩ .nein .ja .nein = some .ja := by decide

/-- **Frage:** Das Land hat mir in Niederösterreich geholfen, während ich auf mein Arbeitslosengeld wartete. Es wurde rückwirkend
    zugesprochen, ich habe aber nichts mehr davon. Muss ich die Hilfe trotzdem ersetzen?
    **Antwort:** Ja, in voller Höhe der Kosten dieser Zeit (§ 37 Abs 1 NÖ SAG). Dass Sie das Geld nicht mehr haben, ändert nichts. Angenommen
    ist, dass Sie einen Rechtsanspruch auf die Hilfe hatten, die Zeit 2025 liegt und die Drei-Jahres-Frist läuft. Bei besonderer Härte darf
    die Behörde stunden oder nachsehen (§ 37 Abs 2). -/
theorem arbeitslosengeld_nachzahlung :
    NOeSHAG.Ansprueche.rueckwirkend ⟨2025, 6, 1⟩ .alvg true 240000 true false = some 240000 ∧
      NOeSHAG.Ansprueche.rueckwirkend ⟨2025, 6, 1⟩ .alvg true 240000 false false = some 240000 ∧
      NOeSHAG.Ansprueche.nachsichtBefugnis ⟨2025, 6, 1⟩ .nein .ja .nein = some .ja := by decide

/-- **Frage:** Wir sind ein Krankenhaus in Niederösterreich und haben am 2. März 2026 einen Notfallpatienten aufgenommen, ohne die Behörde
    rechtzeitig zu erreichen. Die Versicherung lehnt die Kosten erst am 1. Juli 2026 ab. Können wir sie am 10. Juli noch beim Land
    beantragen?
    **Antwort:** Ja, die Frist ist noch offen. Sie verlängert sich um zwei Wochen ab Einlangen der Ablehnung, höchstens bis ein Jahr nach der
    Aufnahme (§ 38 Abs 4 NÖ SAG). Ohne die Verlängerung wäre sie am 2. Juni abgelaufen. Angenommen ist, dass die Ablehnung am 1. Juli
    einlangte. -/
theorem krankenhaus_frist :
    (NOeSHAG.Ansprueche.antragEndeKrankenhaus ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 7, 1⟩).rechtzeitig (Datum.toTag ⟨2026, 7, 10⟩) = .ja ∧
      (NOeSHAG.Ansprueche.antragEnde ⟨2026, 3, 2⟩).rechtzeitig (Datum.toTag ⟨2026, 7, 10⟩) = .nein ∧
      (NOeSHAG.Ansprueche.antragEndeKrankenhaus ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 4, 1⟩).rechtzeitig (Datum.toTag ⟨2027, 3, 3⟩) =
        .nein := by decide +kernel

/-- **Frage:** Ich habe 2025 in Niederösterreich durch falsche Angaben Sozialhilfe erlangt. Droht mir die neue Mindeststrafe von 200 Euro?
    **Antwort:** Nein, sie gilt erst für Taten ab dem 6. Jänner 2026. Für Ihre Tat gilt der frühere Rahmen bis 2 500 Euro ohne
    Mindeststrafe (§ 45 Abs 3 NÖ SAG). Falsche Angaben können aber auch als Betrug gerichtlich strafbar sein. Dann ist die Tat keine
    Verwaltungsübertretung, und das Gericht entscheidet (§ 45 Abs 1). -/
theorem tat_2025 :
    NOeSHAG.Ansprueche.strafrahmen ⟨2025, 11, 1⟩ = some ⟨0, 250000, none⟩ ∧
      NOeSHAG.Ansprueche.uebertretung ⟨2025, 11, 1⟩ .erschlichen false .ja = some .nein := by decide

/-! ## Burgenland -/

/-- **Frage:** Ich habe im Burgenland 2025 Sozialhilfe zu Unrecht bekommen, weil die Behörde falsch gerechnet hat. Ich habe alles richtig
    gemeldet und das Geld gutgläubig verbraucht. Muss ich es zurückzahlen?
    **Antwort:** Nein. Die Rückzahlung darf nicht vorgeschrieben werden, wenn die Hilfe ohne Ihr Verschulden zu Unrecht geleistet wurde und
    Sie das Geld gutgläubig empfangen haben (§ 20 Abs 4 Z 1 Bgld. SHG 2024). Angenommen ist, dass beides feststeht. -/
theorem fehler_der_behoerde :
    BgldSHG.Ansprueche.rueckerstattung ⟨2025, 6, 1⟩ false (BgldSHG.Ansprueche.vorschreibungVerboten .ja .ja .nein .nein) = some .nein := by
  decide

/-- **Frage:** Ich bin die Tochter eines Heimbewohners im Burgenland. Muss ich einen Kostenbeitrag aus meinem Einkommen zahlen?
    **Antwort:** Nein. Kinder sind für ihre Eltern im stationären Bereich vom Kostenbeitrag ausgenommen (§ 8 Abs 4 Z 1 Bgld. SHG 2024).
    Angenommen ist, dass die Leistung stationär ist. -/
theorem tochter_beitrag :
    BgldSHG.Ansprueche.beitragAusgenommen .kindGegenueberEltern true .nein = .ja := by decide

/-- **Frage:** Die Behörde im Burgenland zeigt meinem Schuldner am 15. März 2026 an, dass der Anspruch auf sie übergeht. Die Hilfe läuft
    seit 1. Jänner 2025. Gehen auch die Aufwendungen von 2025 über?
    **Antwort:** Nur zum Teil. Der Übergang reicht höchstens sechs Monate vor die Anzeige zurück (§ 24 Abs 4 Bgld. SHG 2024). Aufwendungen
    vor dem 15. September 2025 gehen nicht über. Angenommen ist, dass die Hilfe nicht unterbrochen war. -/
theorem sozialhilfe_uebergang_2025 :
    BgldSHG.Ansprueche.uebergangAb ⟨2025, 1, 1⟩ ⟨2026, 3, 15⟩ = some ⟨2025, 9, 15⟩ := by decide

/-- **Frage:** Ich habe im Burgenland am 1. April 2026 einen Mann ohne Wohnung dringend versorgt. Er hat am 15. Juni 2026 Sozialhilfe
    beantragt, ich meine Kosten erst am 20. Juli. Sind die Kosten vom 1. April ersatzfähig?
    **Antwort:** Ja, was den Zeitraum betrifft. Maßgeblich ist sein Antrag auf Sozialhilfe, nicht Ihr Kostenantrag (§ 26 Abs 2
    Bgld. SHG 2024). Der 1. April liegt innerhalb von drei Monaten vor dem 15. Juni. Für Ihren Kostenantrag nennt § 26 keine Frist. -/
theorem kosten_april :
    BgldSHG.Ansprueche.kostentagErsatzfaehig (some ⟨2026, 6, 15⟩) none ⟨2026, 4, 1⟩ = some .ja ∧
      BgldSHG.Ansprueche.kostentagErsatzfaehig (some ⟨2026, 7, 20⟩) none ⟨2026, 4, 1⟩ = some .nein := by decide

/-! ## Salzburg -/

/-- **Frage:** Das Land Salzburg bezahlt die Heimkosten meiner Mutter. Geht ihr Unterhaltsanspruch gegen mich, ihre Tochter, auf das
    Land über?
    **Antwort:** Nein, denn für Kinder gegenüber ihren Eltern entfällt der Kostenersatz (§ 44 Abs 2 lit a Salzburger Sozialhilfegesetz).
    Ersatzansprüche nach dem Zivilrecht (§ 1042 ABGB) bleiben davon aber unberührt (§ 44 Abs 1). -/
theorem tochter_uebergang :
    SbgSHG.Ansprueche.uebergangCent ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ true true .kindGegenueberEltern true false .nein false false 30000 90000 =
      some (.betrag 0) := by decide

/-- **Frage:** Ich habe 2015 in Salzburg offene Sozialhilfe (keine Heimunterbringung) bekommen. Konnte das Land 2019 noch Ersatz
    verlangen?
    **Antwort:** Nein. Damals galt eine Frist von drei Jahren ab dem Ende des Kalenderjahres (§ 45 Abs 1 in der früheren Fassung), sie
    endete mit 2018. Ein Parteiengehör während der Frist hätte sie neu beginnen lassen. Angenommen ist, dass es keines gab und keine
    Sicherstellung oder andere Hemmung. -/
theorem salzburg_alt :
    SbgSHG.Ansprueche.fristEnde false false ⟨2015, 3, 1⟩ ⟨2019, 6, 1⟩ none .nein = some .abgelaufen ∧
      SbgSHG.Ansprueche.fristEnde false false ⟨2015, 3, 1⟩ ⟨2019, 6, 1⟩ (some ⟨2018, 12, 1⟩) .nein = some .laeuft := by decide

/-- **Frage:** Ich habe 2018 in Salzburg offene Sozialhilfe bekommen, und das Land verlangt jetzt, 2026, Ersatz. Ist der Anspruch
    verfallen?
    **Antwort:** Das ist offen. Die damalige Frist von drei Jahren lief noch, als die Regel 2020 geändert wurde, und eine
    Übergangsbestimmung dazu gibt es nicht. Angenommen ist, dass es keine Heimunterbringung, keine Sicherstellung und keine Hemmung gab. -/
theorem salzburg_offen :
    SbgSHG.Ansprueche.fristEnde false false ⟨2018, 3, 1⟩ ⟨2026, 6, 1⟩ none .nein = some .offen := by decide

end AustrianLawLean.Fragen.SozialhilfeAnsprueche
