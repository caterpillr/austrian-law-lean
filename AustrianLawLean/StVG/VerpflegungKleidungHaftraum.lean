import AustrianLawLean.StVG.PflichtenGefangener

/-!
# Strafvollzug: Verpflegung, Kleidung, Haftraum, Hygiene und Aufenthalt im Freien (§§ 38 bis 40, 42, 43 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 38 (`NOR40033871`), § 39 (`NOR40106129`), § 40 (`NOR12037093`), § 42 (`NOR40281206`), § 43 (`NOR40106131`).
Als frühere Fassungen gelesen (historisch): § 38 `NOR12037091`; § 42 `NOR40114282`, `NOR12037096`; § 43 `NOR12028202`.
**Ab wann:** § 38 seit 1. Oktober 2002 (Übergang: Art X BGBl. I Nr. 134/2002, nicht gelesen), § 40 seit 1. Jänner 1994, § 39 und § 43 seit 18. Juni 2009. § 42 Abs 2 gilt seit 1. Jänner 1994, § 42 Abs 3 Sätze 1 und 2 seit 1. Jänner 1996 (§ 181 Abs 4; die Fassung 1994 bis 1995 verlangte nur ein Bad in der Woche); Abs 3 Sätze 3 und 4 seit 1. November 2026
(Abs 34). Abs 4: Satz 3 (baulich abgetrennte WC-Anlage) seit 1. Jänner 2017 (§ 181 Abs 19); für Satz 2 ist der Beginn zwischen 2010 und 2016 offen. Eine Übergangsregel für bestehende Hafträume wurde in der Novelle BGBl. I Nr. 142/2009 nicht gefunden.
Jede Funktion gibt vor diesem Stand keine Antwort; `aufenthaltMinuten` ist eine Zahl ohne Stichtag (gilt seit 18. Juni 2009).
§ 43 sah eine Bewegung im Freien an Sonn- und Feiertagen erst ab 1972 bzw 1973 vor (§ 181 Abs 1), vor dem gelesenen Stand.

Zitate:
* **§ 38 StVG:**
  * § 38 Abs 1 Satz 1: „Die Strafgefangenen sind mit einfacher Anstaltskost ausreichend zu verpflegen.“
  * § 38 Abs 1 Satz 2: „Die Kost muß den ernährungswissenschaftlichen Erkenntnissen entsprechen und schmackhaft sein; sie ist zu den für die Einnahme von Mahlzeiten allgemein üblichen Tageszeiten auszugeben.“
  * § 38 Abs 2: „Bei der Verpflegung ist auf eine reichlichere Kost für Strafgefangene, die Arbeit verrichten, auf Abweichungen von der allgemeinen Kost, die der Anstaltsarzt für einzelne Strafgefangene wegen ihres Gesundheitszustandes verordnet, sowie auf die dem Glaubensbekenntnis der Strafgefangenen entsprechenden Speisegebote Rücksicht zu nehmen; ist eine Rücksichtnahme auf diese Speisegebote nach den Einrichtungen der Anstalt nicht möglich, so ist den Strafgefangenen zu gestatten, sich insoweit eine diesen Geboten entsprechende Verpflegung unter Bedachtnahme auf Art und Maß der Anstaltskost von dritter Seite zur Verfügung stellen zu lassen.“
* **§ 39 StVG:**
  * § 39 Abs 1: „Die Strafgefangenen sind berechtigt, eigene Leibwäsche sowie einfache und zweckmäßige eigene Oberbekleidung zu tragen, soweit die regelmäßige Reinigung der Wäsche in der Anstalt möglich ist oder außerhalb der Anstalt durch deren Vermittlung besorgt werden kann und keine Gefährdung der Sicherheit und Ordnung zu befürchten ist.“
  * § 39 Abs 2 Satz 1: „Im übrigen haben die Strafgefangenen in den in diesem Bundesgesetz bestimmten Fällen Anstaltskleidung zu tragen.“
  * § 39 Abs 2 Satz 2: „Auch das Bettzeug sowie Hand- und Taschentücher sind von der Anstalt beizustellen.“
