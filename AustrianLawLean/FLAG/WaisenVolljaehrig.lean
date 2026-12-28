import AustrianLawLean.FLAG.Waisen
import AustrianLawLean.FLAG.Verlaengerung
import AustrianLawLean.FLAG.Ueberbrueckung
import AustrianLawLean.FLAG.Freiwilligendienst
import AustrianLawLean.FLAG.Ausschluss

/-!
# Familienbeihilfe für volljährige Vollwaisen und Kinder ohne überwiegenden Unterhalt (§ 6 Abs 2, 3 und 5 FLAG 1967)

Fassung: RIS, geltende Fassung am 28. Dezember 2026. § 6 FLAG 1967 (`NOR40269645`, ab 1. Jänner 2026), § 2 (`NOR40280887`, ab
17. Oktober 2026), § 5 (`NOR40269644`; Gesetzesnummer 10008220).

Zitate:
* **§ 6 Abs 2 lit a:** „das 24. Lebensjahr noch nicht vollendet haben und für einen Beruf ausgebildet werden oder in einem
  erlernten Beruf in einer Fachschule fortgebildet werden, wenn ihnen durch den Schulbesuch die Ausübung ihres Berufes nicht
  möglich ist. § 2 Abs. 1 lit. b zweiter bis letzter Satz sind anzuwenden“
* **§ 6 Abs 2 lit d:** „wegen einer vor Vollendung des 21. Lebensjahres oder während einer späteren Berufsausbildung, jedoch
  spätestens vor Vollendung des 25. Lebensjahres, eingetretenen körperlichen oder geistigen Behinderung voraussichtlich dauernd
  außerstande sind, sich selbst den Unterhalt zu verschaffen, und deren Unterhalt nicht zur Gänze aus Mitteln der Kinder- und
  Jugendhilfe oder nicht zur Gänze aus öffentlichen Mitteln zur Sicherung des Lebensunterhaltes und des Wohnbedarfes getragen
  wird, sofern die Vollwaise nicht einen eigenständigen Haushalt führt; dies gilt nicht für Vollwaisen, die Personen im Sinne
  des § 1 Z 3 und Z 4 des Strafvollzugsgesetzes, BGBl. Nr. 144/1969, sind“
* **§ 6 Abs 2 lit g:** „erheblich behindert sind (§ 8 Abs. 5), das 25. Lebensjahr noch nicht vollendet haben und für einen Beruf
  ausgebildet oder in einem erlernten Beruf in einer Fachschule fortgebildet werden“
* **§ 6 Abs 5 Satz 2:** „Erheblich behinderte Kinder im Sinne des § 2 Abs. 1 lit. c, deren Eltern ihnen nicht überwiegend den
  Unterhalt leisten und die einen eigenständigen Haushalt führen, haben unter denselben Voraussetzungen Anspruch auf
  Familienbeihilfe, unter denen eine Vollwaise Anspruch auf Familienbeihilfe hat (Abs. 1 und 3).“
* **§ 2 Abs 10 Satz 3:** „Ausgenommen vom Ausschluss des Anspruchs auf Familienbeihilfe sind Personen, deren Kind gemäß § 8
  Abs. 5 erheblich behindert ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Aufbau

Die Buchstaben des § 6 Abs 2 entsprechen, mit anderen Kennzeichen, denen des § 2 Abs 1; gerechnet wird mit den dort
modellierten Funktionen: lit a wie § 2 lit b, lit b wie lit d (`FLAG.Ueberbrueckung.litD`), lit c wie lit e (`litE`), lit d wie
lit c (mit dem Zusatz zu Unterhalt, Haushalt und Strafvollzug), lit f wie lit g (`FLAG.Verlaengerung.litG`), lit g wie lit h,
lit h wie lit i (`litI`), lit i wie lit j (`litJ`), lit j wie lit k (`litK`), lit k wie lit l
(`FLAG.Freiwilligendienst.taetigkeitLitL`). Lit e ist aufgehoben. Ein `nein` bei einem Buchstaben heißt nur ‚aus diesem
Buchstaben nicht‘.

## Geltungsbeginn

Alle Funktionen geben vor dem 1. Jänner 2026 `none` (`FLAG.Waisen.abFassung`: § 55 Abs 69 Z 2, neuer Betrag des Abs 3); § 6
Abs 2 lit d gilt in der Sache seit 1. Jänner 2016 (§ 55 Abs 39). Bezieht die Person Grundversorgung, gibt es vor dem
17. Oktober 2026 keine Antwort (frühere Fassung des § 2 Abs 10 nicht gelesen).

## Materialien

Ausschussbericht 292 BlgNR XXVI. GP (Begründung des Antrags 386/A, zur Fassung BGBl. I Nr. 77/2018): Zum Beitrag zum
Unterhalt und zur gänzlichen Tragung durch die öffentliche Hand heißt es, die Regelungen sollten für alle Kinder gelten
‚sowie in Bezug auf Vollwaisen‘. Danach folgt für erheblich behinderte Kinder: ‚In Bezug auf erheblich behinderte Kinder, die
nicht fähig sind, sich selbst den Unterhalt zu verschaffen, soll durch eine Sonderregelung der Anspruch auf die erhöhte
Familienbeihilfe jedenfalls gegeben sein, wenn sie einen eigenständigen Haushalt führen. Eine eigenständige Haushaltsführung
wird in der Regel dann vorliegen, wenn das Kind über eine Wohnung verfügt, in welcher es sich um die allgemeinen Dinge der
Lebensführung - wenn auch mit punktueller Unterstützung - selbständig kümmert, keiner regelmäßigen Aufsicht unterliegt und
seinen Tagesablauf selbst strukturieren kann.‘ Dass der Zusatz zum Haushalt auch für Vollwaisen gilt, sagt der Wortlaut der
lit d selbst.

## Rechtsprechung

