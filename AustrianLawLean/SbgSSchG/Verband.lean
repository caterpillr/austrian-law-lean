import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Schischulgesetz: Der Berufs-Schi- und Snowboardlehrerverband (§§ 28 bis 31)

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 26. Dezember 2026, Gesetzesnummer 10001085.
Dokumentnummern: § 28 `LSB40021515`, § 29 `LSB40015433`, § 30 `LSB40021517`, § 31 `LSB40021518`.

* **§ 28 Abs 1 SSchG:** „Die Schi(Snowboard)schulleiter und die in den Salzburger Schi(Snowboard)schulen länger als vier Wochen tätigen
  Lehrkräfte sowie die Schibegleiter und Snowboardbegleiter mit Ausnahme der in Ausübung der EU-Dienstleistungsfreiheit tätigen Schibegleiter
  und Snowboardbegleiter bilden den Salzburger Berufs-Schi- und Snowboardlehrerverband - im folgenden kurz Verband genannt.“
* **§ 29 Abs 1 SSchG:** „Die Mitgliedschaft zum Verband beginnt für den Schi(Snowboard)schulleiter mit der Erteilung der
  Schi(Snowboard)schulbewilligung und für Lehrkräfte mit der Aufnahme ihrer Tätigkeit in einer Salzburger Schi(Snowboard)schule.“ Sie endet
  für Lehrkräfte „mit Ablauf des Kalenderjahres, in das das Ende der letzten vierwöchigen Tätigkeit der Lehrkraft während einer Wintersaison
  fällt.“
* **§ 30 Abs 3 SSchG:** „Ehrenmitglieder und freiwillige Mitglieder besitzen kein Stimmrecht.“
* **§ 30 Abs 4 SSchG:** beschlussfähig mit mindestens einem Drittel der Pflichtmitglieder; in Snowboardangelegenheiten „muß zumindest ein
  Drittel der anwesenden Mitglieder aus dem Kreis der Snowboardschulleiter und Snowboardlehrer kommen“. „Sind zu der für den
  Versammlungsbeginn festgesetzten Zeit nicht die für die Beschlußfähigkeit jeweils erforderlichen Mitglieder vertreten, so ist die
  Vollversammlung nach einer Wartezeit von einer halben Stunde ohne Rücksicht auf die anwesenden Mitglieder beschlußfähig.“ In
  Snowboardangelegenheiten „kann gegen den mehrheitlichen Willen (einfache Stimmenmehrheit) der Mitglieder aus dem Kreis der
  Snowboardschulleiter und Snowboardlehrer ein Beschluß nicht zustandekommen.“
* **§ 30 Abs 6 SSchG:** Vorstand aus zwölf Pflichtmitgliedern: „fünf Mitglieder von den Schischulleitern, zwei Mitglieder von den Staatlich
  geprüften Schilehrern, zwei Mitglieder von den Landesschilehrern, ein Mitglied von den Landesschilehreranwärtern und zwei Mitglieder von den
  Snowboardschulleitern und Snowboardlehrern“, unter Anrechnung des Vorsitzenden und des Stellvertreters bei ihrer Gruppe.
* **§ 30 Abs 7 SSchG:** „Die Funktionsdauer des Vorstandes beträgt vier Jahre.“
* **§ 30 Abs 8 SSchG:** beschlussfähig, „wenn der Vorsitzende (Vorsitzende-Stellvertreter) und mindestens acht Mitglieder anwesend sind“;
  „Bei Stimmengleichheit entscheidet die Stimme des Vorsitzenden.“
* **§ 30 Abs 11 SSchG:** „Der Vorsitzende hat die Vollversammlung spätestens drei Wochen vor dem Termin der Vollversammlung schriftlich
  einzuberufen.“
* **§ 31 Abs 2 SSchG:** Die Satzungen bedürfen der Genehmigung der Landesregierung. „Die Genehmigung darf nur versagt werden, wenn die
  Satzungen gegen gesetzliche Bestimmungen verstoßen.“

**Annahme:** Mindestens zwei Snowboardlehrer oder Snowboardschulleiter sind Pflichtmitglieder. Sonst gilt nach § 36 Abs 8 Satz 2 noch § 30 in
der Fassung vor LGBl Nr 73/1998, die hier nicht gerechnet wird (`SbgSSchG.Uebergang.neuerParagraph30Anwendbar`).

## Geltungsbeginn

§§ 28, 30 und 31 gelten in der heutigen Fassung seit 1. 12. 2018, § 29 seit 31. 12. 2013; davor geben die Funktionen mit Stichtag `none`; die Funktionen ohne Datumseingabe gelten nur für diese Fassung. Die früheren
Fassungen des § 30 (1998 bis 30. 11. 2018) hatten bei Beschlussfähigkeit, Vorstand, Funktionsdauer und Ladungsfrist dieselben Zahlen. Bis
30. 12. 2013 begann die Pflichtmitgliedschaft einer Lehrkraft nach § 29 Abs 1 erst ‚nach einer mindestens vierwöchigen Tätigkeit‘.