* **§ 40 StVG:**
  * § 40 Abs 1 Satz 1: „Die Strafgefangenen sind in einfach und zweckmäßig eingerichteten Räumen mit ausreichendem Luftraum und genügendem Tageslicht unterzubringen.“
  * § 40 Abs 1 Satz 2: „Nichtraucher sind nach Möglichkeit nicht gemeinsam mit Rauchern in einem Haftraum unterzubringen, es sei denn, daß sie der gemeinsamen Unterbringung ausdrücklich zustimmen.“
  * § 40 Abs 1 Satz 3: „Die Hafträume sind gut zu lüften und in der kalten Jahreszeit entsprechend zu heizen.“
  * § 40 Abs 2: „Die Strafgefangenen sind berechtigt, den Haftraum nach ihren Vorstellungen insbesondere mit Blumen und Bildern auszuschmücken, soweit dadurch Sicherheit und Ordnung in der Anstalt nicht beeinträchtigt werden.“
  * § 40 Abs 3 Satz 1: „Bei Dunkelheit sind die Hafträume außerhalb der Zeit der Nachtruhe so zu beleuchten, daß die Strafgefangenen ohne Gefährdung des Augenlichtes lesen und arbeiten können.“
  * § 40 Abs 3 Satz 2: „Die Strafgefangenen sind berechtigt, im Haftraum ein- und ausschaltbare elektrische Lampen, insbesondere wenn sie bloß den einzelnen Haftplatz ausleuchten, auch während der Zeit der Nachtruhe zu gebrauchen, soweit und solange dadurch andere Strafgefangene nicht unzumutbar belästigt werden und ein Mißbrauch nicht zu befürchten ist.“
  * § 40 Abs 3 Satz 3: „Soweit die Hafträume nicht mit solchen Lampen ausgestattet sind, kann den Strafgefangenen die längere Beleuchtung des Haftraumes am Abend als Vergünstigung gewährt werden.“
* **§ 42 StVG:**
  * § 42 Abs 1: „Die Anstalten sind sauber zu halten.“
  * § 42 Abs 2 Satz 1: „Die Strafgefangenen haben ihren Körper so zu pflegen, wie es Gesundheit und Reinlichkeit erfordern.“
  * § 42 Abs 2 Satz 2: „Bei einer Überwachung der Körperpflege sind Ehrgefühl und Menschenwürde zu wahren.“
  * § 42 Abs 2 Satz 3: „Soweit eine Gefährdung oder ein Mißbrauch zu befürchten ist, haben Haarschneiden und Rasieren in Gegenwart eines Strafvollzugsbediensteten stattzufinden.“
  * § 42 Abs 2 Satz 4: „Weigert sich ein Strafgefangener trotz Belehrung, seinen Körper zu pflegen oder pflegen zu lassen, sodaß er Ekel erregt oder sich oder andere an der Gesundheit gefährdet, so ist er insoweit einer zwangsweisen Körperpflege zu unterwerfen, als es zur Behebung dieses Zustandes erforderlich ist.“
  * § 42 Abs 3 Satz 1: „Die Strafgefangenen haben täglich so viel warmes Wasser zu bekommen, daß sie sich gründlich reinigen können.“
  * § 42 Abs 3 Satz 2: „Darüber hinaus ist ihnen so oft, wie es nötig ist, mindestens aber zweimal wöchentlich, Gelegenheit zu einem warmen Brause- oder Vollbad zu geben.“
  * § 42 Abs 3 Satz 3: „Die zur einfachen Körperpflege erforderlichen Gegenstände sind bei Bedarf zur Verfügung zu stellen.“
  * § 42 Abs 3 Satz 4: „Für die Beschaffung von Körperpflegemitteln (§ 34 Abs. 1) dürfen Strafgefangene auch Gelder verwenden, die ihnen sonst für die Verschaffung von Leistungen im Strafvollzug nicht zur Verfügung stehen (Eigengeld).“
  * § 42 Abs 4 Satz 1: „Die sanitären Anlagen müssen hygienisch eingerichtet und so beschaffen sein, daß die Strafgefangenen jederzeit in sauberer und schicklicher Weise ihren Bedürfnissen nachkommen können.“
  * § 42 Abs 4 Satz 2: „Die Hafträume haben über abgetrennte WC-Anlagen zu verfügen.“
  * § 42 Abs 4 Satz 3: „Hafträume, in denen mehr als ein Strafgefangener untergebracht werden soll, müssen über eine baulich abgetrennte WC-Anlage verfügen.“
* **§ 43 StVG:**
  * § 43 Satz 1: „Wenn es die Witterung nicht ausschließt, haben Strafgefangene, die nicht im Freien arbeiten, täglich, andere Strafgefangene an arbeitsfreien Tagen das Recht, sich unter Rücksichtnahme auf ihren Gesundheitszustand eine Stunde im Freien aufzuhalten.“
  * § 43 Satz 2: „Der Aufenthalt im Freien ist darüber hinaus auszudehnen, wenn dies ohne Beeinträchtigung des übrigen Dienstes und der Ordnung in der Anstalt möglich ist.“
  * § 43 Satz 3: „Während der Zeit des Aufenthaltes im Freien ist eine sportliche Betätigung zu gestatten, soweit dies nach den zur Verfügung stehenden Einrichtungen möglich ist und nach dem Alter und Gesundheitszustand der Strafgefangenen angemessen erscheint.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 unter der Norm: Justiz (erste 30 Rechtssätze je Paragraph), VwGH und VfGH (je bis 50 Rechtssätze). Nur Rechtssätze, keine Volltextsuche in Entscheidungstexten. Eingeordnet sind die unten genannten Rechtssätze; die übrigen Treffer sind nicht einzeln eingeordnet. Trefferzahlen Justiz: keine. VwGH § 38 2, § 40 5, § 42 2, § 43 2; VfGH § 38 1, § 40 3, § 42 1, § 43 1.

