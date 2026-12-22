import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.Konventionalstrafe
import AustrianLawLean.KSchG.Immobiliengeschaefte
import AustrianLawLean.MaklerG.Allgemein

/-!
# Beendigung, Alleinvermittlungsauftrag, Provision ohne Vermittlungserfolg (§§ 12 bis 15 MaklerG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, Maklergesetz (Gesetzesnummer `10003415`): § 12 (`NOR12038524`), § 13 (`NOR12038525`), § 14 (`NOR12038526`), § 15 (`NOR12038527`).

Zitate:
* **§ 12 MaklerG** (`NOR12038524`):
  * § 12 Abs 1: „Ein auf bestimmte Zeit geschlossener Maklervertrag endet mit dem Ablauf der Zeit, für die er eingegangen wurde.“
  * § 12 Abs 2: „Bei Vorliegen wichtiger Gründe kann der Maklervertrag von jedem Vertragspartner ohne Einhaltung einer Frist vorzeitig aufgelöst werden.“
* **§ 13 MaklerG** (`NOR12038525`):
  * § 13: „Ist keine bestimmte Vertragsdauer vereinbart, so kann der Maklervertrag von jedem Vertragspartner jederzeit ohne Einhaltung einer Frist gekündigt werden.“
* **§ 14 MaklerG** (`NOR12038526`):
  * § 14 Abs 1 Satz 1: „Verpflichtet sich der Auftraggeber, für das zu vermittelnde Geschäft keinen anderen Makler in Anspruch zu nehmen, so liegt ein Alleinvermittlungsauftrag vor.“
  * § 14 Abs 1 Satz 2: „Bei diesem muß sich der Makler nach Kräften um die Vermittlung bemühen.“
  * § 14 Abs 2 Satz 1: „Der Alleinvermittlungsauftrag kann nur befristet auf angemessene Dauer abgeschlossen werden.“
  * § 14 Abs 2 Satz 2: „Gleiches gilt für jede Verlängerung.“
* **§ 15 MaklerG** (`NOR12038527`):
  * § 15 Abs 1 Satz 1: „Eine Vereinbarung, wonach der Auftraggeber, etwa als Entschädigung oder Ersatz für Aufwendungen und Mühewaltung, auch ohne einen dem Makler zurechenbaren Vermittlungserfolg einen Betrag zu leisten hat, ist nur bis zur Höhe der vereinbarten oder ortsüblichen Provision und nur für den Fall zulässig, daß“
  * § 15 Abs 1 Z 1: „das im Maklervertrag bezeichnete Geschäft wider Treu und Glauben nur deshalb nicht zustandekommt, weil der Auftraggeber entgegen dem bisherigen Verhandlungsverlauf einen für das Zustandekommen des Geschäfts erforderlichen Rechtsakt ohne beachtenswerten Grund unterläßt;“
  * § 15 Abs 1 Z 2: „mit dem vom Makler vermittelten Dritten ein anderes als ein zweckgleichwertiges Geschäft zustandekommt, sofern die Vermittlung des Geschäfts in den Tätigkeitsbereich des Maklers fällt;“
  * § 15 Abs 1 Z 3: „das im Maklervertrag bezeichnete Geschäft nicht mit dem Auftraggeber, sondern mit einer anderen Person zustandekommt, weil der Auftraggeber dieser die ihm vom Makler bekanntgegebene Möglichkeit zum Abschluß mitgeteilt hat oder das Geschäft nicht mit dem vermittelten Dritten, sondern mit einer anderen Person zustandekommt, weil der vermittelte Dritte dieser die Geschäftsgelegenheit bekanntgegeben hat, oder“
  * § 15 Abs 1 Z 4: „das Geschäft nicht mit dem vermittelten Dritten zustandekommt, weil ein gesetzliches oder ein vertragliches Vorkaufs-, Wiederkaufs- oder Eintrittsrecht ausgeübt wird.“
  * § 15 Abs 2 Satz 1: „Eine solche Leistung kann bei einem Alleinvermittlungsauftrag weiters für den Fall vereinbart werden, daß“
  * § 15 Abs 2 Z 1: „der Alleinvermittlungsauftrag vom Auftraggeber vertragswidrig ohne wichtigen Grund vorzeitig aufgelöst wird;“
  * § 15 Abs 2 Z 2: „das Geschäft während der Dauer des Alleinvermittlungsauftrags vertragswidrig durch die Vermittlung eines anderen vom Auftraggeber beauftragten Maklers zustandegekommen ist, oder“
  * § 15 Abs 2 Z 3: „das Geschäft während der Dauer des Alleinvermittlungsauftrags auf andere Art als durch die Vermittlung eines anderen vom Auftraggeber beauftragten Maklers zustandegekommen ist.“
  * § 15 Abs 3: „Leistungen nach Abs. 1 und Abs. 2 gelten als Vergütungsbetrag im Sinn des § 1336 ABGB.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Unabdingbar sind § 4 Abs 2, §§ 6, 7 und 13 zum Nachteil des Auftraggebers (§ 18 bei Immobilienmaklern, § 40 bei Kreditvermittlern, § 32 bei Versicherungsmaklern mit § 13). Die Höchstdauer für Verbraucher steht in `KSchG.Immobiliengeschaefte` (§ 30c KSchG), die Schriftform der Vereinbarungen für Verbraucher ebendort (§ 31 KSchG, `wirksamAbs1`).

