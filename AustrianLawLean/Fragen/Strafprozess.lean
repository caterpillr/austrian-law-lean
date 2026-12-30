import AustrianLawLean.StPO.Diversion
import AustrianLawLean.StPO.Haft
import AustrianLawLean.StPO.Rechte
import AustrianLawLean.StPO.Beendigung
import AustrianLawLean.StGB.AntragsdelikteFamilie
import AustrianLawLean.StPO.RollenAussageverweigerung
import AustrianLawLean.StPO.BeitragKostenAngeklagter

/-!
# Fragen: Strafprozess für Beschuldigte und Opfer

Beispielfragen an die Module von AP 28. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Strafprozess

/-! ## Diversion statt Anklage -/

open StGB.AllgemeinerTeil StPO.Diversion in
/-- **Frage:** Eine Tat ist mit bis zu fünf Jahren Freiheitsstrafe bedroht, die Schuld ist nicht
    schwer, niemand ist gestorben und eine Bestrafung ist nicht geboten. Kann die Staatsanwaltschaft
    die Anklage durch eine Diversion ersparen? Und wenn die Tat mit bis zu sechs Jahren bedroht ist?
    **Antwort:** Ja, bei höchstens fünf Jahren Strafdrohung sind die Voraussetzungen des § 198 Abs 2
    StPO erfüllt, die Staatsanwaltschaft hat dann nach dem 11. Hauptstück vorzugehen. Nein, bei bis
    zu sechs Jahren (72 Monate) ist die Diversion unzulässig, selbst bei geringer Schuld. -/
theorem frage_diversion_fuenf_jahre :
    ergebnis { drohung := .freiheitsstrafeMonate 6 60 } = .diversionGeboten ∧
    ergebnis { drohung := .freiheitsstrafeMonate 6 72 } = .unzulaessig := by
  decide

open StPO.Diversion in
/-- **Frage:** Der Beschuldigte soll im Rahmen einer Diversion einen Geldbetrag zahlen; sein
    Tagessatz wäre 40 Euro, die Kosten des Verfahrens 250 Euro. Darf der Geldbetrag 8000 Euro
    betragen?
    **Antwort:** Nein, die Obergrenze sind 180 Tagessätze zuzüglich der Kosten, also 7450 Euro
    (§ 200 Abs 2 StPO). 7450 Euro wären gerade noch zulässig. -/
theorem frage_geldbetrag_grenze :
    geldbetragZulaessig 800000 4000 25000 = false ∧ geldbetragZulaessig 745000 4000 25000 = true := by
  decide

/-! ## Festnahme und Untersuchungshaft -/

open StGB.AllgemeinerTeil StPO.Haft in
/-- **Frage:** Ein Beschuldigter, der einer Straftat mit höchstens fünf Jahren Freiheitsstrafe
    dringend verdächtig ist, lebt seit Jahren in geordneten Verhältnissen mit festem Wohnsitz in Wien und hat
    keine Fluchtvorbereitungen getroffen. Die Staatsanwaltschaft beantragt Untersuchungshaft, weil sie
    fürchtet, er könnte sich absetzen; er wurde vom Gericht vernommen, und die Untersuchungshaft steht nicht
    außer Verhältnis (Wertungen und Voraussetzungen `antrag`, `dringenderTatverdacht`, `vernommen`,
    `verhaeltnismaessig` jeweils `ja`). Ist die Untersuchungshaft wegen Fluchtgefahr zulässig?
    **Antwort:** Nein, in diesem Fall ist Fluchtgefahr „jedenfalls nicht anzunehmen“ (§ 173 Abs 3
    StPO), es fehlt also der Haftgrund (auch wenn Tatverdacht, Vernehmung und Verhältnismäßigkeit offen
    bleiben). Hätte er keinen festen Wohnsitz im Inland, wäre die Untersuchungshaft bei den ausdrücklich
    angenommenen übrigen Voraussetzungen (`ja`) zulässig, wenn gelindere Mittel und andere Haft nicht
    genügen (Voreinstellung `false`); blieben Tatverdacht oder Vernehmung offen, lieferte das Modell
    `voraussetzungenOffen`. -/
theorem frage_uhaft_fluchtgefahr :
    pruefeUhaft { drohung := .freiheitsstrafeMonate 0 60, antrag := .ja, fluchtgefahr := true,
                  geordneteVerhaeltnisse := true, festerWohnsitzInland := true }
      = .unzulaessig .keinHaftgrund ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 0 60, antrag := .ja, dringenderTatverdacht := .ja,
                  vernommen := .ja, fluchtgefahr := true, geordneteVerhaeltnisse := true,
                  verhaeltnismaessig := .ja } = .zulaessig ∧
    pruefeUhaft { drohung := .freiheitsstrafeMonate 0 60, antrag := .ja, fluchtgefahr := true,
                  geordneteVerhaeltnisse := true } = .voraussetzungenOffen := by
  decide

