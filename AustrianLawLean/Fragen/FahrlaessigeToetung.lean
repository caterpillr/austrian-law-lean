import AustrianLawLean.StGB.FahrlaessigeToetung
import AustrianLawLean.StGB.Verkehrsunfall
import AustrianLawLean.StPO.Hinterbliebene

/-!
# Fragen: Fahrlässige Tötung und Verkehrsunfall

Beispielfragen an die Module von AP 95. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FahrlaessigeToetung

open AustrianLawLean.StGB.FahrlaessigeToetung in
/-- **Frage:** Ich bin auf einer Autobahn bei Nacht 155 km/h gefahren, wo wegen der Verhältnisse konkret 70 km/h einzuhalten waren (angeordnet war 100 km/h), und habe
    einen Menschen getötet; mein Verhalten war objektiv sorgfaltswidrig, der Tod vorhersehbar und zurechenbar, ich war befähigt und die Sorgfalt war mir zuzumuten. Gilt für mich nur der Strafrahmen der einfachen
    fahrlässigen Tötung (bis ein Jahr)?
    **Antwort:** Nein, nach dem OGH (12 Os 19/25y) war das grob fahrlässig, wenn Sorgfaltsverstoß und
    Vorhersehbarkeit zusammentreffen: Dann gilt § 81 Abs 1 StGB, bis drei Jahre. (Die vier Wertungen
    `sorgfaltswidrig`, `vorhersehbar`, `zurechenbar` und `befaehigtUndZumutbar` nimmt das Modell hier
    entsprechend der Frage als `ja` an; ebenso `auffallendSorgfaltswidrig`, ob das Verhalten „ungewöhnlich und auffallend
    sorgfaltswidrig“ ist (§ 6 Abs 3): Der OGH hat es bei 155 statt 70 km/h bejaht. Bliebe sie `offen`, wäre der
    Strafrahmen offen, `grobeFahrlaessigkeitOffen`.) -/
theorem frage_155_statt_70 :
    (beurteile .ab2016 { sorgfaltswidrig := .ja, vorhersehbar := .ja, zurechenbar := .ja,
                         befaehigtUndZumutbar := .ja,
                         auffallendSorgfaltswidrig := .ja, geradezuWahrscheinlich := .ja }).strafdrohung
      = some (.freiheitsstrafeMonate 0 36) := by
  decide

open AustrianLawLean.StGB.FahrlaessigeToetung in
/-- **Frage:** Ich habe nach vier Bier einen Fußgänger durch ein objektiv sorgfaltswidriges Verhalten mit
    vorhersehbarer und zurechenbarer Todesfolge getötet, obwohl ich wusste, dass ich noch fahren musste;
    ich war befähigt, und die Sorgfalt war mir zuzumuten. Gilt für mich trotzdem nur § 80 StGB (bis ein Jahr)?
    **Antwort:** Nein, bei einem Rauschzustand, der die Zurechnungsfähigkeit nicht ausschließt, gilt
    § 81 Abs 2 StGB wie bei grober Fahrlässigkeit, bis drei Jahre; auf den Zusammenhang von Rausch und Unfall
    kommt es nicht an. (Die fünf Wertungen `sorgfaltswidrig`, `vorhersehbar`, `zurechenbar`,
    `befaehigtUndZumutbar` und `taetigkeitVorhersehbar` sind hier entsprechend der Frage als `ja` angenommen;
    ausdrücklich nicht grob fahrlässig: `auffallendSorgfaltswidrig := nein`, das stand früher still in der Voreinstellung
    `geradezuWahrscheinlich := false`; bliebe `taetigkeitVorhersehbar` offen, lieferte das Modell
    `rauschQualifikationOffen .n80Abs1`.) -/
theorem frage_rausch :
    beurteile .ab2016 { sorgfaltswidrig := .ja, vorhersehbar := .ja, zurechenbar := .ja,
                        befaehigtUndZumutbar := .ja, auffallendSorgfaltswidrig := .nein, rausch := .berauscht,
                        taetigkeitVorhersehbar := .ja } = .norm .n81Abs2 ∧
    beurteile .ab2016 { sorgfaltswidrig := .ja, vorhersehbar := .ja, zurechenbar := .ja,
                        befaehigtUndZumutbar := .ja, auffallendSorgfaltswidrig := .nein, rausch := .berauscht }
      = .rauschQualifikationOffen .n80Abs1 := by
  decide