Die Funktionen mit einem Ergebnis für den konkreten Fall fragen den Tag des Maklervertrags ab (`Uebergang.nurAbStamm`; vor dem 1. 7. 1996 oder ohne Tag `offen`). Die Teilbausteine `fallErfuellt`, `ohneBeachtenswertenGrund`, `obergrenze`, `wirksamerBetrag` und `nachMaessigung` prüfen ihn nicht und gelten nur für Verträge ab dem 1. 7. 1996.

## Rechtsprechung

Abfragen am 22. Dezember 2026 (RIS Justiz): § 12 (5), § 13 (0), § 14 (5), § 15 (12, zehn gelesen). VwGH und VfGH: keine zu diesen Paragraphen.

* **OGH RS0113230** (`ECLI:AT:OGH0002:1999:RS0113230`): »Als wichtiger Grund für die fristlose Auflösung von befristeten Maklerverträgen wird nach den allgemeinen Grundsätzen für Dauerschuldverhältnisse ein solcher angesehen, der die Fortsetzung des Maklervertrags unzumutbar macht. Dies ist immer dann der Fall, wenn das Vertrauensverhältnis zum Vertragspartner so schwer gestört ist, dass eine Aufrechterhaltung des Vertragsverhältnisses nicht mehr zumutbar ist« Der wichtige Grund ist Wertung.
* **OGH RS0113231** (`ECLI:AT:OGH0002:1999:RS0113231`): »Welche Gründe im Fall der vorzeitigen Auflösung die Fortsetzung des Vertragsverhältnisses unzumutbar machen, muss immer auf Grund einer Interessenabwägung (Gegenüberstellung von Auflösungsinteresse einerseits und Bestandsinteresse andererseits) festgestellt werden.«
* **OGH RS0062765** (`ECLI:AT:OGH0002:1957:RS0062765`): »Die Umstände, die die Ausführung des Geschäftes hindern und den Geschäftsherrn von der Provisionszahlung befreien, müssen nicht gerade in der Person seines Vertragspartners (des Dritten) gelegen sein, sondern es genügen auch wichtige Umstände, die in seiner Person liegen, daher auch Umstände, die durch einen anderweitigen Dritten herbeigeführt werden.« (zu § 7 Abs 2, ältere Fassung)
* **OGH RS0062788** (`ECLI:AT:OGH0002:1975:RS0062788`): »Der Alleinvermittlungsauftrag ist, wenn er ohne zeitliche Begrenzung ausgesprochen oder eine zu lange Frist vereinbart wurde, nicht unwirksam, sondern es gilt die unter Berücksichtigung der Umstände des Falles nach der Verkehrssitte und nach billigem Ermessen zu ermittelnde angemessene Zeitdauer.« Siehe Spannungen.
* **OGH RS0062792** (`ECLI:AT:OGH0002:1978:RS0062792`): »Die Dauer der zeitlichen Bindung des Auftraggebers an den vertraglich übernommenen Widerrufsverzicht unterliegt den von der Verkehrssitte und dem billigen Ermessen in angemessener Weise für den Einzelfall nach den besonderen Umständen gebotenen Grenzen, deren Überschreitung jedoch nicht die Unwirksamkeit des Auftrages, sondern bloß die zeitgerechte Beendigung der Bindung des Auftraggebers zur Folge hat« (ältere Rechtslage)
* **OGH RS0062781** (`ECLI:AT:OGH0002:1981:RS0062781`): »Der Geschäftsherr ist grundsätzlich - auch beim Alleinvermittlungsauftrag - selbst zur grundlosen Ablehnung des Abschlusses des vom Gelegenheitsmakler vermittelten Rechtsgeschäftes berechtigt.« (teils ältere Rechtslage)
* **OGH RS0118179** (`ECLI:AT:OGH0002:2003:RS0118179`): »Beachtenswert ist ein Grund auch dann, wenn er in der Privatsphäre des Auftraggebers liegt und von subjektiven Erwägungen getragen ist. Alle nicht vom Auftraggeber zu vertretenden Gründe sind beachtenswert im Sinne des § 15 Abs 1 Z 1 MaklerG.« Das Modell leitet daraus ab: nicht zu vertretende Gründe sind beachtenswert.
* **OGH RS0121103** (`ECLI:AT:OGH0002:2006:RS0121103`): »Das Vorliegen beachtenswerter Gründe hat grundsätzlich der Auftraggeber des Maklers zu beweisen.«
* **OGH RS0061580** (`ECLI:AT:OGH0002:1980:RS0061580`): »Das Wort "vorsehen" im § 9 Abs 1 ImmMV bedeutet, dass in den dort taxativ aufgezählten Fällen eine ohne Rücksicht auf den Erfolg der Vermittlung zu bezahlende Provision oder sonstige Vergütung nur verlangt werden, wenn dies ausdrücklich vereinbart wurde.« (zur Immobilienmaklerverordnung, nicht modelliert)
* **OGH RS0116974** (`ECLI:AT:OGH0002:2002:RS0116974`): »Ist das vermittelte Geschäft aufschiebend bedingt und wird es vor Eintritt der Bedingung einvernehmlich aufgelöst, so steht dem Makler eine Provision nur bei absichtlicher Provisionsverhinderung oder bei Vorliegen einer Vereinbarung nach § 15 Abs 1 Z 1 MaklerG zu. Der Nachweis, dass die Bedingung eingetreten wäre, genügt nicht.« Im Modell der Fall einer anderen Ursache; kein eigener Tatbestand.
* Eine Vereinbarung nach § 15 Abs 2 Z 1 kann nach **OGH RS0120254** (`ECLI:AT:OGH0002:2005:RS0120254`): »keine Leistung vorsehen, die über die - zulässigerweise - vereinbarte Provision hinausgeht.«
* **OGH RS0114547** (`ECLI:AT:OGH0002:2000:RS0114547`): »Bei der vorzeitigen Auflösung eines befristeten Alleinvermittlungsauftrags ohne wichtigen Grund durch den Auftraggeber gilt als Maßstab für die Ermittlung des die Untergrenze jeder Mäßigung definierenden tatsächlichen Schadens die Intensität der vom Makler bis zur Vertragsauflösung erbrachten Vermittlungstätigkeit; die Höhe des möglichen Provisionsverlustes ist also nicht als wirklicher Schaden und deshalb auch nicht als Untergrenze der Mäßigung des Vergütungsbetrags anzusehen.« Der gemäßigte Betrag liegt nicht unter dem tatsächlichen Schaden; die Höhe des möglichen Provisionsverlusts ist nicht die Untergrenze.
* **OLG/LG, gelesen:** RKL0000134 (beachtenswerter Grund bei abweichender Finanzierungszusage) und RES0000133 (§ 15 gilt, wenn das Geschäft nicht zustande kommt, § 7 Abs 2 setzt es voraus).
* **Gelesen, nicht modelliert:** RS0118180 (Einzelfall), RS0062895 (Treu und Glauben beim Agenten).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt.

