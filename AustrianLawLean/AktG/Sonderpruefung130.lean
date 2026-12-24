import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.AktG.Abstimmungsergebnis128
import AustrianLawLean.UGB.PruefungsberichtBestaetigungsvermerkHaftung
import AustrianLawLean.GmbHG.Minderheitsrechte45
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.AktG.GruenderFirma
import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.AktG.PruefungAnmeldung
import AustrianLawLean.AktG.Gruendungshaftung39

/-!
# Aktiengesellschaft: Sonderprüfung (§§ 130 bis 133 AktG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, Aktiengesetz (Gesetzesnummer `10002070`): § 130 (`NOR40109265`), § 131 (`NOR40109322`), § 132 (`NOR40109323`), § 133 (`NOR40109324`). Geltungsbeginn der gelesenen Fassungen: 1. August 2009.

Zitate:
* **§ 130 AktG:**
  * § 130 Abs 1 Satz 1: „Zur Prüfung von Vorgängen bei der Gründung oder der Geschäftsführung, namentlich auch bei Maßnahmen der Kapitalbeschaffung und Kapitalherabsetzung, kann die Hauptversammlung mit einfacher Stimmenmehrheit Prüfer (Sonderprüfung) bestellen.“
  * § 130 Abs 1 Satz 2: „Bei der Beschlussfassung kann ein Mitglied des Vorstands oder des Aufsichtsrats weder für sich noch für einen anderen mitstimmen, wenn die Prüfung sich auf Vorgänge erstrecken soll, die mit der Entlastung eines Mitglieds des Vorstands oder des Aufsichtsrats oder der Einleitung eines Rechtsstreits zwischen der Gesellschaft und einem Mitglied des Vorstands oder des Aufsichtsrats zusammenhängen.“
  * § 130 Abs 1 Satz 3: „Für ein Mitglied des Vorstands oder des Aufsichtsrats, das gemäß dem zweiten Satz nicht mitstimmen kann, kann das Stimmrecht auch nicht durch einen anderen ausgeübt werden.“
  * § 130 Abs 2 Satz 1: „Lehnt die Hauptversammlung einen Antrag auf Bestellung von Sonderprüfern zur Prüfung eines Vorgangs bei der Gründung oder eines nicht über zwei Jahre zurückliegenden Vorgangs bei der Geschäftsführung ab, so hat das Gericht auf Antrag von Aktionären, deren Anteile zusammen zehn vom Hundert des Grundkapitals erreichen, Sonderprüfer zu bestellen.“
  * § 130 Abs 2 Satz 2: „Dem Antrag ist jedoch nur dann stattzugeben, wenn Verdachtsgründe beigebracht werden, dass bei dem Vorgang Unredlichkeiten oder grobe Verletzungen des Gesetzes oder der Satzung vorgekommen sind.“
  * § 130 Abs 2 Satz 3: „Die Antragsteller müssen seit mindestens drei Monaten vor dem Tag der Hauptversammlung Inhaber der Aktien sein und die Aktien bis zur Entscheidung über den Antrag halten.“
  * § 130 Abs 3 Satz 1: „Hat die Hauptversammlung Sonderprüfer bestellt, so hat das Gericht auf Antrag von Aktionären, deren Anteile zusammen zehn vom Hundert des Grundkapitals erreichen, einen anderen Sonderprüfer zu bestellen, wenn dies aus einem in der Person des bestellten Sonderprüfers liegenden Grund geboten erscheint, insbesondere, wenn der bestellte Sonderprüfer nicht die für den Gegenstand der Sonderprüfung erforderlichen Kenntnisse hat, seine Befangenheit zu besorgen ist oder Bedenken gegen seine Zuverlässigkeit bestehen.“
  * § 130 Abs 3 Satz 2: „Der Antrag ist binnen zwei Wochen seit dem Tag der Hauptversammlung zu stellen.“
  * § 130 Abs 4 Satz 1: „Das Gericht hat auch den Aufsichtsrat und im Fall des Abs. 3 den von der Hauptversammlung bestellten Sonderprüfer zu hören.“
  * § 130 Abs 4 Satz 2: „Die Bestellung kann im Fall des Abs. 2 auf Verlangen von einer angemessenen Sicherheitsleistung abhängig gemacht werden, wenn glaubhaft gemacht wird, dass der Gesellschaft auf Grund des § 133 Abs. 4 zweiter Satz oder von anderen Vorschriften des bürgerlichen Rechts gegen die Antragsteller oder einzelne von ihnen ein Ersatzanspruch zusteht oder erwachsen kann.“
* **§ 131 AktG:**
  * § 131 Abs 1: „Das Gericht darf als Sonderprüfer nur Wirtschaftsprüfer oder Wirtschaftsprüfungsgesellschaften bestellen.“
  * § 131 Abs 2 Satz 1: „Mitglieder des Vorstands und des Aufsichtsrats sowie Angestellte der Gesellschaft dürfen als Sonderprüfer weder gewählt noch bestellt werden; gleiches gilt für Mitglieder des Vorstands oder des Aufsichtsrats sowie Angestellte einer anderen Gesellschaft, die von der zu prüfenden Gesellschaft abhängig ist oder sie beherrscht, sowie für Personen, auf deren Geschäftsführung eine dieser Gesellschaften maßgebenden Einfluss hat.“
  * § 131 Abs 2 Satz 2: „Im Übrigen gelten die §§ 271 und 271a UGB sinngemäß.“
* **§ 132 AktG:**
  * § 132: „§ 275 UGB über die Verantwortlichkeit des Abschlussprüfers gilt sinngemäß.“