* **§ 38, VwGH 97/20/0633:** Recht auf ausgewogene Nahrung; Abweichungen vom Speiseplan nur für die in Abs 2 Genannten.
* **§ 40 Abs 2, VwGH 97/20/0633:** Recht auf Ausschmückung nur im Rahmen von Sicherheit und Ordnung (hier: keine Taubenfedern).
* **§ 43, VwGH 97/20/0811:** »Durch § 43 StVG wird dem Strafgefangenen ein subjektiv-öffentliches Recht auf Bewegung im Freien eingeräumt« (früherer Wortlaut).
* **§ 40, VfGH B344/10:** Zum Schutz von Nichtrauchern ist der Instanzenzug zu nutzen (Verfahrensfrage).

## Spannungen

**Wortlautfragen:**
* § 42 Abs 3 Satz 2: ‚so oft, wie es nötig ist, mindestens aber zweimal wöchentlich‘.
* § 43 Satz 1: Für im Freien Arbeitende nennt der Satz nur arbeitsfreie Tage; an Arbeitstagen gibt er ihnen kein Recht (sie sind ohnehin im Freien).
* § 42 Abs 4 Satz 2 gehört zur Novelle BGBl. I Nr. 142/2009, § 181 Abs 19 nennt nur den letzten Satz; das RIS führt die neue Fassung erst ab 2017.

## Befunde

* **Die bauliche Abtrennung ab 2017 gilt erst ab zwei Gefangenen (`stvgWcAnforderungGrenzen`).**
* **Eine Stunde im Freien bei nicht im Freien Arbeitenden täglich (`stvgStundeImFreienGrenzen`).**

**Annahmen:** ‚einfache und zweckmäßige‘ gehört nur zur Oberbekleidung; Art 3 und 8 EMRK sind nur Hinweis. Ob eine Belegung mit mehr als einem Gefangenen vorgesehen ist, ist Tatsache.

## Nicht modelliert

