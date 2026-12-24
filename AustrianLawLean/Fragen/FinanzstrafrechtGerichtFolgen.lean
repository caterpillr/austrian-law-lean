import AustrianLawLean.FinStrG.Artikel2
import AustrianLawLean.FinStrG.GerichtFluechtige
import AustrianLawLean.FinStrG.GerichtKostenVollzug
import AustrianLawLean.FinStrG.GerichtNebenbeteiligte
import AustrianLawLean.FinStrG.GerichtWiederaufnahme
import AustrianLawLean.StPO.BeitragKostenAngeklagter
import AustrianLawLean.StPO.ZahlungsaufschubGeldstrafe

/-!
# Fragen: Nach dem Urteil im gerichtlichen Finanzstrafverfahren, Rechte Dritter, falsche Verdächtigung

Beispielfragen zu §§ 220 bis 250 FinStrG. Die Antworten gelten im Modell (siehe Kopf der Module in `FinStrG/`) und nur für Urteile der Strafgerichte, nicht für Strafen der Finanzstrafbehörden. Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.FinanzstrafrechtGerichtFolgen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (kalender2026)
open FinStrG

/-- **Frage:** Ich wurde vom Gericht verurteilt, weil ich 170 000 Euro Steuern hinterzogen haben soll. Nun hat das Finanzamt den Steuerbescheid geändert, und es sind nur noch 140 000 Euro. Hilft mir das?
    **Antwort:** Ja, sobald der neue Bescheid rechtskräftig ist und die Behörde die Rechtslage anders beurteilt als das Strafurteil (§§ 221 bis 223 Finanzstrafgesetz). Neue Tatsachen oder Beweise helfen ebenso. Beantragen Sie dann beim Landesgericht die Wiederaufnahme und legen Sie den Bescheid bei; eine Frist dafür nennt das Finanzstrafgesetz nicht. Liegt der richtige Betrag
    nicht über 150 000 Euro, ist nicht mehr das Gericht zuständig, wenn keine weiteren Finanzvergehen dazugerechnet werden (§ 53), und es hebt die Verurteilung wegen des Finanzvergehens auf. Das ist aber kein Freibrief: Die Finanzstrafbehörde kann die Tat dann selbst bestrafen. Bleibt der Betrag über der Grenze, wird die Strafe neu bemessen. Dass Sie die Änderung nur beantragt haben, genügt nicht. Kommt die günstigere Entscheidung vom Bundesfinanzgericht, ist nicht geklärt, ob sie gleich zählt.
    Lehnt das Gericht Ihren Antrag ab, können Sie binnen 14 Tagen ab der Zustellung Beschwerde erheben. -/
theorem frage_steuerbescheid_nach_urteil_geaendert :
    let f := fun (s : GerichtWiederaufnahme.Stelle) (rechtskraeftig : Bool) (betrag : Nat) => GerichtWiederaufnahme.folge ⟨.abgabenentscheidung s rechtskraeftig true, 17000000, betrag, GerichtWiederaufnahme.allein betrag⟩
    f .abgabenbehoerde true 14000000 = .aufhebung ∧ f .abgabenbehoerde true 16000000 = .wiederaufnahme ∧ f .abgabenbehoerde false 14000000 = .nichts ∧ f .bundesfinanzgericht true 14000000 = .offen := by
  decide

/-- **Frage:** Das Gericht hat mich im November 2026 freigesprochen, weil es für mein Finanzvergehen nicht zuständig ist. Bekomme ich meine Anwaltskosten ersetzt?
    **Antwort:** Ja, einen Beitrag, wie nach jedem anderen Freispruch (§ 228a Finanzstrafgesetz, § 393a Strafprozessordnung). Der Bund ersetzt notwendige Auslagen und zahlt einen Beitrag zum Anwalt, je nach Umfang und Schwierigkeit; vor dem Schöffengericht höchstens 30 000 Euro, bei langer Verhandlung bis zu 45 000 und bei extrem umfangreichen Verfahren bis zu 60 000 Euro. Sie müssen den Beitrag beim Gericht beantragen,
    und zwar innerhalb von drei Jahren, nachdem Sie von der Entscheidung verständigt wurden. Für einen Verfahrenshilfeverteidiger gibt es keinen Beitrag zum Honorar, und nichts bekommen Sie, soweit Sie den Verdacht absichtlich herbeigeführt haben. Das Verfahren der Finanzstrafbehörde kann trotzdem weitergehen; dessen Kosten sind damit nicht gemeint. -/
