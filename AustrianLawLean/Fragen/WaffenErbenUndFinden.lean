import AustrianLawLean.WaffG.WaffenErben
import AustrianLawLean.WaffG.WaffenFinden
import AustrianLawLean.WaffG.PruefungUndUrkunden
import AustrianLawLean.WaffG.AusnahmenVomWaffengesetz
import AustrianLawLean.WaffG.Waffenbehoerde
import AustrianLawLean.WaffG.Registrierung

/-!
# Fragen: Waffe geerbt oder gefunden, Waffenbesitzkarte beantragt oder verloren

Fragen zu den §§ 41 bis 49 des Waffengesetzes 1996. Die Antworten gelten im Modell; Fassungen und Grenzen stehen in den Köpfen der verwendeten Module.
Zum Weitergeben und Reisen siehe `Fragen.WaffenWeitergeben`, zu Besitz und Führen `Fragen.Waffenbesitz`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaffenErbenUndFinden

open Grundlagen.Wertung.Wertung
open WaffG
open AusnahmenVomWaffengesetz (bewerberin)

/-- **Frage:** Ihr Vater ist gestorben, und in seinem Schrank liegt eine Pistole. Was müssen Sie tun? **Antwort:** Melden Sie es in Österreich sofort der Waffenbehörde, auch wenn noch nicht feststeht, wer erbt. Nach mehr als zwei Tagen ist es in der Regel zu spät. Wenn nötig, holt die Behörde die Pistole ab oder schreibt vor, wie sie zu verwahren ist. Dasselbe gilt für Gewehre der Kategorie C und verbotene Waffen, für ein Luftdruckgewehr unter 6 mm nicht. -/
theorem frage_pistole_im_nachlass :
    WaffenErben.Nachlassstueck.kategorieB.meldenBei = .waffenbehoerde ∧ WaffenErben.unverzueglich 0 nein = ja ∧ WaffenErben.unverzueglich 3 nein = nein ∧ WaffenErben.Nachlassstueck.kategorieC.meldenBei = .waffenbehoerde ∧ WaffenErben.Nachlassstueck.verboten.meldenBei = .waffenbehoerde ∧ WaffenErben.Nachlassstueck.minderwirksam.meldenBei = .keine := by
  decide

/-- **Frage:** Dürfen Sie die geerbte Pistole behalten? **Antwort:** Ja, wenn Sie mindestens 18 sind und kein Waffenverbot haben, auf Dauer aber nur mit einer Waffenbesitzkarte oder einem Waffenpass. Dafür haben Sie in Österreich zwölf Monate Zeit, ab dem Tag, an dem Ihnen die Pistole gehört. Hat die Behörde sie sichergestellt, genügt die Erbschaft als Grund für die Karte; Sie brauchen aber meist ein psychologisches Gutachten und müssen in der Regel mindestens 25 sein. Liegt die Pistole bei Ihnen und bekommen Sie keine Bewilligung, müssen Sie sie spätestens nach zwölf Monaten abgeben, nach einer Ablehnung binnen zwei Wochen. Sie können auch jemanden nennen, der sie haben darf; sonst fällt eine sichergestellte Pistole an den Bund. -/
theorem frage_geerbte_pistole_behalten :
    WaffenErben.tochterMitPistole.darfBehalten ⟨2028, 2, 1⟩ = ja ∧ WaffenErben.tochterMitPistole.darfBehalten ⟨2028, 2, 2⟩ = nein ∧ { WaffenErben.tochterMitPistole with berechtigt := true }.darfBehalten ⟨2028, 2, 2⟩ = ja ∧
    WaffenErben.besitzkarteFuerErben .kategorieB true bewerberin = .anspruch ∧ WaffenErben.besitzkarteFuerErben .kategorieB true { bewerberin with alter := 24 } = .versagt ∧ WaffenErben.besitzkarteFuerErben .kategorieB true { bewerberin with gutachten := false } = .versagt ∧
    { WaffenErben.tochterMitPistole with antrag := .abgelehnt ⟨2027, 6, 1⟩ }.darfBehalten ⟨2027, 6, 15⟩ = ja ∧ { WaffenErben.tochterMitPistole with antrag := .abgelehnt ⟨2027, 6, 1⟩ }.darfBehalten ⟨2027, 6, 16⟩ = nein ∧ { WaffenErben.tochterMitPistole with alter := 17 }.darfBehalten ⟨2027, 3, 1⟩ = nein ∧ { WaffenErben.tochterMitPistole with waffenverbot := true }.darfBehalten ⟨2027, 3, 1⟩ = nein ∧
    WaffenErben.ausfolgen false true true = .anBenanntePerson ∧ WaffenErben.ausfolgen false false false = .anBund := by
  decide +kernel