## Rechtsprechung

Zu §§ 28 bis 31 wurde in den gelesenen Entscheidungen keine Aussage gefunden. Abfragen im RIS am 28. 12. 2026: VwGH, Norm »Slbg SchischulG 1989«, 21 Einträge zu 8 Geschäftszahlen; gelesen sind Ro 2020/10/0024,
2013/10/0260, AW 2013/10/0063, 2007/08/0240 und 2000/10/0057, nicht gelesen die drei Entscheidungen aus 1991 und 1994 (zur Rechtslage vor
1998). LVwG Salzburg, Norm »Slbg SchischulG 1989«: 2 Einträge; 405-10/134/1/6-2017 (Rechtssatz) betrifft eine Auskunft nach dem
Auskunftspflichtgesetz, nicht die hier modellierten Regeln.

## Befunde

* **Nach einer halben Stunde genügt jede Zahl** (`halbeStunde_hebt_beides_auf`): Auch das Drittel aus dem Snowboardbereich muss dann nicht mehr
  anwesend sein. Gegen die Mehrheit dieser Gruppe kommt trotzdem kein Beschluss in ihren Angelegenheiten zustande
  (`snowboard_mehrheit_sperrt`).
* **Stimmengleichheit wirkt in den beiden Organen verschieden** (`gleichstand_versammlung_vorstand`): In der Vollversammlung ist sie keine
  einfache Mehrheit, im Vorstand entscheidet die Stimme des Vorsitzenden.

## Nicht modelliert

* Die Aufgaben (§ 28 Abs 2, § 28a), Anhörung und AVG (§ 28 Abs 3 und 4), der Beitrag (§ 29 Abs 4: ohne Zahl), Mitteilungspflichten
  (§ 29 Abs 5 und 6), Sachverständige (§ 30 Abs 9), die Vertretung nach außen (§ 30 Abs 11 erster und zweiter Satz), der Inhalt der
  Satzungen (§ 31 Abs 1) und ihre Kundmachung (Abs 3).
* Die freiwillige Aufnahme und die Ehrenmitgliedschaft als Verfahren (§ 29 Abs 2 und 3, beide Ermessen).
* Ob eine Angelegenheit „überwiegend oder ausschließlich“ den Snowboardbereich betrifft: Eingabe.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 28 Abs 1 zählt nur Lehrkräfte mit, die „länger als vier Wochen“ tätig sind; § 29 Abs 1 lässt ihre Mitgliedschaft seit 31. 12. 2013
  „mit der Aufnahme ihrer Tätigkeit“ beginnen. Das Modell gibt bis 28 Tage `offen`.
* § 29 Abs 1 nennt für das Erlöschen der Bewilligung „§ 15 Abs 4 bzw § 15a Abs 4“; das Erlöschen der Schischulbewilligung steht heute in
  § 15 Abs 1, nicht in Abs 4. Für Schulleiter sind Beginn und Ende der Mitgliedschaft nicht gerechnet.
* Die Mitgliedschaft endet nach § 29 Abs 1 nach der „letzten vierwöchigen Tätigkeit“. Für eine Lehrkraft, die nie vier Wochen tätig war,
  nennt der Satz kein Ende; `lehrkraftMitgliedBis` setzt eine solche Tätigkeit voraus.

@nicht-modelliert 10001085/p28/abs2: Aufgaben des Verbandes (Aufzählung ohne eigene Entscheidung).
@nicht-modelliert 10001085/p28/abs3: Anhörung vor Verordnungen; eine Rechtsfolge ihres Unterbleibens nennt der Satz nicht.
@nicht-modelliert 10001085/p28/abs4: Anwendung des AVG.
@nicht-modelliert 10001085/p29/abs2: Freiwillige Aufnahme durch den Vorstand; Ermessen. Die Folgen stehen in `Art`.
@nicht-modelliert 10001085/p29/abs4/satz2: Bemessung der Beitragshöhe durch den Verband; Ermessen.
@nicht-modelliert 10001085/p29/abs4/satz3: Einforderung rückständiger Beiträge im ordentlichen Rechtsweg.
@nicht-modelliert 10001085/p30/abs2/satz1: Zusammensetzung der Vollversammlung; die Mitgliedschaft steht in § 29.
@nicht-modelliert 10001085/p30/abs3/satz1: Persönliche Ausübung des Stimmrechts.
@nicht-modelliert 10001085/p30/abs3/satz3: Vorsitz in der Vollversammlung bis zur Neuwahl.
@nicht-modelliert 10001085/p30/abs7/satz2: Zeitpunkt der Nachwahlen.
@nicht-modelliert 10001085/p30/abs7/satz3: Vorläufige Berufung eines Vorstandsmitglieds; Ermessen der Gruppe.
@nicht-modelliert 10001085/p29/abs3: Ehrenmitgliedschaft; Ermessen. Die Folgen stehen in `Art`.
@nicht-modelliert 10001085/p29/abs5: Mitteilungs- und Auskunftspflicht ohne genannte Voraussetzung.
@nicht-modelliert 10001085/p29/abs6: Datenübermittlung durch den Krankenversicherungsträger und Zweckbindung.
@nicht-modelliert 10001085/p30/abs1: Aufzählung der Organe.
@nicht-modelliert 10001085/p30/abs9: Beiziehung von Sachverständigen; Ermessen.
@nicht-modelliert 10001085/p30/abs11/satz1: Vertretung nach außen.
@nicht-modelliert 10001085/p30/abs11/satz2: Vertretung im Verhinderungsfall.
@nicht-modelliert 10001085/p30/abs11/satz4: Vorsitzführung.
@nicht-modelliert 10001085/p30/abs11/satz5: Mitgliederkartei.
@nicht-modelliert 10001085/p31/abs1: Mindestinhalt der Satzungen (Katalog).
@nicht-modelliert 10001085/p31/abs2: Genehmigung mit dem einen Versagungsgrund Gesetzesverstoß; nichts zu rechnen.
@nicht-modelliert 10001085/p31/abs3: Kundmachung der Satzungen.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28 bis 31 Salzburger Schischulgesetz (Berufs-Schi- und Snowboardlehrerverband: Mitgliedschaft, Beschlüsse, Vorstand) | `halbeStunde_hebt_beides_auf`, `snowboard_mehrheit_sperrt`, `gleichstand_versammlung_vorstand`

