import AustrianLawLean.KFG.AmSteuer
import AustrianLawLean.KFG.Beleuchtung
import AustrianLawLean.KFG.VorDerFahrt
import AustrianLawLean.KFG.Winterreifen
import AustrianLawLean.KFG.Radarblocker
import AustrianLawLean.KFG.Lenkerkontrolle
import AustrianLawLean.KFG.Abschleppen
import AustrianLawLean.KFG.GurtUndHelm
import AustrianLawLean.FSG.Fuehrerschein13
import AustrianLawLean.StVO.Autobahn

/-!
# Fragen: Autofahren im Alltag

Alltagsfragen zu Handy, Licht, Winterreifen, Papieren, Panne und Gurt (§§ 98a bis 106 KFG) in Österreich. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Kinder, Ladung und Anhänger: `Fragen/MitfahrenUndLadung.lean`. Strafen: `KFG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AutofahrenAlltag

open AustrianLawLean.KFG

open AmSteuer in
/-- **Frage:** Darf ich in Österreich beim Fahren eine Nachricht lesen, wenn das Handy in der Halterung steckt?
    **Antwort:** Nein. Während der Fahrt dürfen Sie nur mit Freisprecheinrichtung telefonieren und ein befestigtes Handy als Navi verwenden (§ 102 Abs 3 KFG). Das Handy nur anzugreifen, etwa um es aufzuheben und in die Halterung zu stecken, ist erlaubt (VwGH Ra 2023/11/0133). Das Verbot gilt auch, wenn Sie kurz stehen und den Gegenverkehr abwarten (VwGH 2012/02/0070). Lesen Sie auch an der roten Ampel nicht: Ob das Verbot dort gilt, hat das Gericht in den gelesenen Entscheidungen nicht gesagt, der Zweck spricht dafür. -/
theorem frage_nachricht_lesen :
    handyErlaubt .faehrt .andereFunktion = .nein ∧ handyErlaubt .faehrt .telefonierenMitFreisprecheinrichtung = .ja ∧ handyErlaubt .faehrt .naviBefestigt = .ja ∧ handyErlaubt .faehrt .nurAngreifen = .ja ∧ handyErlaubt .wartetAufmerksam .andereFunktion = .nein ∧ handyErlaubt .wartetAufmerksam .telefonierenOhneFreisprecheinrichtung = .nein ∧ handyErlaubt .wartet .andereFunktion = .offen := by decide

open AmSteuer in
/-- **Frage:** Darf ich im Winter in Österreich den Motor im Stand warmlaufen lassen?
    **Antwort:** Nein. Das Gesetz nennt das Warmlaufenlassen ausdrücklich als vermeidbare Luftverschmutzung (§ 102 Abs 4 KFG). Auch wer aus dem Auto steigt und es nicht mehr im Blick hat, muss den Motor abstellen und es sichern. Den Schlüssel stecken zu lassen ist verboten, auch wenn Polizisten in der Nähe sind (VwGH 95/03/0083). -/
theorem frage_warmlaufen :
    belastungVerboten .warmlaufen = .ja ∧ richtigVerlassen false false false .ja = .nein ∧ richtigVerlassen false true false .nein = .nein ∧ richtigVerlassen false true false .ja = .ja := by decide

open AmSteuer in
/-- **Frage:** Ich habe mit dem Auto einer Freundin einen Parkschaden verursacht. Muss ich ihr das gleich sagen?
    **Antwort:** Ja. Nach einem Unfall müssen Sie in Österreich die Person, auf die das Auto zugelassen ist, unverzüglich verständigen (§ 102 Abs 7 KFG). Fahren Sie Ihr eigenes Auto, entfällt das, außer Sie ziehen einen fremden Anhänger. Ob Sie auch die Polizei rufen müssen, regelt die Straßenverkehrsordnung. Jemand anderen dürfen Sie das geborgte Auto nur mit Zustimmung der Freundin lenken lassen. -/
theorem frage_geborgtes_auto :
    unfallMelden false none = true ∧ unfallMelden true none = false ∧ unfallMelden true (some false) = true ∧ weitergeben false false = false ∧ weitergeben false true = true := by decide

open Beleuchtung in
/-- **Frage:** Reicht das Tagfahrlicht im Tunnel und bei starkem Regen?
    **Antwort:** Nein. In Österreich brauchen Sie im Tunnel immer Abblendlicht, auch in einem beleuchteten (§ 99 KFG). Bei Regen, Schnee oder Nebel, wenn die Sicht dadurch behindert ist, brauchen Sie Abblendlicht oder Nebellicht. Auch in der Dämmerung und bei Dunkelheit reicht Tagfahrlicht nicht. Prüfen Sie, ob Ihr Auto von selbst umschaltet. -/
theorem frage_tagfahrlicht :
    fahrenMit tagsStadt false false .tagfahrlicht = .ja ∧ fahrenMit tagsStadt true false .tagfahrlicht = .nein ∧ fahrenMit { tagsStadt with sicht := .regenOderSchnee } false false .tagfahrlicht = .nein ∧ fahrenMit { tagsStadt with zeit := .daemmerung } false false .tagfahrlicht = .nein ∧
    fahrenMit { tagsStadt with sicht := .regenOderSchnee } false false .nebellicht = .ja ∧ ∀ l t e, fahrenMit l t e .abblendlicht = .ja := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, fun l t e => abblendlicht_immer_richtig l t e⟩

open Beleuchtung in
/-- **Frage:** Darf ich im Ort mit Fernlicht fahren?
    **Antwort:** Meistens nicht. Im Ortsgebiet ist Fernlicht in Österreich nur erlaubt, wo Sie schneller als 50 km/h fahren dürfen und die Fahrbahn nicht ausreichend beleuchtet ist (§ 99 Abs 3 KFG). Kommt jemand entgegen, müssen Sie abblenden. Dasselbe gilt, wenn Sie knapp hinter einem anderen Fahrzeug fahren, ohne zu überholen. -/
theorem frage_fernlicht_im_ort :
    fernlicht { nachtsFreiland with ortsgebiet := true, ueber50Erlaubt := false } = .nein ∧ fernlicht { nachtsFreiland with ortsgebiet := true, strasseBeleuchtet := true } = .nein ∧ fernlicht { nachtsFreiland with ortsgebiet := true } = .ja ∧
    fernlicht { nachtsFreiland with ortsgebiet := true, ruecksicht := some .gegenverkehr } = .nein ∧ fernlicht { nachtsFreiland with ortsgebiet := true, ruecksicht := some .dichtDahinter } = .nein := by decide

open Winterreifen in
/-- **Frage:** Muss ich mit dem Pkw im Winter immer Winterreifen haben?
    **Antwort:** Nein. In Österreich brauchen Sie sie von 1. November bis 15. April nur, wenn auf der Straße Schnee, Matsch oder Eis liegt (§ 102 Abs 8a KFG). Dann aber auf allen vier Rädern. Ist die Straße ganz mit Schnee bedeckt, dürfen Sie stattdessen auch mit Sommerreifen und Ketten auf zwei Antriebsrädern fahren. Lastwagen über 3,5 Tonnen brauchen in dieser Zeit bei jedem Wetter Winterreifen. -/
theorem frage_winterreifen :
    reifenErlaubt .pkw none ⟨2027, 1, 10⟩ .frei sommerreifen = true ∧ reifenErlaubt .pkw none ⟨2027, 1, 10⟩ .winterlich sommerreifen = false ∧ reifenErlaubt .pkw none ⟨2027, 1, 10⟩ .winterlich ⟨false, true, 0⟩ = false ∧ reifenErlaubt .pkw none ⟨2027, 1, 10⟩ .winterlich ⟨true, true, 0⟩ = true ∧
    reifenErlaubt .pkw none ⟨2027, 1, 10⟩ .geschlosseneDecke ⟨false, false, 2⟩ = true ∧ reifenErlaubt .pkw none ⟨2027, 4, 16⟩ .winterlich sommerreifen = true ∧ reifenErlaubt .lastwagen none ⟨2027, 1, 10⟩ .frei sommerreifen = false := by decide

open VorDerFahrt in
/-- **Frage:** Genügt bei einer Kontrolle in Österreich eine Kopie des Zulassungsscheins oder der Nachweis am Handy?
    **Antwort:** Eine Kopie genügt nicht, auch keine beglaubigte (VwGH 2003/03/0297). Der digitale Nachweis am Handy genügt in Österreich, wenn er sich abrufen lässt (§ 102e KFG). Ist Ihr Akku leer, gilt das so, als hätten Sie den Schein nicht mit. Haben Sie den Schein verloren und das angezeigt, hilft Ihnen die Bestätigung sicher sechs Tage nach dem Verlust. -/
theorem frage_zulassungsschein_handy :
    nachweisGenuegt .kopie false ⟨2027, 3, 1⟩ = .nein ∧ nachweisGenuegt (.digital true true false) false ⟨2027, 3, 1⟩ = .ja ∧ nachweisGenuegt (.digital true false true) false ⟨2027, 3, 1⟩ = .nein ∧
    nachweisGenuegt (.verlustbestaetigung ⟨2027, 3, 1⟩) false ⟨2027, 3, 7⟩ = .ja ∧ nachweisGenuegt (.verlustbestaetigung ⟨2027, 3, 1⟩) false ⟨2027, 3, 8⟩ = .offen ∧ nachweisGenuegt (.verlustbestaetigung ⟨2027, 3, 1⟩) false ⟨2027, 3, 9⟩ = .nein := by decide +kernel

open VorDerFahrt in
/-- **Frage:** Was muss ich in Österreich im Auto immer mithaben?
    **Antwort:** Verbandzeug, ein Pannendreieck und eine Warnweste (§ 102 Abs 10 KFG). Am Motorrad reicht das Verbandzeug. Die Weste müssen Sie tragen, wenn Sie bei einer Panne das Pannendreieck aufstellen oder auf der Autobahn neben dem Auto stehen. Dazu kommen der Führerschein (§ 14 FSG) und der Zulassungsschein, mit Beiblättern, wenn solche vorgeschrieben sind (§ 102 Abs 5 KFG). -/
theorem frage_ausruestung :
    ausruestung true true 1900 0 = [.verbandzeug, .warneinrichtung, .warnweste] ∧ ausruestung false false 400 0 = [.verbandzeug] ∧ westeTragen true true false = .ja ∧ westeTragen true false true = .ja ∧ papiere .gewoehnlich false false = [.zulassungsschein] ∧ papiere .gewoehnlich true false = [.zulassungsschein, .beiblaetter] ∧
    FSG.Fuehrerschein13.mitzufuehren ⟨true, false, false, false⟩ = [.fuehrerschein] := by decide

open VorDerFahrt in
/-- **Frage:** Darf ich in zweiter Spur halten, wenn ich die Warnblinkanlage einschalte?
    **Antwort:** Nein, die Warnblinkanlage macht verbotenes Halten in Österreich nicht erlaubt. Sie ist selbst nur in bestimmten Fällen erlaubt, etwa bei einer Panne oder um andere vor einer Gefahr zu warnen (§ 102 Abs 2 KFG). Wer verbotenerweise hält, darf sie nach der Rechtsprechung auch nicht einschalten (VwGH Ra 2020/02/0039). Nicht geklärt ist das, wenn das stehende Auto andere gefährdet. -/
theorem frage_zweite_spur :
    warnblinken (.verbotenHalten false) = .nein ∧ warnblinken (.verbotenHalten true) = .offen ∧ warnblinken .panneImStehen = .ja ∧ warnblinken .vorGefahrWarnen = .ja := by decide

open Radarblocker in
/-- **Frage:** Ist ein Radarblocker in Österreich auch verboten, wenn er ausgeschaltet ist?
    **Antwort:** Ja. Verboten ist schon, ihn einzubauen oder im Auto mitzuführen (§ 98a KFG). Seit 16. Dezember 2020 gilt das auch für einzelne Teile davon. Die Polizei darf Sie am Weiterfahren hindern, bis er ausgebaut ist. Auch die Person, auf die das Auto zugelassen ist, haftet, außer jemand hat ihn ohne ihr Wissen eingebaut oder mitgenommen. -/
theorem frage_radarblocker :
    verboten (.geraet true false) ⟨2026, 12, 28⟩ = some .ja ∧ verboten (.teil true) ⟨2020, 12, 16⟩ = some .ja ∧ weiterfahrtVerhindern (.geraet true false) false ⟨2026, 12, 28⟩ = some .ja ∧ weiterfahrtVerhindern (.geraet true false) true ⟨2026, 12, 28⟩ = some .nein ∧
    zulassungsbesitzerHaftet (.geraet true true) false ⟨2026, 12, 28⟩ = some .ja ∧ zulassungsbesitzerHaftet (.geraet true true) true ⟨2026, 12, 28⟩ = some .nein := by decide

open Lenkerkontrolle in
/-- **Frage:** Muss ich bei einer Kontrolle in Österreich den Kofferraum öffnen?
    **Antwort:** Ja, wenn die Polizei prüfen will, ob das Auto und die Ausrüstung in Ordnung sind, etwa das Pannendreieck (§ 102 Abs 11 KFG). Das gilt auch, wenn Sie dafür Gepäck ausräumen müssen (VwGH 93/02/0071). Werkzeug oder besonderes Können darf dafür nicht nötig sein. Verhindern Sie die Kontrolle, darf die Polizei annehmen, dass das Auto nicht in Ordnung ist. Zugänglich machen müssen Sie nur, was für diese Prüfung nötig ist. -/
theorem frage_kofferraum :
    zugaenglichMachen true true false .ja = .ja ∧ zugaenglichMachen true false false .ja = .nein ∧ zugaenglichMachen false true false .ja = .nein ∧ mangelAnnehmen .ja true true = .ja := by decide

open Abschleppen in
/-- **Frage:** Darf mich ein Freund in Österreich mit dem Seil abschleppen?
    **Antwort:** Ja, mit höchstens 40 km/h und nur, wenn Lenkung und mindestens eine Bremse Ihres Autos funktionieren und jemand darin lenkt (§ 105 KFG, § 58 KDV). Das Seil darf höchstens 8 Meter lang sein und muss gut sichtbar markiert sein, etwa mit einem Tuch. Beide brauchen einen passenden Führerschein, für das gezogene Auto genügt Klasse B, und das ziehende Auto fährt mit Abblendlicht. Von der Autobahn müssen Sie bei der nächsten Abfahrt hinunter (§ 46 Abs 3 StVO). Funktioniert keine Bremse, geht es nur mit einer Stange und einem wesentlich schwereren Zugfahrzeug. -/
theorem frage_abschleppen :
    technischErlaubt .seil { allesInOrdnung with laengeCm := 800 } = .ja ∧ technischErlaubt .seil { allesInOrdnung with laengeCm := 801 } = .nein ∧ technischErlaubt .seil { allesInOrdnung with markiert := false } = .nein ∧ technischErlaubt .seil { allesInOrdnung with bremseWirksam := false } = .nein ∧ technischErlaubt .seil { allesInOrdnung with lenkungWirksam := false } = .nein ∧
    technischErlaubt (.stange .ja) { allesInOrdnung with bremseWirksam := false } = .ja ∧ fuehrerscheineReichen true true false true true = true ∧ lichtRichtig .abblendlicht = true ∧ tempoHoechstens false false = 40 ∧ tempoHoechstens false true = 40 ∧ StVO.Autobahn.nachPanne .nein = some .naechsteAbfahrt := by decide

open GurtUndHelm in
/-- **Frage:** Ich war beim Unfall nicht angegurtet. Bekomme ich in Österreich trotzdem Schadenersatz?
    **Antwort:** Ja, nur beim Schmerzengeld kann etwas abgezogen werden (§ 106 Abs 2 KFG). Heilungskosten und Verdienstausfall werden deswegen nicht gekürzt. Auch beim Schmerzengeld wird nichts abgezogen, wenn Sie mit Gurt gleich schwer verletzt worden wären. Das müssen Sie wahrscheinlich machen (OGH RS0038671). -/
theorem frage_ohne_gurt :
    anspruchGekuerzt .ja false false .schmerzengeld = .ja ∧ anspruchGekuerzt .ja false false .heilungskosten = .nein ∧ anspruchGekuerzt .ja false false .verdienstausfall = .nein ∧ anspruchGekuerzt .ja false true .schmerzengeld = .nein := by decide

end AustrianLawLean.Fragen.AutofahrenAlltag
