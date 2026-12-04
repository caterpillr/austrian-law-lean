import AustrianLawLean.SMG.Suchtgift
import AustrianLawLean.SMG.Ruecktritt
import AustrianLawLean.SMG.Gesundheit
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
