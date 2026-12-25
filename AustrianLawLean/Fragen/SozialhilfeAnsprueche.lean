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
    **Antwort:** Nein. § 29 Abs 1 NÖ SAG verlangt die Anzeige unverzüglich, längstens binnen zwei Wochen; der 30. März liegt nach dem
    16. März. **Annahme:** Kenntnis am Tag des Beginns. -/
theorem meldung_nach_vier_wochen :
    NOeSHAG.Ansprueche.anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ .offen = some .nein := by decide +kernel

/-- **Frage:** Ich habe 2021 in Niederösterreich zu Unrecht Sozialhilfe bezogen, weil ich mein Einkommen verschwiegen habe. Kann das Land
    das Geld auch noch 2030 zurückverlangen, obwohl Ersatzansprüche nach drei Jahren erlöschen?
    **Antwort:** Offen im Ganzen; die Dreijahresfrist des § 35 Abs 1 steht aber nicht entgegen, die Rückerstattung bleibt davon
    unberührt (§ 35 Abs 4). Andere Verjährungsregeln sind nicht geprüft. -/
theorem rueckforderung_2030 :
    NOeSHAG.Ansprueche.dreijahresfristLaesstZu .rueckerstattung false ⟨2021, 5, 1⟩ 2030 = some .ja ∧
      NOeSHAG.Ansprueche.dreijahresfristLaesstZu .ersatz false ⟨2021, 5, 1⟩ 2030 = some .nein := by decide

/-- **Frage:** Das Land hat mir in Niederösterreich geholfen, während ich auf mein Arbeitslosengeld wartete. Es wurde dann rückwirkend
    zugesprochen, ich habe aber nichts mehr davon. Muss ich die Hilfe trotzdem ersetzen?
    **Antwort:** Ja, in voller Höhe der Kosten dieser Zeit (§ 37 Abs 1 NÖ SAG), unabhängig von Vermögen, Einkommen und weiterer Notlage.
    **Annahmen:** Die Hilfe wurde auf Grund eines Rechtsanspruchs geleistet (§ 31 Abs 1); es bestand ein Anspruch nach dem AlVG für diese Zeit; die Zeit liegt 2025 und die Dreijahresfrist des § 35 Abs 1 ist nicht abgelaufen; Teilbeträge und Nachsicht (§ 29 Abs 3 und 4) sind nicht
    geprüft. -/
theorem arbeitslosengeld_nachzahlung :
    NOeSHAG.Ansprueche.rueckwirkend ⟨2025, 6, 1⟩ .alvg true 240000 true false = some 240000 := by decide

/-- **Frage:** Wir sind ein Krankenhaus in Niederösterreich und haben am 2. März 2026 einen Notfallpatienten aufgenommen, ohne die Behörde
    rechtzeitig zu erreichen. Die Versicherung lehnt die Kosten erst am 1. Juli 2026 ab. Können wir sie am 10. Juli noch beim Land
    beantragen?
    **Antwort:** Ja, was die Frist betrifft: Sie verlängert sich um zwei Wochen ab Einlangen der Ablehnung (§ 38 Abs 4), längstens bis
    ein Jahr nach der Aufnahme. Ohne Verlängerung wäre sie am 2. Juni abgelaufen. **Annahme:** Die Ablehnung langte am 1. Juli ein. -/
theorem krankenhaus_frist :
    (NOeSHAG.Ansprueche.antragEndeKrankenhaus ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 7, 1⟩).rechtzeitig (Datum.toTag ⟨2026, 7, 10⟩) = .ja ∧
      (NOeSHAG.Ansprueche.antragEnde ⟨2026, 3, 2⟩).rechtzeitig (Datum.toTag ⟨2026, 7, 10⟩) = .nein := by decide +kernel

/-- **Frage:** Ich habe 2025 in Niederösterreich durch falsche Angaben Sozialhilfe erlangt. Droht mir die neue Mindeststrafe von 200 Euro?
    **Antwort:** Nein. Für Taten vor dem 6. Jänner 2026 gilt der frühere Rahmen bis 2 500 Euro ohne Mindeststrafe (§ 45 Abs 3 in der
    früheren Fassung). -/
theorem tat_2025 :
    NOeSHAG.Ansprueche.strafrahmen ⟨2025, 11, 1⟩ = some ⟨0, 250000, none⟩ := by decide

/-! ## Burgenland -/

/-- **Frage:** Ich habe im Burgenland 2025 Sozialhilfe zu Unrecht bekommen, weil die Behörde falsch gerechnet hat; ich habe alles richtig
    gemeldet und das Geld gutgläubig verbraucht. Muss ich es zurückzahlen?
    **Antwort:** Nein, nach § 20 Abs 4 Z 1 darf die Rückerstattung nicht vorgeschrieben werden, wenn die Hilfe ohne Verschulden zu
    Unrecht geleistet und gutgläubig empfangen wurde. **Annahme:** Es steht fest, dass Sie kein Verschulden trifft und dass Sie das Geld gutgläubig empfangen haben. -/