theorem frage_anwaltskosten_nach_unzustaendigkeit :
    let h := StPO.BeitragKostenAngeklagter.hoechstbetragCent .schoeffengericht
    GerichtKostenVollzug.beitragsregel ⟨2026, 11, 20⟩ .freispruchWegenUnzustaendigkeit = some .hauptverfahren ∧ h .grundbetrag = 3000000 ∧ h .eineinhalbfach = 4500000 ∧ h .doppelt = 6000000 ∧
    StPO.BeitragKostenAngeklagter.verteidigerbeitragUmfasst true true = .ausgeschlossen ∧ GerichtUrteil.danachBehoerde .freispruchWegenUnzustaendigkeit true = .fortzusetzen := by
  decide

/-- **Frage:** Ich kann die Geldstrafe von 60 000 Euro nicht auf einmal zahlen. Was kann ich tun?
    **Antwort:** Beantragen Sie Raten beim Vorsitzenden des Gerichts, das Sie verurteilt hat, sobald das Urteil rechtskräftig ist (§ 409a Strafprozessordnung). Er muss einen angemessenen Aufschub gewähren, wenn die sofortige Zahlung Sie unbillig hart träfe; legen Sie Einkommen, Vermögen und Unterhaltspflichten offen. Weil Finanzstrafen nicht in Tagessätzen bemessen werden, sind Raten bis zu fünf Jahren möglich, bei Zahlung auf einmal
    höchstens ein Jahr Aufschub. Sind Sie mit zwei Raten in Verzug, wird der ganze Rest sofort fällig. Wird deshalb die Ersatzfreiheitsstrafe angeordnet, gibt es nach der Rechtsprechung keinen Aufschub mehr. Zahlen können Sie auch dann noch, sogar nach dem Haftantritt (§ 230 Finanzstrafgesetz): Haben Sie von 60 Tagen 20 verbüßt, sind noch 40 000 Euro offen, und mit der Zahlung endet die Haft. Zahlen Sie nur einen Teil, verkürzt sie sich entsprechend. -/
theorem frage_geldstrafe_in_raten :
    StPO.ZahlungsaufschubGeldstrafe.hoechstdauerMonate .teilbetraege .nichtInTagessaetzen = 60 ∧ StPO.ZahlungsaufschubGeldstrafe.hoechstdauerMonate .aufEinmal .nichtInTagessaetzen = 12 ∧ StPO.ZahlungsaufschubGeldstrafe.terminverlust 2 = .besteht ∧ StPO.ZahlungsaufschubGeldstrafe.terminverlust 1 = .nichtGeregelt ∧
    StPO.ZahlungsaufschubGeldstrafe.aufschubNachAnordnungDerErsatzfreiheitsstrafe true = .ausgeschlossen ∧ GerichtKostenVollzug.aushaftend 6000000 60 480 0 = 4000000 ∧ GerichtKostenVollzug.nochZuVerbuessen 6000000 60 0 = 0 ∧ GerichtKostenVollzug.nochZuVerbuessen 6000000 60 1000000 = 240 := by
  decide

/-- **Frage:** Das Gericht hat das Auto eines Kunden für verfallen erklärt. Meine Werkstatt hat daran noch ein Pfandrecht für 2 000 Euro. Bekomme ich mein Geld?
    **Antwort:** Wenn das Urteil Ihr Recht anerkennt, ja, soweit der Erlös reicht (§ 229 Finanzstrafgesetz): Das Auto wird verkauft, und die anerkannten Forderungen werden nach ihrem Rang bezahlt. Steht vor Ihnen eine Bank mit 9 000 Euro und bringt der Verkauf 10 000, erhalten Sie 1 000 Euro. Gegen die Verteilung können Sie binnen 14 Tagen ab der Zustellung Beschwerde an das Oberlandesgericht erheben, wenn Sie am Verfahren beteiligt waren;
    waren Sie es nicht, können Sie vor dem Zivilgericht klagen. Hat das Urteil Ihr Pfandrecht nicht anerkannt oder Rang oder Höhe falsch bestimmt, steht Ihnen die Berufung zu, wenn Sie dem Verfahren zugezogen waren (§ 238). Es eilt: Anmelden müssen Sie sie beim Gericht binnen drei Tagen ab der Verkündung des Urteils, nach der Rechtsprechung auch dann, wenn Sie nicht dabei waren. Das setzt voraus, dass Sie ordnungsgemäß zur Verhandlung geladen waren; war das nicht so,
    ist nicht geklärt, ab wann die Frist läuft. Melden Sie die Berufung dann sofort an und lassen Sie prüfen, ob ein Ergänzungsurteil möglich ist (§ 242). -/