/-- **Frage:** Sie jagen und haben das Jagdgewehr Ihrer Mutter geerbt. Müssen Sie es registrieren lassen? **Antwort:** Ja, binnen zwölf Monaten, nachdem es Ihnen gehört. Behalten dürfen Sie ein Gewehr der Kategorie C in Österreich ab 18 mit Ihrer gültigen Jagdkarte. Haben Sie ein Waffenverbot, dürfen Sie es nicht behalten. -/
theorem frage_geerbtes_jagdgewehr :
    WaffenErben.registrierungRechtzeitig ⟨2027, 2, 1⟩ ⟨2028, 2, 1⟩ = ja ∧ WaffenErben.registrierungRechtzeitig ⟨2027, 2, 1⟩ ⟨2028, 2, 2⟩ = nein ∧ GewehreKategorieC.mitJagdkarte.darfErwerben = ja ∧
    { WaffenErben.tochterMitPistole with stueck := .kategorieC, berechtigt := true }.darfBehalten ⟨2029, 1, 1⟩ = ja ∧ { WaffenErben.tochterMitPistole with stueck := .kategorieC, berechtigt := true, waffenverbot := true }.darfBehalten ⟨2027, 3, 1⟩ = nein := by
  decide +kernel

/-- **Frage:** Sie finden im Wald eine Pistole. Dürfen Sie sie zur Polizei bringen? **Antwort:** Ja, aber sofort, spätestens binnen zwei Tagen. So lange dürfen Sie sie in Österreich ohne Bewilligung haben. Sind Sie unter 18 oder haben Sie ein Waffenverbot, ist das unklar: Lassen Sie sie liegen und rufen Sie die Polizei. Auch eine Granate lassen Sie liegen und melden sie. -/
theorem frage_pistole_gefunden :
    (WaffenFinden.Fund.schusswaffe .b).pflicht = .anzeigenUndAbliefern ∧ WaffenFinden.besitzErlaubt Besitzverbot.erwachsen ⟨2027, 3, 1⟩ ⟨2027, 3, 3⟩ ja = ja ∧ WaffenFinden.besitzErlaubt Besitzverbot.erwachsen ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ ja = nein ∧
    WaffenFinden.besitzErlaubt { Besitzverbot.erwachsen with alter := 17 } ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ja = offen ∧ WaffenFinden.besitzErlaubt { Besitzverbot.erwachsen with waffenverbot := true } ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ja = offen ∧ WaffenFinden.Fund.kriegsmaterial.pflicht = .nurMelden := by
  decide +kernel

/-- **Frage:** Sie haben eine Pistole gefunden und abgeliefert, und niemand meldet sich. Gehört sie nach einem Jahr Ihnen? **Antwort:** Ja, aber nur, wenn Sie sie besitzen dürfen. Dafür können Sie in Österreich eine Waffenbesitzkarte beantragen, wenn Sie EWR-Bürger, verlässlich und in der Regel mindestens 25 sind; meist brauchen Sie auch ein gutes psychologisches Gutachten. Einen weiteren Grund müssen Sie nicht nennen. Bekommen Sie keine und nennen Sie auch niemanden, der die Pistole haben darf, wird sie verkauft, und Sie erhalten den Erlös. -/
theorem frage_fund_nach_einem_jahr :
    WaffenFinden.NachEinemJahr.ausgang ⟨true, false⟩ = .waffeAnFinder ∧ WaffenFinden.NachEinemJahr.ausgang ⟨false, true⟩ = .waffeAnBenannten ∧ WaffenFinden.NachEinemJahr.ausgang ⟨false, false⟩ = .erloesAnFinder ∧
    WaffenFinden.finderBekommtBesitzkarte .b bewerberin = ja ∧ WaffenFinden.finderBekommtBesitzkarte .b { bewerberin with alter := 24 } = nein ∧ WaffenFinden.finderBekommtBesitzkarte .b { bewerberin with ewr := false } = nein ∧ WaffenFinden.finderBekommtBesitzkarte .b { bewerberin with gutachten := false } = nein := by
  decide