Abgefragt mit `ris.py judikatur … --gericht Vwgh` (Rechtssätze): „FamLAG 1967 §6 Abs2 litd“ (44 Treffer), „… lita“ (3),
„FamLAG 1967 §6 Abs2“ (49), „FamLAG 1967 §6 Abs5“ (66), jeweils die 10 neuesten gezeigt, dazu „§6 Abs5“ mit dem Suchwort
‚Unterhaltsanspruch‘ (3) und in den Entscheidungstexten „§6“ mit ‚eigenständigen Haushalt‘ (6).

* **VwGH Ro 2019/16/0015, 25. 2. 2021** (`ECLI:AT:VWGH:2021:RO2019160015.J08`): Nach den Materialien zu BGBl. I Nr. 77/2018 kann
  bei lit d Familienbeihilfe ohne zeitliche Beschränkung auch neben eigenen Ansprüchen wie Pflegegeld zustehen, und bei
  eigenständiger Haushaltsführung steht auch die Mindestsicherung nicht entgegen. Trägt die Lesart zu lit d unten.
* **VwGH Ro 2020/16/0048, 31. 1. 2023** (`ECLI:AT:VWGH:2023:RO2020160048.J03`): kein Anspruch, wenn die öffentliche Hand den
  typischen Lebensunterhalt zur Gänze deckt, unter anderem bei Strafgefangenen und im Präsenz- oder Zivildienst; trägt das Kind
  selbst bei (etwa mit Waisenpension), ist es nicht ‚zur Gänze‘. Danach ist `unterhaltGanzOeffentlich` zu bestimmen.
* **VwGH 2009/16/0087, 27. 1. 2010** (`ECLI:AT:VWGH:2010:2009160087.X02`): Bei § 6 Abs 5 kommt es nicht darauf an, ob die Eltern
  unterhaltspflichtig sind; die ältere Linie (etwa 94/14/0164, 22. 2. 2000: volljährigen Kindern nur bei aufrechtem
  Unterhaltsanspruch) erging zu früheren Fassungen. Das Modell verlangt keinen Unterhaltsanspruch.
* **VwGH Ra 2024/16/0063, 17. 12. 2024** (`ECLI:AT:VWGH:2024:RA2024160063.L05`): Ein Eigenanspruch nach Abs 5 kommt nur in
  Betracht, wenn kein Elternteil einen Anspruch hat (Feld `andererPersonZuGewaehren`).
* **VwGH Ra 2014/16/0010, 20. 11. 2014** (`ECLI:AT:VWGH:2014:RA2014160010.L01`): Bei lit d zählt, wann die Behinderung eintritt,
  welche die Erwerbsunfähigkeit bewirkt, nicht wann die Krankheit beginnt (`Erwerbsunfaehigkeit`, wie § 2 Abs 1 lit c).

## Lesarten

* Lit d: Der Halbsatz „sofern die Vollwaise nicht einen eigenständigen Haushalt führt“ schränkt die Bedingung zum Unterhalt ein
  (nicht den ganzen Anspruch): Wer einen eigenen Haushalt führt, braucht sie nicht. So die Materialien und § 6 Abs 5 Satz 2.
  Die Gegenlesart, kein Anspruch bei eigenem Haushalt, widerspräche beiden und VwGH Ro 2019/16/0015. Ob ein Haushalt
  eigenständig ist, ist eine Wertung.
* § 6 Abs 5 Satz 2 verweist nur auf „(Abs. 1 und 3)“, nicht auf den Katalog des Abs 2, betrifft aber Volljährige. Das Modell
  wendet den Satz bei lit d an, deren Merkmal der Behinderung dem des § 2 Abs 1 lit c entspricht.
* Lit d: „dies gilt nicht für Vollwaisen, die Personen im Sinne des § 1 Z 3 und Z 4 des Strafvollzugsgesetzes“ kann nur den
  Zusatz zum Haushalt oder den ganzen Anspruch aus lit d meinen. Das Modell schließt den Anspruch aus: AB 292 BlgNR XXVI. GP:
  ‚soll ein Eigenanspruch der betroffenen Personen ausgeschlossen werden‘. Außerhalb von lit d ordnet der Wortlaut für die
  Vollwaise nichts an, der Satz der Materialien spricht aber gegen ein `ja`: `offen`.
* Eine Vollwaise, deren Unterhalt zur Gänze die öffentliche Hand trägt: Außer in lit d nennt § 6 Abs 1 und 2 keinen Ausschluss,
  VwGH Ro 2020/16/0048 spricht allgemein vom Unterhalt ‚einer Person‘; das Ergebnis ist `offen` (wie `FLAG.Waisen.anspruch`,
  das dafür bei Minderjährigen `none` gibt).
* § 2 Abs 10 Satz 3 nimmt „Personen, deren Kind“ erheblich behindert ist aus; ob das die erheblich behinderte Person mit
  Eigenanspruch selbst erfasst, sagt der Wortlaut nicht: `offen`.
* Die Angabe `erheblichBehindert` ist die Feststellung nach § 8 Abs 5 und 6 (`FLAG.Ausschluss`, `FLAG.ErhoehteBeihilfe`).
* § 5 Abs 3 („für Kinder, die sich ständig im Ausland aufhalten“) gilt neben dem Wohnsitz nach § 6 Abs 1 lit a. Nach § 53 Abs 1
  steht der Aufenthalt in einem EWR-Staat dem in Österreich gleich; für die Schweiz bleibt das Ergebnis `offen`.
* Alle Angaben meinen den abgefragten Monat: Die Beihilfe läuft bis zum Ende des Monats, in dem eine Voraussetzung wegfällt
  oder ein Ausschließungsgrund hinzukommt (§ 10 Abs 2), ein neuer Ausschluss ist also erst ab dem Folgemonat anzugeben.
* „Vollendung“ eines Lebensjahres und die Monate: wie in `FLAG.Verlaengerung`.

