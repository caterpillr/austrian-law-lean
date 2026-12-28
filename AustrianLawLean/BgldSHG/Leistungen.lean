import AustrianLawLean.BgldSHG.Anspruch
import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenland: Unterbringung, Suchtkranke, Förderung pflegender Personen, Frauen- und Sozialhäuser, 24-Stunden-Betreuung (§§ 15 bis 17, 19, 33 Bgld. SHG 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung zum 25. Dezember 2026, CC BY 4.0. Burgenländisches Sozialhilfegesetz 2024 (Gesetzesnummer `20001460`).
Dokumentnummern: § 15 (`LBG40028980`), § 16 (`LBG40026458`), § 17 (`LBG40026459`), § 19 (`LBG40026461`), § 33 (`LBG40026475`).

Zitate (wörtlich, Auszüge):
* **§ 15 Abs 3** (`LBG40028980`): „Die tatsächliche Notwendigkeit der Unterbringung wird bei Hilfesuchenden, die zumindest Pflegegeld
  der Stufe 4 beziehen, angenommen.“
* **§ 16 Abs 2** (`LBG40026458`): „ist ein ärztliches Gutachten einzuholen.“
* **§ 17 Abs 1** (`LBG40026459`): „ab der Pflegegeldstufe 3 durch eine von diesen namhaft gemachte Betreuungskraft gefördert werden.“
* **§ 17 Abs 4 Z 2** (`LBG40026459`): „die pflegebedürftige Person hat in den letzten zwei Jahren vor der Antragstellung ununterbrochen
  ihren Hauptwohnsitz im Burgenland“
* **§ 17 Abs 4 Z 5 lit a** (`LBG40026459`): „in der Pflegegeldstufe 3 einen Beitrag in der Höhe von 90%, in der Pflegegeldstufe 4 oder 5
  in der Höhe von 80% und in der Pflegegeldstufe 6 oder 7 in der Höhe von 60% des Pflegegeldes leistet“
* **§ 17 Abs 5** (`LBG40026459`): „in der Pflegegeldstufe 3: für 20 Wochenstunden Betreuung“
* **§ 17 Abs 6** (`LBG40026459`): „§ 6 findet auf die Förderung keine Anwendung.“
* **§ 19 Abs 2** (`LBG40026461`): „bei diesen jedoch nur bei Fehlen einer anderen geeigneten Unterbringungsform.“
* **§ 33** (`LBG40026475`): „im Verhältnis 40 (Land) und 60 (Bund) finanziert.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit 1. Oktober 2024 (§ 51 Abs 1). `unterbringungZulaessig` und `foerderungsvoraussetzungen` antworten für einen Tag davor mit
`none`; die übrigen Funktionen kennen kein Datum. § 15 Abs 1 wurde durch LGBl. Nr. 108/2025 mit 30. Dezember 2025 nur sprachlich ergänzt
(die Wortfolge ‚gesichert werden,‘ fehlte in der Vorfassung `LBG40026457`); am Ergebnis ändert das nichts.

## Befunde

* **Der Anteil am Pflegegeld steigt nie mit der Stufe (`selbstbehalt_antiton`):** 90, 80, 80, 60, 60 Prozent.
* **Eine diplomierte Fachkraft wird nie häufiger geprüft (`fachkraft_nie_haeufiger`).**
* **Die Förderung kennt kein § 6 (§ 17 Abs 6):** `foerderungsvoraussetzungen` hängt nicht vom Status aus § 6 ab; § 17 Abs 4 Z 1 hat eine
  eigene Staatsangehörigkeitsregel.

## Lesarten

* § 17 Abs 4 Z 2: Die zwei Jahre rechnen rückwärts vom Antragstag; eine Unterbrechung zählt höchstens sechs Monate und nur, wenn sie der
  Pflege in einem anderen Bundesland diente.
* § 17 Abs 4 Z 4 lit c: ‚bezieht keine Pensionsleistungen … weil er die Voraussetzungen hierfür nicht erfüllt‘. Wer eine Pension
  bezieht, erfüllt die Bedingung nicht. Wer keine bezieht, obwohl ein Anspruch besteht, ist offen: Man kann den Nebensatz als bloße
  Begründung lesen (dann erfüllt) oder als Bedingung (dann nicht erfüllt).
* § 17 Abs 7 Z 2 und 3: Der Text ordnet für Heim und 24-Stunden-Betreuung das Ende der Förderung an. Bei einem neuen Antrag in
  dieser Lage gibt `foerderungsvoraussetzungen` beim Heim `offen`, bei 24-Stunden-Betreuung nach Abs 8 Satz 1 höchstens `offen`
  (ohne berücksichtigungswürdigen Einzelfall `nein`).
* § 16 Abs 2 verlangt das Gutachten für die ‚Unterbringung‘; das Modell verlangt es auch beim Kuraufenthalt (ohne Gutachten `offen`).
* § 17 Abs 5: Die Förderung für 20 bzw. 30 Wochenstunden wird anteilig aus den Lohnkosten bei 40 Stunden gerechnet; der Cent wird
  abgerundet.
* § 15 Abs 2: Auf die Ausschöpfung der mobilen und teilstationären Dienste und auf die tatsächliche Notwendigkeit ist nur ‚Bedacht zu
  nehmen‘; fehlt eines davon, ist das Ergebnis `offen`, nicht `nein`.
* § 17 Abs 4 Z 6: Bei abweichendem Bedarf und bei Stufe 3 mit diplomierter Kraft gibt `pruefTakt` keinen Takt an.
* § 19 Abs 2: Ob ‚bei diesen‘ nur die Familien meint, ist offen.
* § 17 Abs 7 Z 4: ‚mehr als ein durchgehender einmonatiger Spitalsaufenthalt‘ heißt länger als ein Monat. Gegenlesart: mehr als ein
  solcher Aufenthalt, also mindestens zwei; `spitalUeberEinMonat` folgt ihr nicht.

## Rechtsprechung

Abgefragt (28. 12. 2026, RIS): VwGH zur Norm ‚SHG Bgld 2024‘ (0 Treffer); Suchworte zur Unterbringung im Pflegeheim (5 Treffer, alle zum
Vorgängergesetz, nicht gelesen und nicht übertragen).

## Nicht modelliert

* § 17 Abs 2 (der Kreis der Betreuungskräfte umfasst mit Z 9 jede sonstige Person), Abs 4 Z 7 lit a (Meldung), Abs 9 (Richtlinien),
  Abs 10 (Abdeckung der Aufwendungen der GmbH), Abs 12 (Ausbildungskosten nach Ermessen).
* § 18 (Pflege und soziale Dienste, Vorsorgepflicht) und § 19 Abs 3 und 4 (keine Bewilligung, Verordnung).
-/

-- Modultabelle: §§ 15 bis 17, 19, 33 Bgld. SHG 2024 (Unterbringung, Suchtkranke, Förderung pflegender Personen, Frauen- und Sozialhäuser) | `selbstbehalt_antiton`, `fachkraft_nie_haeufiger`

namespace AustrianLawLean.BgldSHG.Leistungen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.BgldSHG.Ansprueche (gilt)

/-! ## § 15: Unterbringung in Einrichtungen -/

/-- § 15 Abs 3: Die tatsächliche Notwendigkeit wird ab Pflegegeldstufe 4 angenommen. `stufe = none`: kein österreichischer Bescheid
    (Verfahren offen oder Pflegegeld eines anderen Staates); dann braucht es ein Gutachten.
    @key 20001460/p15/abs3 -/
def notwendigkeitAngenommen (stufe : Option Nat) : Bool :=
  match stufe with
  | some s => decide (4 ≤ s)
  | none => false

/-- § 15 Abs 3 Satz 2: Ist zur Beurteilung der **Notwendigkeit der Unterbringung** ein Gutachten einzuholen? Immer, wenn sie nicht
    schon angenommen wird. Gutachten zu den Pflegeerfordernissen verlangt daneben § 18 Abs 1.
    @key 20001460/p15/abs3 -/
def gutachtenFuerNotwendigkeit (stufe : Option Nat) : Bool := !notwendigkeitAngenommen stufe

/-- § 15 Abs 2 Langzeitpflege: Auf die Ausschöpfung mobiler und teilstationärer Dienste und auf die tatsächliche Notwendigkeit ist
    Bedacht zu nehmen: Ihr Vorliegen spricht dafür, ihr Fehlen schließt nicht zwingend aus (`offen`). -/
def bedacht : Wertung → Wertung
  | .ja => .ja
  | _ => .offen

/-- § 15 Abs 1 und 2: Die stationäre Unterbringung verlangt Zustimmung, eine geeignete Einrichtung und Unfähigkeit zu selbstständigem
    Leben oder besonderen Pflegebedarf. Vor einer Unterbringung in der Langzeitpflege kommt der Bedacht auf die Notwendigkeit und auf die
    Ausschöpfung der Dienste dazu (`bedacht`). `none` vor dem 1. Oktober 2024.
    @key 20001460/p15/abs1
    @key 20001460/p15/abs2 -/
def unterbringungZulaessig (stichtag : Datum) (zustimmung einrichtungGeeignet : Bool) (unselbststaendigOderPflege : Wertung)
    (langzeitpflege : Bool) (notwendig diensteAusgeschoepft : Wertung) : Option Wertung :=
  if gilt stichtag then
    some (Wertung.und (Wertung.und (Wertung.ofBool (zustimmung && einrichtungGeeignet)) unselbststaendigOderPflege)
      (if langzeitpflege then Wertung.und (bedacht notwendig) (bedacht diensteAusgeschoepft) else .ja))
  else none

/-- § 15 Abs 4: Nach welcher Pflegegeldstufe werden die Kosten getragen? Nach der festgestellten Stufe. Ist sofortige Hilfe nötig und
    noch kein Bescheid wirksam oder ein Erhöhungsverfahren offen, *können* sie vorläufig auf Basis der Stufe 4 getragen werden (mindestens
    die festgestellte Stufe). Sonst `none` (der Text ordnet nichts an).
    @key 20001460/p15/abs4 -/
def kostenStufeMoeglich (bescheidStufe : Option Nat) (erhoehungsverfahrenOffen sofortNoetig : Bool) : Option Nat :=
  match bescheidStufe with
  | some s => some (if erhoehungsverfahrenOffen && sofortNoetig then max s 4 else s)
  | none => if sofortNoetig then some 4 else none

/-! ## § 16: Sucht- und Alkoholkranke -/

/-- § 16: Kosten eines Kuraufenthalts oder der Entwöhnung sind ganz oder zum Teil zu übernehmen, wenn er erforderlich ist; dafür ist ein
    ärztliches Gutachten einzuholen (ohne Gutachten steht die Erforderlichkeit noch nicht fest). Abs 2 nennt die ‚Unterbringung‘;
    dass das Gutachten auch beim Kuraufenthalt gilt, ist eine **Lesart**.
    @key 20001460/p16/abs1
    @key 20001460/p16/abs2 -/
def suchtKostenUebernahme (gutachtenEingeholt : Bool) (erforderlich : Wertung) : Wertung :=
  if gutachtenEingeholt then erforderlich else Wertung.und erforderlich .offen

/-! ## § 17: Förderung der Betreuung durch eine namhaft gemachte Person -/

/-- § 17 Abs 4: Die Tatsachen zu den Fördervoraussetzungen. -/
structure Antrag17 where
  stufe : Nat
  /-- Z 1: österreichisch oder gleichzustellen. -/
  pflegebedarfStaatsbuergerOderGleichgestellt : Bool
  /-- Z 2: Tag, seit dem der Hauptwohnsitz im Burgenland besteht. -/
  hauptwohnsitzSeit : Datum
  /-- Z 2: Unterbrechung in Monaten, um Pflege in einem anderen Bundesland in Anspruch zu nehmen. -/
  unterbrechungMonate : Nat
  /-- Z 2: über die vollen Monate hinausgehende Tage der Unterbrechung. -/
  unterbrechungTage : Nat
  antragstag : Datum
  /-- Z 3: Vertrag mit der Pflegeservice Burgenland GmbH. -/
  vertragPflegeservice : Bool
  /-- Z 4 lit a, b, c (ohne Pension), e, f, g, h: Betreuungskraft. -/
  berufszugang : Bool
  deutschA2 : Bool
  vollGeschaeftsfaehig : Bool
  beziehtPension : Bool
  /-- Z 4 lit c: Die Voraussetzungen für eine solche Pension sind erfüllt (auch wenn sie nicht bezogen wird). -/
  pensionsanspruchBesteht : Bool
  eignung : Wertung := .offen
  dienstverhaeltnisVerpflichtung : Bool
  betreuungUndUeberpruefungVerpflichtung : Bool
  /-- Z 5: die pflegebedürftige Person trägt den Selbstbehalt. -/
  traegtSelbstbehalt : Bool
  /-- Z 6: sie zieht Fachpersonal zur Qualitätsprüfung heran. -/
  qualitaetspruefung : Bool
  /-- Z 7: sie kommt den Mitteilungspflichten nach. -/
  mitteilungen : Bool
  /-- Abs 3: Die namhaft gemachte Person ist Erwachsenenvertreterin der pflegebedürftigen Person. -/
  istErwachsenenvertreter : Bool
  /-- Abs 3: berücksichtigungswürdiger Einzelfall. -/
  beruecksichtigungswuerdig : Wertung := .offen
  /-- Abs 3: keine andere Betreuungskraft kann namhaft gemacht werden. -/
  keineAndereKraft : Bool
  /-- Abs 8 Satz 2: Die namhaft gemachte Kraft besorgt selbst die 24-Stunden-Betreuung und dafür wird schon aus Landesmitteln gefördert. -/
  kraftBesorgt24MitLandesfoerderung : Bool
  /-- Abs 7 Z 3: Für die pflegebedürftige Person ist eine 24-Stunden-Betreuung erforderlich (wer auch immer sie besorgt). -/
  vierundzwanzigStunden : Bool
  /-- Abs 8 Satz 1: berücksichtigungswürdiger Einzelfall bei 24-Stunden-Betreuung. -/
  einzelfall24 : Wertung := .offen
  /-- Abs 7 Z 2: Die pflegebedürftige Person ist in einem Altenwohn- und Pflegeheim untergebracht. -/
  imPflegeheim : Bool

/-- § 17 Abs 4 Z 2: Zwei Jahre ununterbrochener Hauptwohnsitz vor der Antragstellung; die Unterbrechung für Pflege in einem anderen
    Land schadet bis insgesamt sechs Monate nicht (`monate` volle Monate und `tage` darüber).
    @key 20001460/p17/abs4/z2 -/
def wohnsitzZweiJahre (seit antrag : Datum) (monate tage : Nat) : Bool :=
  Datum.le (Datum.plusJahre seit 2) antrag && (decide (monate < 6) || (monate == 6 && tage == 0))

/-- § 17 Abs 1, 3, 4 und 8: Liegen die Voraussetzungen der Förderung vor? Sie wird nach Maßgabe des Landesbudgets gewährt (‚kann‘):
    `ja` heißt, die Voraussetzungen sind erfüllt, nicht, dass ein Anspruch besteht. Bei Heimunterbringung ist das Ergebnis höchstens
    `offen` (Abs 7 Z 2 regelt nur das Ende), bei 24-Stunden-Betreuung höchstens `offen` und ohne Einzelfall `nein` (Abs 8 Satz 1). Pension
    bezogen: `nein`; Anspruch ohne Bezug: höchstens `offen`. `none` auch bei unmöglichen Eingaben (Stufe über 7, die Kraft besorgt
    eine 24-Stunden-Betreuung, die nicht erforderlich ist). Besorgt die namhaft gemachte Kraft selbst die schon geförderte
    24-Stunden-Betreuung, ist das Fehlen einer anderen Kraft nur notwendig (Abs 8 Satz 2, ‚nur …, sofern‘): ohne es `nein`, sonst `offen`. § 6 gilt nicht (Abs 6). `none` auch vor dem 1. Oktober 2024.
    @key 20001460/p17/abs1
    @key 20001460/p17/abs3
    @key 20001460/p17/abs4
    @key 20001460/p17/abs6
    @nicht-modelliert 20001460/p17/abs2: Kreis der Betreuungskräfte; mit Z 9 jede sonstige Person -/
def foerderungsvoraussetzungen (a : Antrag17) : Option Wertung :=
  if !gilt a.antragstag || decide (7 < a.stufe) || (a.kraftBesorgt24MitLandesfoerderung && !a.vierundzwanzigStunden) then none
  else
    let fest := decide (3 ≤ a.stufe) && a.pflegebedarfStaatsbuergerOderGleichgestellt &&
      wohnsitzZweiJahre a.hauptwohnsitzSeit a.antragstag a.unterbrechungMonate a.unterbrechungTage && a.vertragPflegeservice && a.berufszugang &&
      a.deutschA2 && a.vollGeschaeftsfaehig && !a.beziehtPension && a.dienstverhaeltnisVerpflichtung &&
      a.betreuungUndUeberpruefungVerpflichtung && a.traegtSelbstbehalt && a.qualitaetspruefung && a.mitteilungen
    let betreuung24 := if a.kraftBesorgt24MitLandesfoerderung then Wertung.ofBool a.keineAndereKraft else .ja
    let vertreter := if a.istErwachsenenvertreter then
        Wertung.oder a.beruecksichtigungswuerdig (Wertung.ofBool a.keineAndereKraft) else .ja
    let pension := if a.pensionsanspruchBesteht then Wertung.offen else .ja
    let daheim := if a.imPflegeheim then Wertung.offen else .ja
    let rundUmDieUhr := if a.vierundzwanzigStunden then Wertung.und a.einzelfall24 .offen else .ja
    some (Wertung.und (Wertung.ofBool fest) (Wertung.und a.eignung (Wertung.und vertreter (Wertung.und betreuung24
      (Wertung.und pension (Wertung.und daheim rundUmDieUhr))))))

/-- § 17 Abs 4 Z 4 lit d: Die Grundausbildung oder die Heimhelferausbildung ist binnen eines Jahres ab Dienstantritt zu machen (die Frist
    kann erstreckt werden); wer schon Heimhelferin oder höher ausgebildet ist, braucht keine. `none`: keine Pflicht.
    @key 20001460/p17/abs4/z4/litd -/
def ausbildungsFristende (dienstantritt : Datum) (schonAusgebildet : Bool) : Option Ende :=
  if schonAusgebildet then none else some (endeAvgOderArt5 (Datum.plusJahre dienstantritt 1))

/-- § 17 Abs 4 Z 4 lit d: Ist die Ausbildung rechtzeitig abgeschlossen? Innerhalb des Jahres ja; danach nur, wenn die Frist aus
    besonders berücksichtigungswürdigen Gründen bis dahin erstreckt wurde (`erstreckt`). Dass ein freies Fristende rückt, ist eine
    **Lesart**: Die Förderung ist privatrechtlich (§ 14 Abs 3), für sie gilt das AVG nicht schon nach § 37. Dienstantritt vor dem
    Jahr 2000: `offen` (Tageszählung).
    @key 20001460/p17/abs4/z4/litd -/
def ausbildungRechtzeitig (dienstantritt abschluss : Datum) (erstreckt : Wertung) : Wertung :=
  if dienstantritt.jahr < 2000 then .offen
  else Wertung.oder ((endeAvgOderArt5 (Datum.plusJahre dienstantritt 1)).rechtzeitig abschluss.toTag) erstreckt

/-- § 17 Abs 4 Z 5 lit a: Der Beitrag aus dem Pflegegeld in Prozent; `none` unter Stufe 3 oder über 7.
    @key 20001460/p17/abs4/z5 -/
def selbstbehaltProzent : Nat → Option Nat
  | 3 => some 90
  | 4 | 5 => some 80
  | 6 | 7 => some 60
  | _ => none

/-- § 17 Abs 4 Z 5 lit b: Der Beitrag aus dem Einkommen ist der Teil über dem Höchstsatz nach § 10 Abs 1 (beide in Cent, Eingaben).
    @key 20001460/p17/abs4/z5 -/
def einkommensBeitragCent (einkommenCent hoechstsatzCent : Nat) : Nat := einkommenCent - hoechstsatzCent

/-- § 17 Abs 5: Geförderte Wochenstunden; `none` unter Stufe 3 oder über 7.
    @key 20001460/p17/abs5 -/
def wochenstunden : Nat → Option Nat
  | 3 => some 20
  | 4 => some 30
  | 5 | 6 | 7 => some 40
  | _ => none

/-- § 17 Abs 5: Förderung in Höhe der Lohnkosten für die Stunden, anteilig aus den Lohnkosten bei 40 Wochenstunden (**Lesart**).
    @key 20001460/p17/abs5 -/
def foerderungCent (stufe lohnkosten40Cent : Nat) : Option Nat :=
  (wochenstunden stufe).map (fun h => lohnkosten40Cent * h / 40)

/-- § 17 Abs 4 Z 6: Wie oft die Betreuungsqualität zu prüfen ist. -/
inductive Takt where
  | monatlich
  | zweimalMonatlich
  | woechentlich
  deriving DecidableEq, Repr

/-- § 17 Abs 4 Z 6: Stufe 3 einmal monatlich, 4 und 5 zweimal monatlich, 6 und 7 wöchentlich; hat die Betreuungskraft die
    Berufsberechtigung der Gesundheits- und Krankenpflege, in den Stufen 4 bis 7 einmal monatlich. Für Stufe 3 mit solcher Kraft
    ist offen, ob es beim monatlichen Takt bleibt (`none`). Bei abweichendem Bedarf ordnet der
    Text keinen Takt an (`none`), ebenso außerhalb 3 bis 7.
    @key 20001460/p17/abs4/z6 -/
def pruefTakt (stufe : Nat) (diplomierteKraft abweichenderBedarf : Bool) : Option Takt :=
  if abweichenderBedarf then none else
  match stufe with
  | 3 => if diplomierteKraft then none else some .monatlich
  | 4 | 5 => some (if diplomierteKraft then .monatlich else .zweimalMonatlich)
  | 6 | 7 => some (if diplomierteKraft then .monatlich else .woechentlich)
  | _ => none

/-- Prüfungen je Monat (wöchentlich zählt als vier), nur zum Vergleich der Takte. -/
def Takt.jeMonat : Takt → Nat
  | .monatlich => 1
  | .zweimalMonatlich => 2
  | .woechentlich => 4

/-- § 17 Abs 7: Die Ereignisse, bei denen die Förderung mit dem Dienstverhältnis endet. -/
inductive Endereignis where
  | tod
  | pflegeheim
  | vierundzwanzigStunden
  | spitalUeberEinMonat
  | wunschDerPerson
  | schuldhafteVerletzung
  | missbrauch
  deriving DecidableEq, Repr

/-- § 17 Abs 7 und 8: Endet die Förderung mit Beendigung des Dienstverhältnisses? Ja bei jedem Ereignis. Bei der 24-Stunden-
    Betreuung *kann* im berücksichtigungswürdigen Einzelfall trotzdem gefördert werden (`offen`). Besorgt die namhaft gemachte Kraft die
    24-Stunden-Betreuung selbst **und** wird dafür schon aus Landesmitteln gefördert, gilt das nur, wenn keine andere Kraft namhaft gemacht
    werden kann.
    @key 20001460/p17/abs7
    @key 20001460/p17/abs8
    @nicht-modelliert 20001460/p17/abs9: Richtlinien
    @nicht-modelliert 20001460/p17/abs10: Abdeckung der Aufwendungen der GmbH
    @nicht-modelliert 20001460/p17/abs12: Ausbildungskosten nach Ermessen („kann“) -/
def foerderungEndet (e : Endereignis) (einzelfall : Wertung) (kraftBesorgtSelbst24 dafuerLandesfoerderung keineAndereKraft : Bool) : Wertung :=
  match e with
  | .vierundzwanzigStunden =>
      Wertung.oder (Wertung.nicht (Wertung.und einzelfall (Wertung.ofBool (!(kraftBesorgtSelbst24 && dafuerLandesfoerderung) || keineAndereKraft)))) .offen
  | _ => .ja

/-- § 17 Abs 7 Z 4: Spitalsaufenthalt länger als ein Monat (Aufnahme bis Entlassung). -/
def spitalUeberEinMonat (aufnahme entlassung : Datum) : Bool := Datum.lt (Datum.plusMonate aufnahme 1) entlassung

/-- § 17 Abs 11: Bezieht die Betreuungskraft Pensionsleistungen und liegt das gemeinsame Nettoeinkommen unter dem Monatsgehalt nach
    Abs 5, *kann* die Differenz gefördert werden (ab Stufe 3). `uebrige` sind die verwiesenen Voraussetzungen (Abs 4 Z 1, 2, 4 lit a, e,
    g und h, Z 6 und 7 lit b, Abs 6 bis 9). `none`: keine solche Förderung (auch für eine unmögliche Stufe über 7).
    @key 20001460/p17/abs11 -/
def differenzFoerderungCent (stufe : Nat) (beziehtPension : Bool) (nettoGemeinsamCent gehaltAbs5Cent : Nat) (uebrige : Wertung) :
    Option (Nat × Wertung) :=
  if decide (3 ≤ stufe) && decide (stufe ≤ 7) && beziehtPension && decide (nettoGemeinsamCent < gehaltAbs5Cent) then
    some (gehaltAbs5Cent - nettoGemeinsamCent, uebrige)
  else none

/-! ## § 19: Frauen- und Sozialhäuser -/

/-- § 19 Abs 1: Frauenhäuser: Frauen, die durch physische, psychische oder sexuelle Gewalt in Not geraten sind, und deren Kinder.
    @key 20001460/p19/abs1
    @nicht-modelliert 20001460/p19/abs3: keine Bewilligung nötig
    @nicht-modelliert 20001460/p19/abs4: Verordnungsermächtigung -/
def frauenhausZweck (frauOderKindDavon gewaltNot : Bool) : Bool := frauOderKindDavon && gewaltNot

/-- § 19 Abs 2: Sozialhäuser für in Not geratene Personen und Familien, ‚bei diesen jedoch nur bei Fehlen einer anderen geeigneten
    Unterbringungsform‘. Ob ‚diesen‘ nur die Familien meint, ist offen: Bei Familien gilt die Schranke, bei Einzelpersonen schließt ihr
    Fehlen nichts aus (`offen`, wenn es eine andere Form gibt).
    @key 20001460/p19/abs2 -/
def sozialhausZweck (inNot familie : Bool) (andereUnterbringungFehlt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool inNot)
    (if familie then andereUnterbringungFehlt else Wertung.oder andereUnterbringungFehlt .offen)

/-! ## § 33: 24-Stunden-Betreuung -/

/-- § 33: Die Förderkosten werden 40 (Land) zu 60 (Bund) finanziert; der Cent-Rest fällt an den Bund (**Lesart**).
    @key 20001460/p33/t1 -/
def aufteilung24Cent (kostenCent : Nat) : Nat × Nat := (kostenCent * 40 / 100, kostenCent - kostenCent * 40 / 100)

/-! ## Beispiele -/

/-- Muster: erfüllte Voraussetzungen, Stufe 3, Antrag am 1. März 2026. -/
def musterAntrag : Antrag17 :=
  { stufe := 3, pflegebedarfStaatsbuergerOderGleichgestellt := true, hauptwohnsitzSeit := ⟨2024, 3, 1⟩, unterbrechungMonate := 0, unterbrechungTage := 0,
    antragstag := ⟨2026, 3, 1⟩, vertragPflegeservice := true, berufszugang := true, deutschA2 := true,
    vollGeschaeftsfaehig := true, beziehtPension := false, pensionsanspruchBesteht := false,
    vierundzwanzigStunden := false, imPflegeheim := false, eignung := .ja, dienstverhaeltnisVerpflichtung := true,
    betreuungUndUeberpruefungVerpflichtung := true, traegtSelbstbehalt := true, qualitaetspruefung := true, mitteilungen := true,
    istErwachsenenvertreter := false, keineAndereKraft := false, kraftBesorgt24MitLandesfoerderung := false }

example : foerderungsvoraussetzungen musterAntrag = some .ja ∧
    foerderungsvoraussetzungen { musterAntrag with stufe := 2 } = some .nein ∧
    foerderungsvoraussetzungen { musterAntrag with hauptwohnsitzSeit := ⟨2024, 3, 2⟩ } = some .nein ∧
    foerderungsvoraussetzungen { musterAntrag with unterbrechungMonate := 6 } = some .ja ∧
    foerderungsvoraussetzungen { musterAntrag with unterbrechungMonate := 6, unterbrechungTage := 1 } = some .nein ∧
    foerderungsvoraussetzungen { musterAntrag with traegtSelbstbehalt := false } = some .nein ∧
    foerderungsvoraussetzungen { musterAntrag with beziehtPension := true } = some .nein ∧
    foerderungsvoraussetzungen { musterAntrag with deutschA2 := false } = some .nein ∧
    foerderungsvoraussetzungen { musterAntrag with eignung := .offen } = some .offen ∧
    foerderungsvoraussetzungen { musterAntrag with istErwachsenenvertreter := true } = some .offen ∧
    foerderungsvoraussetzungen { musterAntrag with istErwachsenenvertreter := true, keineAndereKraft := true } = some .ja ∧
    foerderungsvoraussetzungen { musterAntrag with kraftBesorgt24MitLandesfoerderung := true, vierundzwanzigStunden := true } = some .nein ∧
    foerderungsvoraussetzungen { musterAntrag with vierundzwanzigStunden := true, keineAndereKraft := true, kraftBesorgt24MitLandesfoerderung := true } = some .offen ∧
    foerderungsvoraussetzungen { musterAntrag with kraftBesorgt24MitLandesfoerderung := true } = none ∧
    foerderungsvoraussetzungen { musterAntrag with pensionsanspruchBesteht := true } = some .offen ∧
    foerderungsvoraussetzungen { musterAntrag with beziehtPension := true, pensionsanspruchBesteht := true } = some .nein ∧
    foerderungsvoraussetzungen { musterAntrag with vierundzwanzigStunden := true } = some .offen ∧
    foerderungsvoraussetzungen { musterAntrag with vierundzwanzigStunden := true, einzelfall24 := .ja } = some .offen ∧
    foerderungsvoraussetzungen { musterAntrag with vierundzwanzigStunden := true, einzelfall24 := .nein } = some .nein ∧
    foerderungsvoraussetzungen { musterAntrag with imPflegeheim := true } = some .offen ∧
    foerderungsvoraussetzungen { musterAntrag with imPflegeheim := true, traegtSelbstbehalt := false } = some .nein ∧
    foerderungsvoraussetzungen { musterAntrag with stufe := 7 } = some .ja ∧
    foerderungsvoraussetzungen { musterAntrag with stufe := 8 } = none ∧
    foerderungsvoraussetzungen { musterAntrag with antragstag := ⟨2024, 9, 30⟩ } = none := by decide +kernel

example : notwendigkeitAngenommen (some 4) = true ∧ notwendigkeitAngenommen (some 3) = false ∧
    notwendigkeitAngenommen none = false ∧ gutachtenFuerNotwendigkeit (some 3) = true ∧ gutachtenFuerNotwendigkeit (some 5) = false := by decide

example : unterbringungZulaessig ⟨2026, 1, 1⟩ true true .ja true .ja .ja = some .ja ∧
    unterbringungZulaessig ⟨2026, 1, 1⟩ false true .ja true .ja .ja = some .nein ∧
    unterbringungZulaessig ⟨2026, 1, 1⟩ true false .ja true .ja .ja = some .nein ∧
    unterbringungZulaessig ⟨2026, 1, 1⟩ true true .offen true .ja .ja = some .offen ∧
    unterbringungZulaessig ⟨2026, 1, 1⟩ true true .ja true .nein .ja = some .offen ∧
    unterbringungZulaessig ⟨2026, 1, 1⟩ true true .ja true .ja .nein = some .offen ∧
    unterbringungZulaessig ⟨2026, 1, 1⟩ true true .ja false .nein .nein = some .ja ∧
    unterbringungZulaessig ⟨2024, 9, 30⟩ true true .ja true .ja .ja = none := by decide

example : kostenStufeMoeglich (some 2) false true = some 2 ∧ kostenStufeMoeglich (some 2) true true = some 4 ∧ kostenStufeMoeglich (some 6) true true = some 6 ∧
    kostenStufeMoeglich none false true = some 4 ∧ kostenStufeMoeglich none false false = none := by decide

example : suchtKostenUebernahme true .ja = .ja ∧ suchtKostenUebernahme false .ja = .offen ∧
    suchtKostenUebernahme false .nein = .nein := by decide

example : ausbildungsFristende ⟨2026, 3, 2⟩ true = none ∧
    (ausbildungsFristende ⟨2026, 3, 2⟩ false).map (fun e => (e.rechtzeitig (⟨2027, 3, 2⟩ : Datum).toTag,
      e.rechtzeitig (⟨2027, 3, 3⟩ : Datum).toTag)) = some (.ja, .nein) := by decide +kernel

example : selbstbehaltProzent 3 = some 90 ∧ selbstbehaltProzent 5 = some 80 ∧ selbstbehaltProzent 7 = some 60 ∧
    selbstbehaltProzent 2 = none ∧ wochenstunden 4 = some 30 ∧ wochenstunden 8 = none ∧
    foerderungCent 3 400000 = some 200000 ∧ foerderungCent 4 400000 = some 300000 ∧ foerderungCent 6 400000 = some 400000 ∧
    foerderungCent 2 400000 = none := by decide

example : pruefTakt 3 false false = some .monatlich ∧ pruefTakt 4 false false = some .zweimalMonatlich ∧
    pruefTakt 6 false false = some .woechentlich ∧ pruefTakt 7 true false = some .monatlich ∧ pruefTakt 3 true false = none ∧ pruefTakt 2 false false = none ∧
    pruefTakt 6 false true = none := by decide

example : foerderungEndet .tod .ja false false false = .ja ∧ foerderungEndet .vierundzwanzigStunden .ja false false false = .offen ∧
    foerderungEndet .vierundzwanzigStunden .nein false false false = .ja ∧ foerderungEndet .vierundzwanzigStunden .offen false false false = .offen ∧
    foerderungEndet .vierundzwanzigStunden .ja true false false = .offen ∧ foerderungEndet .vierundzwanzigStunden .ja true true false = .ja ∧
    foerderungEndet .vierundzwanzigStunden .ja true true true = .offen ∧
    spitalUeberEinMonat ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = false ∧ spitalUeberEinMonat ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ = true := by decide

example : differenzFoerderungCent 3 true 250000 300000 .ja = some (50000, .ja) ∧
    differenzFoerderungCent 3 true 300000 300000 .ja = none ∧ differenzFoerderungCent 2 true 250000 300000 .ja = none ∧
    differenzFoerderungCent 3 false 250000 300000 .ja = none ∧
    differenzFoerderungCent 7 true 250000 300000 .ja = some (50000, .ja) ∧ differenzFoerderungCent 8 true 250000 300000 .ja = none ∧
    einkommensBeitragCent 150000 130000 = 20000 ∧ einkommensBeitragCent 130000 130000 = 0 ∧ einkommensBeitragCent 100000 130000 = 0 := by
  decide

example : frauenhausZweck true true = true ∧ frauenhausZweck false true = false ∧ frauenhausZweck true false = false ∧
    sozialhausZweck true true .ja = .ja ∧ sozialhausZweck true true .nein = .nein ∧ sozialhausZweck true false .nein = .offen ∧
    sozialhausZweck false true .ja = .nein ∧
    aufteilung24Cent 100000 = (40000, 60000) ∧ aufteilung24Cent 101 = (40, 61) := by decide

example : ausbildungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ .nein = .ja ∧ ausbildungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .nein = .nein ∧
    ausbildungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .offen = .offen ∧ ausbildungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .ja = .ja ∧
    ausbildungRechtzeitig ⟨1999, 3, 2⟩ ⟨2000, 3, 3⟩ .nein = .offen := by
  decide +kernel

/-! ## Sätze -/

/-- **§ 17 Abs 4 Z 5 lit a:** Je höher die Pflegegeldstufe, desto kleiner oder gleich ist der Anteil des Pflegegeldes, den die
    pflegebedürftige Person abgibt. -/
theorem selbstbehalt_antiton (a b p q : Nat) (h : a ≤ b) (ha : selbstbehaltProzent a = some p) (hb : selbstbehaltProzent b = some q) :
    q ≤ p := by
  unfold selbstbehaltProzent at ha hb
  split at ha <;> split at hb <;> simp at ha hb <;> omega

/-- **§ 17 Abs 4 Z 6:** Eine diplomierte Betreuungskraft wird nie häufiger geprüft als eine andere. -/
theorem fachkraft_nie_haeufiger (s : Nat) (t u : Takt) (ht : pruefTakt s true false = some t) (hu : pruefTakt s false false = some u) :
    t.jeMonat ≤ u.jeMonat := by
  unfold pruefTakt at ht hu
  simp only [Bool.false_eq_true, ite_false] at ht hu
  split at ht <;> simp at ht hu <;> subst ht <;> subst hu <;> decide

/-- **§ 33:** Die beiden Anteile ergeben immer die Kosten. -/
theorem aufteilung24_vollstaendig (k : Nat) : (aufteilung24Cent k).1 + (aufteilung24Cent k).2 = k := by
  unfold aufteilung24Cent
  simp only
  omega

example : (60 : Nat) ≤ 90 := selbstbehalt_antiton 3 7 90 60 (by decide) (by decide) (by decide)
example : Takt.monatlich.jeMonat ≤ Takt.woechentlich.jeMonat := fachkraft_nie_haeufiger 6 _ _ (by decide) (by decide)
example : (aufteilung24Cent 101).1 + (aufteilung24Cent 101).2 = 101 := aufteilung24_vollstaendig 101

end AustrianLawLean.BgldSHG.Leistungen
