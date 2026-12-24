import AustrianLawLean.SMG.Suchtgift
import AustrianLawLean.SMG.Ruecktritt
import AustrianLawLean.SMG.Gesundheit
import AustrianLawLean.SMG.ErlaubterVerkehr
import AustrianLawLean.SMG.Substitution
import AustrianLawLean.SMG.Register
import AustrianLawLean.SMG.Anzeigepflicht
import AustrianLawLean.SMG.Aufschub
import AustrianLawLean.SMG.Nachsicht
import AustrianLawLean.SMG.Therapiekosten
import AustrianLawLean.SMG.PsychotropeStoffe
import AustrianLawLean.TNRSG.Rauchverbot
import AustrianLawLean.TNRSG.Jugendliche

/-!
# Fragen: Suchtmittel und Rauchverbot

Beispielfragen an die Module von AP 47. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Suchtmittel

/-! ## Suchtgift: Besitz und Strafdrohung -/

open SMG.Suchtgift in
/-- **Frage:** Ich habe für mich selbst eine kleine Menge Cannabis gekauft und trage sie bei mir, weit
    unter der Grenzmenge. Droht mir dafür höchstens eine Freiheitsstrafe von sechs Monaten?
    **Antwort:** Ja, höchstens sechs Monate Freiheitsstrafe oder Geldstrafe bis zu 360 Tagessätzen
    (§ 27 Abs 2 SMG), wenn die Tat ausschließlich zum persönlichen Gebrauch geschieht. Ob die Strafe
    verhängt wird, ist eine andere Frage (siehe die Fragen zum vorläufigen Rücktritt). -/
theorem frage_eigengebrauch :
    ergebnis { handlung := .besitzen, menge := kleineMenge, persoenlicherGebrauch := true }
      = .strafbar .s27 (.freiheitsstrafeMonate 0 6) := by
  decide

open SMG.Suchtgift in
/-- **Frage:** Ich habe mehr als die Grenzmenge zu Hause, aber nicht, um etwas zu verkaufen. Ist das
    dann Suchtgifthandel oder die Vorbereitung dazu?
    **Antwort:** Nein, ohne den Vorsatz, das Suchtgift in Verkehr zu setzen, bleibt der bloße Besitz
    auch einer Menge über der Grenzmenge beim Grundtatbestand des § 27 SMG (hier bei persönlichem
    Gebrauch: bis sechs Monate). Mit dem Vorsatz des Weiterverkaufs wäre es § 28 SMG. -/
theorem frage_grenzmenge_besitz :
    ergebnis { handlung := .besitzen, menge := grosseMenge, persoenlicherGebrauch := true }
      = .strafbar .s27 (.freiheitsstrafeMonate 0 6) ∧
    ergebnis { handlung := .besitzen, menge := grosseMenge, vorsatzInverkehrsetzen := true }
      = .strafbar .s28 (.freiheitsstrafeMonate 0 60) := by
  decide

/-! ## Rücktritt von der Verfolgung -/

open SMG.Ruecktritt in
/-- **Frage:** Ich bin zum ersten Mal mit Cannabis für den Eigengebrauch erwischt worden und habe
    sonst nichts getan. Muss die Staatsanwaltschaft das Verfahren trotzdem führen?
    **Antwort:** Nein, sie hat vorläufig zurückzutreten (§ 35 Abs 1 SMG, Probezeit ein bis zwei
    Jahre). Weil es nur um Cannabis zum persönlichen Gebrauch geht und in den letzten fünf Jahren kein
    Verfahren lief, braucht es nicht einmal eine ärztliche Stellungnahme. -/
theorem frage_erstes_mal_cannabis :
    ergebnis { delikt := .s27Abs1Oder2, persoenlichOhneVorteil := true,
               nurCannabisPilzePsychotrop := true } = .ruecktrittGeboten := by
  decide

open SMG.Ruecktritt in
/-- **Frage:** Ich bin zum zweiten Mal erwischt worden, vor drei Jahren lief schon ein Verfahren wegen
    Cannabis. Kommt der vorläufige Rücktritt noch in Frage?
    **Antwort:** Ja, aber erst nach der ärztlichen Stellungnahme nach § 35 Abs 3 Z 2 SMG: Mit einem
    Ermittlungsverfahren in den letzten fünf Jahren ist sie einzuholen. Fehlt sie, ist der Rücktritt
    noch offen; liegt sie vor, ist er im Fall des Eigengebrauchs weiterhin geboten. -/