namespace AustrianLawLean.SbgSSchG.Verband

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Inkrafttreten der letzten Fassung von § 28 und § 30 (LGBl Nr 76/2018). -/
def inkraft2018 : Datum := ⟨2018, 12, 1⟩

/-- Inkrafttreten der geltenden Fassung des § 29 (LGBl Nr 103/2013). -/
def inkraft29 : Datum := ⟨2013, 12, 31⟩

/-! ## Mitgliedschaft (§§ 28 Abs 1, 29) -/

/-- Wer in § 28 Abs 1 genannt ist, und was sonst in Frage kommt. -/
inductive Person where
  /-- Schischulleiter oder Snowboardschulleiter. -/
  | schulleiter
  /-- Lehrkraft einer Salzburger Schi- oder Snowboardschule, mit der Dauer der Tätigkeit in Tagen. -/
  | lehrkraft (tageTaetig : Nat)
  /-- Schi- oder Snowboardbegleiter; `dienstleistung`: in Ausübung der EU-Dienstleistungsfreiheit tätig. -/
  | begleiter (dienstleistung : Bool)
  deriving DecidableEq, Repr

/-- § 28 Abs 1: Bildet die Person den Verband mit (Pflichtmitglied)? Für Lehrkräfte verlangt § 28 Abs 1 eine Tätigkeit „länger als vier
    Wochen“, § 29 Abs 1 lässt die Mitgliedschaft aber schon „mit der Aufnahme ihrer Tätigkeit“ beginnen: Bis 28 Tage ist das Ergebnis
    darum `offen`. `none` vor dem 1. 12. 2018.

    @key 10001085/p28/abs1 -/
def pflichtmitglied (tag : Datum) : Person → Option Wertung
  | p =>
    if Datum.lt tag inkraft2018 then none
    else some <| match p with
      | .schulleiter => ja
      | .lehrkraft tage => if 28 < tage then ja else offen
      | .begleiter dienstleistung => ofBool (!dienstleistung)

/-- § 29 Abs 1 Satz 2: Bis wann dauert die Mitgliedschaft einer Lehrkraft? Bis zum Ablauf des Kalenderjahres, in das das Ende der letzten
    vierwöchigen Tätigkeit während einer Wintersaison fällt (`ende`). `none` vor dem 31. 12. 2013.

    @key 10001085/p29/abs1 -/
def lehrkraftMitgliedBis (ende : Datum) : Option Datum :=
  if Datum.lt ende inkraft29 then none else some ⟨ende.jahr, 12, 31⟩

/-- § 29 Abs 1 Satz 2: Ist die Lehrkraft am `tag` noch Mitglied? -/
def lehrkraftNochMitglied (ende tag : Datum) : Option Bool :=
  (lehrkraftMitgliedBis ende).map (Datum.le tag)

/-- Die Art der Mitgliedschaft in der Vollversammlung. -/
inductive Art where
  | pflicht
  /-- Auf Antrag vom Vorstand aufgenommen (§ 29 Abs 2). -/
  | freiwillig
  /-- Ehrenmitglied (§ 29 Abs 3). -/
  | ehren
  deriving DecidableEq, Repr

/-- § 30 Abs 3 Satz 2: Stimmrecht in der Vollversammlung.

    @key 10001085/p30/abs3/satz2 -/
def Art.stimmberechtigt : Art → Bool
  | .pflicht => true
  | .freiwillig | .ehren => false