**Wortlautfragen** (nicht als Spannung geführt):
* § 14 Abs 2: „Der Alleinvermittlungsauftrag kann nur befristet auf angemessene Dauer abgeschlossen werden.“ Was eine unbefristete oder zu lange Vereinbarung bewirkt, sagt der Wortlaut nicht; nach RS0062788 ist sie nicht unwirksam, sondern gilt für die angemessene Zeit. Das Modell führt die Zulässigkeit der vereinbarten Dauer (`dauerZulaessig`), nicht die Geltungsdauer.
* § 15 Abs 1 begrenzt die Leistung auf die ‚vereinbarte oder ortsübliche‘ Provision. Das Modell nimmt die vereinbarte, ohne Vereinbarung die ortsübliche.
* § 30c KSchG begrenzt die Dauer für Verbraucher; ob der Umstand, dass die Höchstdauer eingehalten ist, die Angemessenheit nach § 14 Abs 2 belegt, sagen die Texte nicht. Das Modell verlangt beides.
* § 15 verlangt für die Fälle des Abs 1 und des Abs 2 Z 2 und 3 ein Zustandekommen (oder Nichtzustandekommen) mit einer bestimmten Person, für die vorzeitige Auflösung (Abs 2 Z 1) keines. Beim Abs 2 Z 2 und 3 sagt der Text nicht, ob ein Abschluss durch eine andere Person als den Auftraggeber ‚das Geschäft‘ ist: `offen`.