theorem frage_zweites_mal :
    ergebnis { delikt := .s27Abs1Oder2, persoenlichOhneVorteil := true,
               nurCannabisPilzePsychotrop := true, vorverfahren5Jahre := true } = .stellungnahmeFehlt ∧
    ergebnis { delikt := .s27Abs1Oder2, persoenlichOhneVorteil := true,
               nurCannabisPilzePsychotrop := true, vorverfahren5Jahre := true,
               stellungnahmeEingeholt := true } = .ruecktrittGeboten := by
  decide

/-! ## Anbau, Rezept und Substitution -/

open SMG.ErlaubterVerkehr in
/-- **Frage:** Darf ich bei mir zu Hause in Österreich eine Hanfpflanze ziehen?
    **Antwort:** Nicht, um daraus Suchtgift zu gewinnen: Dann ist der Anbau verboten (§ 6 Abs 2 SMG) und strafbar
    (§ 27 Abs 1 Z 2 SMG). Ohne diesen Zweck sagt das Verbot nichts, eine Erlaubnis ist das aber nicht, denn die
    Cannabispflanze bleibt beschränkt (§ 2 Abs 4). Ob der Zweck vorlag, wird im Verfahren festgestellt; ein Einwand, es
    seien Zierpflanzen gewesen, ist einmal daran gescheitert (OGH 14Os151/04, Anbau für den Verkauf). Unsicher? Lass dich
    beraten. -/
theorem frage_hanfpflanze :
    anbau ⟨2026, 12, 23⟩ .sonstige .ja false false = some .verboten ∧
    cannabisAnbauStraftatbestand .verboten = .ja ∧
    anbau ⟨2026, 12, 23⟩ .sonstige .nein false false = some .nichtVomVerbotErfasst := by
  decide

open SMG.ErlaubterVerkehr in
open SMG.Suchtgift in
/-- **Frage:** Ich habe ein starkes Schmerzmittel auf Rezept bekommen. Darf ich es einer Freundin mit denselben Schmerzen
    geben?
    **Antwort:** Nein, wenn es ein Suchtmittel enthält. Du darfst es selbst haben (§ 7 Abs 2 SMG), aber nicht weitergeben
    (§ 5 Abs 1), und das Weitergeben kann strafbar sein (bei Suchtgift § 27 Abs 1 Z 1 SMG). Schick deine Freundin zu einer
    Ärztin oder einem Arzt: Dort und in der Apotheke bekommt sie, was zu ihr passt. -/
theorem frage_schmerzmittel_weitergeben :
    darf ⟨2026, 12, 23⟩ (bsp .patient) .besitzen = some .erlaubt ∧
    abgabe ⟨2026, 12, 23⟩ { rezept with abgeber := .patient, empfaenger := .andere } = some .verboten ∧
    ergebnis { handlung := .ueberlassen, menge := ⟨1, 100⟩ } = .strafbar .s27 (.freiheitsstrafeMonate 0 12) := by
  decide

open SMG.Substitution in
open SMG.Register in
open SMG.Anzeigepflicht in
/-- **Frage:** Ich mache eine Substitutionsbehandlung. Darf meine Ärztin das der Behörde sagen?
    **Antwort:** Ja, sie muss den Beginn und, wenn sie es weiß, das Ende melden (§ 8a Abs 1 SMG). Die Behörde meldet dich
    an das bundesweite Substitutionsregister (§ 24b), und eine Apotheke verständigt bei Gefahr die Ärzte und die Behörde auch
    ohne deine Einwilligung (§ 8a Abs 4). An andere, die dich behandeln oder betreuen, darf man sonst nur mit deiner
    ausdrücklichen Einwilligung etwas weitergeben, oder wenn es dringend um deine Gesundheit geht und du nicht rechtzeitig
    gefragt werden kannst (Abs 2). Stützt sich ein Verdacht nur auf diese Meldung, gibt es keine Strafanzeige der
    Gesundheitsbehörde (§ 14 Abs 3). Hilfe bei Abhängigkeit bieten auch Suchtberatungsstellen an. -/