* **§ 133 AktG:**
  * § 133 Abs 1: „Der Vorstand hat den Sonderprüfern zu gestatten, die Bücher und Schriften der Gesellschaft sowie die Vermögensgegenstände, namentlich die Gesellschaftskasse und die Bestände an Wertpapieren und Waren, zu prüfen.“
  * § 133 Abs 2: „Die Sonderprüfer können von den Mitgliedern des Vorstands und des Aufsichtsrats alle für die sorgfältige Prüfung der Vorgänge erforderlichen Aufklärungen und Nachweise verlangen.“
  * § 133 Abs 3 Satz 1: „Die Sonderprüfer haben über das Ergebnis der Prüfung schriftlich zu berichten.“
  * § 133 Abs 3 Satz 2: „Im Bericht hat die Aufnahme von Tatsachen zu unterbleiben, deren Angabe nach vernünftiger unternehmerischer Beurteilung geeignet ist, dem Unternehmen oder einem verbundenen Unternehmen einen erheblichen Nachteil zuzufügen.“
  * § 133 Abs 3 Satz 3: „Der Bericht ist unverzüglich dem Vorstand und dem Aufsichtsrat vorzulegen und zum Firmenbuch einzureichen.“
  * § 133 Abs 3 Satz 4: „Der Vorstand hat den Bericht bei der Einberufung der nächsten Hauptversammlung als Gegenstand der Beschlussfassung anzukündigen.“
  * § 133 Abs 4 Satz 1: „Bestellt das Gericht Sonderprüfer, so trägt die Gesellschaft die Kosten der Prüfung.“
  * § 133 Abs 4 Satz 2: „Gibt das Gericht dem Antrag auf Bestellung von Prüfern nicht statt oder war der Antrag nach dem Ergebnis der Prüfung unbegründet, so haften die Aktionäre, denen Vorsatz oder grobe Fahrlässigkeit zur Last fällt, für den der Gesellschaft durch den Antrag entstehenden Schaden zur ungeteilten Hand.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze: § 130 (2, beide gelesen), § 131 (1, RS0022126, zu einer früheren Rechtslage, nicht einschlägig), § 132 (1, derselbe), § 133 (0). Volltextsuche ‚Sonderprüfung AG Minderheit‘ (6 Entscheidungen, 6Ob93/20z und 6Ob178/22b gelesen). VwGH und VfGH: nicht abgefragt.

* § 132 mit § 275 Abs 5 UGB (Ansprüche verjähren in fünf Jahren; der Text nennt keinen Beginn): gerechnet (`verjaehrtSonderpruefer132`); zum Beginn beim Abschlussprüfer OGH RS0128616 (siehe `UGB.PruefungsberichtBestaetigungsvermerkHaftung`), für den Sonderprüfer nicht abgefragt.
* § 130 Abs 1, OGH **RS0123704** (`ECLI:AT:OGH0002:2008:RS0123704`, 6Ob28/08y), zur Vorgängerbestimmung § 118 Abs 1 Satz 2: »Die Erweiterung und Verschärfung besteht darin, dass das Stimmverbot bereits an die abstrakte Organstellung anknüpft und gerade von einer konkreten Befangenheit des betreffenden Aktionärs losgelöst ist.« und »Diese ratio gebietet jedenfalls eine extensive Auslegung des Stimmverbots.« Einordnung: gerechnet insoweit, als `stimmverbot130` an die Organstellung anknüpft; wie weit die extensive Auslegung reicht, ist nicht gerechnet.
* § 130, OGH **RS0134444** (`ECLI:AT:OGH0002:2023:RS0134444`, 6Ob178/22b): »Zuschüsse der Gesellschaft an eine Aktionärin, deren Aktionärin die Gesellschaft aufgrund einer Rückbeteiligung (mittelbar) selbst ist, sind Geschäftsführungsmaßnahmen.« Einordnung: stützt, was ein Vorgang der Geschäftsführung sein kann; nicht gerechnet.
* § 130 Abs 2, OGH 6Ob93/20z (25. November 2020, `ECLI:AT:OGH0002:2020:0060OB00093.20Z.1125.000`): »Unredlichkeit erfordert die subjektive Vorwerfbarkeit und einen besonderen subjektiven Unwert des Verhaltens« und »Die Beurteilung, ob es sich um eine grobe Verletzung des Gesetzes oder der Satzung handelt, hat anhand der Umstände des Einzelfalls unter Einbeziehung des Verschuldensgrades, der Schwere des Pflichtverstoßes und der Schadenshöhe zu erfolgen«. Einordnung: die Verdachtsgründe bleiben Wertung (`gerichtlicheBestellung130`); nicht zerlegt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 130 Abs 2 Satz 1:** Das Wort ‚zurückliegenden‘ sagt nicht, ab welchem Tag die zwei Jahre rückwärts zählen; `zweiJahre130` rechnet mit Versammlung und Antrag und antwortet bei Abweichung offen.
* **Fristen für Anträge:** Ob für die zwei Wochen des § 130 Abs 3 die Zivilfristen oder § 126 ZPO gelten, sagt das Gesetz nicht (`handlungRechtzeitig`).

## Befunde

* **Was eine Sonderprüfung ist:** Besondere Prüfer sehen sich einen Vorgang bei der Gründung oder bei der Geschäftsführung genauer an. Die Hauptversammlung kann sie mit einfacher Mehrheit bestellen (`hv_einfache_mehrheit_ag130`). Vorstand und Aufsichtsrat stimmen dabei nicht mit, wenn es um ihre Entlastung oder einen Rechtsstreit gegen sie geht.
* **Minderheit von zehn Prozent (`gericht_grenzen_ag130`):** Lehnt die Hauptversammlung ab, kann eine Minderheit mit zusammen zehn Prozent das Gericht anrufen. Sie braucht Verdachtsgründe für Unredlichkeiten oder grobe Verstöße, muss die Aktien seit drei Monaten halten und darf bei der Geschäftsführung nicht länger als zwei Jahre zuwarten.
* **Andere Prüfer (`austausch_ag130`):** Hat die Versammlung selbst Prüfer bestellt, kann dieselbe Minderheit binnen zwei Wochen einen Austausch beantragen, etwa wegen Befangenheit.
* **Risiko der Antragsteller (`antragsteller_haftung_ag133`):** Bleibt der Antrag erfolglos, haften sie nur bei Vorsatz oder grober Fahrlässigkeit.