/-- **Frage:** Die alte Pistole Ihres Großvaters ist völlig verrostet und schießt nicht mehr. Dürfen Sie sie als Andenken ohne Papier aufheben? **Antwort:** Nein, sie bleibt in Österreich eine Schusswaffe. Sie können sie von einem ermächtigten Waffenhändler oder Büchsenmacher endgültig unbrauchbar machen und kennzeichnen lassen. In der Regel gilt sie erst mit der Kennzeichnung als deaktiviert; Ausnahmen gibt es für manche Waffen, die schon vor Jahren unbrauchbar gemacht wurden. Wurde sie vor 1871 erzeugt, brauchen Sie ab 18 kein Papier, solange Sie kein Waffenverbot haben. -/
theorem frage_verrostete_pistole :
    WaffenFinden.deaktiviert true false = false ∧ WaffenFinden.deaktiviert true true = true ∧ WaffenFinden.darfKennzeichnen false true false true false = true ∧ WaffenFinden.darfKennzeichnen false true false false false = false ∧
    AusnahmenVomWaffengesetz.Bauart.gewoehnlich.minderwirksam 1870 = true ∧ AusnahmenVomWaffengesetz.Bauart.gewoehnlich.minderwirksam 1900 = false ∧ AusnahmenVomWaffengesetz.darfMinderwirksameHaben Besitzverbot.erwachsen = ja ∧ AusnahmenVomWaffengesetz.darfMinderwirksameHaben { Besitzverbot.erwachsen with waffenverbot := true } = nein := by
  decide

/-- **Frage:** Brauchen Sie für die Waffenbesitzkarte ein psychologisches Gutachten? **Antwort:** Ja, in Österreich in der Regel schon, außer Sie haben eine gültige Jagdkarte. Ein gutes Gutachten reicht fünf Jahre lang auch für weitere Anträge. Wer im öffentlichen Dienst eine Pistole als Dienstwaffe hat, braucht es nur, wenn etwas gegen die Verlässlichkeit spricht. -/
theorem frage_gutachten_noetig :
    PruefungUndUrkunden.ersterAntrag.gutachtenNoetig = ja ∧ { PruefungUndUrkunden.ersterAntrag with jagdkarte := true }.gutachtenNoetig = nein ∧ { PruefungUndUrkunden.ersterAntrag with letztesGutes := some ⟨2022, 3, 1⟩ }.gutachtenNoetig = nein ∧
    { PruefungUndUrkunden.ersterAntrag with letztesGutes := some ⟨2022, 2, 28⟩ }.gutachtenNoetig = ja ∧ { PruefungUndUrkunden.ersterAntrag with sonderstellung := .dienstwaffe }.gutachtenNoetig = nein ∧ { PruefungUndUrkunden.ersterAntrag with sonderstellung := .dienstwaffe, anhaltspunkte := ja }.gutachtenNoetig = ja := by
  decide +kernel