## Befunde

* **Ohne wichtigen Grund gibt es bei befristetem Vertrag kein Lösungsrecht aus den §§ 12 und 13, bei unbefristetem jederzeit (`aufloesungsrecht_grenzfaelle`).**
* **Provision ohne Erfolg nur in den sieben Fällen, drei davon nur beim Alleinvermittlungsauftrag (`nur_alleinvermittlung_abs2`).**

**Annahmen:** (1) Fristablauf nach § 12 Abs 1 ist bloßer Zeitablauf und rückt nicht auf einen Werktag. (2) Beträge in Cent.

## Nicht modelliert

* Vertragsstrafen und Schadenersatz außerhalb der §§ 15 und 3; Rücktrittsrechte nach KSchG und FAGG (`KSchG.Ruecktritt`, `FAGG.Verbraucherkauf`).

Keine Rechtsauskunft. Siehe README.

## Mutation

Stand 22. Dezember 2026, die bei der Review-Behebung geänderten Definitionen: 55 gültige Mutanten, 55 getötet.
-/

-- Modultabelle: §§ 12–15 MaklerG, OGH RS0113230, RS0062788, RS0118179, RS0120254, RS0114547 | `aufloesungsrecht_grenzfaelle`, `alleinvermittlung_dauer_grenzfaelle`, `nur_alleinvermittlung_abs2`, `verguetung_hoechstens_provision`

namespace AustrianLawLean.MaklerG.Beendigung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MaklerG.Allgemein (ausTatsache)

/-! ## Ende und Kündigung (§§ 12 und 13) -/

/-- @key p12/abs1

    § 12 Abs 1: Ist ein auf bestimmte Zeit geschlossener Vertrag am Tag `tag` noch in Kraft? -/
def befristetLaeuft (vertrag ende : Option Datum) (tag : Datum) : Wertung :=
  Uebergang.nurAbStamm vertrag (match ende with
    | none => .offen
    | some e => ofBool (Datum.le tag e))

/-- @key p12/abs2, p13/t1

    §§ 12 Abs 2 und 13: Gibt eine dieser beiden Bestimmungen das Recht, den Vertrag ohne Frist zu beenden? Unbefristet: jederzeit (§ 13). Befristet: nur aus wichtigem Grund (§ 12 Abs 2). `nein` heißt nur ‚nicht nach §§ 12, 13‘; Rücktrittsrechte nach §§ 3 und 30a KSchG oder dem FAGG sind nicht Gegenstand. -/
def gesetzlichesLoesungsrecht (vertrag : Option Datum) (befristet : Option Bool) (wichtigerGrund : Wertung) : Wertung :=
  Uebergang.nurAbStamm vertrag (match befristet with
    | some false => .ja
    | some true => wichtigerGrund
    | none => if wichtigerGrund = .ja then .ja else .offen)

/-! ## Alleinvermittlungsauftrag (§ 14) -/

/-- @key p14/abs1/satz1, p14/abs1/satz2

    § 14 Abs 1: Alleinvermittlung liegt vor, wenn sich der Auftraggeber verpflichtet, keinen anderen Makler in Anspruch zu nehmen (Eingabe). Beim Alleinvermittlungsauftrag muss sich der Makler nach Kräften bemühen (mit `Allgemein.bemuehenPflicht`). -/
def bemuehenBeiAlleinvermittlung (vertrag : Option Datum) (verpflichtetKeinenAnderenMakler andereVereinbarung : Option Bool) : Wertung :=
  Uebergang.nurAbStamm vertrag (Allgemein.bemuehenPflicht verpflichtetKeinenAnderenMakler (some false) andereVereinbarung)

/-- @key p14/abs2/satz1, p14/abs2/satz2

    § 14 Abs 2: Ist die vereinbarte Dauer (auch jeder Verlängerung) zulässig? Nur befristet und angemessen (Wertung). Für Verbraucher bei den in § 30c KSchG genannten Geschäften zusätzlich die Höchstdauer dort. -/
def dauerZulaessig (vertrag : Option Datum) (befristet : Option Bool) (angemessen : Wertung) (verbraucher : Bool) (art : KSchG.Immobiliengeschaefte.Vermittlung)
    (monate : Nat) (besondereUmstaende : Wertung) : Wertung :=
  let grund := und (ausTatsache befristet) angemessen
  Uebergang.nurAbStamm vertrag (if verbraucher && KSchG.Immobiliengeschaefte.hoechstdauerMonate art ≠ none then
    und grund (KSchG.Immobiliengeschaefte.dauerZulaessig verbraucher art monate besondereUmstaende)
  else grund)