**Wortlautfrage ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 6 Abs 7 lit c und d verweisen für die
COVID-19-Verlängerung auf „Abs. 1 lit. c bis f“; § 6 Abs 1 hat nur die lit a bis c. Gemeint ist offenbar der Katalog des
Abs 2. Die Verlängerung wird nicht gerechnet, nur als `offen` geführt, wo das Feld `covidMoeglich` gesetzt ist.

## Befunde

* **Eigener Haushalt hebt die Unterhaltsbedingung auf (`litD_haushalt_statt_unterhalt`):** Bei lit d kommt es für eine Person mit
  eigenem Haushalt nicht darauf an, ob die öffentliche Hand den Unterhalt ganz trägt.
* **Vollwaise im Strafvollzug (`strafvollzug_vollwaise_nie_ja`):** § 6 Abs 6 nimmt nur die Kinder des Abs 5 aus, lit d
  schließt selbst aus. In den anderen Buchstaben gibt das Modell nie `ja`, weil die Materialien den Eigenanspruch ausschließen
  wollen; ob sie auch `nein` rechtfertigen, ist offen. Deckt die öffentliche Hand den ganzen Unterhalt, vgl. VwGH Ro
  2020/16/0048.
* **Über 25 nur noch lit d (`ab25_nur_litD`).**

## Nicht modelliert

* § 6 Abs 1 und 4 bis 6 für Minderjährige: `FLAG.Waisen`. Höhe der Beihilfe (§ 8): `FLAG.Familienbeihilfe`.
* Die COVID-19-Verlängerung (§ 6 Abs 7), außer dem `offen` bei überschrittener Altersgrenze; die Verlängerung der
  Studiendauer (lit b) fehlt ganz, `inStudienzeit` ist ohne sie zu beurteilen.