theorem frage_substitution_meldung :
    arztmeldung ⟨2026, 12, 23⟩ .beginn false true = some ⟨true, true, false⟩ ∧
    substitutionMelden ⟨2026, 12, 23⟩ true true = some true ∧
    apothekenmeldung ⟨2026, 12, 23⟩ ⟨true, false, false, .ja, true⟩ = some ⟨.ja, .ja⟩ ∧
    mitteilen ⟨2026, 12, 23⟩ ⟨.arzt, .psychotherapeut, false, .nein, false⟩ = some .nichtErlaubt ∧
    pflicht ⟨2026, 12, 23⟩ { verweigerer with nurSubstitutionsmeldung := true } = some .keine := by
  decide

/-! ## Therapie statt Gefängnis, Kosten und Tabletten -/

open SMG.Aufschub in
open SMG.Nachsicht in
open Grundlagen.Wertung in
/-- **Frage:** Ich bin in Österreich wegen einer Suchtmittelstraftat zu einem Jahr unbedingter Freiheitsstrafe verurteilt
    worden und bin abhängig. Kann ich statt ins Gefängnis eine Therapie machen?
    **Antwort:** Ja, das ist vorgesehen (§ 39 SMG): Der Vollzug ist für höchstens zwei Jahre aufzuschieben, wenn du an
    Suchtmittel gewöhnt bist, das mit der Tat zusammenhängt, du zu einer passenden, zumutbaren und nicht aussichtslosen
    Maßnahme bereit bist und die Strafe drei Jahre nicht übersteigt. Nicht bei § 28a Abs 2 (ohne die Milderung des
    Abs 3), 4 oder 5. Gelingt es, wird die Strafe bedingt nachgesehen (§ 40 SMG). Stell den Antrag beim Gericht, bevor
    du ins Gefängnis kommst. Bist du schon in Haft (etwa in Untersuchungshaft), dann stell ihn sofort, wenn das Urteil
    rechtskräftig ist, bevor du in den Strafvollzug übernommen wirst; die Entscheidung darf später kommen. Hilfe geben dir
    deine Verteidigung oder eine Suchtberatungsstelle, auch in der Haft. Brichst du die
    Therapie ab, kann der Aufschub widerrufen werden. -/
theorem frage_therapie_statt_haft :
    ergebnis ⟨2026, 12, 24⟩ nurSmg (.freiheitsstrafe 12 12) bereit .nein musterStand = some .ja ∧
    ergebnis ⟨2026, 12, 24⟩ nurSmg (.freiheitsstrafe 12 12) bereit .nein
      ⟨some ⟨2026, 12, 23⟩, some ⟨2026, 12, 22⟩, false⟩ = some .nein ∧
    nachzusehen ⟨true, .nein, .ja, .ja, .nein, true⟩ = .ja ∧
    zuWiderrufen ⟨true, false⟩ .ja = .ja := by
  decide

open SMG.Therapiekosten in
/-- **Frage:** Die Justiz in Österreich verlangt von mir wegen Suchtmitteln eine Psychotherapie (etwa beim vorläufigen
    Rücktritt, beim Strafaufschub oder als Weisung), und ich kann sie mir nicht leisten. Wer zahlt?
    **Antwort:** § 41 SMG gilt nur in diesen Fällen: bei einem vorläufigen Rücktritt oder einer Einstellung nach den §§ 35 bis
    37 SMG, beim Aufschub nach § 39 SMG, bei gelinderen Mitteln nach § 173 Abs 5 Z 9 StPO oder bei einer Weisung wegen einer
    Verurteilung, die mit deiner Gewöhnung an Suchtmittel zusammenhängt. Eine Therapie, die ein Gericht aus anderem Anlass
    verlangt, fällt nicht darunter. Dann zahlt der Bund, wenn du die Therapie in einer dafür anerkannten Einrichtung (§ 15 SMG) machst, weder eine
    Versicherung noch ein Landesgesetz dafür aufkommt und die Zahlung dein Fortkommen erschweren würde (§ 41 Abs 1
    SMG). Er zahlt höchstens, was die Versicherung der öffentlich Bediensteten zahlen würde; du kannst einen
    Pauschalbeitrag leisten müssen, soweit das deinen Unterhalt nicht gefährdet. Frag die Einrichtung vor Beginn
    nach der Kostenübernahme. -/
theorem frage_therapiekosten :
    ergebnis ⟨2026, 12, 24⟩ (.verfahren .psychotherapie) true .nein .ja = some .ja ∧
    ergebnis ⟨2026, 12, 24⟩ .sonstiger true .nein .ja = some .nein ∧
    bundAnteilCent 100000 80000 = 80000 := by
  decide