/-- § 29 Abs 4: Wer hat einen jährlichen Mitgliedsbeitrag zu leisten? Alle Mitglieder „ausgenommen die Ehrenmitglieder“.

    @key 10001085/p29/abs4/satz1 -/
def Art.beitragspflichtig : Art → Bool
  | .ehren => false
  | .pflicht | .freiwillig => true

/-! ## Vollversammlung (§ 30 Abs 4) -/

/-- Die Lage bei einer Vollversammlung. `snowboardAngelegenheit`: überwiegend oder ausschließlich Snowboardschulwesen oder
    Snowboardlehrerausbildung. `minutenNachBeginn`: Minuten seit der festgesetzten Zeit. `pflicht`: Zahl der Pflichtmitglieder des Verbandes;
    `anwesendPflicht`, `anwesend`, `anwesendSnowboard`: anwesende Pflichtmitglieder, anwesende Mitglieder, davon aus dem Snowboardkreis. -/
structure Versammlung where
  snowboardAngelegenheit : Bool
  minutenNachBeginn : Nat
  pflicht : Nat
  anwesendPflicht : Nat
  anwesend : Nat
  anwesendSnowboard : Nat

/-- § 30 Abs 4 Satz 1: mindestens ein Drittel der Pflichtmitglieder anwesend (ohne Rundung). -/
def drittelDerPflicht (v : Versammlung) : Bool := v.pflicht ≤ 3 * v.anwesendPflicht

/-- § 30 Abs 4 Satz 2: zumindest ein Drittel der Anwesenden aus dem Snowboardkreis, nur in Snowboardangelegenheiten. -/
def snowboardDrittel (v : Versammlung) : Bool := !v.snowboardAngelegenheit || v.anwesend ≤ 3 * v.anwesendSnowboard

/-- § 30 Abs 4 Sätze 1 bis 3: Ist die Vollversammlung beschlussfähig? Entweder beide Drittel, oder die halbe Stunde ist abgewartet.
    **Lesart:** „nach einer Wartezeit von einer halben Stunde“ genügt ab der 30. Minute. `none` vor dem 1. 12. 2018 und bei
    unmöglichen Zahlen (mehr anwesende Pflicht- oder Snowboardmitglieder als Anwesende).

    @key 10001085/p30/abs4/satz1-3 -/
def versammlungBeschlussfaehig (tag : Datum) (v : Versammlung) : Option Bool :=
  if Datum.lt tag inkraft2018 then none
  else if v.pflicht < v.anwesendPflicht || v.anwesend < v.anwesendPflicht || v.anwesend < v.anwesendSnowboard then none
  else some (decide (30 ≤ v.minutenNachBeginn) || (drittelDerPflicht v && snowboardDrittel v))

/-- Die abgegebenen Stimmen, insgesamt und aus dem Snowboardkreis (diese sind in den ersten enthalten). Enthaltungen zählen nicht.
    **Lesart:** Das Gesetz sagt zu Enthaltungen nichts; die einfache Mehrheit wird aus Ja und Nein gebildet. -/
structure Abstimmung where
  ja : Nat
  nein : Nat
  snowboardJa : Nat
  snowboardNein : Nat

/-- § 30 Abs 4 Sätze 4 und 5: Ist der Beschluss der (beschlussfähigen) Vollversammlung gefasst? Einfache Mehrheit; in
    Snowboardangelegenheiten nicht gegen die einfache Mehrheit des Snowboardkreises. Stimmt dort niemand aus diesem Kreis ab, gibt es keinen
    mehrheitlichen Willen dagegen.

    @key 10001085/p30/abs4/satz4-5 -/
def angenommen (snowboardAngelegenheit : Bool) (a : Abstimmung) : Bool :=
  decide (a.nein < a.ja) && !(snowboardAngelegenheit && decide (a.snowboardJa < a.snowboardNein))

/-! ## Vorstand (§ 30 Abs 6 bis 8) -/

/-- § 30 Abs 6: die Gruppen, von denen die Vorstandsmitglieder vorgeschlagen und gewählt werden. -/
inductive Gruppe where
  | schischulleiter
  | staatlichGeprueft
  | landesschilehrer
  | anwaerter
  | snowboard
  deriving DecidableEq, Repr

/-- § 30 Abs 6 Satz 3: die Sitze je Gruppe.

    @key 10001085/p30/abs6 -/
def Gruppe.sitze : Gruppe → Nat
  | .schischulleiter => 5
  | .staatlichGeprueft => 2
  | .landesschilehrer => 2
  | .anwaerter => 1
  | .snowboard => 2

/-- § 30 Abs 6: Ist die Zusammensetzung richtig? `mitglieder`: je Vorstandsmitglied (samt Vorsitzendem und Stellvertreter) seine Gruppe.
    Verlangt sind die Sitze je Gruppe; zusammen zwölf. -/
def vorstandRichtig (mitglieder : List Gruppe) : Bool :=
  [Gruppe.schischulleiter, .staatlichGeprueft, .landesschilehrer, .anwaerter, .snowboard].all
    (fun g => mitglieder.count g == g.sitze)

