import AustrianLawLean.FinStrG.Auskunft
import AustrianLawLean.FinStrG.Sachverstaendige

/-!
# Fragen: Finanzstrafrecht, Auskünfte, Zeugen und Beweise

Beispielfragen zu §§ 98 bis 114 FinStrG. Die Antworten gelten im Modell (siehe Kopf der Module in `FinStrG/`) und nur für das Verfahren vor der Finanzstrafbehörde, nicht vor Gericht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FinanzstrafrechtBeweise

open FinStrG

/-- **Frage:** Die Finanzstrafbehörde ermittelt gegen meinen Mann und lädt mich als Zeugin vor. Muss ich aussagen?
    **Antwort:** Nein. Als Ehefrau dürfen Sie die ganze Aussage verweigern (§ 104 Abs 1 lit a Finanzstrafgesetz). Das gilt auch für Lebensgefährten und nahe Verwandte. Der Ladung müssen Sie trotzdem folgen, außer Krankheit, Gebrechlichkeit oder
    ein anderes begründetes Hindernis hält Sie ab. Sonst können Sie die dadurch verursachten Kosten zahlen müssen, und wenn es in der Ladung angedroht und sie zu eigenen Handen zugestellt war, auch eine Zwangsstrafe bis 5.000 Euro. Wer kein Angehöriger ist, muss aussagen und darf nur zu einzelnen Fragen schweigen,
    etwa wenn die Antwort sie oder ihn selbst belasten, Schande oder einen bedeutenden Vermögensnachteil bringen oder eine Verschwiegenheitspflicht verletzen würde. Wer aussagt, muss die Wahrheit sagen; eine falsche Aussage ist strafbar. -/
theorem frage_ehefrau_als_zeugin :
    Zeugen.mussAussagen ⟨2026, 12, 23⟩ Zeugen.musterZeugin [(.angehoeriger .ehegatte, .ja)] = .nein ∧ (Zeugen.Weigerungsgrund.angehoeriger .ehegatte).umfang = .ganzeAussage ∧ Zeugen.mussAussagen ⟨2026, 12, 23⟩ Zeugen.musterZeugin [(.angehoeriger .lebensgefaehrte, .ja)] = .nein ∧
    Zeugen.mussAussagen ⟨2026, 12, 23⟩ Zeugen.musterZeugin [] = .ja ∧ Zeugen.mussAussagen ⟨2026, 12, 23⟩ Zeugen.musterZeugin [(.verfolgungsgefahr .selbst .ja, .ja)] = .nein ∧ (Zeugen.Weigerungsgrund.verfolgungsgefahr .selbst .ja).umfang = .einzelneFrage ∧
    Zeugen.zwangsstrafe .nein (.mitBetrag 5000) true 5000 = .ja ∧ Zeugen.zwangsstrafe .ja (.mitBetrag 5000) true 5000 = .nein ∧ Zeugen.zwangsstrafe .nein .keine true 5000 = .nein ∧ Zeugen.kostenersatzMoeglich (.nichtErschienen .nein) = .ja := by
  decide +kernel

/-- **Frage:** Darf die Finanzstrafbehörde meine Bank nach meinem Konto fragen?
    **Antwort:** Nach Kontobewegungen nur, wenn gegen Sie oder jemand anderen ein Strafverfahren wegen eines vorsätzlichen Finanzvergehens läuft, die Auskunft dafür gebraucht wird und verhältnismäßig ist. Förmlich eingeleitet muss es seit 2016 nicht mehr sein. Eine bloße Finanzordnungswidrigkeit reicht nicht. Außerdem muss der Vorsitzende
    eines Spruchsenates die Auskunft anordnen (§ 99 Abs 6 Finanzstrafgesetz). Für das Kontenregister, in dem nur steht, wer wo ein Konto hat, braucht sie diese Anordnung nicht. Sie als Beschuldigter und alle, die über das Konto verfügen dürfen, bekommen die Anordnung zugestellt.
    Die Zustellung kann aufgeschoben werden, solange sie die Ermittlungen gefährden würde. Ab der Zustellung haben Sie einen Monat für die Beschwerde an das Bundesfinanzgericht. Hat sie Erfolg, darf die Auskunft nicht gegen Sie verwendet werden. -/