open StPO.Haft in
/-- **Frage:** Ein Haftbeschluss wird nach 14 Tagen Untersuchungshaft erstmals fortgesetzt. Beträgt
    die nächste Haftfrist dann einen Monat, nach weiteren Fortsetzungen zwei Monate, und ist die
    Wirksamkeit des Beschlusses nach der Anklage nicht mehr durch die Haftfrist begrenzt?
    **Antwort:** Ja, nach der ersten Fortsetzung beträgt die Haftfrist einen Monat, nach weiteren
    Fortsetzungen zwei Monate (§ 175 Abs 2 StPO). Nach dem Einbringen der Anklage ist die Wirksamkeit
    des Beschlusses nicht mehr durch die Haftfrist begrenzt (§ 175 Abs 5). -/
theorem frage_haftfrist :
    haftfrist 1 = .monate 1 ∧ haftfrist 2 = .monate 2 ∧
    wirksamkeit true 1 = .unbegrenztNachAnklage := by
  decide

/-! ## Opfer und Privatbeteiligte -/

open StPO.Rechte in
/-- **Frage:** Ein Opfer einer Körperverletzung will gegen den Ausspruch über seine privatrechtlichen
    Ansprüche Berufung erheben. Geht das ohne Erklärung, sich dem Verfahren anzuschließen?
    **Antwort:** Nein, Akteneinsicht und die übrigen Opferrechte des § 66 StPO hat jedes Opfer, die
    Berufung wegen der privatrechtlichen Ansprüche (§ 67 Abs 6 Z 5) nur, wer durch Erklärung
    Privatbeteiligter geworden ist. -/
theorem frage_opfer_berufung :
    hatRecht { schadenOderBeeintraechtigung := true } .akteneinsicht = true ∧
    hatRecht { schadenOderBeeintraechtigung := true } .berufungPrivatrechtlich = false ∧
    hatRecht { schadenOderBeeintraechtigung := true, erklaerungWirksam := true }
      .berufungPrivatrechtlich = true := by
  decide

open StPO.Beendigung AVG.Fristen Grundlagen.Fristende in
/-- **Frage:** Der Einzelrichter des Landesgerichts verkündet am Dienstag, dem 1. Dezember 2026, in
    Anwesenheit des Angeklagten ein Urteil. Am vierten Tag danach, Samstag, dem 5. Dezember, will er
    Berufung anmelden. Ist das noch rechtzeitig?
    **Antwort:** Nein, die Berufung ist binnen drei Tagen nach der Verkündung anzumelden (§ 489 Abs 1
    mit § 466 Abs 1 StPO), also bis Freitag, den 4. Dezember. Fällt der dritte Tag aber auf einen
    Samstag, Sonntag oder Feiertag, gilt der nächste Werktag (§ 84 Abs 1 Z 5 StPO): Bei Verkündung am
    Donnerstag, dem 10. Dezember, ist noch am Montag, dem 14. Dezember, rechtzeitig angemeldet. Eine
    Nichtigkeitsbeschwerde gibt es gegen dieses Urteil nicht. -/
theorem frage_berufung_anmelden :
    anmeldungRechtzeitig (argKalender .offen) .landesgerichtEinzelrichter .berufung true
      (tagNr 2026 12 1) (tagNr 2026 12 1) (tagNr 2026 12 5) = some false ∧
    anmeldungRechtzeitig (argKalender .offen) .landesgerichtEinzelrichter .berufung true
      (tagNr 2026 12 1) (tagNr 2026 12 1) (tagNr 2026 12 4) = some true ∧
    anmeldungRechtzeitig (argKalender .offen) .landesgerichtEinzelrichter .berufung true
      (tagNr 2026 12 10) (tagNr 2026 12 10) (tagNr 2026 12 14) = some true ∧
    anmeldungRechtzeitig (argKalender .offen) .landesgerichtEinzelrichter .nichtigkeitsbeschwerde true
      (tagNr 2026 12 1) (tagNr 2026 12 1) (tagNr 2026 12 4) = none := by
  decide +kernel