open AustrianLawLean.StGB.FahrlaessigeToetung in
/-- **Frage:** Ich habe durch ein objektiv sorgfaltswidriges Verhalten mit vorhersehbarem und zurechenbarem
    Erfolg einen Menschen getötet; ob ich nach meinen geistigen und körperlichen Verhältnissen befähigt war
    und die Sorgfalt mir zuzumuten war, ist nicht entschieden. Welchen Strafrahmen nennt das Modell?
    **Antwort:** Keinen: Das Ergebnis ist „Fahrlässigkeit offen“ (nicht „straflos“ und nicht § 80), solange
    mindestens eine der vier Wertungen nicht entschieden ist (auch bei einem leeren Sachverhalt ohne
    Wertungsangaben). Fehlt dagegen schon die objektive Sorgfaltswidrigkeit, steht „Fahrlässigkeit fehlt“
    fest, gleich wie die übrigen Wertungen ausfallen. -/
theorem frage_befaehigung_offen :
    beurteile .ab2016 { sorgfaltswidrig := .ja, vorhersehbar := .ja, zurechenbar := .ja,
                        befaehigtUndZumutbar := .offen } = .fahrlaessigkeitOffen ∧
    (beurteile .ab2016 { sorgfaltswidrig := .ja, vorhersehbar := .ja, zurechenbar := .ja,
                         befaehigtUndZumutbar := .offen }).strafdrohung = none ∧
    beurteile .ab2016 {} = .fahrlaessigkeitOffen ∧
    beurteile .ab2016 { sorgfaltswidrig := .nein } = .fahrlaessigkeitFehlt := by
  decide

open AustrianLawLean.StGB.Verkehrsunfall StVO.Alkohol in
/-- **Frage:** Ich habe mit 1,3 Promille einen Menschen getötet und bin gerichtlich verurteilt worden.
    Bekomme ich daneben noch eine Verwaltungsstrafe nach der StVO?
    **Antwort:** Nein, weil die Tat gerichtlich strafbar ist, liegt keine Verwaltungsübertretung vor
    (§ 99 Abs 6 lit c StVO). -/
theorem frage_verwaltungsstrafe :
    verwaltungsstrafe {} (.blut 130) true = .entfaelltNach99Abs6litc := by
  decide

open AustrianLawLean.StPO.Hinterbliebene in
/-- **Frage:** Die Lebensgefährtin des Sohnes eines bei einem Unfall Getöteten fragt, ob sie sich als
    Privatbeteiligte dem Strafverfahren anschließen kann.
    **Antwort:** Nein, sie ist kein Opfer nach § 65 Z 1 lit b StPO, weil nur Ehegatte, eingetragener Partner,
    Lebensgefährte, Verwandte in gerader Linie, Geschwister und Unterhaltsberechtigte des Getöteten genannt
    sind; nur ein Opfer kann Privatbeteiligter werden (§ 65 Z 2). -/
theorem frage_lebensgefaehrtin_des_sohnes :
    AustrianLawLean.StPO.Rechte.istPrivatbeteiligter (betroffener .sonstige true) = false := by
  decide

open AustrianLawLean.StPO.Hinterbliebene AustrianLawLean.StGB.FahrlaessigeToetung in
/-- **Frage:** Ich habe fahrlässig einen Menschen getötet (nur bis drei Jahre Strafdrohung) und bin nicht
    vorbestraft. Kann die Staatsanwaltschaft mir Diversion anbieten?
    **Antwort:** Nein, die Todesfolge sperrt die Diversion (§ 198 Abs 2 Z 3 StPO), es sei denn, ich habe einen
    Angehörigen fahrlässig getötet und eine Bestrafung erscheint wegen der psychischen Belastung nicht geboten. -/
theorem frage_diversion_bei_tod :
    diversionsErgebnis (.norm .n81Abs2) false false = some .unzulaessig := by
  decide

end AustrianLawLean.Fragen.FahrlaessigeToetung