/-! ## Provision ohne Vermittlungserfolg (§ 15) -/

/-- Wie das Geschäft ausgegangen ist, für das der Maklervertrag geschlossen wurde. -/
inductive Abschluss where
  /-- Zwischen dem Auftraggeber und dem vermittelten Dritten (bei Abs 1 Z 2 das andere Geschäft). -/
  | auftraggeberUndDritter
  /-- Eine andere Person anstelle des Auftraggebers hat mit dem vermittelten Dritten geschlossen. -/
  | andererStattAuftraggeber
  /-- Der Auftraggeber hat mit einer anderen Person als dem vermittelten Dritten geschlossen. -/
  | andererStattDrittem
  /-- Kein Geschäft. -/
  | keines
  deriving DecidableEq, Repr

/-- Die Fälle, für die eine Leistung ohne Vermittlungserfolg vereinbart werden kann. Außer bei der vorzeitigen Auflösung gehört zum Tatbestand, ob und mit wem das Geschäft zustande gekommen ist (`none`: unbekannt). -/
inductive Fall15 where
  /-- Abs 1 Z 1: Das bezeichnete Geschäft kommt nicht zustande, weil der Auftraggeber wider Treu und Glauben einen Rechtsakt ohne beachtenswerten Grund unterlässt (RS0116249: nicht bei bloßer Nichtausführung eines wirksamen Geschäfts). -/
  | abschlussUnterlassen (abschluss : Option Abschluss) (widerTreuUndGlauben entgegenVerhandlungsverlauf ohneBeachtenswertenGrund : Wertung)
  /-- Abs 1 Z 2: Mit dem vermittelten Dritten kommt ein nicht zweckgleichwertiges anderes Geschäft zustande, das in den Tätigkeitsbereich fällt. -/
  | anderesGeschaeft (abschluss : Option Abschluss) (zweckgleichwertig : Wertung) (imTaetigkeitsbereich : Wertung)
  /-- Abs 1 Z 3: Ein anderer schließt, weil der Auftraggeber (anstelle seiner) oder der vermittelte Dritte (anstelle seiner) die Möglichkeit weitergegeben hat. -/
  | weitergabe (abschluss : Option Abschluss) (vonDemErsetztenWeitergegeben : Option Bool)
  /-- Abs 1 Z 4: Vorkaufs-, Wiederkaufs- oder Eintrittsrecht. -/
  | vorkaufsOderEintrittsrecht (abschluss : Option Abschluss) (ausgeuebt : Option Bool)
  /-- Abs 2 Z 1: vertragswidrige vorzeitige Auflösung des Alleinvermittlungsauftrags ohne wichtigen Grund. -/
  | vorzeitigeAufloesung (vertragswidrig ohneWichtigenGrund : Wertung)
  /-- Abs 2 Z 2: vertragswidrige Vermittlung durch einen anderen Makler während der Dauer. -/
  | andererMakler (abschluss : Option Abschluss) (vertragswidrig : Wertung) (waehrendDerDauer : Option Bool)
  /-- Abs 2 Z 3: Geschäft auf andere Art während der Dauer. -/
  | aufAndereArt (abschluss : Option Abschluss) (waehrendDerDauer : Option Bool)
  /-- Kein Fall des § 15. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- @key p15/abs1/z1

    § 15 Abs 1 Z 1 mit RS0118179: nicht zu vertretende Gründe sind beachtenswert. `ohneBeachtenswertenGrund` ist `nein`, wenn feststeht, dass der Grund nicht zu vertreten ist. -/
def ohneBeachtenswertenGrund (grundNichtZuVertreten ohneBeachtenswertenGrundNachBeweis : Wertung) : Wertung :=
  if grundNichtZuVertreten = .ja then .nein else ohneBeachtenswertenGrundNachBeweis

/-- § 15 Abs 2: Fälle, die einen Alleinvermittlungsauftrag voraussetzen. -/
def nurBeiAlleinvermittlung : Fall15 → Bool
  | .vorzeitigeAufloesung .. | .andererMakler .. | .aufAndereArt .. => true
  | _ => false

/-- Ist das Geschäft ‚das Geschäft‘ des Abs 2 Z 2 und 3 zustande gekommen? Mit dem Auftraggeber als Partei ja, ohne Geschäft nein, durch eine andere Person anstelle des Auftraggebers sagt der Text es nicht. -/
def zustandeNachAbs2 : Option Abschluss → Wertung
  | some .auftraggeberUndDritter | some .andererStattDrittem => .ja
  | some .keines => .nein
  | some .andererStattAuftraggeber | none => .offen