theorem frage_werkstatt_pfandrecht_verfall :
    Geldstrafenvollzug.befriedigung 1000000 [[900000], [200000]] = [[900000], [100000]] ∧ GerichtKostenVollzug.gegenVerteilung .beschwerde true = .ja ∧ GerichtKostenVollzug.gegenVerteilung .zivilrechtsweg false = .ja ∧
    GerichtNebenbeteiligte.berufungNach238 .pfandrecht (.nebenbeteiligter .verfallsbeteiligter true true) = .ja ∧ GerichtNebenbeteiligte.berufungNach238 .pfandrecht (.nebenbeteiligter .verfallsbeteiligter false true) = .nein ∧
    GerichtNebenbeteiligte.anmeldungNebenbeteiligter kalender2026 true ⟨2026, 12, 7⟩ = some ⟨2026, 12, 10⟩ ∧ GerichtNebenbeteiligte.anmeldungNebenbeteiligter kalender2026 false ⟨2026, 12, 7⟩ = none := by
  decide +kernel

/-- **Frage:** Mit meinem Auto hat jemand geschmuggelt, und das Gericht hat es für verfallen erklärt. Ich lag damals im Koma und habe erst am 2. November 2026 davon erfahren können. Kann ich noch etwas tun?
    **Antwort:** Ja. Waren Sie ohne eigene Schuld durch ein unabwendbares Ereignis verhindert, am Verfahren teilzunehmen, können Sie beim Gericht ein Ergänzungsurteil beantragen (§ 242 Finanzstrafgesetz). Dafür haben Sie sechs Wochen ab dem Wegfall des Hindernisses, hier bis 14. Dezember 2026. Drei Jahre nach der Rechtskraft des Urteils ist es für diesen Antrag zu spät, auch wenn das Hindernis noch besteht. Ob daneben noch eine Klage gegen den Bund möglich ist, ist nicht geklärt; lassen Sie das prüfen.
    Belegen Sie das Hindernis und Ihr Eigentum, zum Beispiel mit dem Krankenhausbericht und dem Kaufvertrag. Weist das Gericht den Antrag zurück, können Sie binnen 14 Tagen ab der Zustellung Beschwerde erheben. Haben Sie Erfolg, muss der Täter statt des Autos seinen Wert ersetzen. -/
theorem frage_auto_verfallen_im_koma :
    let e := GerichtNebenbeteiligte.ergaenzungsurteil kalender2026
    let a := GerichtNebenbeteiligte.musterAntrag
    e a = some .ja ∧ e { a with gestellt := ⟨2026, 12, 15⟩ } = some .nein ∧ e { a with ohneSchuld := .nein } = some .nein ∧ e { a with hindernisWeg := none, rechtskraft := ⟨2023, 12, 11⟩ } = some .nein ∧
    GerichtNebenbeteiligte.wertersatzBeiErfolg .eigentumsverlust = true ∧ GerichtNebenbeteiligte.anfechtung242 kalender2026 (some ⟨2026, 12, 1⟩) = some (.beschwerde ⟨2026, 12, 15⟩) := by
  decide +kernel

/-- **Frage:** Das Gericht hat mich wegen Abgabenhinterziehung in Abwesenheit verurteilt und als flüchtig behandelt. Das Urteil ging am 1. Dezember 2026 an den Verteidiger, den es für mich bestellt hat. Bis wann kann ich mich wehren?
    **Antwort:** Bis 15. Dezember 2026. Bei Flüchtigen gilt ein Schriftstück als zugestellt, sobald es der Verteidiger hat, auch wenn Sie davon nichts wissen (§ 235 Finanzstrafgesetz). Binnen 14 Tagen können Sie beim Landesgericht Einspruch erheben (§ 427 Strafprozessordnung). Er hat nur Erfolg, wenn Sie nachweisen, dass Sie ein unabweisbares Hindernis von der Verhandlung abgehalten hat; dann wird neu verhandelt.
    Melden Sie zusammen mit dem Einspruch auch Nichtigkeitsbeschwerde und Berufung an. Wichtig ist, ob Sie überhaupt flüchtig waren: Ein Aufenthalt im Ausland allein genügt nicht, Sie müssen sich dadurch dem Gericht entzogen haben. War das nicht so, reicht die Zustellung an den Verteidiger dafür nicht. Wegen eines Verbrechens, etwa Abgabenbetrugs, darf in Abwesenheit gar nicht verhandelt werden. Haben Sie die Frist versäumt, weil Sie durch ein unvorhersehbares oder unabwendbares Ereignis verhindert waren, können Sie binnen 14 Tagen ab dem Wegfall des Hindernisses beim selben Gericht die Wiedereinsetzung beantragen (§ 364 Strafprozessordnung);
    den Einspruch müssen Sie gleich mitschicken, und Sie dürfen höchstens leicht nachlässig gewesen sein. Ob das auch jemandem hilft, der als flüchtig behandelt wird, ist nicht geklärt. Sprechen Sie sofort mit dem bestellten Verteidiger. -/