**Annahmen:** (1) ‚Zehn vom Hundert erreichen‘: genau zehn Prozent genügen. (2) Drei Monate und zwei Jahre ‚vor‘ dem Versammlungstag bzw. Antrag werden von diesem zurückgerechnet (`Grundlagen.DatumZurueck.monateZurueck`, fehlt der Tag, gilt der Monatsletzte). (3) Besitz bis zur Entscheidung ist eine Wertung, weil er erst dann feststeht. (4) Für das Halten und die Verdachtsgründe entscheidet das Gericht; sie sind Wertungen.

## Nicht modelliert

Alle Stellen dieser Paragrafen sind oben gerechnet. Übergang: § 262 Abs 16 AktG (Einberufung vor dem 1. August 2009: altes Recht) ist für die Regeln, die eine Hauptversammlung betreffen, gerechnet (`Abstimmungsergebnis128.seitHV`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 130, 131, 132, 133 AktG | `hv_einfache_mehrheit_ag130`, `stimmverbot_alle_wege_ag130`, `gericht_grenzen_ag130`

namespace AustrianLawLean.AktG.Sonderpruefung130

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.AktG.GruenderFirma (seit fassung2009)
open AustrianLawLean.AktG.Abstimmungsergebnis128 (seitHV)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.AktG.Grundzuege (einfacheMehrheit)
open AustrianLawLean.UGB.AbschlusspruefungUnabhaengigkeit (Grund Grund271a)
open AustrianLawLean.UGB.Rechnungslegung (Merkmale)

/-! ## Fristen mit einer Handlung (gemeinsame Bauart) -/

/-- Ist eine Handlung mit dem rechnerisch letzten Tag `ende` am Tag `tag` noch rechtzeitig? Gerechnet mit Art 5 EuFrÜb (`Regel.zivilrecht`) **und** mit
    § 126 ZPO; wo die beiden verschieden ausgehen, `offen` (das AktG sagt nicht, welche der Regeln für diese Anträge gilt). -/
def handlungRechtzeitig (k : Fristkalender) (ende tag : Datum) : Wertung :=
  let a := (Regel.zivilrecht.ende k ende.toTag).rechtzeitig tag.toTag
  let b := (Regel.zpo126.ende k ende.toTag).rechtzeitig tag.toTag
  if a = b then a else .offen

/-! ## Die Sonderprüfung durch die Hauptversammlung (§ 130 Abs 1) -/

/-- **§ 130 Abs 1 Satz 1:** Kann die Hauptversammlung Sonderprüfer bestellen? Bei Vorgängen der Gründung oder Geschäftsführung mit einfacher
    Stimmenmehrheit. Für andere Gegenstände sagt der Satz nichts.
    * @key p130/abs1/satz1 -/
def bestelltHV130 (einberufen : Datum) (tag : Datum) (vorgangGruendungOderGeschaeftsfuehrung : Bool) (ja nein : Nat) : Option Ausgang :=
  seitHV einberufen tag (folgeWenn (Wertung.ofBool (vorgangGruendungOderGeschaeftsfuehrung && einfacheMehrheit ja nein)))

/-- Wer bei der Abstimmung abstimmen will. -/
inductive Stimmende130 where
  /-- Das Organmitglied für sich. -/
  | organmitgliedSelbst
  /-- Das Organmitglied für einen anderen. -/
  | organmitgliedFuerAnderen
  /-- Ein anderer für das Organmitglied. -/
  | vertreterDesOrganmitglieds
  /-- Ein Aktionär ohne Organfunktion für sich. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 130 Abs 1 Satz 2 und 3:** Stimmverbot für Vorstand und Aufsichtsrat, wenn die Vorgänge mit der Entlastung oder mit einem Rechtsstreit gegen ein
    Mitglied zusammenhängen (`zusammenhang`): kein Mitstimmen für sich oder andere, auch nicht durch einen anderen. Es knüpft an die Organstellung
    an, nicht an eine Befangenheit im Einzelfall (RS0123704).
    * @key p130/abs1/satz2
    * @key p130/abs1/satz3 -/
def stimmverbot130 (einberufen : Datum) (tag : Datum) (zusammenhang : Wertung) (wer : Stimmende130) : Option Ausgang :=
  seitHV einberufen tag (match wer with
    | .anderer => .nichtGeregelt
    | _ => ausschlussWenn zusammenhang)

/-! ## Bestellung durch das Gericht (§ 130 Abs 2 bis 4) -/

/-- Anteile der Minderheit erreichen die Schwelle in Prozent des Grundkapitals (genau die Schwelle genügt); ohne Grundkapital keiner. -/
def schwelleErreicht (prozent anteil grundkapital : Nat) : Bool :=
  decide (0 < grundkapital) && decide (prozent * grundkapital ≤ 100 * anteil)

/-- Liegt der Vorgang nicht über zwei Jahre zurück? Bei Gründungsvorgängen keine Grenze. Bei der Geschäftsführung wird sowohl vom Tag der
    Hauptversammlung als auch vom Tag des Antrags 24 Monate zurückgerechnet (`monateZurueck`); wo die zwei Lesarten auseinandergehen, `offen`. -/
def zweiJahre130 (gruendung : Bool) (vorgang versammlung antrag : Datum) : Wertung :=
  if gruendung then .ja
  else
    let a := Datum.le (monateZurueck versammlung 24) vorgang
    let b := Datum.le (monateZurueck antrag 24) vorgang
    if a = b then Wertung.ofBool a else .offen

/-- Besitz: seit mindestens drei Monaten vor dem Tag der Hauptversammlung (`erwerb` spätestens drei Monate vor dem Versammlungstag, zurückgerechnet)
    und gehalten bis zur Entscheidung (`haelt`, vor der Entscheidung offen). -/
def besitzGenuegt130 (erwerb versammlung : Datum) (haelt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (Datum.le erwerb (monateZurueck versammlung 3))) haelt

/-- **§ 130 Abs 2:** Muss das Gericht Sonderprüfer bestellen? Die Hauptversammlung hat abgelehnt, der Vorgang ist bei Gründung oder nicht über zwei Jahre
    bei der Geschäftsführung zurückliegend, zehn Prozent, Besitzdauer und Halten, und Verdachtsgründe für Unredlichkeiten oder grobe Verletzungen
    (‚nur dann‘). Fehlt eine Voraussetzung sicher, ausgeschlossen.
    * @key p130/abs2/satz1
    * @key p130/abs2/satz2
    * @key p130/abs2/satz3 -/
def gerichtlicheBestellung130 (einberufen : Datum) (tag : Datum) (hvAbgelehnt gruendung : Bool) (vorgang versammlung antrag : Datum) (anteil grundkapital : Nat)
    (erwerb : Datum) (haelt verdachtsgruende : Wertung) : Option Ausgang :=
  seitHV einberufen tag
    (match Wertung.und (Wertung.ofBool (hvAbgelehnt && schwelleErreicht 10 anteil grundkapital))
        (Wertung.und (zweiJahre130 gruendung vorgang versammlung antrag)
          (Wertung.und (besitzGenuegt130 erwerb versammlung haelt) verdachtsgruende)) with
     | .ja => .besteht
     | .nein => .ausgeschlossen
     | .offen => .offen)

/-- Die Gründe, aus denen ein anderer Sonderprüfer ‚insbesondere‘ geboten ist, samt dem allgemeinen Grund in der Person. -/
structure Personengrund130 where
  /-- Ihm fehlen die erforderlichen Kenntnisse. -/
  fehlendeKenntnisse : Wertung
  /-- Seine Befangenheit ist zu besorgen. -/
  befangenheitZuBesorgen : Wertung
  /-- Bedenken gegen seine Zuverlässigkeit. -/
  bedenkenZuverlaessigkeit : Wertung
  /-- Ein anderer in seiner Person liegender Grund, aus dem die Bestellung geboten erscheint. -/
  andererGrund : Wertung
  deriving DecidableEq, Repr

/-- **§ 130 Abs 3 Satz 1:** Bestellt das Gericht einen anderen Sonderprüfer? Die Hauptversammlung hat bestellt, zehn Prozent beantragen, und ein Grund in
    der Person macht es geboten. Eine Mindestbesitzdauer verlangt Abs 3 nicht.
    * @key p130/abs3/satz1 -/
def austausch130 (einberufen : Datum) (tag : Datum) (hvBestellt : Bool) (anteil grundkapital : Nat) (g : Personengrund130) : Option Ausgang :=
  seitHV einberufen tag
    (match Wertung.und (Wertung.ofBool (hvBestellt && schwelleErreicht 10 anteil grundkapital))
        (Wertung.oder g.fehlendeKenntnisse (Wertung.oder g.befangenheitZuBesorgen (Wertung.oder g.bedenkenZuverlaessigkeit g.andererGrund))) with
     | .ja => .besteht
     | .nein => .ausgeschlossen
     | .offen => .offen)

/-- **§ 130 Abs 3 Satz 2:** Binnen zwei Wochen seit dem Tag der Hauptversammlung.
    * @key p130/abs3/satz2 -/
def austauschRechtzeitig130 (einberufen : Datum) (k : Fristkalender) (versammlung antrag : Datum) : Option Wertung :=
  seitHV einberufen versammlung (handlungRechtzeitig k (Datum.plusTage versammlung 14) antrag)

/-- Wen das Gericht zu hören hat. -/
inductive Anzuhoerende130 where
  | aufsichtsrat
  | bestellterPruefer
  deriving DecidableEq, Repr

/-- **§ 130 Abs 4 Satz 1:** Gehört wird auch der Aufsichtsrat, im Fall des Abs 3 außerdem der von der Hauptversammlung bestellte Sonderprüfer.
    * @key p130/abs4/satz1 -/
def anzuhoeren130 (tag : Datum) (austauschAntrag : Bool) : Option (List Anzuhoerende130) :=
  seit fassung2009 tag (.aufsichtsrat :: (if austauschAntrag then [.bestellterPruefer] else []))

/-- **§ 130 Abs 4 Satz 2:** Das Gericht kann die Bestellung nach Abs 2 auf Verlangen von einer angemessenen Sicherheit abhängig machen, wenn ein
    Ersatzanspruch gegen die Antragsteller glaubhaft gemacht wird. `offen`: die Voraussetzungen liegen vor, ob das Gericht Sicherheit verlangt, steht
    in seinem Ermessen (‚kann‘). Für Abs 3 sagt der Satz nichts.
    * @key p130/abs4/satz2 -/
def sicherheit130 (tag : Datum) (bestellungNachAbs2 verlangt : Bool) (ersatzanspruchGlaubhaft : Wertung) : Option Ausgang :=
  seit fassung2009 tag
    (if !bestellungNachAbs2 then .nichtGeregelt
     else match Wertung.und (Wertung.ofBool verlangt) ersatzanspruchGlaubhaft with
       | .nein => .ausgeschlossen
       | .ja | .offen => .offen)

/-! ## Auswahl und Haftung (§§ 131, 132) -/

/-- Wer bestellt. -/
inductive Besteller131 where
  | hauptversammlung
  | gericht
  deriving DecidableEq, Repr

/-- Die persönlichen Merkmale eines Kandidaten. -/
structure Kandidat131 where
  /-- Wirtschaftsprüfer oder Wirtschaftsprüfungsgesellschaft. -/
  wirtschaftsprueferOderGesellschaft : Bool
  /-- Mitglied des Vorstands oder Aufsichtsrats oder Angestellter der Gesellschaft. -/
  organOderAngestellter : Bool
  /-- Mitglied oder Angestellter einer abhängigen oder beherrschenden anderen Gesellschaft. -/
  organOderAngestellterVerbunden : Bool
  /-- Eine dieser Gesellschaften hat maßgebenden Einfluss auf seine Geschäftsführung. -/
  unterMassgebendemEinfluss : Wertung
  /-- Ausgeschlossen nach §§ 271, 271a UGB (siehe `ugbGrund131`). -/
  ugbAusschluss : Wertung
  deriving DecidableEq, Repr

/-- **§ 131 Abs 2 Satz 2:** Die §§ 271 und 271a UGB gelten sinngemäß; dieselbe Zusammenfassung wie für die Gründungsprüfer
    (`PruefungAnmeldung.ugbAusschlussGrund25`).
    * @key p131/abs2/satz2 -/
def ugbGrund131 (tag : Datum) (befangen : Wertung) (g : Grund) (berufsgemeinschaftMitAusgeschlossenem : Bool) (partner : Grund)
    (gemeinsamZ7 gesellschaft271 anwendung271a : Wertung) (g271a : Grund271a) (weitere271a : Wertung) : Option Wertung :=
  AustrianLawLean.AktG.PruefungAnmeldung.ugbAusschlussGrund25 tag befangen g berufsgemeinschaftMitAusgeschlossenem partner gemeinsamZ7
    gesellschaft271 anwendung271a g271a weitere271a

/-- **§ 131 Abs 1 und 2:** Darf der Kandidat gewählt oder bestellt werden? Abs 1 (nur Wirtschaftsprüfer) gilt für das Gericht, Abs 2 für beide. Kein
    Ergebnis ‚besteht‘: Die Vorschriften schließen nur aus.
    * @key p131/abs1
    * @key p131/abs2/satz1
    * @key p131/abs2/satz2 -/
def bestellbar131 (tag : Datum) (b : Besteller131) (c : Kandidat131) : Option Ausgang :=
  seit fassung2009 tag
    (ausschlussWenn (Wertung.oder
      (Wertung.ofBool (decide (b = .gericht) && !c.wirtschaftsprueferOderGesellschaft || c.organOderAngestellter || c.organOderAngestellterVerbunden))
      (Wertung.oder c.unterMassgebendemEinfluss c.ugbAusschluss)))

/-- **§ 132 mit § 275 UGB:** Ersatz des Sonderprüfers in Euro wie für den Gründungsprüfer (§ 42, `Gruendungshaftung39.prueferErsatz42`): ohne Verletzung
    nichts, bei bloßer Fahrlässigkeit höchstens die Grenze nach der Größenklasse.
    * @key p132/t1 -/
def ersatzSonderpruefer132 (tag : Datum) (verletzt : Bool) (m : Merkmale) (nurFahrlaessig befangen : Bool) (schadenEuro : Nat) : Option Nat :=
  AustrianLawLean.AktG.Gruendungshaftung39.prueferErsatz42 tag verletzt m nurFahrlaessig befangen schadenEuro

/-- **§ 132 mit § 275 Abs 5 UGB:** Sind die Ansprüche aus der Haftung des Sonderprüfers am Tag `tag` verjährt? Fünf Jahre; wann die Frist beginnt, sagt
    der Absatz nicht, der Tag (`beginn`) ist Eingabe (beim Abschlussprüfer hängt er nach RS0128616 vom Verschulden ab). Gerechnet wie dort
    (`PruefungsberichtBestaetigungsvermerkHaftung.verjaehrt`).
    * @key p132/t1 -/
def verjaehrtSonderpruefer132 (beginn tag : Datum) : Option Wertung :=
  seit fassung2009 tag (AustrianLawLean.UGB.PruefungsberichtBestaetigungsvermerkHaftung.verjaehrt beginn tag)

/-! ## Rechte, Bericht, Kosten (§ 133) -/

/-- Von wem die Sonderprüfer Aufklärungen verlangen. -/
inductive Auskunftsperson133 where
  | vorstand
  | aufsichtsrat
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 133 Abs 1:** Der Vorstand hat die Einsicht in Bücher, Schriften und Vermögen zu gestatten.
    * @key p133/abs1 -/
def einsichtZuGestatten133 (tag : Datum) (vonSonderpruefern : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool vonSonderpruefern))