/-- Die Voraussetzungen des Falles. -/
def fallErfuellt : Fall15 → Wertung
  | .abschlussUnterlassen x a b c =>
    und (match x with | some .keines => .ja | some _ => .nein | none => .offen) (und a (und b c))
  | .anderesGeschaeft x g t =>
    und (match x with | some .auftraggeberUndDritter => .ja | some .andererStattAuftraggeber => .offen | some _ => .nein | none => .offen) (und (nicht g) t)
  | .weitergabe x m =>
    und (match x with | some .andererStattAuftraggeber | some .andererStattDrittem => .ja | some _ => .nein | none => .offen) (ausTatsache m)
  | .vorkaufsOderEintrittsrecht x a =>
    und (match x with | some .andererStattDrittem | some .keines => .ja | some _ => .nein | none => .offen) (ausTatsache a)
  | .vorzeitigeAufloesung v g => und v g
  | .andererMakler x v d => und (zustandeNachAbs2 x) (und v (ausTatsache d))
  | .aufAndereArt x d => und (zustandeNachAbs2 x) (ausTatsache d)
  | .sonstiger => .nein

/-- @key p15/abs1/satz1, p15/abs1/z1, p15/abs1/z2, p15/abs1/z3, p15/abs1/z4, p15/abs2/satz1, p15/abs2/z1, p15/abs2/z2, p15/abs2/z3

    § 15 Abs 1 und 2: Ist die Vereinbarung für diesen Fall zulässig und wirksam? Abs 1 bei jedem Maklervertrag, Abs 2 nur beim Alleinvermittlungsauftrag (Eingabe). Mit Verbrauchern ist die Vereinbarung nach § 31 Abs 1 Z 3 KSchG nur ausdrücklich und schriftlich wirksam (`KSchG.Immobiliengeschaefte.wirksamAbs1`; `form = none`: unbekannt). -/
def zulaessigNach15 (vertrag : Option Datum) (alleinvermittlung verbraucher : Option Bool) (form : Option KSchG.Immobiliengeschaefte.Form) (fall : Fall15) : Wertung :=
  let tatbestand := if nurBeiAlleinvermittlung fall then und (ausTatsache alleinvermittlung) (fallErfuellt fall) else fallErfuellt fall
  let formWirksam := match form with
    | none => .offen
    | some f => KSchG.Immobiliengeschaefte.wirksamAbs1 .fehlenderVermittlungserfolg f
  Uebergang.nurAbStamm vertrag (match verbraucher with
    | some true => und tatbestand formWirksam
    | some false => tatbestand
    | none => if formWirksam = .ja then tatbestand else und tatbestand .offen)

/-- @key p15/abs1/satz1

    § 15 Abs 1: Höchstbetrag: die vereinbarte, sonst die ortsübliche Provision. -/
def obergrenze (vereinbarteProvision ortsueblicheProvision : Option Nat) : Option Nat :=
  vereinbarteProvision.or ortsueblicheProvision

/-- @key p15/abs1/satz1

    Der wirksame Teil eines vereinbarten Betrags (‚nur bis zur Höhe‘). -/
def wirksamerBetrag (vereinbart : Nat) (grenze : Option Nat) : Option Nat := grenze.map (min vereinbart)

/-- @key p15/abs3

    § 15 Abs 3: Die Leistungen sind Vergütungsbetrag im Sinn des § 1336 ABGB: richterliche Mäßigung, nicht unter den tatsächlichen Schaden (RS0114547); gerechnet mit `ABGB.Konventionalstrafe.zuZahlenCent`. -/
def nachMaessigung (betrag tatsaechlicherSchaden gemaessigt : Nat) : Nat :=
  ABGB.Konventionalstrafe.zuZahlenCent .rechtsprechung betrag tatsaechlicherSchaden gemaessigt

/-! ## Sätze -/

/-- §§ 12 Abs 2 und 13. -/
theorem aufloesungsrecht_grenzfaelle :
    gesetzlichesLoesungsrecht (some ⟨2026, 3, 2⟩) (some false) .nein = .ja ∧ gesetzlichesLoesungsrecht (some ⟨2026, 3, 2⟩) (some true) .nein = .nein ∧
    gesetzlichesLoesungsrecht (some ⟨2026, 3, 2⟩) (some true) .ja = .ja ∧ gesetzlichesLoesungsrecht (some ⟨2026, 3, 2⟩) (some true) .offen = .offen ∧
    gesetzlichesLoesungsrecht (some ⟨2026, 3, 2⟩) none .ja = .ja ∧ gesetzlichesLoesungsrecht (some ⟨2026, 3, 2⟩) none .nein = .offen ∧
    gesetzlichesLoesungsrecht (some ⟨1996, 6, 30⟩) (some false) .nein = .offen ∧ gesetzlichesLoesungsrecht none (some false) .nein = .offen := by
  decide