/-- § 30 Abs 6 Satz 2: Kann die Person Vorsitzende oder Vorsitzender sein? Nur die Leitung einer Schischule oder Snowboardschule.

    @key 10001085/p30/abs6 -/
def vorsitzendFaehig (leiterSchischule leiterSnowboardschule : Bool) : Bool := leiterSchischule || leiterSnowboardschule

/-- § 30 Abs 7 Satz 1: Ist am `tag` die Funktionsdauer von vier Jahren seit der Wahl am `wahl` noch nicht abgelaufen? **Lesart:** Sie endet
    mit dem Tag, der nach § 902 Abs 2 ABGB dem Wahltag entspricht; eine Verlängerung bis zur Neuwahl ordnet Abs 7 nicht an (Abs 3 Satz 3 nennt
    nur den Vorsitz in der Vollversammlung). `none` vor dem 1. 12. 2018.

    @key 10001085/p30/abs7/satz1 -/
def funktionsdauerLaeuft (wahl tag : Datum) : Option Bool :=
  if Datum.lt wahl inkraft2018 then none else some (Datum.le tag (wahl.plusJahre 4))

/-- Die Lage bei einer Vorstandssitzung. `vorsitz`: der Vorsitzende, sonst der Stellvertreter, ist anwesend; `anwesend`: anwesende Mitglieder einschließlich des Vorsitzes; `snowboardGewaehlt`: davon die vom Snowboardkreis
    gewählten (höchstens zwei). -/
structure Sitzung where
  snowboardAngelegenheit : Bool
  vorsitz : Bool
  anwesend : Nat
  snowboardGewaehlt : Nat

/-- § 30 Abs 8 Sätze 1 und 2: Beschlussfähigkeit des Vorstands. Der Satz verlangt den Vorsitzenden (Stellvertreter) „und mindestens acht
    Mitglieder“; ob der Vorsitzende unter den acht zählt, sagt er nicht: Bei genau acht Anwesenden samt Vorsitz ist das Ergebnis `offen`.
    In Snowboardangelegenheiten müssen „jene Mitglieder“ anwesend sein, die der Snowboardkreis gewählt hat: ist nur eines der zwei da, ist
    das `offen`, ist keines da, `nein`. `none` vor dem 1. 12. 2018.

    @key 10001085/p30/abs8/satz1-2 -/
def vorstandBeschlussfaehig (tag : Datum) (s : Sitzung) : Option Wertung :=
  if Datum.lt tag inkraft2018 then none
  else
    let zahl : Wertung := if 9 ≤ s.anwesend then ja else if s.anwesend = 8 then offen else nein
    let snow : Wertung :=
      if !s.snowboardAngelegenheit then ja
      else if 2 ≤ s.snowboardGewaehlt then ja else if s.snowboardGewaehlt = 1 then offen else nein
    some (und (ofBool s.vorsitz) (und zahl snow))

/-- § 30 Abs 8 Sätze 3 bis 5: Ist der Beschluss des beschlussfähigen Vorstands gefasst? Einfache Mehrheit; bei Gleichstand entscheidet die
    Stimme des Vorsitzenden (`vorsitzStimmeJa`; `none`, wenn er nicht abgestimmt hat, etwa weil der Stellvertreter den Vorsitz führt: offen);
    in Snowboardangelegenheiten nicht gegen den übereinstimmenden Willen der vom Snowboardkreis gewählten (`snowboardJa`, `snowboardNein`:
    deren Stimmen).

    @key 10001085/p30/abs8/satz3-5 -/
def vorstandBeschluss (snowboardAngelegenheit : Bool) (ja_ nein_ : Nat) (vorsitzStimmeJa : Option Bool)
    (snowboardJa snowboardNein : Nat) : Wertung :=
  let mehrheit : Wertung :=
    if nein_ < ja_ then ja else if ja_ < nein_ then nein
    else match vorsitzStimmeJa with
      | some b => ofBool b
      | none => offen
  -- „gegen den übereinstimmenden Willen“: zwei Nein ohne Ja sperren; ein einzelnes Nein neben einer Enthaltung ist offen.
  let ohneVeto : Wertung :=
    if !snowboardAngelegenheit || decide (0 < snowboardJa) || decide (snowboardNein = 0) then ja
    else if 2 ≤ snowboardNein then nein else offen
  und ohneVeto mehrheit

/-! ## Zuständigkeit und Einberufung (§ 30 Abs 2, 5, 10, 11) -/

/-- Die Angelegenheiten, die § 30 Abs 5 nennt, und alle übrigen. -/
inductive Angelegenheit where
  | satzung
  | grundsatzfrage
  | mitgliedsbeitrag
  | voranschlagOderAbschluss
  | wahlVorstand
  | wahlRechnungspruefer
  | ehrenmitglied
  | sonstige
  deriving DecidableEq, Repr