/-- **§ 133 Abs 2:** Aufklärungen und Nachweise, die für die sorgfältige Prüfung erforderlich sind, von Vorstand und Aufsichtsrat. Für andere sagt der
    Absatz nichts.
    * @key p133/abs2 -/
def auskunftVerlangbar133 (tag : Datum) (von : Auskunftsperson133) (erforderlich : Wertung) : Option Ausgang :=
  seit fassung2009 tag (match von with | .sonstige => .nichtGeregelt | _ => folgeWenn erforderlich)

/-- **§ 133 Abs 3 Satz 2:** Tatsachen, deren Angabe nach vernünftiger unternehmerischer Beurteilung dem Unternehmen oder einem verbundenen
    erheblich nachteilig sein kann, dürfen nicht in den Bericht.
    * @key p133/abs3/satz2 -/
def tatsacheImBericht133 (tag : Datum) (nachteilGeeignet : Wertung) : Option Ausgang :=
  seit fassung2009 tag (ausschlussWenn nachteilGeeignet)

/-- Was mit dem Bericht geschehen muss. -/
inductive Berichtsweg133 where
  | schriftlich
  | vorstand
  | aufsichtsrat
  | firmenbuch
  deriving DecidableEq, Repr

/-- **§ 133 Abs 3 Satz 1 und 3:** Schriftlich; unverzüglich dem Vorstand und dem Aufsichtsrat vorlegen und zum Firmenbuch einreichen. Was fehlt.
    * @key p133/abs3/satz1
    * @key p133/abs3/satz3 -/