/-- § 12 Abs 1 an der Grenze. -/
theorem befristet_grenze :
    befristetLaeuft (some ⟨2026, 3, 2⟩) (some ⟨2026, 9, 30⟩) ⟨2026, 9, 30⟩ = .ja ∧ befristetLaeuft (some ⟨2026, 3, 2⟩) (some ⟨2026, 9, 30⟩) ⟨2026, 10, 1⟩ = .nein ∧
    befristetLaeuft (some ⟨2026, 3, 2⟩) none ⟨2026, 10, 1⟩ = .offen ∧ befristetLaeuft (some ⟨1996, 6, 30⟩) (some ⟨1996, 9, 30⟩) ⟨1996, 9, 1⟩ = .offen := by
  decide

/-- § 14 Abs 1. -/
theorem alleinvermittlung_grenzfaelle :
    bemuehenBeiAlleinvermittlung (some ⟨2026, 3, 2⟩) (some true) (some false) = .ja ∧ bemuehenBeiAlleinvermittlung (some ⟨2026, 3, 2⟩) (some false) (some false) = .nein ∧
    bemuehenBeiAlleinvermittlung (some ⟨2026, 3, 2⟩) (some false) (some true) = .offen ∧ bemuehenBeiAlleinvermittlung none (some true) (some false) = .offen := by
  decide

/-- § 14 Abs 2 mit § 30c KSchG, beidseitig. -/
theorem alleinvermittlung_dauer_grenzfaelle :
    dauerZulaessig (some ⟨2026, 3, 2⟩) (some false) .ja true .bestandWohnung 3 .nein = .nein ∧
    dauerZulaessig (some ⟨2026, 3, 2⟩) (some true) .ja true .bestandWohnung 3 .nein = .ja ∧ dauerZulaessig (some ⟨2026, 3, 2⟩) (some true) .ja true .bestandWohnung 4 .nein = .nein ∧
    dauerZulaessig (some ⟨2026, 3, 2⟩) (some true) .ja true .bestandWohnung 4 .ja = .offen ∧ dauerZulaessig (some ⟨2026, 3, 2⟩) (some true) .nein true .bestandWohnung 3 .nein = .nein ∧
    dauerZulaessig (some ⟨2026, 3, 2⟩) (some true) .offen false .bestandWohnung 40 .nein = .offen ∧ dauerZulaessig (some ⟨2026, 3, 2⟩) (some true) .ja false .bestandWohnung 40 .nein = .ja ∧
    dauerZulaessig (some ⟨2026, 3, 2⟩) (some true) .ja true .sonstige 40 .nein = .ja ∧ dauerZulaessig (some ⟨2026, 3, 2⟩) none .ja true .sonstige 1 .nein = .offen ∧
    dauerZulaessig (some ⟨1996, 6, 30⟩) (some true) .ja true .bestandWohnung 3 .nein = .offen := by
  decide

/-- § 15 Abs 1: die vier Fälle samt Verneinungen. -/
theorem abs1_grenzfaelle :
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.abschlussUnterlassen (some .keines) .ja .ja .ja) = .ja ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.abschlussUnterlassen (some .keines) .nein .ja .ja) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.abschlussUnterlassen (some .keines) .ja .nein .ja) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.abschlussUnterlassen (some .keines) .ja .ja .nein) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.abschlussUnterlassen (some .auftraggeberUndDritter) .ja .ja .ja) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.abschlussUnterlassen none .ja .ja .ja) = .offen ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.anderesGeschaeft (some .auftraggeberUndDritter) .nein .ja) = .ja ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.anderesGeschaeft (some .auftraggeberUndDritter) .ja .ja) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.anderesGeschaeft (some .auftraggeberUndDritter) .nein .nein) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.anderesGeschaeft (some .andererStattAuftraggeber) .nein .ja) = .offen ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.anderesGeschaeft (some .andererStattDrittem) .nein .ja) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.anderesGeschaeft (some .keines) .nein .ja) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.anderesGeschaeft none .nein .ja) = .offen ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.weitergabe (some .andererStattAuftraggeber) (some true)) = .ja ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.weitergabe (some .andererStattDrittem) (some true)) = .ja ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.weitergabe (some .auftraggeberUndDritter) (some true)) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.weitergabe (some .keines) (some true)) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.weitergabe (some .andererStattDrittem) (some false)) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.weitergabe none (some true)) = .offen ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.vorkaufsOderEintrittsrecht (some .andererStattDrittem) (some true)) = .ja ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.vorkaufsOderEintrittsrecht (some .keines) (some true)) = .ja ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.vorkaufsOderEintrittsrecht (some .auftraggeberUndDritter) (some true)) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.vorkaufsOderEintrittsrecht (some .keines) none) = .offen ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.vorkaufsOderEintrittsrecht none (some true)) = .offen ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some false) none .sonstiger = .nein ∧
    ohneBeachtenswertenGrund .ja .ja = .nein ∧ ohneBeachtenswertenGrund .nein .ja = .ja ∧ ohneBeachtenswertenGrund .offen .offen = .offen := by
  decide