/-- **Frage:** Ihr psychologisches Gutachten ist schlecht ausgefallen. Können Sie gleich zu einem anderen Gutachter gehen? **Antwort:** Nein, das hilft Ihnen nicht. Der erste Gutachter meldet das Ergebnis der Behörde, und ein Gutachten, das in Österreich innerhalb von zwölf Monaten danach erstellt wird, zählt nie. Fällt auch ein späteres schlecht aus, bekommen Sie zehn Jahre lang weder Waffenbesitzkarte noch Waffenpass. Ob ein zweites schlechtes in den zwölf Monaten auch schon so lange sperrt, ist offen. -/
theorem frage_gutachten_schlecht :
    PruefungUndUrkunden.verwertbar ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ = false ∧ PruefungUndUrkunden.verwertbar ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = true ∧ PruefungUndUrkunden.gesperrt ⟨2027, 3, 1⟩ ⟨2028, 5, 1⟩ ⟨2038, 5, 1⟩ = ja ∧ PruefungUndUrkunden.gesperrt ⟨2027, 3, 1⟩ ⟨2028, 5, 1⟩ ⟨2038, 5, 2⟩ = nein ∧ PruefungUndUrkunden.gesperrt ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ ⟨2030, 1, 1⟩ = offen := by
  decide +kernel

/-- **Frage:** Die Behörde hat Ihnen die Waffenbesitzkarte entzogen. Was geschieht mit Ihren Waffen? **Antwort:** Ist die Entziehung rechtskräftig, haben Sie in Österreich zwei Wochen. In dieser Zeit liefern Sie die Karte ab und die Waffen auch, oder Sie geben die Waffen jemandem, der sie haben darf, und weisen das nach. Abgelieferte Waffen werden verkauft, und Sie bekommen den Erlös. Bei Gefahr im Verzug nimmt die Behörde die Waffen sofort mit. Mit einer gültigen Jagdkarte dürfen Sie Gewehre der Kategorie C behalten, solange Sie kein Waffenverbot haben. -/
theorem frage_karte_entzogen :
    PruefungUndUrkunden.karteEntzogen.waffeAbliefern = true ∧ PruefungUndUrkunden.abliefernRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = ja ∧ PruefungUndUrkunden.abliefernRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = nein ∧ { PruefungUndUrkunden.karteEntzogen with weitergegeben := true }.waffeAbliefern = false ∧
    PruefungUndUrkunden.beiDerBehoerde true = .verkaufErloesAnBesitzer ∧ { PruefungUndUrkunden.karteEntzogen with rechtskraft := none, gefahrImVerzug := ja }.sicherstellen ⟨2027, 3, 1⟩ = ja ∧ { PruefungUndUrkunden.karteEntzogen with weiterBerechtigt := true }.waffeAbliefern = false ∧
    GewehreKategorieC.mitJagdkarte.darfErwerben = ja ∧ { GewehreKategorieC.mitJagdkarte with waffenverbot := true }.darfBesitzen = nein := by
  decide +kernel

/-- **Frage:** Sie haben Ihre Waffenbesitzkarte verloren. Dürfen Sie Ihre Pistole trotzdem behalten? **Antwort:** Ja. Zeigen Sie den Verlust in Österreich bei der Polizei an und verlangen Sie eine Bestätigung. Sie ersetzt die Karte zwei Wochen lang. Stellen Sie in dieser Zeit einen Antrag auf ein Ersatzdokument, gilt sie bis zu dessen Erledigung. Auf dem Weg zum Schießstand muss die Bestätigung dabei sein. -/
theorem frage_karte_verloren :
    PruefungUndUrkunden.bestaetigungGilt ⟨2027, 3, 1⟩ ⟨2027, 3, 14⟩ .keiner = ja ∧ PruefungUndUrkunden.bestaetigungGilt ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ .keiner = nein ∧ PruefungUndUrkunden.bestaetigungGilt ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ (.laeuft ⟨2027, 3, 8⟩) = ja ∧ PruefungUndUrkunden.Weg.verloren.ersatz = true ∧ PruefungUndUrkunden.papierMitnehmen true .transportiert = true := by
  decide +kernel