theorem fehler_der_behoerde :
    BgldSHG.Ansprueche.rueckerstattung ⟨2025, 6, 1⟩ false (BgldSHG.Ansprueche.vorschreibungVerboten .ja .ja .nein .nein) = some .nein := by
  decide

/-- **Frage:** Ich bin die Tochter eines Heimbewohners im Burgenland. Muss ich einen Kostenbeitrag aus meinem Einkommen zahlen?
    **Antwort:** Nein. Kinder gegenüber ihren Eltern sind im stationären Bereich ausgenommen (§ 8 Abs 4 Z 1). **Annahme:** Die
    Leistung ist eine stationäre. -/
theorem tochter_beitrag :
    BgldSHG.Ansprueche.beitragAusgenommen .kindGegenueberEltern true .nein = .ja := by decide

/-- **Frage:** Die Behörde im Burgenland zeigt meinem Schuldner am 15. März 2026 an, dass der Anspruch auf sie übergeht; die Hilfe läuft
    seit 1. Jänner 2025. Gehen auch die Aufwendungen von 2025 über?
    **Antwort:** Nein, nicht alle: Der Übergang reicht höchstens sechs Monate vor die Anzeige (§ 24 Abs 4), Aufwendungen vor dem
    15. September 2025 gehen nicht über. Die ab diesem Tag gehen über, soweit auch die übrigen Voraussetzungen des § 24 vorliegen.
    **Annahme:** Die Hilfe wurde nicht unterbrochen. -/
theorem uebergang_2025 :
    BgldSHG.Ansprueche.uebergangAb ⟨2025, 1, 1⟩ ⟨2026, 3, 15⟩ = some ⟨2025, 9, 15⟩ := by decide

/-- **Frage:** Ich habe im Burgenland einen Obdachlosen am 1. April 2026 dringend versorgt und am 15. Juni 2026 den Antrag beim Land
    gestellt. Sind meine Kosten vom 1. April ersatzfähig?
    **Antwort:** Ja, was den Zeitraum betrifft: Sie liegen innerhalb von drei Monaten vor dem Antrag (§ 26 Abs 2). Die Dringlichkeit
    (Abs 1) ist nicht geprüft. -/
theorem kosten_april :
    BgldSHG.Ansprueche.kostentagErsatzfaehig ⟨2026, 6, 15⟩ none ⟨2026, 4, 1⟩ = some .ja := by decide

/-! ## Salzburg -/

/-- **Frage:** Das Land Salzburg bezahlt die Heimkosten meiner Mutter. Geht ihr Unterhaltsanspruch gegen mich, ihre Tochter, auf das
    Land über?
    **Antwort:** Nein. Der Kostenersatz entfällt für Kinder gegenüber ihren Eltern (§ 44 Abs 2 lit a). **Annahme (Lesart):** Abs 2
    schränkt auch den Übergang nach Abs 1 ein. Bei der Bemessung der Hilfe kann Unterhalt dennoch berücksichtigt werden
    (VwGH Ra 2017/10/0010). -/
theorem tochter_uebergang :
    SbgSHG.Ansprueche.uebergangCent ⟨2026, 1, 1⟩ true true .kindGegenueberEltern true false .nein 30000 90000 = some 0 := by decide

/-- **Frage:** Ich habe 2015 in Salzburg offene Sozialhilfe (keine Heimunterbringung) bekommen. Konnte das Land 2019 noch Ersatz
    verlangen?
    **Antwort:** Nein. Nach der damaligen Fassung des § 45 Abs 1 galt außerhalb von § 17 eine Frist von drei Jahren ab dem Ende des
    Kalenderjahres. **Annahmen:** Die Geltendmachung lag vor dem 18. Juli 2020; keine Sicherstellung nach § 8 Abs 4, keine Hemmung oder
    Unterbrechung. -/
theorem salzburg_alt :
    SbgSHG.Ansprueche.fristEnde false false ⟨2015, 3, 1⟩ ⟨2019, 6, 1⟩ = some .abgelaufen := by decide

/-- **Frage:** Ich habe 2018 in Salzburg offene Sozialhilfe bekommen und das Land verlangt jetzt, 2026, Ersatz. Ist der Anspruch verfallen?
    **Antwort:** Offen. Die damalige Frist von drei Jahren lief noch, als die Regel 2020 geändert wurde, und eine Übergangsbestimmung dazu
    gibt es nicht. **Annahme:** Keine Heimunterbringung und keine Sicherstellung. -/
theorem salzburg_offen :
    SbgSHG.Ansprueche.fristEnde false false ⟨2018, 3, 1⟩ ⟨2026, 6, 1⟩ = some .offen := by decide

end AustrianLawLean.Fragen.SozialhilfeAnsprueche