/-- § 15 Abs 2: Die drei Fälle gibt es nur beim Alleinvermittlungsauftrag; bei Z 2 und 3 muss das Geschäft zustande gekommen sein. -/
theorem nur_alleinvermittlung_abs2 :
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.vorzeitigeAufloesung .ja .ja) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some false) none (.vorzeitigeAufloesung .ja .ja) = .ja ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some false) none (.vorzeitigeAufloesung .ja .nein) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some false) none (.vorzeitigeAufloesung .nein .ja) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.andererMakler (some .auftraggeberUndDritter) .ja (some true)) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some false) none (.andererMakler (some .auftraggeberUndDritter) .ja (some true)) = .ja ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some false) none (.andererMakler (some .keines) .ja (some true)) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some false) none (.andererMakler none .ja (some true)) = .offen ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some false) none (.andererMakler (some .auftraggeberUndDritter) .ja (some false)) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some false) (some false) none (.aufAndereArt (some .auftraggeberUndDritter) (some true)) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some false) none (.aufAndereArt (some .andererStattDrittem) (some true)) = .ja ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some false) none (.aufAndereArt (some .keines) (some true)) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some false) none (.aufAndereArt (some .andererStattAuftraggeber) (some true)) = .offen ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) none (some false) none (.aufAndereArt (some .auftraggeberUndDritter) (some true)) = .offen := by
  decide

/-- § 31 Abs 1 Z 3 KSchG: Mit Verbrauchern nur ausdrücklich und schriftlich; ohne Vertragstag oder davor sagt das MaklerG nichts. -/
theorem verbraucher_schriftform_15 :
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some true) (some ⟨true, true, .ja⟩) (.vorzeitigeAufloesung .ja .ja) = .ja ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some true) (some ⟨false, false, .ja⟩) (.vorzeitigeAufloesung .ja .ja) = .nein ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) (some true) none (.vorzeitigeAufloesung .ja .ja) = .offen ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) none none (.vorzeitigeAufloesung .ja .ja) = .offen ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) none (some ⟨true, true, .ja⟩) (.vorzeitigeAufloesung .ja .ja) = .ja ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) none (some ⟨false, false, .ja⟩) (.vorzeitigeAufloesung .ja .ja) = .offen ∧
    zulaessigNach15 (some ⟨2026, 3, 2⟩) (some true) none (some ⟨true, true, .ja⟩) (.vorzeitigeAufloesung .nein .ja) = .nein ∧
    zulaessigNach15 (some ⟨1996, 6, 30⟩) (some true) (some false) none (.vorzeitigeAufloesung .ja .ja) = .offen := by
  decide

/-- § 15 Abs 1: Die Leistung ist höchstens die vereinbarte (sonst ortsübliche) Provision. -/
theorem verguetung_hoechstens_provision (vereinbart p : Nat) (o : Option Nat) :
    wirksamerBetrag vereinbart (obergrenze (some p) o) = some (min vereinbart p) ∧ min vereinbart p ≤ p ∧
    wirksamerBetrag vereinbart (obergrenze none (some p)) = some (min vereinbart p) ∧ wirksamerBetrag vereinbart (obergrenze none none) = none := by
  exact ⟨rfl, Nat.min_le_right _ _, rfl, rfl⟩

/-- § 15 Abs 3: Mäßigung nie unter den Schaden und nie über den Betrag. -/
theorem maessigung_15_grenzen (b s g : Nat) (h : s ≤ b) : s ≤ nachMaessigung b s g ∧ nachMaessigung b s g ≤ b :=
  ⟨ABGB.Konventionalstrafe.betrag_mindestens_schaden b s g h, ABGB.Konventionalstrafe.betrag_nie_ueber_strafe _ b s g⟩

end AustrianLawLean.MaklerG.Beendigung