theorem frage_bankauskunft :
    Auskunft.bankauskunft ⟨2026, 12, 23⟩ Auskunft.musterBankersuchen = some .ja ∧ Auskunft.bankauskunft ⟨2026, 12, 23⟩ { Auskunft.musterBankersuchen with verfahren := .anhaengig } = some .ja ∧ Auskunft.bankauskunft ⟨2026, 12, 23⟩ { Auskunft.musterBankersuchen with verfahren := .keines } = some .nein ∧ Auskunft.bankauskunft ⟨2026, 12, 23⟩ { Auskunft.musterBankersuchen with anordner := .finanzstrafbehoerde } = some .nein ∧ Auskunft.bankauskunft ⟨2026, 12, 23⟩ { Auskunft.musterBankersuchen with vorsaetzlich := false } = some .nein ∧
    Auskunft.bankauskunft ⟨2026, 12, 23⟩ { Auskunft.musterBankersuchen with ordnungswidrigkeit := true } = some .nein ∧ Auskunft.bankauskunft ⟨2026, 12, 23⟩ { Auskunft.musterBankersuchen with nurKontenregister := true } = none ∧ Auskunft.zustellungAufschiebbar .bank false .ja .ja = .ja ∧
    Auskunft.darfBeschwerde ⟨2026, 12, 23⟩ .bank .beschuldigter = some .ja ∧ Auskunft.darfBeschwerde ⟨2026, 12, 23⟩ .bank .betroffener = some .ja ∧ Beweise.verwertbar ⟨2026, 12, 23⟩ [.bankanordnungUnzulaessig] .gegenBeschuldigten = .nein := by
  decide +kernel

/-- **Frage:** Ich verkaufe online unter einem Decknamen. Kann die Finanzstrafbehörde herausfinden, wer ich bin?
    **Antwort:** Ja, unter Bedingungen. Sie darf vom Internetanbieter Name und Anschrift zu einer IP-Adresse verlangen, wenn der Verdacht auf ein vorsätzliches Finanzvergehen besteht, das wegen der Höhe des Betrags vor den Spruchsenat gehört, und wenn dessen Vorsitzender oder der eines anderen
    Spruchsenates das schriftlich und begründet anordnet (§ 99 Abs 3a Finanzstrafgesetz). Die Daten müssen beim Anbieter noch rechtmäßig vorhanden sein, und die Abfrage muss verhältnismäßig sein. Beim Inhaber einer Telefonnummer genügt das Verlangen der Behörde (§ 99 Abs 3). Gegen die Anordnung zur IP-Adresse
    können Sie innerhalb eines Monats ab der Zustellung Beschwerde an das Bundesfinanzgericht erheben. Das gilt nur, solange der Fall nicht vor das Gericht gehört; dort gilt die Strafprozessordnung. -/
theorem frage_ip_adresse :
    Auskunft.ipAbfrage ⟨2026, 12, 23⟩ Auskunft.musterIp = some .ja ∧ Auskunft.ipAbfrage ⟨2026, 12, 23⟩ { Auskunft.musterIp with anordner := .andererVorsitzender } = some .ja ∧ Auskunft.ipAbfrage ⟨2026, 12, 23⟩ { Auskunft.musterIp with verhaeltnismaessig := .nein } = some .nein ∧ Auskunft.ipAbfrage ⟨2026, 12, 23⟩ { Auskunft.musterIp with organ := .finanzstrafbehoerde } = some .nein ∧
    Auskunft.ipAbfrage ⟨2026, 12, 23⟩ { Auskunft.musterIp with organ := .gericht } = some .nein ∧ Auskunft.ipAbfrage ⟨2026, 12, 23⟩ { Auskunft.musterIp with auskunft := .nameZurAdresse true .nein } = some .nein ∧ Auskunft.dienstauskunft ⟨2026, 12, 23⟩ .telefonanschluss = true ∧
    Auskunft.darfBeschwerde ⟨2026, 12, 23⟩ .ipAdresse .beschuldigter = some .ja := by
  decide +kernel

/-- **Frage:** Der Beamte hat mir bei der Einvernahme gedroht, bis ich alles zugegeben habe. Zählt das Geständnis?
    **Antwort:** Nein. Wer beschuldigt ist, darf zu keiner Antwort gezwungen werden. Ein so erlangtes Geständnis darf im Straferkenntnis nicht gegen Sie verwendet werden (§ 98 Abs 4 Finanzstrafgesetz). Die Behörde darf damit aber nach weiteren Beweisen suchen, und zu Ihren Gunsten darf sie es
    verwenden. Wurden Sie nicht bedroht, sondern belogen oder mit Versprechungen gelockt, war auch das verboten. Dass das Geständnis dann nicht zählt, steht aber nicht ausdrücklich im Gesetz. -/
theorem frage_gestaendnis_nach_drohung :
    Beweise.verwertbar ⟨2026, 12, 23⟩ [.beschuldigterGezwungen] .gegenBeschuldigten = .nein ∧ Beweise.verwertbar ⟨2026, 12, 23⟩ [.beschuldigterGezwungen] .weitereErmittlung = .ja ∧ Beweise.verwertbar ⟨2026, 12, 23⟩ [.beschuldigterGezwungen] .zuGunsten = .ja ∧
    Beweise.vomVerbotErfasst ⟨2026, 12, 23⟩ .versprechenOderVorspiegelung = .nein ∧ Beweise.vomVerbotErfasstWeit ⟨2026, 12, 23⟩ .versprechenOderVorspiegelung = .ja := by
  decide +kernel

