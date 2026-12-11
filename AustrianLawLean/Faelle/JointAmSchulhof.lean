import AustrianLawLean.SMG.Suchtgift
import AustrianLawLean.SMG.Ruecktritt
import AustrianLawLean.SMG.Gesundheit
import AustrianLawLean.TNRSG.Rauchverbot
import AustrianLawLean.TNRSG.Jugendliche
import AustrianLawLean.StPO.Diversion
import AustrianLawLean.JGG.Strafmuendigkeit
import AustrianLawLean.Jugendschutz

/-!
# Fall 6.9: Ein Joint, eine E-Zigarette und der Pkw des Vaters

## Sachverhalt

Jan (17) besucht in Wien eine AHS. An einem Samstag kauft er im Park von einem Bekannten ein wenig
Cannabiskraut, ausschließlich für sich selbst; die Menge liegt weit unter der Grenzmenge. Die
Polizei kontrolliert ihn, findet das Cannabis und ermittelt wegen Besitzes; mehr als Eigengebrauch
ohne Vorteil ergibt sich nicht. Gegen Jan lief noch nie ein Ermittlungsverfahren. Am Montag hat
die Direktorin den Verdacht, dass Jan Suchtgift missbraucht; die Eltern verweigern aber die
schulärztliche Untersuchung. In der Pause raucht Jan auf dem (gekennzeichneten) Schulhof eine
E-Zigarette; die Liquids hat ihm eine Trafikantin verkauft. Auf der Heimfahrt zündet sich sein Vater
im geschlossenen Familien-Pkw eine Zigarette an. Jans älterer Bruder Max (19) hat dagegen eine große
Menge Cannabis in der Wohnung, um sie weiterzuverkaufen.

Was droht Jan wegen des Cannabis, und wie geht es verfahrensrechtlich weiter? Was gilt für die
E-Zigarette in der Schule, für die Trafikantin und für den Vater? Und wie sieht es bei Max aus?

## Was der Fall zeigt

Ein Jugendlicher berührt vier Rechtsgebiete: Suchtmittelrecht (§§ 27, 35 SMG), Jugendstrafrecht
(§ 4 JGG), Tabakrecht (§§ 2b, 12, 14 TNRSG) und Jugendschutz des Landes Wien.

* **Eigengebrauch bleibt bei sechs Monaten, und die Staatsanwaltschaft muss zurücktreten:** Das Cannabis
  ist ein Fall des § 27 Abs 2 SMG (höchstens sechs Monate Freiheitsstrafe), Jan ist als 17-Jähriger
  nach dem JGG strafbar, wenn er reif ist. Weil es ausschließlich um Cannabis zum persönlichen Gebrauch
  ohne Vorteil geht und kein Vorverfahren in fünf Jahren lief, ist sogar die Stellungnahme nach § 35
  Abs 3 Z 2 SMG entbehrlich; die Staatsanwaltschaft hat vorläufig zurückzutreten (`jan_cannabis`,
  `jan_ruecktritt`). Lief vor drei Jahren schon ein Verfahren, ist die Stellungnahme einzuholen
  (`jan_mit_vorverfahren`). Die Probezeit beträgt zwölf bis 24 Monate; ein Strafantrag wegen einer
  weiteren Tat führt zur Fortsetzung, es sei denn, jenes Verfahren endet ohne Schuldspruch
  (`jan_probezeit`).
* **Anzeige oder Gesundheitsweg:** Die Kriminalpolizei teilt der Gesundheitsbehörde mit und berichtet
  der Staatsanwaltschaft (§ 13 Abs 2b SMG). Die Direktorin verständigt wegen der Weigerung der Eltern
  die Bezirksverwaltungsbehörde (§ 13 Abs 1 SMG); als Minderjähriger hat Jan sich Maßnahmen zu
  unterziehen, die Eltern haben dafür zu sorgen (§ 11 Abs 1 SMG) (`jan_meldewege`).