/-- **Frage:** Brauchen Sie für ein Luftdruckgewehr mit 4,5 mm eine Waffenbesitzkarte? **Antwort:** Nein. Ab 18 dürfen Sie es in Österreich ohne Papier haben und müssen es nicht registrieren lassen. Das gilt nicht, wenn Sie ein Waffenverbot haben; für viele Menschen aus Ländern außerhalb der EU besteht eines schon von Gesetzes wegen. Offen durch den Ort tragen dürfen Sie es ohne Waffenpass oder Jagdkarte nur für den Schießsport ungeladen auf dem Weg zur genehmigten Schießstätte oder beim Ausrücken mit einer traditionellen Schützenvereinigung. Nach dem Wortlaut des Gesetzes gilt auch hier die Wartefrist von vier Wochen nach dem Kauf, außer Sie haben einen Waffenpass oder schon eine Waffe dieser Kategorie im Register. -/
theorem frage_luftdruckgewehr_kaufen :
    (AusnahmenVomWaffengesetz.Bauart.druckluftOderCo2 450).minderwirksam 2026 = true ∧ AusnahmenVomWaffengesetz.Regel.papierZumBesitz.giltFuerMinderwirksame = false ∧ AusnahmenVomWaffengesetz.Regel.registrierung.giltFuerMinderwirksame = false ∧ AusnahmenVomWaffengesetz.Regel.wartefrist.giltFuerMinderwirksame = true ∧
    AusnahmenVomWaffengesetz.darfMinderwirksameHaben { Besitzverbot.erwachsen with alter := 18 } = ja ∧ AusnahmenVomWaffengesetz.darfMinderwirksameHaben { Besitzverbot.erwachsen with alter := 17 } = nein ∧ AusnahmenVomWaffengesetz.darfMinderwirksameHaben { Besitzverbot.erwachsen with waffenverbot := true } = nein ∧
    AusnahmenVomWaffengesetz.darfMinderwirksameFuehren Besitzverbot.erwachsen [] .sonst = nein ∧ AusnahmenVomWaffengesetz.darfMinderwirksameFuehren Besitzverbot.erwachsen [] (.wegZurSchiessstaette false) = ja ∧ AusnahmenVomWaffengesetz.darfMinderwirksameFuehren Besitzverbot.erwachsen [] (.ausruecken true) = ja ∧ AusnahmenVomWaffengesetz.darfMinderwirksameHaben { Besitzverbot.erwachsen with verbot11a := ja } = nein ∧
    Registrierung.wartefristGilt true false false = true ∧ Registrierung.wartefristGilt true true false = false ∧ Registrierung.wartefristGilt false false false = false := by
  decide

/-- **Frage:** Sie sind Polizistin und haben ein Waffenverbot bekommen. Gilt es auch für Ihre Dienstpistole? **Antwort:** Nein. Für zugeteilte Dienstwaffen gilt das Waffengesetz in Österreich nicht, auch nicht das Waffenverbot. Ihre privaten Waffen dürfen Sie nicht mehr haben. Ob Sie die Dienstpistole weiter tragen, entscheidet Ihre Dienststelle. -/
theorem frage_dienstpistole_waffenverbot :
    (AusnahmenVomWaffengesetz.Dienst.dienstwaffe true).ausgenommen = true ∧ AusnahmenVomWaffengesetz.Dienst.privat.ausgenommen = false ∧ { GewehreKategorieC.mitJagdkarte with waffenverbot := true }.darfBesitzen = nein := by
  decide

/-- **Frage:** Die Waffenbehörde hat Ihren Antrag abgewiesen. Wer entscheidet über Ihre Beschwerde? **Antwort:** Das Landesverwaltungsgericht. Zum Bundesverwaltungsgericht geht es in Österreich nur gegen Bescheide des Verteidigungsministers, etwa bei Kriegsmaterial, und gegen solche des Innenministers zum Deaktivieren von Waffen. -/
theorem frage_beschwerde_waffenbehoerde :
    Waffenbehoerde.Bescheid.waffenbehoerde.gericht = .landesverwaltungsgericht ∧ Waffenbehoerde.Bescheid.verteidigungsminister.gericht = .bundesverwaltungsgericht ∧ (Waffenbehoerde.Bescheid.innenminister true).gericht = .bundesverwaltungsgericht := by
  decide

end AustrianLawLean.Fragen.WaffenErbenUndFinden