/-- **Frage:** Ein verdeckter Zollbeamter hat mich überredet, unverzollte Zigaretten zu besorgen. Kann ich dafür bestraft werden?
    **Antwort:** Hat er Sie erst zur Tat verleitet, um Sie zu überführen, darf die Finanzstrafbehörde Sie deswegen nicht verfolgen (§ 100 Finanzstrafgesetz, so ausdrücklich seit 22. Juli 2023). Hatten Sie schon begonnen und hat er Sie nur zum Weitermachen gebracht, war auch das verboten, die Folge ist aber
    nicht eindeutig geregelt. Hat er nur zugesehen, schützt Sie das nicht. Gehört der Fall wegen der Höhe des Betrags vor das Gericht, gilt nicht § 100, sondern die Strafprozessordnung (§ 133 Abs 5) mit eigenen Voraussetzungen. -/
theorem frage_verdeckter_zollbeamter :
    Beweise.verfolgungUnterbleibt ⟨2026, 12, 23⟩ true true .begehung = .ja ∧ Beweise.verfolgungUnterbleibt ⟨2026, 12, 23⟩ true true .fortsetzungOderVollendung = .offen ∧ Beweise.verleitungVerboten true true .fortsetzungOderVollendung = true ∧ Beweise.verfolgungUnterbleibt ⟨2026, 12, 23⟩ true true .beobachtung = .nein := by
  decide +kernel

/-- **Frage:** Ich war am 14. Dezember 2026 als Zeugin bei der Finanzstrafbehörde. Bekomme ich Fahrt und Verdienstausfall ersetzt?
    **Antwort:** Ja, wie eine Zeugin vor Gericht: die notwendigen Reisekosten und eine Entschädigung für den Verdienst, der Ihnen tatsächlich entgangen ist. Sie müssen den Ersatz aber innerhalb von zwei Wochen nach der Vernehmung bei der Behörde verlangen, die Sie vernommen hat, hier bis Montag, 28. Dezember 2026. Danach ist der Anspruch verloren (§ 108 Finanzstrafgesetz). Für Sachverständige
    laufen die zwei Wochen ab dem Gutachten (§ 112), ebenso sinngemäß für Dolmetscher ab dem Ende ihrer Arbeit (§ 112a). -/
theorem frage_zeugengebuehr :
    Zeugen.ersatzBis AVG.Fristen.kalender2026 ⟨2026, 12, 14⟩ = ⟨2026, 12, 28⟩ ∧ Sachverstaendige.ersatzBis AVG.Fristen.kalender2026 (.gutachten ⟨2026, 12, 14⟩) = ⟨2026, 12, 28⟩ ∧
    Sachverstaendige.dolmetscherErsatzBis ⟨2026, 12, 23⟩ AVG.Fristen.kalender2026 ⟨2026, 12, 14⟩ = some ⟨2026, 12, 28⟩ := by
  decide +kernel

/-- **Frage:** Ich habe beantragt, einen Zeugen zu hören, der mich entlasten kann. Darf die Finanzstrafbehörde das ablehnen?
    **Antwort:** Nur mit gutem Grund: wenn sie Ihnen die Tatsache ohnehin glaubt, wenn es auf sie nicht ankommt oder wenn der Zeuge dazu nichts beitragen kann (§ 114 Abs 2 Finanzstrafgesetz und Verwaltungsgerichtshof 86/16/0199). Sagen Sie im Antrag genau, was der Zeuge bestätigen soll; ein Antrag ins Blaue
    genügt nicht. Die Ablehnung muss begründet und ins Protokoll aufgenommen werden. Sofort bekämpfen können Sie sie nicht, erst mit dem Rechtsmittel gegen die Entscheidung am Ende. Bleiben Zweifel, dürfen sie nicht zu Ihrem Nachteil ausgehen. -/
theorem frage_beweisantrag_abgelehnt :
    Beweise.stattzugeben ⟨false, .ja, .ja, false⟩ = .ja ∧ Beweise.stattzugeben ⟨true, .ja, .ja, false⟩ = .nein ∧ Beweise.stattzugeben ⟨false, .nein, .ja, false⟩ = .nein ∧ Beweise.stattzugeben ⟨false, .ja, .nein, false⟩ = .nein ∧ Beweise.stattzugeben ⟨false, .ja, .ja, true⟩ = .nein ∧
    Beweise.ablehnungFormgerecht true false true = false ∧ Beweise.zugrundeZuLegen true .zweifel = false := by
  decide

end AustrianLawLean.Fragen.FinanzstrafrechtBeweise