def fehltBeimBericht133 (tag : Datum) (schriftlich anVorstand anAufsichtsrat zumFirmenbuch : Bool) : Option (List Berichtsweg133) :=
  seit fassung2009 tag ((if schriftlich then [] else [.schriftlich]) ++ (if anVorstand then [] else [.vorstand]) ++
    (if anAufsichtsrat then [] else [.aufsichtsrat]) ++ (if zumFirmenbuch then [] else [.firmenbuch]))

/-- **§ 133 Abs 3 Satz 4:** Der Vorstand kündigt den Bericht bei der Einberufung der nächsten Hauptversammlung als Gegenstand der Beschlussfassung an.
    `naechsteVersammlung`: Es ist die nächste nach der Vorlage.
    * @key p133/abs3/satz4 -/
def ankuendigungNoetig133 (einberufen : Datum) (tag : Datum) (naechsteVersammlung : Bool) : Option Ausgang :=
  seitHV einberufen tag (folgeWenn (Wertung.ofBool naechsteVersammlung))

/-- **§ 133 Abs 4 Satz 1:** Bestellt das Gericht, trägt die Gesellschaft die Kosten. Für die von der Hauptversammlung bestellten sagt der Satz nichts.
    * @key p133/abs4/satz1 -/
def gesellschaftTraegtKosten133 (tag : Datum) (vomGerichtBestellt : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool vomGerichtBestellt))

