import AustrianLawLean.WrLBG.Urne
import AustrianLawLean.WrLBG.Totenbeschau

/-!
# Fragen: Todesfall, Bestattung und Urne in Wien

Beispielfragen an die Module zum Wiener Leichen- und Bestattungsgesetz (`WrLBG/Totenbeschau.lean`,
`WrLBG/Obduktion.lean`, `WrLBG/Bestattung.lean`, `WrLBG/Urne.lean`). Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bestattung

/-! ## Todesfall, Bestattung und Urne in Wien -/

open WrLBG.Bestattung in
/-- **Frage:** Die Todesbescheinigung meines Vaters wurde am Montag, 14. Dezember 2026, ausgestellt. Kann ich mir mit dem Veranlassen der
    Bestattung bis einschließlich Montag, 21. Dezember 2026, Zeit lassen, ohne dass die Stadt Wien sie von sich aus veranlasst?
    **Antwort:** Ja. Nach § 19 Abs 6 Wr. LBG endet die Frist von fünf Tagen rechnerisch am Samstag, 19. Dezember, und
    verschiebt sich auf den nächsten Werktag, den Montag, 21. Dezember 2026. Erst am 22. Dezember muss der Magistrat die
    Bestattung veranlassen, wenn niemand es getan hat (Lesart: der Tag der Ausstellung zählt nicht mit; kein Seuchenfall nach § 30 Abs 2). -/
theorem frage_bestattung_frist :
    fristEnde false ⟨2026, 12, 14⟩ = AVG.Fristen.Datum.toTag ⟨2026, 12, 21⟩ ∧
    magistratMussVeranlassen false false ⟨2026, 12, 14⟩ ⟨2026, 12, 21⟩ false = false ∧
    magistratMussVeranlassen false false ⟨2026, 12, 14⟩ ⟨2026, 12, 22⟩ false = true := by decide +kernel

open WrLBG.Urne in
/-- **Frage:** Ich wohne in Wien zur Miete. Meine Mutter hat schriftlich festgelegt, dass ihre Urne bei mir zu Hause bleiben
    darf. Genügt das für die Aufbewahrung in der Wohnung?
    **Antwort:** Nein. Nach § 25a Abs 1 Wr. LBG braucht es eine Bewilligung des Magistrats, und dazu gehört auch die
    schriftliche Zustimmung der Liegenschaftseigentümer (bei Wohnungseigentum der Wohnungseigentümer). Fehlt sie, ist der
    Antrag nicht bewilligungsfähig, auch wenn die Mutter zugestimmt hat und alles andere stimmt (Anstand und Urnenhain
    als erfüllt angenommen). -/
theorem frage_urne_mietwohnung :
    bewilligungsfaehig { musterUrne with eigentuemerZustimmung := false } = .nein ∧
    bewilligungsfaehig musterUrne = .ja := by decide

open WrLBG.Urne in
/-- **Frage:** Darf ich die Asche meines Großvaters im Wald oder im eigenen Garten in Wien verstreuen?
    **Antwort:** Nein. Verstreuen oder Verbringen in die Erde, ins Wasser oder in die Luft ist nach § 30 Abs 5 Satz 2 Wr. LBG
    nur in dafür vorgesehenen Bereichen von Bestattungsanlagen zulässig (etwa einer Streuwiese), und jede Bestattung darf nach
    § 19 Abs 3 nur in einer Bestattungsanlage oder Privatbegräbnisstätte vorgenommen werden; im Wald oder Garten ist also
    auch das Beisetzen ausgeschlossen, solange dort keine Privatbegräbnisstätte bewilligt ist (§ 25 Abs 1); auch in einer bewilligten braucht jede Bestattung eine
    eigene Bewilligung des Magistrats (§ 25 Abs 4). -/
theorem frage_asche_verstreuen :
    verwendungStehtNichtEntgegen .verstreuen .sonstigerOrt = false ∧ verwendungStehtNichtEntgegen .beisetzung .sonstigerOrt = false ∧
    verwendungStehtNichtEntgegen .verstreuen .vorgesehenerBereichBestattungsanlage = true := by decide

open WrLBG.Bestattung in
/-- **Frage:** Muss meine Lebensgefährtin als „nahe Angehörige“ die Bestattung veranlassen?
    **Antwort:** Nein, nach § 19 Abs 5 Wr. LBG zählen Ehegatten, eingetragene Partner, Verwandte in gerader Linie und
    Geschwister dazu, Lebensgefährten nicht. Der Übertragung eines Grabstellenrechts an sie zu
    Lebzeiten steht § 27 Abs 3 aber nicht entgegen, wenn die übertragende Person allein benützungsberechtigt ist (weitere
    Voraussetzungen sind nicht geprüft). -/
theorem frage_lebensgefaehrtin :
    naherAngehoeriger .lebensgefaehrte = false ∧ uebertragungStehtNichtEntgegen true .lebensgefaehrte = true := by decide

open WrLBG.Totenbeschau in
/-- **Frage:** Ich wohne mit einem älteren Herrn zusammen, der in der Wohnung gestorben ist. Seine Tochter war bei seinem Tod in der Wohnung.
    Muss ich als Mitbewohnerin den Todesfall dem Magistrat anzeigen?
    **Antwort:** Nein. Nach § 2 Abs 2 und 3 Wr. LBG trifft die Anzeigepflicht zuerst die Familienangehörigen und erst dann
    die Mitbewohner, wenn keine Familienangehörige vorhanden ist; wer beim Tod dabei war, ist vorhanden und kennt ihn. Wäre
    keine Angehörige vorhanden, wären Sie als Mitbewohnerin verpflichtet; die Anzeige ist „unverzüglich“ zu erstatten. -/
theorem frage_anzeige_familie :
    anzeigegruppe ⟨true, true, false, false, true⟩ = some .familie ∧
    anzeigegruppe ⟨false, true, false, false, true⟩ = some .mitbewohner := by decide

end AustrianLawLean.Fragen.Bestattung