open SMG.PsychotropeStoffe in
/-- **Frage:** Ich habe einer Freundin in Österreich eine meiner verschriebenen Beruhigungstabletten gegeben, ohne etwas
    dafür zu verlangen. Ist das strafbar?
    **Antwort:** Nach § 30 SMG nicht, wenn die Tablette ein Arzneimittel mit einem psychotropen Stoff ist, die
    Grenzmenge nicht überschritten wird und du nichts davon hast (§ 30 Abs 3 Z 2). Verlangst du Geld oder einen anderen
    Vorteil, ist es strafbar. Erlaubt ist die Weitergabe damit nicht automatisch, andere Vorschriften bleiben. Bei
    Suchtgift (etwa manchen Schmerzmitteln) gilt die Ausnahme nicht. Schick deine Freundin zu einer Ärztin oder
    einem Arzt. -/
theorem frage_tablette_weitergeben :
    ergebnis ⟨2026, 12, 24⟩ { muster { handlung := .ueberlassen, menge := ⟨1, 100⟩ } with arzneimittel := true }
      = some .straflosArzneimittel ∧
    ergebnis ⟨2026, 12, 24⟩ { muster { handlung := .ueberlassen, menge := ⟨1, 100⟩ } with arzneimittel := true, vorteil := true } = some (.strafbar .s30 (.freiheitsstrafeMonate 0 12)) := by
  decide

/-! ## Rauchverbot und Jugendliche -/

open TNRSG.Rauchverbot in
/-- **Frage:** Darf mein 17-jähriger Sohn auf dem Schulhof eine E-Zigarette rauchen?
    **Antwort:** Nein, das Rauchverbot für Schulen gilt samt den dazugehörigen Freiflächen und auch für
    E-Zigaretten (§ 12 Abs 1 Z 3 und Abs 5 TNRSG). Ist der Ort gekennzeichnet, droht eine Geldstrafe
    bis 100 Euro. -/
theorem frage_ezigarette_schulhof :
    verbot { erzeugnis := .verwandtVerbrennungOderInhalation, ort := .schuleOderKindereinrichtung,
             freiflaeche := true } = .verboten .abs1Z3 ∧
    strafeRauchen { erzeugnis := .verwandtVerbrennungOderInhalation,
                    ort := .schuleOderKindereinrichtung, freiflaeche := true }
      false true false false = .geldstrafeBisCent 10000 := by
  decide

open TNRSG.Rauchverbot in
/-- **Frage:** Ich rauche im eigenen Auto, auf dem Rücksitz sitzt mein 16-jähriger Neffe. Darf ich?
    **Antwort:** Nein, im geschlossenen Verkehrsmittel gilt das Rauchverbot, wenn sich eine Person im
    Fahrzeug befindet, die das 18. Lebensjahr noch nicht vollendet hat, auch im privaten Pkw
    (§ 12 Abs 4 Satz 2 TNRSG). Ohne Minderjährigen im Auto gilt es für den privaten Pkw nicht. -/
theorem frage_auto_neffe :
    verbot { erzeugnis := .tabakzumrauchen, ort := .verkehrsmittel, minderjaehrigImFahrzeug := true }
      = .verboten .abs4 ∧
    verbot { erzeugnis := .tabakzumrauchen, ort := .verkehrsmittel } = .keinVerbotNachTNRSG := by
  decide

open TNRSG.Jugendliche in
/-- **Frage:** Eine Trafikantin verkauft Liquids für E-Zigaretten an einen 17-Jährigen. Darf sie das?
    **Antwort:** Nein, der Verkauf ist nach § 2b TNRSG verboten, die Verwaltungsstrafe beträgt bis zu
    7 500 Euro, im Wiederholungsfall bis zu 15 000 Euro (§ 14 Abs 1 Z 7), sofern nicht eine andere
    Bestimmung strenger straft. An eine 18-Jährige darf sie verkaufen. -/
theorem frage_trafikantin :
    verkaufVerboten .verwandtesErzeugnis 17 = true ∧
    strafe .verwandtesErzeugnis 17 false false = .geldstrafeBisCent 750000 ∧
    strafe .verwandtesErzeugnis 17 true false = .geldstrafeBisCent 1500000 ∧
    verkaufVerboten .verwandtesErzeugnis 18 = false := by
  decide

end AustrianLawLean.Fragen.Suchtmittel