/-- Haftung für den Schaden durch einen erfolglosen Vorstoß einer Minderheit (gemeinsame Bauart für § 133 Abs 4 und § 135 Abs 5): Die Voraussetzung
    (`erfolglos`) und Vorsatz oder grobe Fahrlässigkeit des einzelnen Aktionärs; die Haftenden haften zur ungeteilten Hand. -/
def haftungNachErfolglosigkeit (erfolglos vorsatz grobeFahrlaessigkeit : Wertung) : Ausgang :=
  folgeWenn (Wertung.und erfolglos (Wertung.oder vorsatz grobeFahrlaessigkeit))

/-- **§ 133 Abs 4 Satz 2:** Haftet ein antragstellender Aktionär? Wenn das Gericht den Antrag nicht stattgibt oder er nach dem Ergebnis der Prüfung
    unbegründet war, und ihm Vorsatz oder grobe Fahrlässigkeit zur Last fällt.
    * @key p133/abs4/satz2 -/
def haftungAntragsteller133 (tag : Datum) (abgewiesen : Bool) (nachErgebnisUnbegruendet vorsatz grobeFahrlaessigkeit : Wertung) : Option Ausgang :=
  seit fassung2009 tag (haftungNachErfolglosigkeit (Wertung.oder (Wertung.ofBool abgewiesen) nachErgebnisUnbegruendet) vorsatz grobeFahrlaessigkeit)

/-! ## Sätze -/

/-- § 130 Abs 1: Eine Stimmenmehrheit von 51 zu 49 genügt, 50 zu 50 nicht. -/
theorem hv_einfache_mehrheit_ag130 :
    bestelltHV130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true 51 49 = some .besteht ∧ bestelltHV130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true 50 50 = some .nichtGeregelt ∧
      bestelltHV130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ false 100 0 = some .nichtGeregelt := by
  decide

/-- § 130 Abs 1 Satz 2 und 3: Das Stimmverbot trifft alle drei Wege, sobald der Zusammenhang feststeht. -/
theorem stimmverbot_alle_wege_ag130 :
    stimmverbot130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ .ja .organmitgliedSelbst = some .ausgeschlossen ∧
      stimmverbot130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ .ja .organmitgliedFuerAnderen = some .ausgeschlossen ∧
      stimmverbot130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ .ja .vertreterDesOrganmitglieds = some .ausgeschlossen ∧
      stimmverbot130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ .nein .organmitgliedSelbst = some .nichtGeregelt ∧
      stimmverbot130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ .offen .organmitgliedSelbst = some .offen ∧
      stimmverbot130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ .ja .anderer = some .nichtGeregelt := by
  decide

/-- § 130 Abs 2: Genau zehn Prozent genügen; neun reichen nicht. Zwei Jahre nur bei der Geschäftsführung, nicht bei der Gründung. -/
theorem gericht_grenzen_ag130 :
    gerichtlicheBestellung130 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ true false ⟨2025, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 100 1000 ⟨2027, 3, 1⟩ .ja .ja = some .besteht ∧
      gerichtlicheBestellung130 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ true false ⟨2025, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 99 1000 ⟨2027, 3, 1⟩ .ja .ja = some .ausgeschlossen ∧
      gerichtlicheBestellung130 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ true false ⟨2025, 5, 31⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 100 1000 ⟨2027, 3, 1⟩ .ja .ja = some .ausgeschlossen ∧
      gerichtlicheBestellung130 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ true true ⟨2009, 8, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 100 1000 ⟨2027, 3, 1⟩ .ja .ja = some .besteht ∧
      gerichtlicheBestellung130 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ false false ⟨2025, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 100 1000 ⟨2027, 3, 1⟩ .ja .ja = some .ausgeschlossen := by
  decide

/-- § 130 Abs 2 Satz 3: Drei Monate vor der Hauptversammlung am 30. April: Erwerb am 30. Jänner genügt, am 31. nicht; vor dem 31. Mai reicht der
    28. Februar, vor dem 28. Februar der 28. November. Vor dem 1. Juni: 1. März genügt, 2. März nicht; ohne Halten nichts. -/
theorem besitzdauer_ag130 :
    besitzGenuegt130 ⟨2027, 1, 30⟩ ⟨2027, 4, 30⟩ .ja = .ja ∧ besitzGenuegt130 ⟨2027, 1, 31⟩ ⟨2027, 4, 30⟩ .ja = .nein ∧
      besitzGenuegt130 ⟨2027, 2, 28⟩ ⟨2027, 5, 31⟩ .ja = .ja ∧ besitzGenuegt130 ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ .ja = .nein ∧
      besitzGenuegt130 ⟨2026, 11, 28⟩ ⟨2027, 2, 28⟩ .ja = .ja ∧ besitzGenuegt130 ⟨2026, 11, 29⟩ ⟨2027, 2, 28⟩ .ja = .nein ∧
      besitzGenuegt130 ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ .ja = .ja ∧ besitzGenuegt130 ⟨2027, 3, 2⟩ ⟨2027, 6, 1⟩ .ja = .nein ∧
      besitzGenuegt130 ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ .nein = .nein ∧ besitzGenuegt130 ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ .offen = .offen := by
  decide

/-- § 130 Abs 2 Satz 1: Liegt der Vorgang am Tag der Hauptversammlung noch innerhalb der zwei Jahre, am Tag des Antrags aber nicht mehr, ist offen,
    welcher Tag zählt. -/