/-- § 30 Abs 5: Ist die Angelegenheit der Vollversammlung vorbehalten (lit a bis g)? Alles Übrige besorgt nach Abs 10 der Vorstand, soweit
    es nicht dem Vorsitzenden vorbehalten ist.

    @key 10001085/p30/abs5 10001085/p30/abs10 -/
def Angelegenheit.vorbehaltenVersammlung : Angelegenheit → Bool
  | .sonstige => false
  | _ => true

/-- § 30 Abs 2 Satz 2: Die Vollversammlung hat wenigstens einmal jährlich stattzufinden. `jahre`: die Jahre der abgehaltenen ordentlichen
    Vollversammlungen; ist am `stichtag` für das Jahr `jahr` eine versäumt? Erst, wenn das Jahr abgelaufen ist. **Lesart:** jährlich heißt je
    Kalenderjahr.

    @key 10001085/p30/abs2/satz2 -/
def versammlungFehltImJahr (stichtag : Datum) (jahr : Nat) (jahre : List Nat) : Bool := decide (jahr < stichtag.jahr) && !jahre.contains jahr

/-- § 30 Abs 11 Satz 3: Ist die schriftliche Einberufung spätestens drei Wochen (21 Tage) vor dem Termin erfolgt? Ob der Tag der
    Absendung (`versendet`) oder des Zugangs (`zugegangen`) zählt, sagt der Text nicht (**Lesarten**); wo beide verschieden ausgehen, `offen`.
    Rückwärtsfrist: fällt der 21. Tag davor auf einen Sonn- oder Feiertag, ist der Zeitraum ab dem vorangehenden Werktag `offen`.
    `none` für Schreiben vor dem 1. 12. 2018, Termine vor 2000 (dort rechnet `Datum.toTag` nicht) und einen Zugang vor der Absendung.

    @key 10001085/p30/abs11/satz3 -/
def einberufungRechtzeitig (k : Fristkalender) (versendet zugegangen termin : Datum) : Option Wertung :=
  if Datum.lt versendet inkraft2018 || decide (termin.jahr < 2000) || Datum.lt zugegangen versendet then none
  else
    let a := (Fristfunktion.rueckwaerts.ende k (termin.toTag - 21)).rechtzeitig versendet.toTag
    let z := (Fristfunktion.rueckwaerts.ende k (termin.toTag - 21)).rechtzeitig zugegangen.toTag
    some (if a = z then a else offen)

/-! ## Sätze und Beispiele -/

example : pflichtmitglied ⟨2026, 1, 1⟩ .schulleiter = some ja := by decide
example : pflichtmitglied ⟨2026, 1, 1⟩ (.lehrkraft 29) = some ja := by decide
example : pflichtmitglied ⟨2026, 1, 1⟩ (.lehrkraft 28) = some offen := by decide
example : pflichtmitglied ⟨2026, 1, 1⟩ (.begleiter false) = some ja := by decide
example : pflichtmitglied ⟨2026, 1, 1⟩ (.begleiter true) = some nein := by decide
example : pflichtmitglied ⟨2018, 11, 30⟩ .schulleiter = none := by decide
example : pflichtmitglied ⟨2018, 12, 1⟩ .schulleiter = some ja := by decide

/-- Die Mitgliedschaft einer Lehrkraft, deren letzte vierwöchige Tätigkeit im März endet, läuft bis zum 31. Dezember desselben Jahres;
    endet sie im Dezember, nur noch bis zum Monatsende. -/
theorem lehrkraft_bis_jahresende :
    lehrkraftNochMitglied ⟨2026, 3, 14⟩ ⟨2026, 12, 31⟩ = some true ∧ lehrkraftNochMitglied ⟨2026, 3, 14⟩ ⟨2027, 1, 1⟩ = some false ∧
    lehrkraftNochMitglied ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = some false ∧ lehrkraftNochMitglied ⟨2013, 12, 30⟩ ⟨2013, 12, 31⟩ = none ∧
    lehrkraftMitgliedBis ⟨2013, 12, 31⟩ = some ⟨2013, 12, 31⟩ := by
  decide

/-- Stimmrecht haben nur die Pflichtmitglieder; Beitrag zahlen auch die freiwilligen, die Ehrenmitglieder nicht. -/
theorem freiwillig_zahlt_ohne_stimme :
    Art.freiwillig.stimmberechtigt = false ∧ Art.freiwillig.beitragspflichtig = true ∧ Art.pflicht.stimmberechtigt = true ∧
    Art.ehren.stimmberechtigt = false ∧ Art.ehren.beitragspflichtig = false := by
  decide

/-- Nach der halben Stunde ist die Versammlung beschlussfähig, gleich wer da ist, auch ohne jemanden aus dem Snowboardkreis. -/
theorem halbeStunde_hebt_beides_auf (tag : Datum) (v : Versammlung) (h : 30 ≤ v.minutenNachBeginn)
    (ht : Datum.lt tag inkraft2018 = false) (h1 : v.anwesendPflicht ≤ v.pflicht) (h2 : v.anwesendPflicht ≤ v.anwesend)
    (h3 : v.anwesendSnowboard ≤ v.anwesend) : versammlungBeschlussfaehig tag v = some true := by
  simp [versammlungBeschlussfaehig, ht, h, Nat.not_lt.mpr h1, Nat.not_lt.mpr h2, Nat.not_lt.mpr h3]