* **E-Zigarette auf dem Schulhof:** Das Rauchverbot nach § 12 Abs 1 Z 3 TNRSG gilt samt Freiflächen
  und nach Abs 5 auch für E-Zigaretten; bei Kennzeichnung droht Jan eine Geldstrafe bis 100 Euro
  (§ 14 Abs 5). Die Trafikantin hat gegen § 2b verstoßen (bis 7 500 Euro nach § 14 Abs 1 Z 7), das
  Wiener Jugendschutzgesetz verbietet Jan den Konsum von Nikotin an öffentlichen Orten ebenfalls
  (`jan_schulhof`, `trafikantin`).
* **Der Pkw des Vaters:** In einem geschlossenen Verkehrsmittel gilt das Rauchverbot, wenn eine Person
  unter 18 mitfährt, auch im privaten Pkw (§ 12 Abs 4 Satz 2). Die Verwaltungsstrafe nach § 14 Abs 5
  setzt aber die Kennzeichnung des Ortes nach § 13b voraus; ob und wie ein privater Pkw gekennzeichnet
  sein kann, klärt das Modell nicht. Es zeigt nur das Verbot und dass Verbot und Strafbarkeit
  auseinanderfallen können (`vater_im_auto`).
* **Max: Handel, Ermessen, Diversion:** Eine große Menge mit Weiterverkaufsvorsatz ist § 28 Abs 2 SMG
  (bis fünf Jahre). Ein Rücktritt nach § 35 Abs 2 SMG kommt nur bei Gewöhnung und nur dann in Betracht,
  wenn nicht das Schöffengericht zuständig ist; und ob § 198 StPO möglich wäre, hängt an der
  Strafdrohung von höchstens fünf Jahren (`max_haendler`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
SMG § 11 (`NOR12141020`), § 13 (`NOR40244887`), § 27 (`NOR40180743`), § 28 (`NOR40176833`), § 35
(`NOR40180744`), § 38 (`NOR40173757`); TNRSG § 2b (`NOR40279792`), § 12 (`NOR40279784`), § 14
(`NOR40279787`); StPO § 198 (`NOR40189442`); JGG § 4 (siehe `JGG.Strafmuendigkeit`); WrJSchG §§ 11, 11a
(siehe `Jugendschutz`).

## Nicht modelliert

* Die tatsächlichen Mengen und die Grenzmenge: Die Beispielwerte sind nicht die Werte der
  Suchtgift-Grenzmengenverordnung; der Fall gilt für jede kleine Menge unter der Grenzmenge.
* Ob Jan reif genug ist (§ 4 Abs 2 Z 1 JGG; angenommen: ja), Diversion nach dem JGG, die Zuständigkeit
  der Jugendgerichte, Strafbemessung, Einziehung des Cannabis (§ 34 SMG).
* Rechtsfolgen für den Vater im Auto (Kennzeichnung eines privaten Pkw nach § 13b), Haftung der
  Schule, Kinder- und Jugendhilfe, Führerschein-Folgen (§ 24 FSG), Verhältnis zu Landesrecht über
  Rauschmittel außerhalb des SMG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.JointAmSchulhof

open SMG TNRSG Grundlagen

/-- Jans Cannabis: 3 g, Reinsubstanz weit unter der Grenzmenge (Beispielwerte). -/
def janTat : Suchtgift.Tat :=
  { handlung := .besitzen, menge := Suchtgift.kleineMenge, persoenlicherGebrauch := true }

/-- Teil 1: Jans Besitz ist § 27 Abs 2 (bis sechs Monate), ein Fall des § 35 Abs 1; als 17-Jähriger
    ist er nach dem JGG strafbar, wenn er reif ist (angenommen), die Strafdrohung bleibt unter der
    Grenze des § 198 Abs 2 Z 1 StPO. -/
theorem jan_cannabis :
    Suchtgift.ergebnis janTat = .strafbar .s27 (.freiheitsstrafeMonate 0 6) ∧
    Ruecktritt.deliktVon janTat = some .s27Abs1Oder2 ∧
    JGG.Strafmuendigkeit.altersgruppe 17 = .jugendlich ∧
    ({ alter := 17, delikt := .vergehen, reif := true, schweresVerschulden := false,
       spezialpraeventionGeboten := false } : JGG.Strafmuendigkeit.Tat).strafbarNachJGG = true ∧
    StPO.Diversion.hoechstmassUeber (.freiheitsstrafeMonate 0 6) 60 = false := by
  decide

/-- Jans Lage für § 35 SMG: nur Cannabis, persönlicher Gebrauch, kein Vorverfahren. -/
def janFall : Ruecktritt.Fall :=
  { delikt := .s27Abs1Oder2, persoenlichOhneVorteil := true, nurCannabisPilzePsychotrop := true }

/-- Teil 2: Die Stellungnahme ist entbehrlich, der vorläufige Rücktritt ist geboten. -/
theorem jan_ruecktritt :
    Ruecktritt.ergebnis janFall = .ruecktrittGeboten ∧
    Ruecktritt.zustaendig false = .staatsanwaltschaft ∧
    Ruecktritt.bedingung false true = .keine := by
  decide

/-- Variante: Ein Ermittlungsverfahren vor drei Jahren. Ohne Stellungnahme bleibt der Rücktritt offen;
    mit ihr ist er (weiterhin) geboten. -/
theorem jan_mit_vorverfahren :
    Ruecktritt.ergebnis { janFall with vorverfahren5Jahre := true } = .stellungnahmeFehlt ∧
    Ruecktritt.ergebnis { janFall with vorverfahren5Jahre := true, stellungnahmeEingeholt := true }
      = .ruecktrittGeboten := by
  decide

/-- Probezeit und Fortsetzung: 12 bis 24 Monate; ein neuer Strafantrag setzt fort, außer jenes
    Verfahren endet ohne Schuldspruch; sonst nach Ablauf endgültiger Rücktritt. -/
theorem jan_probezeit :
    Ruecktritt.probezeitOk 18 = true ∧ Ruecktritt.probezeitOk 36 = false ∧
    Ruecktritt.fortsetzung { strafantragWeitereTat := true } = .fortsetzen ∧
    Ruecktritt.fortsetzung { strafantragWeitereTat := true, weitereTatOhneSchuldspruch := true }
      = .neuerlicherRuecktritt ∧
    Ruecktritt.fortsetzung { probezeitAbgelaufen := true } = .endgueltigerRuecktritt := by
  decide

/-- Teil 3: Die Kriminalpolizei teilt mit und berichtet; die Direktorin verständigt die
    Gesundheitsbehörde, weil die Eltern die Untersuchung verweigern. Jan als Minderjähriger: Pflicht
    für ihn und die Eltern. **Annahme:** Der Verdacht der Direktorin beruht „auf Grund bestimmter Tatsachen“ (§ 13 Abs 1 SMG, eine
    Wertung); das Modell nimmt sie als `ja` an (`missbrauchVerdacht := .ja`). Ohne diese Annahme (Voreinstellung `offen`) wäre das
    Ergebnis `verdachtOffen`, nicht die Mitteilung. -/
theorem jan_meldewege :
    Gesundheit.vorgehen { quelle := .kriminalpolizei, eigengebrauchOhneVorteil := true }
      = .mitteilungUndAbtretungsbericht ∧
    Gesundheit.vorgehen { quelle := .schule, eigengebrauchOhneVorteil := true,
                          missbrauchVerdacht := .ja, verweigert := true }
      = .mitteilungAnGesundheitsbehoerde ∧
    Gesundheit.verpflichtet { bedarf := true, notwendigZweckmaessig := true, moeglichZumutbar := true,
                              offenbarAussichtslos := false, minderjaehrig := true }
      = .personUndEltern := by
  decide

/-- Jans E-Zigarette auf dem Schulhof. -/
def janSchulhof : Rauchverbot.Situation :=
  { erzeugnis := .verwandtVerbrennungOderInhalation, ort := .schuleOderKindereinrichtung,
    freiflaeche := true }

/-- Teil 4: Rauchverbot (auch auf der Freifläche, auch E-Zigarette), Strafe bis 100 Euro bei
    Kennzeichnung; in Wien ist ihm das Konsumieren von Nikotin auf der Straße ebenfalls verboten. -/
theorem jan_schulhof :
    Rauchverbot.verbot janSchulhof = .verboten .abs1Z3 ∧
    Rauchverbot.strafeRauchen janSchulhof false true false false = .geldstrafeBisCent 10000 ∧
    Rauchverbot.strafeRauchen janSchulhof false false false false = .nichtStrafbarNachAbs5 ∧
    Jugendschutz.darf .wien 17 .nikotin .konsumieren Ort.strasse = some false := by
  decide

/-- Die Trafikantin: Verkauf an einen 17-Jährigen ist nach § 2b verboten (bis 7 500 Euro), an eine
    18-Jährige nicht; Wien verbietet zugleich die Abgabe an öffentlichen Orten. -/
theorem trafikantin :
    Jugendliche.verkaufVerboten .verwandtesErzeugnis 17 = true ∧
    Jugendliche.strafe .verwandtesErzeugnis 17 false false = .geldstrafeBisCent 750000 ∧
    Jugendliche.verkaufVerboten .verwandtesErzeugnis 18 = false ∧
    Jugendschutz.darfAbgeben .wien 17 .nikotin Ort.strasse = some false := by
  decide

/-- Teil 5: Der Vater im geschlossenen Pkw, Jan (17) fährt mit: Verbot nach § 12 Abs 4 Satz 2. Eine
    Strafe nach § 14 Abs 5 setzt die Kennzeichnung des Ortes voraus (im Modell als Parameter). -/
theorem vater_im_auto :
    Rauchverbot.verbot { erzeugnis := .tabakzumrauchen, ort := .verkehrsmittel,
                         minderjaehrigImFahrzeug := true } = .verboten .abs4 ∧
    Rauchverbot.verbot { erzeugnis := .tabakzumrauchen, ort := .verkehrsmittel }
      = .keinVerbotNachTNRSG ∧
    Rauchverbot.strafeRauchen { erzeugnis := .tabakzumrauchen, ort := .verkehrsmittel,
                                minderjaehrigImFahrzeug := true } false false false false
      = .nichtStrafbarNachAbs5 := by
  decide

/-- Max' Tat: große Menge, Besitz mit Vorsatz des Inverkehrsetzens. -/
def maxTat : Suchtgift.Tat :=
  { handlung := .besitzen, menge := Suchtgift.grosseMenge, vorsatzInverkehrsetzen := true,
    alterTaeter := 19 }

/-- Teil 6: § 28 Abs 2 SMG (bis fünf Jahre); ohne Gewöhnung kein Rücktritt nach § 35, mit Gewöhnung
    im Ermessen, aber nur wenn nicht das Schöffengericht zuständig ist; die Strafdrohung von höchstens
    fünf Jahren steht § 198 Abs 2 Z 1 StPO nicht entgegen. Auch Max ist als 19-Jähriger nach dem JGG
    ein „junger Erwachsener“. -/
theorem max_haendler :
    Suchtgift.ergebnis maxTat = .strafbar .s28 (.freiheitsstrafeMonate 0 60) ∧
    Ruecktritt.deliktVon maxTat = some .s28Oder28a ∧
    Ruecktritt.ergebnis { delikt := .s28Oder28a, stellungnahmeEingeholt := true } = .keinRuecktritt ∧
    Ruecktritt.ergebnis { delikt := .s28Oder28a, gewoehnt := true, stellungnahmeEingeholt := true }
      = .ruecktrittImErmessen ∧
    Ruecktritt.ergebnis { delikt := .s28Oder28a, gewoehnt := true, schoeffenGeschworenen := true,
                          stellungnahmeEingeholt := true } = .keinRuecktritt ∧
    StPO.Diversion.ergebnis { drohung := .freiheitsstrafeMonate 0 60 } = .diversionGeboten ∧
    JGG.Strafmuendigkeit.altersgruppe 19 = .jungerErwachsener := by
  decide

end AustrianLawLean.Faelle.JointAmSchulhof