theorem zwei_jahre_lesarten_ag130 :
    zweiJahre130 false ⟨2025, 6, 10⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 20⟩ = .offen ∧
      zweiJahre130 false ⟨2025, 7, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 20⟩ = .ja ∧
      zweiJahre130 false ⟨2025, 5, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 20⟩ = .nein ∧
      zweiJahre130 false ⟨2026, 2, 28⟩ ⟨2028, 2, 29⟩ ⟨2028, 2, 29⟩ = .ja := by
  decide

/-- § 130 Abs 3: Der Austausch verlangt keine Besitzdauer (kein Erwerbstag unter den Eingaben); ohne jeden Grund ausgeschlossen, ein Beispiel genügt. -/
theorem austausch_ag130 :
    austausch130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true 100 1000 ⟨.ja, .nein, .nein, .nein⟩ = some .besteht ∧
      austausch130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true 100 1000 ⟨.nein, .ja, .nein, .nein⟩ = some .besteht ∧
      austausch130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true 100 1000 ⟨.nein, .nein, .ja, .nein⟩ = some .besteht ∧
      austausch130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true 100 1000 ⟨.nein, .nein, .nein, .ja⟩ = some .besteht ∧
      austausch130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true 100 1000 ⟨.nein, .nein, .nein, .nein⟩ = some .ausgeschlossen ∧
      austausch130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ false 100 1000 ⟨.ja, .nein, .nein, .nein⟩ = some .ausgeschlossen ∧
      austausch130 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true 99 1000 ⟨.ja, .nein, .nein, .nein⟩ = some .ausgeschlossen := by
  decide

/-- § 130 Abs 3 Satz 2: Versammlung Freitag, 23. April 2027: die zwei Wochen enden Freitag, 7. Mai. Versammlung Samstag, 24. April: Ende Samstag, 8. Mai,
    rückt auf Montag, 10. Mai. -/
theorem austausch_frist_ag130 :
    austauschRechtzeitig130 ⟨2027, 4, 23⟩ (argKalender .offen) ⟨2027, 4, 23⟩ ⟨2027, 5, 7⟩ = some .ja ∧
      austauschRechtzeitig130 ⟨2027, 4, 23⟩ (argKalender .offen) ⟨2027, 4, 23⟩ ⟨2027, 5, 8⟩ = some .nein ∧
      austauschRechtzeitig130 ⟨2027, 4, 24⟩ (argKalender .offen) ⟨2027, 4, 24⟩ ⟨2027, 5, 10⟩ = some .ja ∧
      austauschRechtzeitig130 ⟨2027, 4, 24⟩ (argKalender .offen) ⟨2027, 4, 24⟩ ⟨2027, 5, 11⟩ = some .nein := by
  decide +kernel

/-- § 131: Die Hauptversammlung ist nicht auf Wirtschaftsprüfer beschränkt, das Gericht schon; Organmitglieder sind in beiden Wegen ausgeschlossen. -/
theorem auswahl_ag131 :
    bestellbar131 ⟨2027, 1, 1⟩ .gericht ⟨false, false, false, .nein, .nein⟩ = some .ausgeschlossen ∧
      bestellbar131 ⟨2027, 1, 1⟩ .hauptversammlung ⟨false, false, false, .nein, .nein⟩ = some .nichtGeregelt ∧
      bestellbar131 ⟨2027, 1, 1⟩ .gericht ⟨true, false, false, .nein, .nein⟩ = some .nichtGeregelt ∧
      bestellbar131 ⟨2027, 1, 1⟩ .hauptversammlung ⟨true, true, false, .nein, .nein⟩ = some .ausgeschlossen ∧
      bestellbar131 ⟨2027, 1, 1⟩ .hauptversammlung ⟨true, false, true, .nein, .nein⟩ = some .ausgeschlossen ∧
      bestellbar131 ⟨2027, 1, 1⟩ .hauptversammlung ⟨true, false, false, .ja, .nein⟩ = some .ausgeschlossen ∧
      bestellbar131 ⟨2027, 1, 1⟩ .hauptversammlung ⟨true, false, false, .nein, .offen⟩ = some .offen := by
  decide

/-- §§ 130 Abs 4, 133: Wer gehört wird, was mit dem Bericht geschieht, wer die Kosten trägt. -/
theorem bericht_und_kosten_ag133 :
    anzuhoeren130 ⟨2027, 1, 1⟩ false = some [.aufsichtsrat] ∧ anzuhoeren130 ⟨2027, 1, 1⟩ true = some [.aufsichtsrat, .bestellterPruefer] ∧
      einsichtZuGestatten133 ⟨2027, 1, 1⟩ true = some .besteht ∧
      auskunftVerlangbar133 ⟨2027, 1, 1⟩ .vorstand .ja = some .besteht ∧ auskunftVerlangbar133 ⟨2027, 1, 1⟩ .aufsichtsrat .nein = some .nichtGeregelt ∧
      auskunftVerlangbar133 ⟨2027, 1, 1⟩ .sonstige .ja = some .nichtGeregelt ∧
      tatsacheImBericht133 ⟨2027, 1, 1⟩ .ja = some .ausgeschlossen ∧ tatsacheImBericht133 ⟨2027, 1, 1⟩ .nein = some .nichtGeregelt ∧
      fehltBeimBericht133 ⟨2027, 1, 1⟩ false false false false = some [.schriftlich, .vorstand, .aufsichtsrat, .firmenbuch] ∧
      fehltBeimBericht133 ⟨2027, 1, 1⟩ true true true true = some [] ∧
      ankuendigungNoetig133 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true = some .besteht ∧
      gesellschaftTraegtKosten133 ⟨2027, 1, 1⟩ true = some .besteht ∧ gesellschaftTraegtKosten133 ⟨2027, 1, 1⟩ false = some .nichtGeregelt := by
  decide