theorem frage_urteil_in_abwesenheit :
    let z : Option Datum := some ⟨2026, 12, 1⟩
    GerichtFluechtige.einspruchBis kalender2026 (GerichtFluechtige.zugestelltAm true none z) = some ⟨2026, 12, 15⟩ ∧ GerichtFluechtige.einspruchBis kalender2026 (GerichtFluechtige.zugestelltAm false none z) = none ∧ GerichtFluechtige.fluechtig .ausland .nein = .nein ∧ GerichtFluechtige.verteidigerBestellen .ja false = .ja ∧
    GerichtFluechtige.inAbwesenheit false true z = .nichtGeregelt ∧ GerichtFluechtige.inAbwesenheit true true z = .ausgeschlossen ∧
    Datum.ofTag (StPO.WiedereinsetzungVorigerStand.wiedereinsetzungsfristEnde kalender2026 (⟨2026, 12, 11⟩ : Datum).toTag) = ⟨2026, 12, 28⟩ := by
  decide +kernel

/-- **Frage:** Die Finanzstrafbehörde ermittelt gegen einen Freund. Mache ich mich strafbar, wenn ich ihm helfe, der Strafe zu entgehen?
    **Antwort:** Ja, wenn er das Finanzvergehen begangen hat, Sie davon wissen und ihn absichtlich ganz oder teilweise der Verfolgung oder der Strafe entziehen (§ 248 Finanzstrafgesetz). Darauf stehen bis zu ein Jahr Freiheitsstrafe oder eine Geldstrafe bis zu 360 Tagessätzen, verhängt vom Strafgericht. Gehört seine Tat vor das Gericht, sind es bis zu zwei Jahre Freiheitsstrafe (§ 299 Strafgesetzbuch). Nahe Angehörige werden wegen Begünstigung nicht bestraft.
    Sie können aber wegen anderer Taten strafbar sein, etwa wenn Sie Beweise unterdrücken oder schon an der Hinterziehung mitgewirkt haben. -/
theorem frage_freund_vor_finanzstrafe_schuetzen :
    let b := StGB.Beguenstigung.muster299
    Artikel2.beurteile248 (.finanzstrafbehoerde false) b = .strafbar ⟨0, 12, some 360⟩ ∧ Artikel2.beurteile248 .gericht b = .strafbar ⟨0, 24, none⟩ ∧ Artikel2.beurteile248 (.finanzstrafbehoerde false) { b with angehoerigen := .ja } = .nichtZuBestrafen .angehoerigeOderBeteiligung ∧
    Artikel2.beurteile248 (.finanzstrafbehoerde false) { b with absicht := .nein } = .keinTatbestand ∧ Artikel2.beurteile248 (.finanzstrafbehoerde false) { b with vortat := .nein } = .keinTatbestand := by
  decide

/-- **Frage:** Jemand hat mich bei der Finanz wegen Steuerhinterziehung angezeigt, obwohl er wusste, dass es nicht stimmt. Ist das strafbar?
    **Antwort:** Ja, wenn er sicher wusste, dass der Vorwurf falsch ist, und Sie dadurch der Gefahr einer Verfolgung ausgesetzt hat. Wäre die behauptete Tat ein Fall für die Finanzstrafbehörde, drohen bis zu ein Jahr Freiheitsstrafe oder bis zu 360 Tagessätze Geldstrafe (§ 250 Finanzstrafgesetz); wäre sie ein Fall für das Gericht, sechs Monate bis fünf Jahre (§ 297 Strafgesetzbuch). Wer sich nur geirrt oder einen ehrlichen Verdacht gemeldet hat, ist nicht strafbar.
    Straffrei wird auch, wer die Gefahr freiwillig beseitigt, bevor eine Behörde etwas unternommen hat. Ging es nur um eine Finanzordnungswidrigkeit, gilt § 250 nicht. Anzeigen können Sie die Tat bei der Polizei oder der Staatsanwaltschaft; legen Sie Beweise für das Wissen bei. -/
theorem frage_falsche_anzeige_beim_finanzamt :
    let m := { StGB.Verleumdung.muster297 with angelastet := .monate 48 }
    Artikel2.beurteile250 (.finanzstrafbehoerde false) m = .strafbar ⟨0, 12, some 360⟩ ∧ Artikel2.beurteile250 .gericht m = .strafbar ⟨6, 60, none⟩ ∧ Artikel2.beurteile250 (.finanzstrafbehoerde false) { m with wissentlich := .nein } = .keinTatbestand ∧
    Artikel2.beurteile250 (.finanzstrafbehoerde false) { m with gefahrBeseitigt := true, freiwillig := .ja } = .nichtZuBestrafen ∧ Artikel2.beurteile250 (.finanzstrafbehoerde true) m = .keinTatbestand := by
  decide

end AustrianLawLean.Fragen.FinanzstrafrechtGerichtFolgen