* Die Fälle, in denen Anstaltskleidung zu tragen ist (§§ 39 Abs 2, 132, 148), und die Vergünstigung der längeren Beleuchtung (`StVG.Verguenstigungen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38 bis 40, 42, 43 StVG (Verpflegung, Kleidung, Haftraum, Nichtraucher, Hygiene, WC-Anlage, Aufenthalt im Freien) | `stvgWcAnforderungGrenzen`, `stvgBadeGrenzen`, `stvgStundeImFreienGrenzen`, `stvgKleidungUndHaftraum`

namespace AustrianLawLean.StVG.VerpflegungKleidungHaftraum

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.Geltung
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)

/-- Älteste gelesene Stände (Tabelle im Modulkopf). -/
def standP38 : Datum := ⟨2002, 10, 1⟩
def standP39 : Datum := ⟨2009, 6, 18⟩
def standP40 : Datum := ⟨1994, 1, 1⟩
def standP42Abs2 : Datum := ⟨1994, 1, 1⟩
def standP42 : Datum := ⟨1996, 1, 1⟩
def standP43 : Datum := ⟨2009, 6, 18⟩

/-! ## § 38: Verpflegung -/

/-- § 38 Abs 2 erster Halbsatz: Auf eine reichlichere Kost ist für Strafgefangene Rücksicht zu nehmen, die Arbeit verrichten (seit 1. Oktober 2002). -/
def reichlichereKostRuecksicht (tag : Datum) (verrichtetArbeit : Bool) : Option Folge :=
  if !seit standP38 tag then none
  else some (Folge.wenn (Wertung.ofBool verrichtetArbeit))

/-- § 38 Abs 2 erster Halbsatz: Auf Abweichungen von der allgemeinen Kost ist Rücksicht zu nehmen, die der Anstaltsarzt für einzelne Strafgefangene wegen ihres Gesundheitszustandes verordnet (seit 1. Oktober 2002). -/
def aerztlicheKostRuecksicht (tag : Datum) (vomAnstaltsarztVerordnet wegenGesundheitszustand : Bool) : Option Folge :=
  if !seit standP38 tag then none
  else some (Folge.wenn (Wertung.ofBool (vomAnstaltsarztVerordnet && wegenGesundheitszustand)))

/-- § 38 Abs 2 zweiter Halbsatz: Kann auf die Speisegebote nach den Einrichtungen nicht Rücksicht genommen werden, ist insoweit die Verpflegung von dritter Seite ‚unter Bedachtnahme auf Art und Maß der Anstaltskost‘ zu gestatten
(seit 1. Oktober 2002). `insoweit`: Die gewünschte Verpflegung geht nicht über das hinaus, was die Anstalt nicht berücksichtigen kann. `artUndMassBeachtet`: Art und Maß der Anstaltskost sind bedacht.
@key p38/abs2
@nicht-modelliert p38/abs1/satz1: Versorgungsauftrag ohne prüfbare Menge
@nicht-modelliert p38/abs1/satz2: Qualitätsauftrag ohne prüfbare Schwelle -/
def speisegebotVonDritterSeite (tag : Datum) (ruecksichtNachEinrichtungenMoeglich insoweit artUndMassBeachtet : Wertung) : Option Folge :=
  if !seit standP38 tag then none
  else some (Folge.wenn (Wertung.und (Wertung.nicht ruecksichtNachEinrichtungenMoeglich) (Wertung.und insoweit artUndMassBeachtet)))

/-! ## § 39: Bekleidung -/

/-- Art der eigenen Kleidung. -/
inductive Kleidungsstueck where
  | leibwaesche
  | oberbekleidung
  deriving DecidableEq, Repr

/-- § 39 Abs 1: Recht auf eigene Leibwäsche und einfache, zweckmäßige eigene Oberbekleidung, soweit die regelmäßige Reinigung in der Anstalt möglich ist oder durch ihre Vermittlung außerhalb besorgt werden kann und keine Gefährdung der
Sicherheit und Ordnung zu befürchten ist.
@key p39/abs1
@nicht-modelliert p39/abs2/satz1: Verweis auf die Fälle, in denen Anstaltskleidung zu tragen ist
@nicht-modelliert p39/abs2/satz2: Beistellungspflicht ohne Voraussetzung -/
def eigeneKleidungRecht (tag : Datum) (k : Kleidungsstueck) (einfachUndZweckmaessig reinigungInAnstalt reinigungAusserhalbVermittelbar gefaehrdungZuBefuerchten : Wertung) : Option Folge :=
  if !seit standP39 tag then none
  else
    let art : Wertung := match k with | .leibwaesche => .ja | .oberbekleidung => einfachUndZweckmaessig
    some (Folge.wenn (Wertung.und (Wertung.und art (Wertung.oder reinigungInAnstalt reinigungAusserhalbVermittelbar))
      (Wertung.nicht gefaehrdungZuBefuerchten)))

/-! ## § 40: Unterbringung -/

/-- § 40 Abs 1 Satz 2: Müssen Nichtraucher von Rauchern getrennt untergebracht werden? Nach Möglichkeit, außer der Nichtraucher stimmt ausdrücklich zu.
@key p40/abs1/satz2
@nicht-modelliert p40/abs1/satz1: Ausstattungsauftrag ohne prüfbare Werte
@nicht-modelliert p40/abs1/satz3: Lüftung und Heizung ohne prüfbare Werte -/
def nichtraucherTrennen (tag : Datum) (nichtraucherMitRaucher ausdruecklichZugestimmt : Bool) (trennungMoeglich : Wertung) : Option Folge :=
  if !seit standP40 tag then none
  else some <| if !nichtraucherMitRaucher then .nichtGeregelt
    else if ausdruecklichZugestimmt then .ausgeschlossen
    else Folge.wenn trennungMoeglich

/-- § 40 Abs 2: Recht auf Ausschmückung, ‚soweit dadurch Sicherheit und Ordnung in der Anstalt nicht beeinträchtigt werden‘ (VwGH 97/20/0633).
@key p40/abs2 -/
def ausschmueckenRecht (tag : Datum) (sicherheitBeeintraechtigt ordnungBeeintraechtigt : Wertung) : Option Folge :=
  if !seit standP40 tag then none
  else some (Folge.wenn (Wertung.nicht (Wertung.oder sicherheitBeeintraechtigt ordnungBeeintraechtigt)))

/-- § 40 Abs 3 Satz 1: Beleuchtung bei Dunkelheit außerhalb der Nachtruhe, damit ohne Gefährdung des Augenlichtes gelesen und gearbeitet werden kann.
@key p40/abs3/satz1 -/
def beleuchtungspflicht (tag : Datum) (dunkelheit nachtruhe : Bool) : Option Folge :=
  if !seit standP40 tag then none
  else some <| if dunkelheit && !nachtruhe then .besteht else .ausgeschlossen

/-- § 40 Abs 3 Satz 2: Recht, eigene ein- und ausschaltbare Lampen auch während der Nachtruhe zu gebrauchen, soweit andere nicht unzumutbar belästigt werden und kein Mißbrauch zu befürchten ist.
@key p40/abs3/satz2 -/
def lampeWaehrendNachtruhe (tag : Datum) (andereUnzumutbarBelaestigt missbrauchZuBefuerchten : Wertung) : Option Folge :=
  if !seit standP40 tag then none
  else some (Folge.wenn (Wertung.nicht (Wertung.oder andereUnzumutbarBelaestigt missbrauchZuBefuerchten)))

/-- § 40 Abs 3 Satz 3: Soweit die Hafträume nicht mit solchen Lampen ausgestattet sind, kann die längere Beleuchtung als Vergünstigung gewährt werden (siehe `StVG.Verguenstigungen`).
@key p40/abs3/satz3 -/
def laengereBeleuchtungAlsVerguenstigung (tag : Datum) (haftraumMitLampenAusgestattet : Bool) : Option Folge :=
  if !seit standP40 tag then none
  else some <| if haftraumMitLampenAusgestattet then .ausgeschlossen else .nichtAusgeschlossen

/-! ## § 42: Hygiene -/

/-- § 42 Abs 2 Satz 3: Haarschneiden und Rasieren haben in Gegenwart eines Strafvollzugsbediensteten stattzufinden, soweit eine Gefährdung oder ein Mißbrauch zu befürchten ist.
@key p42/abs2/satz3
@nicht-modelliert p42/abs1: Sauberhaltungsauftrag
@nicht-modelliert p42/abs2/satz1: Pflegepflicht nach den Erfordernissen der Gesundheit, ohne prüfbare Schwelle
@nicht-modelliert p42/abs2/satz2: Wahrung von Ehrgefühl und Menschenwürde (Art 3 und Art 8 EMRK nur als Hinweis)
@nicht-modelliert p42/abs3/satz1: Warmwasser täglich, Menge nach dem Zweck, ohne Rechenregel
@nicht-modelliert p42/abs3/satz3: Gegenstände der Körperpflege ‚bei Bedarf‘, ohne weitere Voraussetzung
@nicht-modelliert p42/abs4/satz1: Beschaffenheitsauftrag ohne prüfbare Werte -/
def haarschneidenNurImBeisein (tag : Datum) (gefaehrdungZuBefuerchten missbrauchZuBefuerchten : Wertung) : Option Folge :=
  if !seit standP42Abs2 tag then none
  else some (Folge.wenn (Wertung.oder gefaehrdungZuBefuerchten missbrauchZuBefuerchten))

/-- § 42 Abs 2 Satz 4: Zwangsweise Körperpflege, wenn sich der Gefangene trotz Belehrung weigert, sodass er Ekel erregt oder sich oder andere an der Gesundheit gefährdet, und nur insoweit, als zur Behebung erforderlich.
@key p42/abs2/satz4 -/
def zwangsweiseKoerperpflege (tag : Datum) (weigertSich belehrt : Bool) (erregtEkel gefaehrdetGesundheit erforderlichZurBehebung : Wertung) : Option Folge :=
  if !seit standP42Abs2 tag then none
  else some <| if weigertSich && belehrt then Folge.wenn (Wertung.und (Wertung.oder erregtEkel gefaehrdetGesundheit) erforderlichZurBehebung)
    else .ausgeschlossen

/-- § 42 Abs 3 Satz 2: Genügt die Zahl warmer Bäder oder Brausen in der Woche? Mindestens zweimal, ‚so oft, wie es nötig ist‘ auch öfter. Unter zwei nie; darüber nur mit der nötigen Zahl entschieden.
@key p42/abs3/satz2 -/
def badeAngebotGenuegt (tag : Datum) (angebotenInDerWoche : Nat) (noetigeZahl : Option Nat) : Option Wertung :=
  if !seit standP42 tag then none
  else some <| if angebotenInDerWoche < 2 then .nein
    else match noetigeZahl with
      | none => .offen
      | some n => Wertung.ofBool (decide (n ≤ angebotenInDerWoche))

/-- Vorgeschriebene WC-Anlage eines Haftraums. -/
inductive WcAnforderung where
  /-- Keine Vorgabe dieses Satzes. -/
  | keineVorgabe
  /-- Abgetrennte WC-Anlage. -/
  | abgetrennt
  /-- Baulich abgetrennte WC-Anlage. -/
  | baulichAbgetrennt
  /-- Ob die Vorgabe schon galt, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Beginn der Pflicht zur baulich abgetrennten WC-Anlage (§ 181 Abs 19: ‚§ 42 Abs. 4 letzter Satz mit 1. Jänner 2017‘). -/
def baulichAbtrennungAb : Datum := ⟨2017, 1, 1⟩

/-- Ältestes Datum, an dem der Satz 2 über abgetrennte WC-Anlagen gelten konnte (Novelle BGBl. I Nr. 142/2009). -/
def wcSatzAb : Datum := ⟨2010, 1, 1⟩

/-- § 42 Abs 4 Sätze 2 und 3: Welche WC-Anlage braucht der Haftraum? Bei Belegung mit mehr als einem Gefangenen ab 2017 baulich abgetrennt, sonst abgetrennt. Zwischen 2010 und 2016 ist der Beginn von Satz 2 offen (§ 181 Abs 19
nennt nur den letzten Satz; das RIS führt die neue Fassung erst ab 2017).
@key p42/abs4/satz2
@key p42/abs4/satz3 -/
def wcAnforderung (tag : Datum) (sollMehrAlsEinerUntergebrachtWerden : Bool) : Option WcAnforderung :=
  if !seit standP42 tag then none
  else some <|
    if Datum.lt tag wcSatzAb then .keineVorgabe
    else if Datum.lt tag baulichAbtrennungAb then .offen
    else if sollMehrAlsEinerUntergebrachtWerden then .baulichAbgetrennt else .abgetrennt

/-! ## § 43: Aufenthalt im Freien -/

/-- § 43 Satz 1: Recht auf eine Stunde im Freien, wenn es die Witterung nicht ausschließt: für nicht im Freien Arbeitende täglich, für die anderen an arbeitsfreien Tagen (seit 18. Juni 2009; VwGH 97/20/0811: subjektives Recht).
@key p43/t1/satz1 -/
def stundeImFreienRecht (tag : Datum) (witterungSchliesstAus : Wertung) (arbeitetImFreien arbeitsfreierTag : Bool) : Option Folge :=
  if !seit standP43 tag then none
  else some <|
    if arbeitetImFreien && !arbeitsfreierTag then .ausgeschlossen
    else Folge.wenn (Wertung.nicht witterungSchliesstAus)

/-- Dauer des Aufenthaltes in Minuten (eine Stunde). -/
def aufenthaltMinuten : Nat := 60

/-- § 43 Satz 2: Der Aufenthalt ist darüber hinaus auszudehnen, wenn dies ohne Beeinträchtigung des übrigen Dienstes und der Ordnung möglich ist.
@key p43/t1/satz2 -/
def aufenthaltAuszudehnen (tag : Datum) (ohneBeeintraechtigungDesDienstes ohneBeeintraechtigungDerOrdnung : Wertung) : Option Folge :=
  if !seit standP43 tag then none
  else some (Folge.wenn (Wertung.und ohneBeeintraechtigungDesDienstes ohneBeeintraechtigungDerOrdnung))

/-- § 43 Satz 3: Sport während des Aufenthalts ist zu gestatten, soweit nach den Einrichtungen möglich und nach Alter und Gesundheitszustand angemessen.
@key p43/t1/satz3 -/
def sportZuGestatten (tag : Datum) (nachEinrichtungenMoeglich angemessenNachAlterUndGesundheit : Wertung) : Option Folge :=
  if !seit standP43 tag then none
  else some (Folge.wenn (Wertung.und nachEinrichtungenMoeglich angemessenNachAlterUndGesundheit))

/-! ## Sätze -/

/-- § 42 Abs 4: Grenztage 1. Jänner 2010 und 1. Jänner 2017; die bauliche Abtrennung erst bei mehr als einem. -/
theorem stvgWcAnforderungGrenzen :
    wcAnforderung ⟨1995, 12, 31⟩ true = none ∧ wcAnforderung ⟨2009, 12, 31⟩ true = some .keineVorgabe ∧ wcAnforderung ⟨2010, 1, 1⟩ true = some .offen
      ∧ wcAnforderung ⟨2016, 12, 31⟩ false = some .offen ∧ wcAnforderung ⟨2017, 1, 1⟩ true = some .baulichAbgetrennt
      ∧ wcAnforderung ⟨2017, 1, 1⟩ false = some .abgetrennt ∧ wcAnforderung ⟨2026, 11, 1⟩ true = some .baulichAbgetrennt := by decide

/-- § 42 Abs 3 Satz 2: Unter zwei Bädern nie genug; ab zwei nach dem Bedarf. -/
theorem stvgBadeGrenzen :
    badeAngebotGenuegt ⟨2026, 11, 1⟩ 1 (some 1) = some .nein ∧ badeAngebotGenuegt ⟨2026, 11, 1⟩ 2 (some 2) = some .ja ∧ badeAngebotGenuegt ⟨2026, 11, 1⟩ 2 (some 3) = some .nein
      ∧ badeAngebotGenuegt ⟨2026, 11, 1⟩ 2 none = some .offen ∧ badeAngebotGenuegt ⟨2026, 11, 1⟩ 3 (some 3) = some .ja := by decide

/-- § 43: Wer im Freien arbeitet, hat die Stunde nur an arbeitsfreien Tagen; schlechtes Wetter schließt aus. -/
theorem stvgStundeImFreienGrenzen :
    stundeImFreienRecht ⟨2026, 11, 1⟩ .nein false false = some .besteht ∧ stundeImFreienRecht ⟨2026, 11, 1⟩ .nein true false = some .ausgeschlossen
      ∧ stundeImFreienRecht ⟨2026, 11, 1⟩ .nein true true = some .besteht ∧ stundeImFreienRecht ⟨2026, 11, 1⟩ .ja false false = some .ausgeschlossen
      ∧ stundeImFreienRecht ⟨2009, 6, 17⟩ .nein false false = none ∧ aufenthaltMinuten = 60
      ∧ aufenthaltAuszudehnen ⟨2026, 11, 1⟩ .ja .ja = some .besteht ∧ aufenthaltAuszudehnen ⟨2026, 11, 1⟩ .ja .nein = some .ausgeschlossen
      ∧ sportZuGestatten ⟨2026, 11, 1⟩ .ja .ja = some .besteht ∧ sportZuGestatten ⟨2026, 11, 1⟩ .nein .ja = some .ausgeschlossen := by decide

/-- §§ 38 bis 40: Jedes Merkmal zählt. -/
theorem stvgKleidungUndHaftraum :
    speisegebotVonDritterSeite ⟨2026, 11, 1⟩ .nein .ja .ja = some .besteht ∧ speisegebotVonDritterSeite ⟨2026, 11, 1⟩ .ja .ja .ja = some .ausgeschlossen
      ∧ speisegebotVonDritterSeite ⟨2026, 11, 1⟩ .nein .nein .ja = some .ausgeschlossen ∧ speisegebotVonDritterSeite ⟨2026, 11, 1⟩ .nein .ja .nein = some .ausgeschlossen
      ∧ speisegebotVonDritterSeite ⟨2026, 11, 1⟩ .nein .offen .ja = some .offen
      ∧ speisegebotVonDritterSeite ⟨2002, 9, 30⟩ .nein .ja .ja = none
      ∧ reichlichereKostRuecksicht ⟨2026, 11, 1⟩ true = some .besteht ∧ reichlichereKostRuecksicht ⟨2026, 11, 1⟩ false = some .ausgeschlossen
      ∧ aerztlicheKostRuecksicht ⟨2026, 11, 1⟩ true true = some .besteht ∧ aerztlicheKostRuecksicht ⟨2026, 11, 1⟩ false true = some .ausgeschlossen
      ∧ aerztlicheKostRuecksicht ⟨2026, 11, 1⟩ true false = some .ausgeschlossen
      ∧ eigeneKleidungRecht ⟨2026, 11, 1⟩ .leibwaesche .nein .ja .nein .nein = some .besteht
      ∧ eigeneKleidungRecht ⟨2026, 11, 1⟩ .oberbekleidung .nein .ja .nein .nein = some .ausgeschlossen
      ∧ eigeneKleidungRecht ⟨2026, 11, 1⟩ .oberbekleidung .ja .nein .ja .nein = some .besteht
      ∧ eigeneKleidungRecht ⟨2026, 11, 1⟩ .oberbekleidung .ja .nein .nein .nein = some .ausgeschlossen
      ∧ eigeneKleidungRecht ⟨2026, 11, 1⟩ .oberbekleidung .ja .ja .nein .ja = some .ausgeschlossen
      ∧ eigeneKleidungRecht ⟨2009, 6, 17⟩ .leibwaesche .ja .ja .ja .nein = none
      ∧ nichtraucherTrennen ⟨2026, 11, 1⟩ true false .ja = some .besteht ∧ nichtraucherTrennen ⟨2026, 11, 1⟩ true true .ja = some .ausgeschlossen
      ∧ nichtraucherTrennen ⟨2026, 11, 1⟩ true false .nein = some .ausgeschlossen ∧ nichtraucherTrennen ⟨2026, 11, 1⟩ false false .ja = some .nichtGeregelt
      ∧ ausschmueckenRecht ⟨2026, 11, 1⟩ .nein .nein = some .besteht ∧ ausschmueckenRecht ⟨2026, 11, 1⟩ .ja .nein = some .ausgeschlossen
      ∧ ausschmueckenRecht ⟨2026, 11, 1⟩ .nein .ja = some .ausgeschlossen ∧ ausschmueckenRecht ⟨1993, 12, 31⟩ .nein .nein = none
      ∧ beleuchtungspflicht ⟨2026, 11, 1⟩ true false = some .besteht ∧ beleuchtungspflicht ⟨2026, 11, 1⟩ true true = some .ausgeschlossen
      ∧ beleuchtungspflicht ⟨2026, 11, 1⟩ false false = some .ausgeschlossen
      ∧ lampeWaehrendNachtruhe ⟨2026, 11, 1⟩ .nein .nein = some .besteht ∧ lampeWaehrendNachtruhe ⟨2026, 11, 1⟩ .ja .nein = some .ausgeschlossen
      ∧ lampeWaehrendNachtruhe ⟨2026, 11, 1⟩ .nein .ja = some .ausgeschlossen
      ∧ laengereBeleuchtungAlsVerguenstigung ⟨2026, 11, 1⟩ false = some .nichtAusgeschlossen ∧ laengereBeleuchtungAlsVerguenstigung ⟨2026, 11, 1⟩ true = some .ausgeschlossen := by decide

/-- § 42 Abs 2: Zwang nur nach Belehrung, bei Weigerung, mit Ekel oder Gesundheitsgefahr und soweit erforderlich. -/
theorem stvgZwangsweisePflegeGrenzen :
    zwangsweiseKoerperpflege ⟨2026, 11, 1⟩ true true .ja .nein .ja = some .besteht ∧ zwangsweiseKoerperpflege ⟨2026, 11, 1⟩ true true .nein .ja .ja = some .besteht
      ∧ zwangsweiseKoerperpflege ⟨2026, 11, 1⟩ true false .ja .ja .ja = some .ausgeschlossen ∧ zwangsweiseKoerperpflege ⟨2026, 11, 1⟩ false true .ja .ja .ja = some .ausgeschlossen
      ∧ zwangsweiseKoerperpflege ⟨2026, 11, 1⟩ true true .nein .nein .ja = some .ausgeschlossen ∧ zwangsweiseKoerperpflege ⟨2026, 11, 1⟩ true true .ja .ja .nein = some .ausgeschlossen
      ∧ haarschneidenNurImBeisein ⟨2026, 11, 1⟩ .nein .ja = some .besteht ∧ haarschneidenNurImBeisein ⟨2026, 11, 1⟩ .ja .nein = some .besteht
      ∧ haarschneidenNurImBeisein ⟨2026, 11, 1⟩ .nein .nein = some .ausgeschlossen := by decide

/-- Die ältesten gelesenen Stände der §§ 38 bis 43: am Tag davor keine Antwort. -/
theorem stvgVerpflegungStichtage :
    speisegebotVonDritterSeite ⟨2002, 10, 1⟩ .nein .ja .ja = some .besteht ∧ speisegebotVonDritterSeite ⟨2002, 9, 30⟩ .nein .ja .ja = none
      ∧ eigeneKleidungRecht ⟨2009, 6, 18⟩ .leibwaesche .ja .ja .nein .nein = some .besteht
      ∧ eigeneKleidungRecht ⟨2009, 6, 17⟩ .leibwaesche .ja .ja .nein .nein = none
      ∧ ausschmueckenRecht ⟨1994, 1, 1⟩ .nein .nein = some .besteht ∧ ausschmueckenRecht ⟨1993, 12, 31⟩ .nein .nein = none
      ∧ lampeWaehrendNachtruhe ⟨1994, 1, 1⟩ .nein .nein = some .besteht ∧ lampeWaehrendNachtruhe ⟨1993, 12, 31⟩ .nein .nein = none
      ∧ wcAnforderung ⟨1996, 1, 1⟩ true = some .keineVorgabe ∧ wcAnforderung ⟨1995, 12, 31⟩ true = none
      ∧ stundeImFreienRecht ⟨2009, 6, 18⟩ .nein false false = some .besteht
      ∧ stundeImFreienRecht ⟨2009, 6, 17⟩ .nein false false = none
      ∧ reichlichereKostRuecksicht ⟨2002, 10, 1⟩ true = some .besteht ∧ reichlichereKostRuecksicht ⟨2002, 9, 30⟩ true = none
      ∧ aerztlicheKostRuecksicht ⟨2002, 10, 1⟩ true true = some .besteht ∧ aerztlicheKostRuecksicht ⟨2002, 9, 30⟩ true true = none
      ∧ nichtraucherTrennen ⟨1994, 1, 1⟩ true false .ja = some .besteht ∧ nichtraucherTrennen ⟨1993, 12, 31⟩ true false .ja = none
      ∧ beleuchtungspflicht ⟨1994, 1, 1⟩ true false = some .besteht ∧ beleuchtungspflicht ⟨1993, 12, 31⟩ true false = none
      ∧ laengereBeleuchtungAlsVerguenstigung ⟨1994, 1, 1⟩ false = some .nichtAusgeschlossen
      ∧ laengereBeleuchtungAlsVerguenstigung ⟨1993, 12, 31⟩ false = none
      ∧ haarschneidenNurImBeisein ⟨1994, 1, 1⟩ .nein .ja = some .besteht ∧ haarschneidenNurImBeisein ⟨1993, 12, 31⟩ .nein .ja = none
      ∧ zwangsweiseKoerperpflege ⟨1994, 1, 1⟩ true true .ja .nein .ja = some .besteht
      ∧ zwangsweiseKoerperpflege ⟨1993, 12, 31⟩ true true .ja .nein .ja = none
      ∧ badeAngebotGenuegt ⟨1996, 1, 1⟩ 2 (some 2) = some .ja ∧ badeAngebotGenuegt ⟨1995, 12, 31⟩ 2 (some 2) = none
      ∧ aufenthaltAuszudehnen ⟨2009, 6, 18⟩ .ja .ja = some .besteht ∧ aufenthaltAuszudehnen ⟨2009, 6, 17⟩ .ja .ja = none
      ∧ sportZuGestatten ⟨2009, 6, 18⟩ .ja .ja = some .besteht ∧ sportZuGestatten ⟨2009, 6, 17⟩ .ja .ja = none := by
  decide

end AustrianLawLean.StVG.VerpflegungKleidungHaftraum