example : versammlungBeschlussfaehig ⟨2026, 1, 1⟩ ⟨true, 30, 900, 1, 1, 0⟩ = some true :=
  halbeStunde_hebt_beides_auf _ _ (by decide) (by decide) (by decide) (by decide) (by decide)

/-- Vor der halben Stunde braucht es genau ein Drittel der Pflichtmitglieder, und in Snowboardangelegenheiten ein Drittel der Anwesenden. -/
theorem versammlung_grenzen :
    versammlungBeschlussfaehig ⟨2026, 1, 1⟩ ⟨false, 0, 900, 300, 300, 0⟩ = some true ∧
    versammlungBeschlussfaehig ⟨2026, 1, 1⟩ ⟨false, 29, 900, 299, 400, 0⟩ = some false ∧
    versammlungBeschlussfaehig ⟨2026, 1, 1⟩ ⟨true, 0, 900, 300, 300, 100⟩ = some true ∧
    versammlungBeschlussfaehig ⟨2026, 1, 1⟩ ⟨true, 0, 900, 300, 300, 99⟩ = some false ∧
    versammlungBeschlussfaehig ⟨2018, 11, 30⟩ ⟨false, 60, 900, 900, 900, 0⟩ = none ∧
    versammlungBeschlussfaehig ⟨2026, 1, 1⟩ ⟨false, 60, 900, 10, 9, 0⟩ = none := by
  decide

/-- In Snowboardangelegenheiten verhindert die Mehrheit des Snowboardkreises jeden Beschluss, wie groß die Gesamtmehrheit auch ist. -/
theorem snowboard_mehrheit_sperrt (a : Abstimmung) (h : a.snowboardJa < a.snowboardNein) : angenommen true a = false := by
  simp [angenommen, h]

example : angenommen true ⟨500, 4, 1, 2⟩ = false := snowboard_mehrheit_sperrt _ (by decide)
example : angenommen false ⟨500, 4, 1, 2⟩ = true := by decide
example : angenommen true ⟨500, 4, 2, 2⟩ = true := by decide
example : angenommen true ⟨3, 3, 0, 0⟩ = false := by decide

/-- Gleichstand: in der Vollversammlung abgelehnt, im Vorstand entscheidet der Vorsitzende. -/
theorem gleichstand_versammlung_vorstand (n s t : Nat) :
    angenommen false ⟨n, n, s, t⟩ = false ∧ vorstandBeschluss false n n (some true) s t = ja ∧
    vorstandBeschluss false n n (some false) s t = nein ∧ vorstandBeschluss false n n none s t = offen := by
  simp [angenommen, vorstandBeschluss, Nat.lt_irrefl, und, ofBool]

example : vorstandBeschluss false 5 5 (some true) 0 0 = ja := (gleichstand_versammlung_vorstand 5 0 0).2.1

/-- Die Sitze ergeben zwölf; eine Besetzung mit drei Snowboardsitzen auf Kosten der Schischulleiter ist falsch. -/
theorem sbg_verband_vorstand_zusammensetzung :
    vorstandRichtig (List.replicate 5 .schischulleiter ++ List.replicate 2 .staatlichGeprueft ++
      List.replicate 2 .landesschilehrer ++ [.anwaerter] ++ List.replicate 2 .snowboard) = true ∧
    vorstandRichtig (List.replicate 4 .schischulleiter ++ List.replicate 2 .staatlichGeprueft ++
      List.replicate 2 .landesschilehrer ++ [.anwaerter] ++ List.replicate 3 .snowboard) = false ∧
    vorstandRichtig [] = false ∧
    (Gruppe.sitze .schischulleiter + Gruppe.sitze .staatlichGeprueft + Gruppe.sitze .landesschilehrer +
      Gruppe.sitze .anwaerter + Gruppe.sitze .snowboard) = 12 := by
  decide

example : vorsitzendFaehig false true = true ∧ vorsitzendFaehig true false = true ∧ vorsitzendFaehig false false = false := by
  decide

/-- Die vier Jahre: am Jahrestag noch, am Tag danach nicht mehr. -/
theorem funktionsdauer_grenze :
    funktionsdauerLaeuft ⟨2022, 10, 15⟩ ⟨2026, 10, 15⟩ = some true ∧ funktionsdauerLaeuft ⟨2022, 10, 15⟩ ⟨2026, 10, 16⟩ = some false ∧
    funktionsdauerLaeuft ⟨2018, 11, 30⟩ ⟨2019, 1, 1⟩ = none := by
  decide