* Die Feststellung der erheblichen Behinderung und der Erwerbsunfähigkeit (§ 8 Abs 5 und 6), Antrag und Auszahlung (§§ 10 bis 14).
* Der Studienwechsel nach § 17 StudFG (in der Eingabe `inStudienzeit`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Abs 2, 3 und 5 FLAG 1967: volljährige Vollwaisen und Kinder ohne überwiegenden Unterhalt der Eltern | `strafvollzug_vollwaise_nie_ja`, `ab25_nur_litD`

namespace AustrianLawLean.FLAG.WaisenVolljaehrig

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.FLAG.Kalender
open AustrianLawLean.FLAG.Verlaengerung (Lage mitAltersgrenze Dienstfall Elternfall Langstudium Hilfsfall Erwerbsunfaehigkeit)
open AustrianLawLean.FLAG.Ueberbrueckung (Folge)
open AustrianLawLean.FLAG.Waisen (AnspruchLage vollwaise)

/-- Angaben zu lit a. `inStudienzeit`: die Studiendauer nach § 2 Abs 1 lit b (`FLAG.Studienzeit.studienzeit`). -/
structure Ausbildungsfall where
  /-- Wird die Person im abgefragten Monat für einen Beruf ausgebildet? -/
  inBerufsausbildung : Wertung
  /-- Besuch einer in § 3 StudFG genannten Einrichtung. -/
  studium : Bool
  inStudienzeit : Wertung
  erstesStudienjahr : Bool
  /-- Nachweis für ein vorhergehendes Studienjahr (§ 2 Abs 1 lit b, `FLAG.Studienzeit.nachweisErbracht`). -/
  leistungsnachweis : Bool

/-- Angaben zu lit d. -/
structure Behinderungsfall where
  erwerb : Erwerbsunfaehigkeit
  eigenstaendigerHaushalt : Wertung

/-- Umstände der Person, die für jeden Buchstaben gelten. -/
structure Person where
  /-- Erheblich behindert (§ 8 Abs 5), für lit b und g und für § 2 Abs 10 Satz 3. -/
  erheblichBehindert : Bool
  /-- § 5 Abs 3 und § 53 Abs 1: wo sich die Person ständig aufhält. -/
  aufenthalt : Ausland.Aufenthalt

/-- Der Buchstabe des § 6 Abs 2 mit seinen Tatsachen. In `Dienstfall.litLBezogenVor24` ist hier die Beihilfe nach lit k gemeint
    (§ 6 Abs 2 lit f letzter Satz). -/
inductive Grund where
  /-- lit a: Berufsausbildung. -/
  | ausbildung (f : Ausbildungsfall)
  /-- lit b: nach Abschluss der Schulausbildung. -/
  | nachSchule (abschluss : Option Datum) (folge : Folge)
  /-- lit c: zwischen Dienstende und Ausbildung. -/
  | nachDienst (dienstEnde : Datum) (folge : Folge)
  /-- lit d: dauernd außerstande, sich selbst den Unterhalt zu verschaffen. -/
  | erwerbsunfaehig (f : Behinderungsfall)
  /-- lit f: Verlängerung nach Präsenz-, Ausbildungs- oder Zivildienst. -/
  | dienstVerlaengerung (f : Dienstfall)
  /-- lit g: erheblich behindert, in Ausbildung. -/
  | behindertInAusbildung (inBerufsausbildung : Wertung)
  /-- lit h: Kind oder Schwangerschaft. -/
  | elternschaft (f : Elternfall)
  /-- lit i: Studium mit zehn oder mehr Semestern. -/
  | langstudium (f : Langstudium)
  /-- lit j: freiwillige praktische Hilfstätigkeit. -/
  | hilfstaetigkeit (f : Hilfsfall)
  /-- lit k: Teilnahme an einem Freiwilligendienst. -/
  | freiwilligendienst (t : FreiwG.Dienste.Taetigkeit)

/-! ## Die Buchstaben -/

/-- § 6 Abs 2 lit a: unter 24 in Berufsausbildung; bei Studierenden in der Studiendauer und ab dem zweiten Studienjahr mit
    Leistungsnachweis (§ 2 Abs 1 lit b zweiter bis letzter Satz).

    @key 10008220/p6/abs2/lita -/
def litA (l : Lage) (f : Ausbildungsfall) : Option Wertung :=
  let studium := if f.studium then
      f.inStudienzeit.und (Wertung.ofBool (f.erstesStudienjahr || f.leistungsnachweis))
    else .ja
  mitAltersgrenze l 24 (f.inBerufsausbildung.und studium)

/-- § 6 Abs 2 lit g: erheblich behindert, unter 25, in Berufsausbildung; die Sätze des § 2 Abs 1 lit b zur Studiendauer und zum
    Leistungsnachweis gelten nicht.

    @key 10008220/p6/abs2/litg -/
def litG (l : Lage) (erheblichBehindert : Bool) (inBerufsausbildung : Wertung) : Option Wertung :=
  mitAltersgrenze l 25 ((Wertung.ofBool erheblichBehindert).und inBerufsausbildung)

/-- § 6 Abs 2 lit d: wie § 2 Abs 1 lit c. Trägt die öffentliche Hand den Unterhalt ganz, braucht es einen eigenständigen
    Haushalt; im Strafvollzug kein Anspruch.

    @key 10008220/p6/abs2/litd -/
def litD (l : Lage) (w : AnspruchLage) (f : Behinderungsfall) : Option Wertung :=
  (Verlaengerung.litC l f.erwerb).map fun c =>
    c.und (if w.strafvollzug then .nein
      else if w.unterhaltGanzOeffentlich then f.eigenstaendigerHaushalt else .ja)

/-- § 6 Abs 2 lit k: unter 24, Teilnahme an einem Dienst der sublit aa bis dd. § 6 Abs 7 nennt lit k nicht.

    @key 10008220/p6/abs2/litk -/
def litK (l : Lage) (t : FreiwG.Dienste.Taetigkeit) : Option Wertung :=
  mitAltersgrenze { l with covidMoeglich := false } 24 (Wertung.ofBool (Freiwilligendienst.taetigkeitLitL t))

/-- Der Buchstabe allein, ohne die Voraussetzungen des Abs 1.

    @key 10008220/p6/abs2/litb
    @key 10008220/p6/abs2/litc
    @key 10008220/p6/abs2/litf
    @key 10008220/p6/abs2/lith
    @key 10008220/p6/abs2/liti
    @key 10008220/p6/abs2/litj -/
def buchstabe (l : Lage) (w : AnspruchLage) (p : Person) : Grund → Option Wertung
  | .ausbildung f => litA l f
  | .nachSchule a folge => Ueberbrueckung.litD l p.erheblichBehindert a folge
  | .nachDienst ende folge => Ueberbrueckung.litE l ende folge
  | .erwerbsunfaehig f => litD l w f
  | .dienstVerlaengerung f => Verlaengerung.litG l f
  | .behindertInAusbildung a => litG l p.erheblichBehindert a
  | .elternschaft f => Verlaengerung.litI l f
  | .langstudium f => Verlaengerung.litJ l f
  | .hilfstaetigkeit f => Verlaengerung.litK l f
  | .freiwilligendienst t => litK l t

/-- Lit d setzt mehr voraus als eine erhebliche Behinderung. -/
def Grund.istLitD : Grund → Bool
  | .erwerbsunfaehig _ => true
  | _ => false

/-! ## Wer wie eine Vollwaise steht, und die Voraussetzungen des Abs 1 -/

/-- § 6 Abs 4 und 5: Steht die Person wie eine Vollwaise? Vollwaise; oder die Eltern leisten nicht überwiegend Unterhalt, kein
    Strafvollzug, und der Unterhalt wird nicht ganz öffentlich getragen (Satz 1) oder die Person fällt unter lit d und führt einen
    eigenständigen Haushalt (Satz 2, dort ohne diese Bedingung).

    @key 10008220/p6/abs5/satz1
    @key 10008220/p6/abs5/satz2 -/
def wieVollwaise (w : AnspruchLage) (g : Grund) : Wertung :=
  if vollwaise w.vater w.mutter then .ja
  else if w.elternLeistenUeberwiegend || w.strafvollzug then .nein
  else if !w.unterhaltGanzOeffentlich then .ja
  else match g with
    | .erwerbsunfaehig f => f.eigenstaendigerHaushalt
    | _ => .nein

/-- Eine Vollwaise, deren Unterhalt ganz die öffentliche Hand trägt oder die im Strafvollzug ist: außerhalb von lit d offen
    (siehe Lesarten). -/
def unterhaltVorbehalt (w : AnspruchLage) : Grund → Wertung
  | .erwerbsunfaehig _ => .ja
  | _ => if vollwaise w.vater w.mutter && (w.unterhaltGanzOeffentlich || w.strafvollzug) then .offen else .ja

/-- Der Ort: § 6 Abs 1 lit a mit § 2 Abs 8 verlangt Wohnsitz oder gewöhnlichen Aufenthalt und Lebensmittelpunkt im Inland
    (`inland`), § 5 Abs 3 schließt den ständigen Aufenthalt im Ausland aus. Für den EWR hält § 53 Abs 1 Satz 2 den Aufenthalt
    dem Inland gleich, aber nur ‚nach Maßgabe‘ der Koordinierung (Verordnung (EG) 883/2004, für die Schweiz über das
    Freizügigkeitsabkommen mit der EU): fehlen dort die Inlandsmerkmale, bleibt es offen. -/
def aufenthaltErgebnis (inland : Bool) : Ausland.Aufenthalt → Wertung
  | .inland => Wertung.ofBool inland
  | .ewrStaat => if inland then .ja else .offen
  | .schweiz => .offen
  | .drittstaat => .nein

/-- Die gemeinsamen Voraussetzungen des Abs 1 mit § 5 Abs 3; der EWR-Aufenthalt wird nach § 53 Abs 1 Satz 2 nicht wie ein
    Drittstaat behandelt.

    @key 10008220/p53/abs1/satz2 -/
def abs1 (w : AnspruchLage) (p : Person) : Wertung :=
  (Wertung.ofBool (w.staatsangehoerigkeitErfuellt && !w.unterhaltVomEhegattenZuLeisten && !w.andererPersonZuGewaehren)).und
    (aufenthaltErgebnis (w.wohnsitzOderAufenthaltInland && w.lebensmittelpunktInland) p.aufenthalt)

/-- § 2 Abs 10 Satz 2 und 3: Grundversorgung schließt aus; bei erheblicher Behinderung offen. -/
def grundversorgungErgebnis (w : AnspruchLage) (erheblichBehindert : Bool) : Wertung :=
  if !w.grundversorgung then .ja else if erheblichBehindert then .offen else .nein

/-- § 4 Abs 1: Ein Anspruch auf eine ausländische Beihilfe schließt aus (Drittstaat) oder lässt die Frage offen (EU, EWR,
    Schweiz: Verordnung (EG) 883/2004, `FLAG.Ausland`). -/
def auslandErgebnis : Option Ausland.Beihilfenstaat → Wertung → Wertung
  | none, x => x
  | some .drittstaat, _ => .nein
  | some .euEwrSchweiz, x => x.und .offen

/-- § 6 Abs 2 mit Abs 1, 4 und 5: Anspruch einer volljährigen Person aus dem Buchstaben `g` im Monat des Stichtags. `none`: vor
    dem 1. Jänner 2026, nicht volljährig (dann `FLAG.Waisen.anspruch`), Grundversorgung vor dem 17. Oktober 2026. `nein` heißt
    ‚aus diesem Buchstaben nicht‘.

    @key 10008220/p6/abs2/satz1 -/
def anspruch (l : Lage) (w : AnspruchLage) (p : Person) (g : Grund) : Option Wertung :=
  if l.stichtag.lt Waisen.abFassung || !w.volljaehrig || !l.ab 18 ||
      (w.grundversorgung && l.stichtag.lt Waisen.abGrundversorgung) then none
  else (buchstabe l w p g).map fun b =>
    auslandErgebnis w.auslandsbeihilfeAnspruch
      ((((b.und (wieVollwaise w g)).und (unterhaltVorbehalt w g)).und (abs1 w p)).und
        (grundversorgungErgebnis w (p.erheblichBehindert || g.istLitD)))

/-! ## Einkommen (Abs 3) -/

/-- § 6 Abs 3 Satz 4 lit a bis d: Außer Ansatz bleiben Einkommen außerhalb der Anspruchszeiträume, Lehrlingsentschädigungen,
    Waisenpensionen und Ausgleichs- oder Ergänzungszulagen (dieselbe Aufteilung wie § 5 Abs 1, `FLAG.Ausschluss.massgeblich`).
    Danach die Kürzung der Jahresbeihilfe nach § 8 Abs 2 und 4 (Satz 2); `none`, wenn die Teilbeträge nicht passen oder vor 2026.

    @key 10008220/p6/abs3/satz4
    @key 10008220/p6/abs3/lita
    @key 10008220/p6/abs3/litb
    @key 10008220/p6/abs3/litc
    @key 10008220/p6/abs3/litd -/
def jahresbeihilfeNachEinkommenCent (jahr beihilfeCent : Nat) (e : Ausschluss.Jahreseinkommen) (jahrNachNeunzehntem : Bool) :
    Option Nat :=
  (Ausschluss.massgeblich jahr e).map fun x => Waisen.jahresbeihilfeCent beihilfeCent x jahrNachNeunzehntem

/-! ## Sätze -/

private theorem und_nein (a : Wertung) : a.und .nein = .nein := by cases a <;> rfl
private theorem nein_und (a : Wertung) : Wertung.nein.und a = .nein := by cases a <;> rfl

/-- **Satz (Eigener Haushalt statt Unterhaltsbedingung, ausgewiesen: entfaltet die Definition):** Führt die Person sicher einen eigenständigen Haushalt, ist das
    Ergebnis der lit d dasselbe, ob die öffentliche Hand den Unterhalt ganz trägt oder nicht; für jeden Monat und jede
    Behinderung.

    **Rechtsprechungssatz** (VwGH Ro 2019/16/0015, `ECLI:AT:VWGH:2021:RO2019160015.J08`): Bei eigenständiger Haushaltsführung
    steht auch die Mindestsicherung, also Unterhalt aus öffentlichen Mitteln, nicht entgegen. -/
theorem litD_haushalt_statt_unterhalt (l : Lage) (w : AnspruchLage) (e : Erwerbsunfaehigkeit) :
    litD l { w with unterhaltGanzOeffentlich := true } ⟨e, .ja⟩ =
      litD l { w with unterhaltGanzOeffentlich := false } ⟨e, .ja⟩ := by
  simp [litD]

/-- **Satz (ohne eigenen Haushalt):** Trägt die öffentliche Hand den Unterhalt ganz und führt die Person keinen eigenständigen
    Haushalt, gibt lit d nie `ja`. -/
theorem litD_ohne_haushalt_nie_ja (l : Lage) (w : AnspruchLage) (e : Erwerbsunfaehigkeit)
    (h : w.unterhaltGanzOeffentlich = true) : litD l w ⟨e, .nein⟩ ≠ some .ja := by
  unfold litD
  cases hc : Verlaengerung.litC l e with
  | none => simp
  | some c =>
    cases w.strafvollzug <;> simp [h, und_nein]

private theorem und_offen_ne_ja (a : Wertung) : a.und .offen ≠ .ja := by cases a <;> decide
private theorem und_ne_ja (a b : Wertung) (h : a ≠ .ja) : a.und b ≠ .ja := by cases a <;> cases b <;> simp_all [Wertung.und]

/-- **Satz (Vollwaise im Strafvollzug):** Außerhalb von lit d gibt das Modell ihr nie `ja`. -/
theorem strafvollzug_vollwaise_nie_ja (l : Lage) (w : AnspruchLage) (p : Person) (g : Grund)
    (hv : vollwaise w.vater w.mutter = true) (hs : w.strafvollzug = true) (hg : g.istLitD = false) :
    anspruch l w p g ≠ some .ja := by
  have hu : unterhaltVorbehalt w g = .offen := by
    cases g <;> simp_all [unterhaltVorbehalt, Grund.istLitD]
  have key : ∀ b : Wertung, auslandErgebnis w.auslandsbeihilfeAnspruch
      ((((b.und (wieVollwaise w g)).und (unterhaltVorbehalt w g)).und (abs1 w p)).und
        (grundversorgungErgebnis w (p.erheblichBehindert || g.istLitD))) ≠ .ja := by
    intro b
    have h := und_ne_ja _ (grundversorgungErgebnis w (p.erheblichBehindert || g.istLitD))
      (und_ne_ja _ (abs1 w p) (hu ▸ und_offen_ne_ja (b.und (wieVollwaise w g))))
    unfold auslandErgebnis
    split
    · exact h
    · decide
    · exact und_ne_ja _ _ h
  unfold anspruch
  split
  · simp
  · cases buchstabe l w p g with
    | none => simp
    | some b => simpa using key b

private theorem bis_mono (l : Lage) (n : Nat) (h : l.bis 25 = false)
    (hm : vollendungsmonat l.r l.geb n ≤ vollendungsmonat l.r l.geb 25) : l.bis n = false := by
  simp only [Lage.bis, altersgrenzeImMonat, decide_eq_false_iff_not] at h ⊢
  omega

private theorem deckel_nie_ja (l : Lage) (n : Nat) (x : Wertung) (h : l.bis n = false) :
    mitAltersgrenze l n x ≠ some .ja :=
  Verlaengerung.mitAltersgrenze_nie_ja l n x h

private theorem ite_ne_ja {c : Prop} [Decidable c] {a b : Option Wertung} (ha : a ≠ some .ja) (hb : b ≠ some .ja) :
    ite c a b ≠ some .ja := by
  split <;> assumption

/-- **Satz (nach 25):** Ist das 25. Lebensjahr vor dem abgefragten Monat vollendet, gibt kein Buchstabe außer lit d `ja`.
    `h24`: Das 24. Lebensjahr wird nicht nach dem 25. vollendet (im Beispiel unten durch Rechnen erfüllt). -/
theorem ab25_nur_litD (l : Lage) (w : AnspruchLage) (p : Person) (g : Grund) (h : l.bis 25 = false)
    (h24 : vollendungsmonat l.r l.geb 24 ≤ vollendungsmonat l.r l.geb 25)
    (hg : ∀ f, g ≠ .erwerbsunfaehig f) : buchstabe l w p g ≠ some .ja := by
  have h4 : l.bis 24 = false := bis_mono l 24 h h24
  cases g with
  | erwerbsunfaehig f => exact absurd rfl (hg f)
  | ausbildung f => exact deckel_nie_ja l 24 _ h4
  | nachSchule a folge =>
    show Ueberbrueckung.litD l p.erheblichBehindert a folge ≠ some .ja
    cases p.erheblichBehindert
    · exact deckel_nie_ja l 24 _ h4
    · exact deckel_nie_ja l 25 _ h
  | nachDienst ende folge => exact deckel_nie_ja l 24 _ h4
  | dienstVerlaengerung f =>
    exact ite_ne_ja (deckel_nie_ja l 25 _ h) (deckel_nie_ja l 25 _ h)
  | behindertInAusbildung a => exact deckel_nie_ja l 25 _ h
  | elternschaft f =>
    exact ite_ne_ja (deckel_nie_ja l 25 _ h) (deckel_nie_ja l 25 _ h)
  | langstudium f => exact deckel_nie_ja l 25 _ h
  | hilfstaetigkeit f =>
    exact ite_ne_ja (deckel_nie_ja { l with covidMoeglich := false } 25 _ h)
      (deckel_nie_ja { l with covidMoeglich := false } 25 _ h)
  | freiwilligendienst t => exact deckel_nie_ja { l with covidMoeglich := false } 24 _ h4

/-! ## Beispiele -/

/-- Muster: geboren 15. März 2005, abgefragt 1. Dezember 2026. -/
def musterLage : Lage := ⟨.amGeburtstag, ⟨2005, 3, 15⟩, ⟨2026, 12, 1⟩, false⟩

/-- Muster: volljährige Vollwaise ohne Ausschlussgrund. -/
def musterWaise : AnspruchLage :=
  ⟨.verstorben, .unbekannt, false, false, true, true, false, false, false, true, none, true, false⟩

/-- Muster: nicht erheblich behindert, ständig im Inland. -/
def musterPerson : Person := ⟨false, .inland⟩

/-- Muster: erheblich behindert. -/
def musterBehindert : Person := ⟨true, .inland⟩

/-- Muster: Studium im zweiten Jahr mit Nachweis. -/
def musterStudium : Ausbildungsfall := ⟨.ja, true, .ja, false, true⟩

/-- lit a an den Grenzen: mit Nachweis `ja`; ohne Nachweis im zweiten Jahr `nein`, im ersten Jahr `ja`; Studienzeit überschritten
    `nein`; die Lehre braucht keinen Nachweis; 24 im März 2029: im März noch, im April nicht mehr. -/
example :
    anspruch musterLage musterWaise musterPerson (.ausbildung musterStudium) = some .ja ∧
    anspruch musterLage musterWaise musterPerson (.ausbildung { musterStudium with leistungsnachweis := false }) = some .nein ∧
    anspruch musterLage musterWaise musterPerson (.ausbildung { musterStudium with leistungsnachweis := false, erstesStudienjahr := true })
      = some .ja ∧
    anspruch musterLage musterWaise musterPerson (.ausbildung { musterStudium with inStudienzeit := .nein }) = some .nein ∧
    anspruch musterLage musterWaise musterPerson (.ausbildung ⟨.ja, false, .nein, false, false⟩) = some .ja ∧
    anspruch { musterLage with stichtag := ⟨2029, 3, 31⟩ } musterWaise musterPerson (.ausbildung musterStudium) = some .ja ∧
    anspruch { musterLage with stichtag := ⟨2029, 4, 1⟩ } musterWaise musterPerson (.ausbildung musterStudium) = some .nein ∧
    anspruch { musterLage with stichtag := ⟨2025, 12, 31⟩ } musterWaise musterPerson (.ausbildung musterStudium) = none ∧
    anspruch musterLage { musterWaise with volljaehrig := false } musterPerson (.ausbildung musterStudium) = none := by
  decide

/-- Die gemeinsamen Voraussetzungen: andere Person bekommt die Beihilfe, Ehegattenunterhalt, kein Inland: `nein`. Ein
    Kind, dessen Eltern nicht überwiegend zahlen, steht wie die Waise; zahlen sie überwiegend, nicht. Vollwaise im
    Strafvollzug `offen`; ständiger Aufenthalt im Drittstaat `nein`, im EWR wie im Inland, in der Schweiz `offen`; Grundversorgung bei erheblicher Behinderung `offen`. Ausländische Beihilfe:
    Drittstaat `nein`, Schweiz `offen`. Voll öffentlich erhalten: bei der Vollwaise `offen`, sonst `nein`. Wer in einem
    EWR-Staat oder der Schweiz studiert und keinen Wohnsitz im Inland hat (etwa eine Vollwaise in Deutschland), bekommt
    `offen`, nicht `nein`; im Drittstaat bleibt es `nein`. -/
example :
    let g : Grund := .ausbildung musterStudium
    let k : AnspruchLage := { musterWaise with vater := .lebtBekannt, mutter := .lebtBekannt }
    anspruch musterLage { musterWaise with andererPersonZuGewaehren := true } musterPerson g = some .nein ∧
    anspruch musterLage { musterWaise with unterhaltVomEhegattenZuLeisten := true } musterPerson g = some .nein ∧
    anspruch musterLage { musterWaise with wohnsitzOderAufenthaltInland := false } musterPerson g = some .nein ∧
    anspruch musterLage k musterPerson g = some .ja ∧
    anspruch musterLage { k with elternLeistenUeberwiegend := true } musterPerson g = some .nein ∧
    anspruch musterLage { k with strafvollzug := true } musterPerson g = some .nein ∧
    anspruch musterLage { musterWaise with strafvollzug := true } musterPerson g = some .offen ∧
    anspruch musterLage musterWaise ⟨false, .drittstaat⟩ g = some .nein ∧
    anspruch musterLage musterWaise ⟨false, .ewrStaat⟩ g = some .ja ∧
    anspruch musterLage musterWaise ⟨false, .schweiz⟩ g = some .offen ∧
    anspruch musterLage { musterWaise with wohnsitzOderAufenthaltInland := false, lebensmittelpunktInland := false }
      ⟨false, .ewrStaat⟩ g = some .offen ∧
    anspruch musterLage { musterWaise with wohnsitzOderAufenthaltInland := false } ⟨false, .schweiz⟩ g = some .offen ∧
    anspruch musterLage { musterWaise with wohnsitzOderAufenthaltInland := false } ⟨false, .drittstaat⟩ g = some .nein ∧
    anspruch musterLage { musterWaise with grundversorgung := true } musterBehindert g = some .offen ∧
    anspruch musterLage { musterWaise with auslandsbeihilfeAnspruch := some .drittstaat } musterPerson g = some .nein ∧
    anspruch musterLage { musterWaise with auslandsbeihilfeAnspruch := some .euEwrSchweiz } musterPerson g = some .offen ∧
    anspruch musterLage { musterWaise with unterhaltGanzOeffentlich := true } musterPerson g = some .offen ∧
    anspruch musterLage { k with unterhaltGanzOeffentlich := true } musterPerson g = some .nein ∧
    anspruch musterLage { musterWaise with grundversorgung := true } musterPerson g = some .nein := by
  decide

/-- lit d: mit 40 Jahren, Behinderung mit 19: eigener Haushalt `ja` auch bei voller öffentlicher Tragung, ohne Haushalt dann
    `nein`, Haushalt ungeklärt `offen`; für das Kind lebender Eltern ebenso (Abs 5 Satz 2); im Strafvollzug `nein`;
    Behinderung mit 22 ohne Ausbildung `nein`. -/
example :
    let l : Lage := ⟨.amGeburtstag, ⟨1986, 3, 15⟩, ⟨2026, 12, 1⟩, false⟩
    let f : Behinderungsfall := ⟨⟨⟨2005, 6, 1⟩, false, .ja⟩, .ja⟩
    let voll : AnspruchLage := { musterWaise with unterhaltGanzOeffentlich := true }
    let k : AnspruchLage := { voll with vater := .lebtBekannt, mutter := .lebtBekannt }
    anspruch l voll musterPerson (.erwerbsunfaehig f) = some .ja ∧
    anspruch l voll musterPerson (.erwerbsunfaehig { f with eigenstaendigerHaushalt := .nein }) = some .nein ∧
    anspruch l voll musterPerson (.erwerbsunfaehig { f with eigenstaendigerHaushalt := .offen }) = some .offen ∧
    anspruch l musterWaise musterPerson (.erwerbsunfaehig { f with eigenstaendigerHaushalt := .nein }) = some .ja ∧
    anspruch l k musterPerson (.erwerbsunfaehig f) = some .ja ∧
    anspruch l k musterPerson (.erwerbsunfaehig { f with eigenstaendigerHaushalt := .nein }) = some .nein ∧
    anspruch l { k with elternLeistenUeberwiegend := true } musterPerson (.erwerbsunfaehig f) = some .nein ∧
    anspruch l { musterWaise with strafvollzug := true } musterPerson (.erwerbsunfaehig f) = some .nein ∧
    anspruch l musterWaise musterPerson (.erwerbsunfaehig { f with erwerb := ⟨⟨2008, 6, 1⟩, false, .ja⟩ }) = some .nein ∧
    anspruch l { musterWaise with grundversorgung := true } musterPerson (.erwerbsunfaehig f) = some .offen := by
  decide

/-- Die übrigen Buchstaben, je ein Fall und seine Grenze. lit b: Matura 20. Juni 2026, im Oktober noch ohne Bedingung, im
    November nur mit Folgeausbildung. lit c: Dienstende 30. September 2026. lit f: Zivildienst, 24 erst 2029: aus lit f nichts.
    lit g: behindert, in Ausbildung. lit k: Freiwilliges Sozialjahr unter 24 `ja`, sonstiges Engagement `nein`, mit 24 vorbei. -/
example :
    anspruch { musterLage with stichtag := ⟨2026, 10, 1⟩ } musterWaise musterPerson (.nachSchule (some ⟨2026, 6, 20⟩) .keine)
      = some .ja ∧
    anspruch { musterLage with stichtag := ⟨2026, 11, 1⟩ } musterWaise musterPerson (.nachSchule (some ⟨2026, 6, 20⟩) .keine)
      = some .nein ∧
    anspruch { musterLage with stichtag := ⟨2026, 11, 1⟩ } musterWaise musterPerson
      (.nachSchule (some ⟨2026, 6, 20⟩) (.begonnen ⟨2027, 3, 1⟩ .ja)) = some .ja ∧
    anspruch musterLage musterWaise musterPerson (.nachDienst ⟨2026, 9, 30⟩ .nochNicht) = some .offen ∧
    anspruch musterLage musterWaise musterPerson (.nachDienst ⟨2026, 9, 30⟩ .keine) = some .nein ∧
    anspruch musterLage musterWaise musterPerson
      (.dienstVerlaengerung ⟨some ⟨2025, 1, 1⟩, false, .ja, false, .nein, false, false⟩) = some .nein ∧
    anspruch musterLage musterWaise musterBehindert (.behindertInAusbildung .ja) = some .ja ∧
    anspruch musterLage musterWaise musterPerson (.behindertInAusbildung .ja) = some .nein ∧
    anspruch musterLage musterWaise musterPerson (.freiwilligendienst (.dienst .sozialjahr)) = some .ja ∧
    anspruch musterLage musterWaise musterPerson (.freiwilligendienst .sonstigesEngagement) = some .nein ∧
    anspruch { musterLage with stichtag := ⟨2029, 4, 1⟩ } musterWaise musterPerson (.freiwilligendienst (.dienst .sozialjahr))
      = some .nein := by
  decide

/-- lit h, i und j, geboren 15. März 2002 (24 im März 2026). -/
example :
    let l : Lage := ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2026, 12, 1⟩, false⟩
    anspruch l musterWaise musterPerson (.elternschaft ⟨.ja, some ⟨2024, 1, 1⟩, false, true, false, .nein⟩) = some .ja ∧
    anspruch l musterWaise musterPerson (.langstudium ⟨2021, 12, false, ⟨2027, 1, 31⟩, .ja⟩) = some .ja ∧
    anspruch l musterWaise musterPerson (.langstudium ⟨2022, 12, false, ⟨2027, 1, 31⟩, .ja⟩) = some .nein ∧
    anspruch l musterWaise musterPerson (.hilfstaetigkeit ⟨8, ⟨2025, 6, 30⟩, true, true, .ja, false, .nein⟩) = some .ja ∧
    anspruch l musterWaise musterPerson (.hilfstaetigkeit ⟨7, ⟨2025, 6, 30⟩, true, true, .ja, false, .nein⟩) = some .nein := by
  decide

/-- Anwendung von `ab25_nur_litD`: geboren 15. März 2000, Dezember 2026, Studium: nicht `ja`. -/
example : buchstabe ⟨.amGeburtstag, ⟨2000, 3, 15⟩, ⟨2026, 12, 1⟩, false⟩ musterWaise musterPerson (.ausbildung musterStudium) ≠ some .ja :=
  ab25_nur_litD _ _ _ _ (by decide) (by decide) (fun _ => by simp)

/-- Anwendung der Sätze zu lit d und zum Strafvollzug. -/
example (l : Lage) (e : Erwerbsunfaehigkeit) :
    litD l { musterWaise with unterhaltGanzOeffentlich := true } ⟨e, .ja⟩ =
      litD l { musterWaise with unterhaltGanzOeffentlich := false } ⟨e, .ja⟩ ∧
    litD l { musterWaise with unterhaltGanzOeffentlich := true } ⟨e, .nein⟩ ≠ some .ja ∧
    anspruch l { musterWaise with strafvollzug := true } musterPerson (.ausbildung musterStudium) ≠ some .ja :=
  ⟨litD_haushalt_statt_unterhalt l musterWaise e, litD_ohne_haushalt_nie_ja l _ e rfl,
    strafvollzug_vollwaise_nie_ja l _ _ _ rfl rfl rfl⟩

/-- Abs 3: 22-jährige Waise mit 3 000 € Jahresbeihilfe, 25 000 € Einkommen, davon 4 000 € Waisenpension und 2 000 € vor dem
    Anspruchszeitraum: maßgeblich 19 000 €, Kürzung um 1 788 €. -/
example : jahresbeihilfeNachEinkommenCent 2026 300000 ⟨25000, 2000, 0, 4000, 0⟩ true = some 121200 ∧
    jahresbeihilfeNachEinkommenCent 2025 300000 ⟨25000, 2000, 0, 4000, 0⟩ true = none := by decide

end AustrianLawLean.FLAG.WaisenVolljaehrig