open StGB.AntragsdelikteFamilie in
/-- **Frage:** Ihr Bruder hat Ihnen Geld gestohlen. Verfolgt ihn die Polizei von sich aus?
    **Antwort:** Nein. Einen gewöhnlichen Diebstahl unter Geschwistern verfolgt nur, wer es selbst verlangt: Sie müssen selbst eine Privatanklage bei Gericht einbringen, denn die Polizei ermittelt nicht. Die Strafe ist auch milder als bei einem Fremden, höchstens drei Monate Freiheitsstrafe oder 180 Tagessätze. Für schwere Fälle wie einen Diebstahl mit Waffe oder einen Raub gilt das nicht. Es gilt auch nicht, wenn Ihr Bruder für Sie als Vormund bestellt ist oder dieselbe Tat auch Fremde schädigt. -/
theorem frage_bruder_stiehlt :
    verfolgung166 ⟨2026, 12, 25⟩ (.diebstahl false) nahLage .nein = some (.aufVerlangen .nein) ∧
    verfolgung166 ⟨2026, 12, 25⟩ .andere nahLage .nein = some .nichtAusAbs3 ∧
    beguenstigt166 ⟨.naherAngehoeriger, none, true, false⟩ = false ∧
    beguenstigt166 ⟨.naherAngehoeriger, none, false, true⟩ = false ∧
    strafdrohung166 ⟨2026, 12, 25⟩ (.diebstahl false) nahLage (some 6) = some (.milder ⟨3, 180⟩) := by
  decide

open StPO.RollenAussageverweigerung in
/-- **Frage:** Müssen Sie als Zeuge gegen sich selbst aussagen?
    **Antwort:** Nein, soweit Sie sich damit der Gefahr aussetzen würden, strafrechtlich verfolgt zu werden. Dasselbe gilt, wenn Sie einen nahen Angehörigen belasten würden. Läuft gegen Sie schon ein Strafverfahren, gilt das auch, wenn Sie sich über Ihre bisherige Aussage hinaus belasten würden. Für die übrigen Fragen bleibt die Pflicht zur Aussage bestehen. -/
theorem frage_zeuge_gegen_sich :
    aussagerecht157 .selbstbelastung .ja .nein .nein .nein = .besteht ∧ aussagerecht157 .selbstbelastung .nein .nein .nein .nein = .nichtGeregelt := by
  decide

/-! ## Kosten nach einem Freispruch -/

open StPO.BeitragKostenAngeklagter in
/-- **Frage:** Ich wurde freigesprochen, weil ich zurechnungsunfähig war. Bekomme ich einen Beitrag zu den Anwaltskosten?
    **Antwort:** Ja, wenn Sie ab dem 29. Dezember 2026 freigesprochen wurden: Dann schließt dieser Grund den Beitrag nicht mehr aus, anders als zum Beispiel ein vorsätzlich herbeigeführter Verdacht. Der Beitrag beträgt höchstens 30 000 Euro beim Schöffen- oder Geschworenengericht, 13 000 Euro beim Einzelrichter des Landesgerichts und 5 000 Euro beim Bezirksgericht, bei sehr langen oder umfangreichen Verfahren bis zum Doppelten. Beantragen Sie ihn beim Gericht binnen drei Jahren, nachdem Sie von der Entscheidung verständigt wurden.
    Für Freisprüche vor dem 29. Dezember 2026 ist das offen, außer Ihr Fall war der Anlass für die Aufhebung durch den
    Verfassungsgerichtshof; dann gilt der Ausschluss nicht. Stellen Sie den Antrag trotzdem innerhalb der drei Jahre, sonst verfällt der
    Anspruch. Eine Unterbringung in einem forensisch-therapeutischen Zentrum ist kein Freispruch; für sie gilt diese Antwort nicht. -/
theorem frage_anwaltskosten_nach_freispruch_zurechnungsunfaehig :
    anspruch .freispruch false true = .besteht ∧ ersatzanspruchNachZeit false .nein .besteht .nein true false false = .besteht ∧
    ersatzanspruchNachZeit false .ja .besteht .nein true false false = .ausgeschlossen ∧ ersatzanspruchNachZeit true .ja .besteht .nein true false false = .besteht ∧
    ersatzanspruchNachZeit false .offen .besteht .nein true false false = .offen ∧ ersatzanspruch .besteht .ja false false = .ausgeschlossen ∧
    grundHoechstbetragCent .schoeffengericht = 3000000 ∧ grundHoechstbetragCent .landesgerichtEinzelrichter = 1300000 ∧ grundHoechstbetragCent .bezirksgericht = 500000 ∧
    hoechstbetragCent .bezirksgericht .doppelt = 1000000 := by
  decide

end AustrianLawLean.Fragen.Strafprozess