/-- § 133 Abs 4 Satz 2: Abweisung oder unbegründeter Antrag allein genügt nicht; es braucht Vorsatz oder grobe Fahrlässigkeit. -/
theorem antragsteller_haftung_ag133 :
    haftungAntragsteller133 ⟨2027, 1, 1⟩ true .nein .ja .nein = some .besteht ∧
      haftungAntragsteller133 ⟨2027, 1, 1⟩ false .ja .nein .ja = some .besteht ∧
      haftungAntragsteller133 ⟨2027, 1, 1⟩ true .nein .nein .nein = some .nichtGeregelt ∧
      haftungAntragsteller133 ⟨2027, 1, 1⟩ false .nein .ja .ja = some .nichtGeregelt ∧
      haftungAntragsteller133 ⟨2027, 1, 1⟩ true .nein .offen .nein = some .offen := by
  decide

/-- § 130 Abs 4 Satz 2: Sicherheit nur für die Bestellung nach Abs 2, auf Verlangen und bei glaubhaftem Anspruch; liegt alles vor, entscheidet das
    Gericht (`offen`), es muss nicht. -/
theorem sicherheit_ag130 :
    sicherheit130 ⟨2027, 1, 1⟩ true true .ja = some .offen ∧ sicherheit130 ⟨2027, 1, 1⟩ true false .ja = some .ausgeschlossen ∧
      sicherheit130 ⟨2027, 1, 1⟩ true true .nein = some .ausgeschlossen ∧ sicherheit130 ⟨2027, 1, 1⟩ false true .ja = some .nichtGeregelt := by
  decide

/-- §§ 130 bis 133 gelten ab 1. August 2009. -/
theorem geltungstage_ag130 :
    bestelltHV130 ⟨2009, 7, 31⟩ ⟨2009, 7, 31⟩ true 1 0 = none ∧ bestelltHV130 ⟨2009, 8, 1⟩ ⟨2009, 8, 1⟩ true 1 0 = some .besteht ∧
      einsichtZuGestatten133 ⟨2009, 7, 31⟩ true = none ∧ anzuhoeren130 ⟨2009, 7, 31⟩ true = none ∧
      austauschRechtzeitig130 ⟨2009, 7, 31⟩ (argKalender .offen) ⟨2009, 7, 31⟩ ⟨2009, 8, 1⟩ = none := by
  decide +kernel

/-- § 130 Abs 3 Satz 2: Wo die beiden Fristregeln auseinandergehen (Ende am Karfreitag, dem 26. März 2027), ist ein Antrag am Dienstag nach Ostern offen. -/
theorem fristregeln_offen_ag130 : austauschRechtzeitig130 ⟨2027, 3, 12⟩ (argKalender .offen) ⟨2027, 3, 12⟩ ⟨2027, 3, 30⟩ = some .offen := by
  decide +kernel

/-- § 130 Abs 2: Zehn Prozent brauchen ein Grundkapital; und Verdachtsgründe ersetzen den Besitz nicht. -/
theorem voraussetzungen_einzeln_ag130 :
    schwelleErreicht 10 1 1 = true ∧ schwelleErreicht 10 0 0 = false ∧ schwelleErreicht 10 100 1010 = false ∧
      gerichtlicheBestellung130 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ true false ⟨2026, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 100 1000 ⟨2027, 3, 2⟩ .ja .ja = some .ausgeschlossen := by
  decide

/-- § 131 Abs 2 Satz 2: Wer befangen ist, scheidet als Sonderprüfer aus, gleich welche Merkmale der §§ 271 und 271a UGB sonst vorliegen. -/
theorem befangener_ausgeschlossen_ag131 (g p : Grund) (b : Bool) (z7 g271 a271 : Wertung) (g271a : Grund271a) (w : Wertung) :
    ugbGrund131 ⟨2027, 1, 1⟩ .ja g b p z7 g271 a271 g271a w = some .ja ∧
      bestellbar131 ⟨2027, 1, 1⟩ .gericht ⟨true, false, false, .nein, .ja⟩ = some .ausgeschlossen := by
  exact ⟨rfl, by decide⟩

/-- § 132 mit § 275 UGB: Ohne Verletzung nichts; bei leichter Fahrlässigkeit an einer kleinen Gesellschaft höchstens zwei Millionen Euro, bei
    Befangenheit ohne Grenze. -/
theorem ersatz_sonderpruefer_ag132 :
    ersatzSonderpruefer132 ⟨2027, 1, 1⟩ false { bilanzsumme := 1000000, umsatz := 1000000, arbeitnehmer := 5 } true false 3000000 = some 0 ∧
      ersatzSonderpruefer132 ⟨2027, 1, 1⟩ true { bilanzsumme := 1000000, umsatz := 1000000, arbeitnehmer := 5 } true false 3000000 = some 2000000 ∧
      ersatzSonderpruefer132 ⟨2027, 1, 1⟩ true { bilanzsumme := 1000000, umsatz := 1000000, arbeitnehmer := 5 } true true 3000000 = some 3000000 := by
  decide

/-- § 132 mit § 275 Abs 5 UGB: Fünf Jahre ab dem als Beginn angegebenen 1. März 2027: am 1. März 2032 noch nicht verjährt, am 2. März schon. -/
theorem verjaehrung_ag132 :
    verjaehrtSonderpruefer132 ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ = some .nein ∧ verjaehrtSonderpruefer132 ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = some .ja := by
  decide +kernel

/-- § 262 Abs 16: Eine vor dem 1. August 2009 einberufene Hauptversammlung fällt unter das alte Recht. -/
theorem uebergang_ag130 :
    bestelltHV130 ⟨2009, 7, 31⟩ ⟨2009, 9, 1⟩ true 1 0 = none ∧ bestelltHV130 ⟨2009, 8, 1⟩ ⟨2009, 9, 1⟩ true 1 0 = some .besteht := by
  decide

/-- Abweichung zur GmbH (§ 45 GmbHG): Dort genügt auch eine Stammeinlage von 700 000 Euro (in Cent) ohne zehn Prozent; § 130 Abs 2 kennt nur den Anteil. -/
theorem minderheit_ohne_betragsgrenze_ag130 :
    AustrianLawLean.GmbHG.Minderheitsrechte45.minderheitErreicht45 70000000 1000000000 = some true ∧ schwelleErreicht 10 70000000 1000000000 = false := by
  decide

end AustrianLawLean.AktG.Sonderpruefung130