/-- Acht Anwesende samt Vorsitz: offen; neun: beschlussfähig; ohne Vorsitz nie. -/
theorem vorstand_grenzen :
    vorstandBeschlussfaehig ⟨2026, 1, 1⟩ ⟨false, true, 7, 0⟩ = some nein ∧
    vorstandBeschlussfaehig ⟨2026, 1, 1⟩ ⟨false, true, 8, 0⟩ = some offen ∧
    vorstandBeschlussfaehig ⟨2026, 1, 1⟩ ⟨false, true, 9, 0⟩ = some ja ∧
    vorstandBeschlussfaehig ⟨2026, 1, 1⟩ ⟨false, false, 12, 2⟩ = some nein ∧
    vorstandBeschlussfaehig ⟨2026, 1, 1⟩ ⟨true, true, 10, 0⟩ = some nein ∧
    vorstandBeschlussfaehig ⟨2026, 1, 1⟩ ⟨true, true, 10, 1⟩ = some offen ∧
    vorstandBeschlussfaehig ⟨2026, 1, 1⟩ ⟨true, true, 10, 2⟩ = some ja ∧
    vorstandBeschlussfaehig ⟨2018, 11, 30⟩ ⟨false, true, 12, 2⟩ = none := by
  decide

/-- Lehnen die vom Snowboardkreis Gewählten übereinstimmend ab, kommt auch bei großer Mehrheit kein Beschluss zustande; stimmt einer von
    ihnen zu, schon. -/
theorem vorstand_snowboard_veto :
    vorstandBeschluss true 10 2 (some true) 0 2 = nein ∧ vorstandBeschluss true 10 2 (some true) 1 1 = ja ∧
    vorstandBeschluss false 10 2 (some true) 0 2 = ja ∧ vorstandBeschluss true 10 2 (some true) 0 0 = ja ∧
    vorstandBeschluss false 2 10 (some true) 2 0 = nein ∧ vorstandBeschluss true 10 2 (some true) 0 1 = offen := by
  decide

example : Angelegenheit.satzung.vorbehaltenVersammlung = true ∧ Angelegenheit.mitgliedsbeitrag.vorbehaltenVersammlung = true ∧
    Angelegenheit.sonstige.vorbehaltenVersammlung = false := by decide
example : versammlungFehltImJahr ⟨2027, 1, 1⟩ 2026 [2024, 2025] = true ∧ versammlungFehltImJahr ⟨2027, 1, 1⟩ 2025 [2024, 2025] = false ∧
    versammlungFehltImJahr ⟨2026, 1, 1⟩ 2026 [2024, 2025] = false ∧ versammlungFehltImJahr ⟨2026, 12, 31⟩ 2026 [2024, 2025] = false := by decide

/-- 21 Tage vor dem Termin (Donnerstag, 15. Oktober 2026) ist der 24. September 2026, ein Donnerstag. -/
theorem sbg_verband_einberufung_grenze :
    einberufungRechtzeitig kalender2026 ⟨2026, 9, 24⟩ ⟨2026, 9, 24⟩ ⟨2026, 10, 15⟩ = some ja ∧
    einberufungRechtzeitig kalender2026 ⟨2026, 9, 25⟩ ⟨2026, 9, 25⟩ ⟨2026, 10, 15⟩ = some nein ∧
    einberufungRechtzeitig kalender2026 ⟨2018, 11, 30⟩ ⟨2018, 11, 30⟩ ⟨2019, 1, 15⟩ = none ∧
    einberufungRechtzeitig kalender2026 ⟨2026, 9, 24⟩ ⟨2026, 9, 24⟩ ⟨1999, 10, 15⟩ = none ∧
    einberufungRechtzeitig kalender2026 ⟨2026, 9, 24⟩ ⟨2026, 9, 23⟩ ⟨2026, 10, 15⟩ = none := by
  decide

/-- Fällt der 21. Tag davor auf einen Sonntag (27. September 2026), bleibt dieser Sonntag offen. -/
theorem einberufung_sonntag :
    einberufungRechtzeitig kalender2026 ⟨2026, 9, 26⟩ ⟨2026, 9, 26⟩ ⟨2026, 10, 18⟩ = some ja ∧
    einberufungRechtzeitig kalender2026 ⟨2026, 9, 27⟩ ⟨2026, 9, 27⟩ ⟨2026, 10, 18⟩ = some offen ∧
    einberufungRechtzeitig kalender2026 ⟨2026, 9, 28⟩ ⟨2026, 9, 28⟩ ⟨2026, 10, 18⟩ = some nein := by
  decide

/-- Am 24. September abgesendet, am 28. zugegangen (Termin 15. Oktober): Die Lesarten gehen auseinander. -/
theorem sbg_einberufung_zugang_offen :
    einberufungRechtzeitig kalender2026 ⟨2026, 9, 24⟩ ⟨2026, 9, 28⟩ ⟨2026, 10, 15⟩ = some offen := by decide

example : einberufungRechtzeitig kalender2026 inkraft2018 inkraft2018 ⟨2019, 1, 15⟩ = some ja := by decide +kernel

end AustrianLawLean.SbgSSchG.Verband
