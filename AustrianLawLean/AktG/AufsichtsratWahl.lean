import AustrianLawLean.AktG.VorstandBezuege
import AustrianLawLean.GmbHG.Aufsichtsrat30a
import AustrianLawLean.AktG.FormKonzern
import AustrianLawLean.AktG.Inkrafttreten262

/-!
# Aktiengesellschaft: Wahl, Entsendung, Abberufung und gerichtliche Ergänzung des Aufsichtsrats (§§ 87 bis 89, 91 AktG)

Das Modul prüft, wie der Aufsichtsrat der Aktiengesellschaft gewählt wird (Einzelabstimmung, Minderheitsvertreter, Höchstdauer, Vorschlagsfrist), wer
Mitglieder entsenden darf (die Entsendung: ein bestimmter Aktionär bestimmt Mitglieder ohne Wahl), wann Mitglieder abberufen werden und wann das Gericht
ergänzt. Vieles ist wortgleich oder gleich gebaut wie bei der GmbH und wird aus `GmbHG.Aufsichtsrat30a` aufgerufen; die Unterschiede stehen unten. Jede
Funktion antwortet nur ab dem Beginn der gelesenen Fassung (sonst `none`).

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 87 (`NOR40137567`), § 88 (`NOR40109225`), § 89 (`NOR40109226`), § 91 (`NOR40109228`), § 262 (`NOR40279674`).

Zitate:
* **§ 87 AktG:**
  * § 87 Abs 1 Satz 1: „Die Aufsichtsratsmitglieder werden von der Hauptversammlung gewählt.“
  * § 87 Abs 1 Satz 2: „Wenn ein Aktionär oder der Aufsichtsrat beantragt, die Mitgliederzahl im Rahmen der durch die Satzung gezogenen Grenzen zu erhöhen oder zu verringern, ist darüber vor der Wahl abzustimmen; im Übrigen bleibt § 119 Abs. 3 unberührt.“
  * § 87 Abs 2: „Vor der Wahl haben die vorgeschlagenen Personen der Hauptversammlung ihre fachliche Qualifikation, ihre beruflichen oder vergleichbare Funktionen sowie alle Umstände darzulegen, die die Besorgnis einer Befangenheit begründen könnten.“
  * § 87 Abs 2a Satz 1: „Bei der Wahl von Aufsichtsratsmitgliedern hat die Hauptversammlung auf die fachliche und persönliche Qualifikation der Mitglieder sowie auf eine im Hinblick auf die Struktur und das Geschäftsfeld der Gesellschaft fachlich ausgewogene Zusammensetzung des Aufsichtsrats zu achten.“
  * § 87 Abs 2a Satz 2: „Weiters sind Aspekte der Diversität des Aufsichtsrats im Hinblick auf die Vertretung beider Geschlechter und die Altersstruktur sowie bei börsenotierten Gesellschaften auch im Hinblick auf die Internationalität der Mitglieder angemessen zu berücksichtigen.“
  * § 87 Abs 2a Satz 3: „Es ist auch darauf zu achten, dass niemand zum Aufsichtsratsmitglied gewählt wird, der rechtskräftig wegen einer gerichtlich strafbaren Handlung verurteilt worden ist, die seine berufliche Zuverlässigkeit in Frage stellt.“
  * § 87 Abs 3 Satz 1: „Wenn dieselbe Hauptversammlung zwei oder mehr Aufsichtsratsmitglieder zu wählen hat, muss über jede zu besetzende Stelle gesondert abgestimmt werden.“
  * § 87 Abs 3 Satz 2: „Eine Reihung oder Zuordnung der zur Wahl vorgeschlagenen Personen zu den einzelnen Stellen durch denjenigen, der sie vorschlägt, ist zu beachten.“
  * § 87 Abs 3 Satz 3: „Bei einer nicht börsenotierten Gesellschaft ist eine Verbindung zu einem einheitlichen Abstimmungsvorgang zulässig, wenn sich kein Aktionär dagegen ausspricht.“
  * § 87 Abs 4 Satz 1: „Wenn dieselbe Hauptversammlung wenigstens drei Aufsichtsratsmitglieder zu wählen hat und sich vor der Abstimmung über die letzte zu besetzende Stelle ergibt, dass wenigstens ein Drittel aller abgegebenen Stimmen bei allen vorangegangenen Wahlen zugunsten derselben Person, aber ohne Erfolg abgegeben wurde, muss diese Person ohne weitere Abstimmung als für die letzte Stelle gewählt erklärt werden, sofern sie auch für diese Stelle kandidiert.“
  * § 87 Abs 4 Satz 2: „Diese Bestimmung ist so lange nicht anzuwenden, als sich im Aufsichtsrat ein Mitglied befindet, das auf diese Art durch die Minderheit gewählt wurde.“
  * § 87 Abs 5: „Von den Bestimmungen der Abs. 3 und 4 kann die Satzung nur abweichen, indem sie für die Wahl von Mitgliedern des Aufsichtsrats durch die Hauptversammlung eine Verhältniswahl vorsieht.“
  * § 87 Abs 6: „Bei einer börsenotierten Gesellschaft müssen Vorschläge zur Wahl von Aufsichtsratsmitgliedern samt den Erklärungen gemäß Abs. 2 für jede vorgeschlagene Person spätestens am fünften Werktag vor der Hauptversammlung auf der im Firmenbuch eingetragenen Internetseite der Gesellschaft zugänglich gemacht werden, widrigenfalls die betreffende Person nicht in die Abstimmung einbezogen werden darf.“
  * § 87 Abs 7: „Kein Aufsichtsratsmitglied kann für längere Zeit als bis zur Beendigung der Hauptversammlung gewählt werden, die über die Entlastung für das vierte Geschäftsjahr nach der Wahl beschließt; hiebei wird das Geschäftsjahr, in dem das Aufsichtsratsmitglied gewählt wurde, nicht mitgerechnet.“
  * § 87 Abs 8 Satz 1: „Die Bestellung zum Aufsichtsratsmitglied kann vor Ablauf der Funktionsperiode von der Hauptversammlung widerrufen werden.“
  * § 87 Abs 8 Satz 2: „Der Beschluß bedarf einer Mehrheit, die mindestens drei Viertel der abgegebenen Stimmen umfaßt.“
  * § 87 Abs 8 Satz 3: „Die Satzung kann diese Mehrheit durch eine andere ersetzen und noch andere Erfordernisse aufstellen.“
  * § 87 Abs 9 Satz 1: „Die Bestellung des ersten Aufsichtsrats gilt bis zur Beendigung der ersten Hauptversammlung, die nach Ablauf eines Jahres seit der Eintragung der Gesellschaft in das Firmenbuch zur Beschlußfassung über die Entlastung stattfindet.“
  * § 87 Abs 9 Satz 2: „Sie kann vorher von der Hauptversammlung mit einfacher Stimmenmehrheit widerrufen werden.“
  * § 87 Abs 10: „Das Gericht hat auf Antrag einer Minderheit, deren Anteile zusammen zehn vom Hundert des Grundkapitals erreichen, ein Aufsichtsratsmitglied abzuberufen, wenn hiefür ein wichtiger Grund vorliegt.“
* **§ 88 AktG:**
  * § 88 Abs 1 Satz 1: „Die Satzung kann bestimmten Aktionären oder den jeweiligen Inhabern bestimmter Aktien das Recht einräumen, Mitglieder in den Aufsichtsrat zu entsenden.“
  * § 88 Abs 1 Satz 2: „Die Gesamtzahl der entsandten Mitglieder darf ein Drittel aller Aufsichtsratsmitglieder nicht übersteigen.“
  * § 88 Abs 1 Satz 3: „In nicht börsenotierten Gesellschaften darf die Gesamtzahl der entsandten Mitglieder die Hälfte aller Aufsichtsratsmitglieder nicht übersteigen.“
  * § 88 Abs 2: „Das Entsendungsrecht kann nur den Inhabern solcher Aktien eingeräumt werden, die auf Namen lauten und deren Übertragung an die Zustimmung der Gesellschaft gebunden ist.“
  * § 88 Abs 3: „Die Aktien deren Inhabern das Entsendungsrecht zusteht, gelten nicht als eine besondere Gattung.“
  * § 88 Abs 4 Satz 1: „Die entsandten Aufsichtsratsmitglieder können von den Entsendungsberechtigten jederzeit abberufen und durch andere ersetzt werden.“
  * § 88 Abs 4 Satz 2: „Liegt in der Person eines entsandten Mitglieds ein wichtiger Grund vor, so hat das Gericht auf Antrag einer Minderheit, deren Anteile zusammen zehn vom Hundert des Grundkapitals erreichen, das Mitglied abzuberufen.“
  * § 88 Abs 5: „Sind die in der Satzung bestimmten Voraussetzungen des Entsendungsrechts weggefallen, so kann die Hauptversammlung das entsandte Mitglied mit einfacher Stimmenmehrheit abberufen.“
* **§ 89 AktG:**
  * § 89 Abs 1 Satz 1: „Gehört dem Aufsichtsrat länger als drei Monate weniger als die zur Beschlußfähigkeit nötige Zahl von Mitgliedern an, so hat ihn das Gericht auf Antrag des Vorstands, eines Aufsichtsratsmitglieds oder eines Aktionärs auf diese Zahl zu ergänzen.“
  * § 89 Abs 1 Satz 2: „Der Vorstand ist verpflichtet, den Antrag zu stellen.“
  * § 89 Abs 2: „Das Gericht hat die von ihm bestellten Mitglieder abzuberufen, wenn die Voraussetzungen weggefallen sind.“
* **§ 91 AktG:**
  * § 91: „Der Vorstand hat jeden Wechsel der Aufsichtsratsmitglieder unverzüglich zur Eintragung in das Firmenbuch anzumelden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, Rechtssätze je ‚AktG §N‘: § 87 drei Treffer, § 88 einer, §§ 89 und 91 keine. Suche nach Rechtssätzen zu
‚Minderheitsvertreter, Aufsichtsrat‘ null, zu ‚Abberufung, Aufsichtsratsmitglied, wichtiger‘ zwei Treffer; Entscheidungstexte zu ‚Minderheitenvertreter, § 87‘ einer (3Ob7/02d).

* **OGH RS0122607** (6Ob20/07w, `ECLI:AT:OGH0002:2007:RS0122607`), zu §§ 87 Abs 5 (alte Zählung), 88 Abs 4 AktG: »§ 87 Abs 5 AktG, wonach ein Aufsichtsratsmitglied abzuberufen ist, wenn ein wichtiger Grund vorliegt, bezieht sich nur auf von der Hauptversammlung gewählte Aufsichtsratsmitglieder.«
  Weiter: »Der wichtige Grund muss so beschaffen sein, dass die Aufrechterhaltung der Aufsichtsratsmitgliedschaft für die Gesellschaft unzumutbar ist.«
  Im Modell: die heutige Nummer ist § 87 Abs 10; für entsandte Mitglieder gilt § 88 Abs 4 Satz 2. ‚Wichtiger Grund‘ ist eine Wertung.
* **OGH RS0117440** (3Ob7/02d, `ECLI:AT:OGH0002:2002:RS0117440`), zu § 87 Abs 1 AktG in der damaligen Fassung (Einzelabstimmung auf Verlangen der Minderheit): der Minderheit steht nicht das Recht zu, die Reihenfolge der Einzelabstimmung festzulegen. Die Nummern des § 87 haben sich seither verschoben; heute steht die Reihung in § 87 Abs 3 Satz 2 (Reihung durch den Vorschlagenden).
* **OGH RS0117442** (3Ob7/02d, `ECLI:AT:OGH0002:2002:RS0117442`): Quorum ist kein ‚Verlangen‘ der Einzelabstimmung; zur alten Fassung, im Modell nicht gerechnet (heute ist gesondert abzustimmen, § 87 Abs 3 Satz 1).
* **OGH RS0132800** (6Ob1/19v, `ECLI:AT:OGH0002:2019:RS0132800`), zur GmbH (§ 30b): »Die Unzumutbarkeit der Mandatsfortsetzung bloß für die Minderheitsgesellschafterin reicht allerdings nicht aus.«
  Im Modell: der Satz betrifft die GmbH und wird für die AG nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 87 Abs 4: Offen ist, ob das Drittel in jeder früheren Wahl erreicht sein muss oder in der Summe aller. Wie beim GmbHG (`GmbHG.Aufsichtsrat30a`) gibt `minderheitsvertreter87` `offen`, wenn die beiden Rechnungen auseinandergehen.

## Befunde

* **Jede Stelle einzeln (`abstimmung87_beispiele`):** Mehrere Sitze werden einzeln gewählt; nur bei nicht börsennotierten darf man sie zusammen abstimmen, wenn niemand widerspricht.
* **Ein Drittel bringt den letzten Sitz (`minderheit87_beispiele`):** Wählt dieselbe Hauptversammlung mindestens drei Mitglieder und hat eine Person bei allen früheren Abstimmungen ein Drittel der Stimmen erhalten, ohne gewählt zu werden, gehört ihr der letzte Sitz, wenn sie auch dafür kandidiert. Bei 35 % in beiden früheren Wahlen ja, bei 30 % nein. Nicht, solange ein so gewähltes Mitglied im Aufsichtsrat sitzt.
* **Höchstdauer (`dauer87_beispiele`):** Höchstens bis zur Entlastung für das vierte Geschäftsjahr nach der Wahl; das Wahljahr zählt nicht. Gewählt 2026: längstens bis zur Hauptversammlung, die über 2030 entlastet.
* **Abberufung (`abberufung87_beispiele`):** Drei Viertel der Stimmen, nicht des Kapitals, außer die Satzung sagt anderes; beim Gericht genügen zehn Prozent des Kapitals, wenn ein wichtiger Grund vorliegt.
* **Entsendung (`entsendung88_beispiele`):** Höchstens ein Drittel, bei nicht börsennotierten die Hälfte; nur bei vinkulierten Namensaktien (Aktien, deren Übertragung die AG zustimmen muss).
* **Gerichtliche Ergänzung (`ergaenzung89_beispiele`):** Fehlen länger als drei Monate Mitglieder zur Beschlussfähigkeit, ergänzt das Gericht; der Vorstand muss den Antrag stellen.
* **Frist für Vorschläge (`vorschlagsfrist87_beispiele`):** Bei börsennotierten Gesellschaften spätestens am fünften Werktag vor der Hauptversammlung auf der Website, sonst darf die Person nicht zur Wahl.

**Annahmen:** (1) Stimmen werden als Zahlen angegeben; ‚zugunsten derselben Person abgegeben‘ sind die Stimmen, die für sie gezählt wurden. (2) Werktag (`AktG.FormKonzern.werktag13`): § 13 Abs 6 sagt nur, dass der Samstag kein Werktag ist; dass auch Sonn- und Feiertage keine sind, ist eine Annahme.
(3) Bei der AG braucht es für den Minderheitsvertreter anders als bei der GmbH keinen Antrag der Minderheit, aber die Person muss auch für die letzte Stelle kandidieren.

## Nicht modelliert

* Die Verhältniswahl selbst (§ 87 Abs 5), der Antrag auf Erhöhung oder Verringerung der Mitgliederzahl als Abstimmungsablauf.
* Frühere Fassungen (§ 87 vor 1. Juli 2012, sonst vor 1. August 2009): `none`. § 87 Abs 2a gilt für Wahlen nach dem 31. August 2012 (§ 262 Abs 31).
* @nicht-modelliert p87/abs1/satz1: Zuständigkeit der Hauptversammlung zur Wahl; ohne eigene Rechenfrage.
* @nicht-modelliert p87/abs3/satz2: Reihung oder Zuordnung des Vorschlagenden ist zu beachten; ob sie befolgt wurde, ist eine Tatsache ohne Rechenfrage.
* @nicht-modelliert p88/abs3: Rechtliche Einordnung der Aktien mit Entsendungsrecht (keine besondere Gattung); ohne eigene Rechtsfolge im Modell.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 87, 88, 89, 91 AktG, OGH RS0122607, RS0117440, RS0117442 | `minderheit87_beispiele`, `dauer87_beispiele`, `entsendung88_beispiele`, `vorschlagsfrist87_beispiele`

namespace AustrianLawLean.AktG.AufsichtsratWahl

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.AktG.ErwerbFinanzierung (giltAb)
open AustrianLawLean.AktG.FormKonzern (werktag13)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.GmbHG.Aufsichtsrat30a (Wahlgang30b drittelJeWahlgang30b drittelInSumme30b fehlendeDarlegungen30b Darlegung30b
  haeltHoechstdauer30b Mehrheit30b mehrheitErreicht30b widerruf30b ersterAufsichtsratEndet30b gerichtlicheAbberufung30b
  entsendungsrechtEinraeumbar30c Abberufender30c abberufungEntsandter30c Antragsteller30d ergaenzung30d antragspflicht30d
  abberufungGerichtlichBestellter30d)

/-- Beginn der gelesenen Fassung des § 87. -/
def beginn87 : Datum := AktG.Inkrafttreten262.inKraftAb262 .abs31

/-- Beginn der Fassungen der §§ 88, 89 und 91: 1. August 2009, nach den RIS-Metadaten (`NOR40109225`, `NOR40109226`, `NOR40109228`);
    § 262 Abs 15 nennt nur § 88 Abs 1 und 4. -/
def beginn88 : Datum := ⟨2009, 8, 1⟩

/-! ## Vor und bei der Wahl (§ 87 Abs 1 bis 3) -/

/-- **§ 87 Abs 1 Satz 2:** Beantragt ein Aktionär oder der Aufsichtsrat eine Änderung der Mitgliederzahl im Satzungsrahmen, ist darüber vor der Wahl
    abzustimmen.
    * @key p87/abs1/satz2 -/
def vorWahlAbzustimmen87 (tag : Datum) (antragAktionaerOderAufsichtsrat imSatzungsrahmen : Bool) : Option Ausgang :=
  giltAb beginn87 tag (folgeWenn (Wertung.ofBool (antragAktionaerOderAufsichtsrat && imSatzungsrahmen)))

/-- **§ 87 Abs 2:** Was die vorgeschlagene Person vor der Wahl darzulegen hat. Gleiche Liste wie bei der GmbH (`fehlendeDarlegungen30b`).
    * @key p87/abs2 -/
def fehlendeDarlegungen87 (tag : Datum) (qualifikation funktionen befangenheitsumstaende : Bool) : Option (List Darlegung30b) :=
  giltAb beginn87 tag (fehlendeDarlegungen30b qualifikation funktionen befangenheitsumstaende)

/-- Worauf die Hauptversammlung zu achten hat und was nicht beachtet wurde. -/
inductive Beachtung87 where
  /-- Fachliche und persönliche Qualifikation. -/
  | qualifikation
  /-- Fachlich ausgewogene Zusammensetzung. -/
  | ausgewogenheit
  /-- Diversität bei Geschlecht und Alter. -/
  | diversitaet
  /-- Internationalität (nur börsennotiert). -/
  | internationalitaet
  /-- Keine rechtskräftig verurteilte, unzuverlässige Person gewählt. -/
  | unbescholtenheit
  deriving DecidableEq, Repr

/-- **§ 87 Abs 2a:** Nicht beachtete Punkte. Wahlen nach dem 31. August 2012.
    * @key p87/abs2a/satz1
    * @key p87/abs2a/satz2
    * @key p87/abs2a/satz3
    * @key p262/abs31/satz2 -/
def nichtBeachtet87 (wahltag : Datum) (boersennotiert qualifikation ausgewogen diversitaet internationalitaet unbescholten : Bool) :
    Option (List Beachtung87) :=
  if AktG.Inkrafttreten262.anwendbarNach262 .abs31Satz2 wahltag ≠ .besteht then none
  else some ((if qualifikation then [] else [.qualifikation]) ++ (if ausgewogen then [] else [.ausgewogenheit])
    ++ (if diversitaet then [] else [.diversitaet]) ++ (if boersennotiert && !internationalitaet then [.internationalitaet] else [])
    ++ (if unbescholten then [] else [.unbescholtenheit]))

/-- **§ 87 Abs 3 Satz 1 und 3:** Ist eine einheitliche Abstimmung über mehrere Stellen zulässig? Bei einer Stelle stellt sich die Frage nicht
    (`nichtGeregelt`); börsennotiert nein; sonst nur ohne Widerspruch eines Aktionärs.
    * @key p87/abs3/satz1
    * @key p87/abs3/satz3 -/
def verbundeneAbstimmung87 (tag : Datum) (stellen : Nat) (boersennotiert widerspruch : Bool) : Option Ausgang :=
  giltAb beginn87 tag
    (if stellen < 2 then .nichtGeregelt else if boersennotiert || widerspruch then .ausgeschlossen else .besteht)

/-! ## Minderheitsvertreter (§ 87 Abs 4 und 5) -/

/-- **§ 87 Abs 4 und 5:** Muss die Person ohne weitere Abstimmung für die letzte Stelle als gewählt erklärt werden? Mindestens drei Stellen in dieser
    Hauptversammlung, vor der letzten ein Drittel aller abgegebenen Stimmen bei allen vorangegangenen Wahlen ohne Erfolg, Kandidatur für die letzte
    Stelle, kein so gewähltes Mitglied im Aufsichtsrat; bei Verhältniswahl der Satzung gilt Abs 4 nicht. `ws`: die früheren Wahlgänge. Unmögliche
    Eingaben (mehr Stimmen für die Person als abgegeben, falsche Zahl der Wahlgänge): `none`.
    * @key p87/abs4/satz1
    * @key p87/abs4/satz2
    * @key p87/abs5 -/
def minderheitsvertreter87 (tag : Datum) (verhaeltniswahl : Bool) (zuWaehlen : Nat) (minderheitsmitgliedImAufsichtsrat kandidiertAuchHier : Bool)
    (ws : List Wahlgang30b) : Option Ausgang :=
  if ws.any (fun w => decide (w.abgegebeneStimmen < w.stimmenFuerPerson) || w.abgegebeneStimmen == 0) || ws.length + 1 != zuWaehlen then none
  else (giltAb beginn87 tag ()).map (fun _ =>
    if verhaeltniswahl || zuWaehlen < 3 || minderheitsmitgliedImAufsichtsrat || !kandidiertAuchHier then .nichtGeregelt
    else
      let je := drittelJeWahlgang30b ws
      let summe := drittelInSumme30b ws
      folgeWenn (if je && summe then .ja else if !je && !summe then .nein else .offen))

/-! ## Frist, Dauer, Abberufung (§ 87 Abs 6 bis 10) -/

/-- Der letzte Werktag bis `t` (höchstens `n` Schritte zurück). -/
def werktagBis87 : Nat → Tag → Tag
  | 0, t => t
  | n + 1, t => if werktag13 argKalender (Datum.ofTag t) == some true then t else werktagBis87 n (t - 1)

/-- Der `k`-te Werktag vor `t`. -/
def werktagVor87 : Nat → Tag → Tag
  | 0, t => t
  | k + 1, t => werktagVor87 k (werktagBis87 10 (t - 1))

/-- **§ 87 Abs 6:** Spätester Tag für Vorschläge und Erklärungen auf der Internetseite: der fünfte Werktag vor der Hauptversammlung.
    * @key p87/abs6 -/
def vorschlagsfrist87 (hauptversammlung : Datum) : Option Datum :=
  giltAb beginn87 hauptversammlung (Datum.ofTag (werktagVor87 5 hauptversammlung.toTag))

/-- **§ 87 Abs 6:** Darf die Person in die Abstimmung einbezogen werden? Bei börsennotierten nur, wenn rechtzeitig zugänglich gemacht.
    * @key p87/abs6 -/
def einbeziehbar87 (hauptversammlung : Datum) (boersennotiert : Bool) (zugaenglichAm : Option Datum) : Option Ausgang :=
  (vorschlagsfrist87 hauptversammlung).map (fun frist =>
    if !boersennotiert then .nichtGeregelt
    else match zugaenglichAm with
      | none => .ausgeschlossen
      | some d => if Datum.lt frist d then .ausgeschlossen else .nichtGeregelt)

/-- **§ 87 Abs 7:** Höchstdauer: bis zur Entlastung für das vierte Geschäftsjahr nach der Wahl (Wahljahr zählt nicht). Gleiche Rechnung wie bei der
    GmbH (`haeltHoechstdauer30b`).
    * @key p87/abs7 -/
def haeltHoechstdauer87 (tag : Datum) (geschaeftsjahrDerWahl bisEntlastungFuerGeschaeftsjahr : Nat) : Option Bool :=
  if Datum.lt tag beginn87 then none else haeltHoechstdauer30b geschaeftsjahrDerWahl bisEntlastungFuerGeschaeftsjahr

/-- **§ 87 Abs 8:** Widerruf durch die Hauptversammlung: Mindestens drei Viertel der abgegebenen Stimmen (nicht des Kapitals), die Satzung kann eine
    andere Mehrheit und weitere Erfordernisse vorsehen. Gleiche Bauart wie § 30b Abs 3 GmbHG (`widerruf30b`).
    * @key p87/abs8/satz1
    * @key p87/abs8/satz2
    * @key p87/abs8/satz3 -/
def widerruf87 (tag : Datum) (satzungsMehrheit : Option Mehrheit30b) (andereErfordernisse : Wertung) (ja abgegeben : Nat) : Option Ausgang :=
  if Datum.lt tag beginn87 then none else widerruf30b false satzungsMehrheit andereErfordernisse ja abgegeben

/-- **§ 87 Abs 9 Satz 1:** Endet die Bestellung des ersten Aufsichtsrats mit dieser Hauptversammlung? Wie bei der GmbH
    (`ersterAufsichtsratEndet30b`).
    * @key p87/abs9/satz1 -/
def ersterAufsichtsratEndet87 (eintragung beschlusstag : Datum) (ueberEntlastung : Bool) : Option Wertung :=
  if Datum.lt beschlusstag beginn87 then none else ersterAufsichtsratEndet30b eintragung beschlusstag ueberEntlastung

/-- **§ 87 Abs 9 Satz 2:** Der erste Aufsichtsrat kann vorher mit einfacher Stimmenmehrheit widerrufen werden.
    * @key p87/abs9/satz2 -/
def widerrufErsterAufsichtsrat87 (tag : Datum) (ja abgegeben : Nat) : Option Ausgang :=
  if Datum.lt tag beginn87 then none else widerruf30b true none .ja ja abgegeben

/-- **§ 87 Abs 10:** Gerichtliche Abberufung eines gewählten Mitglieds auf Antrag einer Minderheit mit zehn Prozent des Grundkapitals bei wichtigem
    Grund. Gleiche Rechnung wie bei der GmbH (`gerichtlicheAbberufung30b`, Grundkapital statt Stammkapital).
    * @key p87/abs10 -/
def gerichtlicheAbberufung87 (tag : Datum) (anteile grundkapital : Nat) (wichtigerGrund : Wertung) : Option Ausgang :=
  if Datum.lt tag beginn87 then none else gerichtlicheAbberufung30b anteile grundkapital wichtigerGrund

/-! ## Entsendung (§ 88) -/

/-- **§ 88 Abs 1 Satz 1 und Abs 2:** Kann das Recht eingeräumt werden? Nur in der Satzung und nur Inhabern von Namensaktien, deren Übertragung an die
    Zustimmung der Gesellschaft gebunden ist.
    * @key p88/abs1/satz1
    * @key p88/abs2 -/
def entsendungsrecht88 (tag : Datum) (inSatzung namensaktien vinkuliert : Bool) : Option Ausgang :=
  giltAb beginn88 tag (entsendungsrechtEinraeumbar30c inSatzung (namensaktien && vinkuliert))

/-- **§ 88 Abs 1 Satz 2 und 3:** Darf die Zahl der entsandten Mitglieder so groß sein? Höchstens ein Drittel aller, bei nicht börsennotierten die
    Hälfte.
    * @key p88/abs1/satz2
    * @key p88/abs1/satz3 -/
def entsandteZulaessig88 (tag : Datum) (boersennotiert : Bool) (entsandte gesamt : Nat) : Option Bool :=
  if gesamt < entsandte then none
  else giltAb beginn88 tag (decide ((if boersennotiert then 3 else 2) * entsandte ≤ gesamt))

/-- **§ 88 Abs 4 Satz 1 und Abs 5:** Abberufung entsandter Mitglieder: der Berechtigte jederzeit; die Hauptversammlung mit einfacher Mehrheit, wenn die
    Voraussetzungen des Entsendungsrechts weggefallen sind (Bauart `abberufungEntsandter30c`).
    * @key p88/abs4/satz1
    * @key p88/abs5 -/
def abberufungEntsandter88 (tag : Datum) (wer : Abberufender30c) (voraussetzungenWeggefallen : Bool) (ja abgegeben : Nat) : Option Ausgang :=
  if Datum.lt tag beginn88 then none else abberufungEntsandter30c wer voraussetzungenWeggefallen ja abgegeben

/-- **§ 88 Abs 4 Satz 2:** Gerichtliche Abberufung eines entsandten Mitglieds: wichtiger Grund in seiner Person, Minderheit mit zehn Prozent.
    * @key p88/abs4/satz2 -/
def gerichtlicheAbberufungEntsandter88 (tag : Datum) (anteile grundkapital : Nat) (wichtigerGrundInDerPerson : Wertung) : Option Ausgang :=
  if Datum.lt tag beginn88 then none else gerichtlicheAbberufung30b anteile grundkapital wichtigerGrundInDerPerson

/-! ## Ergänzung durch das Gericht (§ 89) und Anmeldung (§ 91) -/

/-- **§ 89 Abs 1 Satz 1:** Ergänzung auf Antrag, wenn länger als drei Monate weniger Mitglieder als zur Beschlussfähigkeit nötig (drei oder die höhere
    Zahl der Satzung). Wie bei der GmbH (`ergaenzung30d`). Der Vorstand als Antragsteller steht an der Stelle des GmbH-Falls `geschaeftsfuehrer`.
    * @key p89/abs1/satz1 -/
def ergaenzung89 (mitglieder : Nat) (satzungszahl : Option Nat) (seit stichtag : Datum) (antrag : Option Antragsteller30d) : Option Ausgang :=
  if Datum.lt stichtag beginn88 then none else ergaenzung30d mitglieder satzungszahl seit stichtag antrag false

/-- **§ 89 Abs 1 Satz 2:** Der Vorstand ist verpflichtet, den Antrag zu stellen (`antragspflicht30d`).
    * @key p89/abs1/satz2 -/
def antragspflicht89 (mitglieder : Nat) (satzungszahl : Option Nat) (seit stichtag : Datum) : Option Ausgang :=
  if Datum.lt stichtag beginn88 then none else antragspflicht30d mitglieder satzungszahl seit stichtag

/-- **§ 89 Abs 2:** Abberufung der gerichtlich Bestellten, wenn die Voraussetzungen weggefallen sind (`abberufungGerichtlichBestellter30d`).
    * @key p89/abs2 -/
def abberufungGerichtlichBestellter89 (tag : Datum) (mitglieder gerichtlichBestellte : Nat) (satzungszahl : Option Nat) (sonstWeggefallen : Wertung) : Option Ausgang :=
  if Datum.lt tag beginn88 then none else abberufungGerichtlichBestellter30d mitglieder gerichtlichBestellte satzungszahl sonstWeggefallen

/-- **§ 91:** Der Vorstand hat jeden Wechsel unverzüglich anzumelden.
    * @key p91/t1 -/
def anmeldepflicht91 (tag : Datum) (wechsel : Bool) : Option Ausgang :=
  giltAb beginn88 tag (folgeWenn (Wertung.ofBool wechsel))

/-! ## Sätze und Beispiele -/

private def heute : Datum := ⟨2026, 12, 24⟩
/-- 35 von 100 Stimmen ohne Erfolg. -/
private def w35 : Wahlgang30b := ⟨35, 100, false⟩
private def w30 : Wahlgang30b := ⟨30, 100, false⟩
private def w40 : Wahlgang30b := ⟨40, 100, false⟩

/-- Abstimmung je Stelle. -/
theorem abstimmung87_beispiele :
    verbundeneAbstimmung87 heute 3 true false = some .ausgeschlossen ∧
    verbundeneAbstimmung87 heute 3 false false = some .besteht ∧
    verbundeneAbstimmung87 heute 3 false true = some .ausgeschlossen ∧
    verbundeneAbstimmung87 heute 1 true false = some .nichtGeregelt ∧
    vorWahlAbzustimmen87 heute true true = some .besteht ∧
    vorWahlAbzustimmen87 heute true false = some .nichtGeregelt ∧
    fehlendeDarlegungen87 heute false true true = some [.fachlicheQualifikation] ∧
    nichtBeachtet87 heute false true true true false true = some [] ∧
    nichtBeachtet87 heute true true true true false true = some [.internationalitaet] ∧
    nichtBeachtet87 heute true false false false true false = some [.qualifikation, .ausgewogenheit, .diversitaet, .unbescholtenheit] ∧
    nichtBeachtet87 ⟨2012, 8, 31⟩ true true true true true true = none := by decide

/-- Der Minderheitsvertreter: 35 % in beiden Wahlen ja, 30 % nein, gemischt offen; Sperre, Kandidatur, Zahl der Stellen. -/
theorem minderheit87_beispiele :
    minderheitsvertreter87 heute false 3 false true [w35, w35] = some .besteht ∧
    minderheitsvertreter87 heute false 3 false true [w30, w30] = some .nichtGeregelt ∧
    minderheitsvertreter87 heute false 3 false true [w40, w30] = some .offen ∧
    minderheitsvertreter87 heute false 3 true true [w35, w35] = some .nichtGeregelt ∧
    minderheitsvertreter87 heute false 3 false false [w35, w35] = some .nichtGeregelt ∧
    minderheitsvertreter87 heute true 3 false true [w35, w35] = some .nichtGeregelt ∧
    minderheitsvertreter87 heute false 2 false true [w35] = some .nichtGeregelt ∧
    minderheitsvertreter87 heute false 4 false true [w35, w35] = none ∧
    minderheitsvertreter87 heute false 3 false true [⟨35, 100, true⟩, w35] = some .nichtGeregelt ∧
    minderheitsvertreter87 ⟨2012, 6, 30⟩ false 3 false true [w35, w35] = none := by decide

set_option maxRecDepth 40000 in
/-- Fünfter Werktag vor der Hauptversammlung: an einem Mittwoch, nach den Weihnachtsfeiertagen. -/
theorem vorschlagsfrist87_beispiele :
    vorschlagsfrist87 ⟨2026, 6, 17⟩ = some ⟨2026, 6, 10⟩ ∧
    vorschlagsfrist87 ⟨2027, 1, 4⟩ = some ⟨2026, 12, 24⟩ ∧
    einbeziehbar87 ⟨2026, 6, 17⟩ true (some ⟨2026, 6, 10⟩) = some .nichtGeregelt ∧
    einbeziehbar87 ⟨2026, 6, 17⟩ true (some ⟨2026, 6, 11⟩) = some .ausgeschlossen ∧
    einbeziehbar87 ⟨2026, 6, 17⟩ true none = some .ausgeschlossen ∧
    einbeziehbar87 ⟨2026, 6, 17⟩ false none = some .nichtGeregelt := by decide

/-- Gewählt 2026: bis Entlastung für 2030 zulässig, für 2031 nicht. -/
theorem dauer87_beispiele :
    haeltHoechstdauer87 heute 2026 2030 = some true ∧
    haeltHoechstdauer87 heute 2026 2031 = some false := by decide

set_option maxRecDepth 40000 in
/-- Widerruf, erster Aufsichtsrat, Gericht. -/
theorem abberufung87_beispiele :
    widerruf87 heute none .ja 75 100 = some .besteht ∧
    widerruf87 heute none .ja 74 100 = some .ausgeschlossen ∧
    widerruf87 heute (some .einfache) .ja 51 100 = some .besteht ∧
    widerruf87 heute none .nein 90 100 = some .ausgeschlossen ∧
    widerrufErsterAufsichtsrat87 heute 51 100 = some .besteht ∧
    widerrufErsterAufsichtsrat87 heute 50 100 = some .ausgeschlossen ∧
    ersterAufsichtsratEndet87 ⟨2025, 3, 1⟩ ⟨2026, 6, 1⟩ true = some .ja ∧
    ersterAufsichtsratEndet87 ⟨2025, 3, 1⟩ ⟨2025, 12, 1⟩ true = some .nein ∧
    gerichtlicheAbberufung87 heute 100000 1000000 .ja = some .besteht ∧
    gerichtlicheAbberufung87 heute 99999 1000000 .ja = some .nichtGeregelt ∧
    gerichtlicheAbberufung87 heute 100000 1000000 .offen = some .offen ∧
    gerichtlicheAbberufungEntsandter88 heute 100000 1000000 .ja = some .besteht := by decide

/-- Entsendung: Drittel und Hälfte, vinkulierte Namensaktien. -/
theorem entsendung88_beispiele :
    entsandteZulaessig88 heute true 2 6 = some true ∧
    entsandteZulaessig88 heute true 3 6 = some false ∧
    entsandteZulaessig88 heute false 3 6 = some true ∧
    entsandteZulaessig88 heute false 4 7 = some false ∧
    entsandteZulaessig88 heute true 1 2 = some false ∧
    entsandteZulaessig88 heute true 4 3 = none ∧
    entsendungsrecht88 heute true true true = some .besteht ∧
    entsendungsrecht88 heute true true false = some .ausgeschlossen ∧
    entsendungsrecht88 heute true false true = some .ausgeschlossen ∧
    entsendungsrecht88 heute false true true = some .nichtGeregelt ∧
    abberufungEntsandter88 heute .entsendungsberechtigter false 0 0 = some .besteht ∧
    abberufungEntsandter88 heute .gesellschafterbeschluss true 51 100 = some .besteht ∧
    abberufungEntsandter88 heute .gesellschafterbeschluss true 50 100 = some .ausgeschlossen ∧
    abberufungEntsandter88 heute .gesellschafterbeschluss false 90 100 = some .nichtGeregelt := by decide

set_option maxRecDepth 40000 in
/-- Ergänzung nach mehr als drei Monaten, mit Antrag; der Vorstand muss beantragen. -/
theorem ergaenzung89_beispiele :
    ergaenzung89 2 none ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ (some .aufsichtsratsmitglied) = some .besteht ∧
    ergaenzung89 2 none ⟨2026, 1, 15⟩ ⟨2026, 4, 14⟩ (some .aufsichtsratsmitglied) = some .nichtGeregelt ∧
    ergaenzung89 3 none ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ (some .gesellschafter) = some .nichtGeregelt ∧
    ergaenzung89 3 (some 5) ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ (some .gesellschafter) = some .besteht ∧
    ergaenzung89 2 none ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ none = some .nichtGeregelt ∧
    antragspflicht89 2 none ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ = some .besteht ∧
    anmeldepflicht91 heute true = some .besteht ∧
    anmeldepflicht91 heute false = some .nichtGeregelt ∧
    abberufungGerichtlichBestellter89 heute 4 1 none .nein = some .besteht := by decide

/-! ## Grenztage und Grenzfälle -/

set_option maxRecDepth 40000 in
/-- Beginn der gelesenen Fassungen der §§ 87 bis 89 und 91. -/
theorem grenztage87_bis_91 :
    (vorWahlAbzustimmen87 ⟨2012, 6, 30⟩ true true).isNone ∧
    (vorWahlAbzustimmen87 ⟨2012, 7, 1⟩ true true).isSome ∧
    (fehlendeDarlegungen87 ⟨2012, 6, 30⟩ true true true).isNone ∧
    (fehlendeDarlegungen87 ⟨2012, 7, 1⟩ true true true).isSome ∧
    (verbundeneAbstimmung87 ⟨2012, 6, 30⟩ 3 false false).isNone ∧
    (verbundeneAbstimmung87 ⟨2012, 7, 1⟩ 3 false false).isSome ∧
    (haeltHoechstdauer87 ⟨2012, 6, 30⟩ 2026 2030).isNone ∧
    (haeltHoechstdauer87 ⟨2012, 7, 1⟩ 2026 2030).isSome ∧
    (widerruf87 ⟨2012, 6, 30⟩ none .ja 75 100).isNone ∧
    (widerruf87 ⟨2012, 7, 1⟩ none .ja 75 100).isSome ∧
    (widerrufErsterAufsichtsrat87 ⟨2012, 6, 30⟩ 51 100).isNone ∧
    (widerrufErsterAufsichtsrat87 ⟨2012, 7, 1⟩ 51 100).isSome ∧
    (gerichtlicheAbberufung87 ⟨2012, 6, 30⟩ 10 100 .ja).isNone ∧
    (gerichtlicheAbberufung87 ⟨2012, 7, 1⟩ 10 100 .ja).isSome ∧
    (ersterAufsichtsratEndet87 ⟨2011, 1, 1⟩ ⟨2012, 6, 30⟩ true).isNone ∧
    (ersterAufsichtsratEndet87 ⟨2011, 1, 1⟩ ⟨2012, 7, 1⟩ true).isSome ∧
    (minderheitsvertreter87 ⟨2012, 6, 30⟩ false 3 false true [w35, w35]).isNone ∧
    (minderheitsvertreter87 ⟨2012, 7, 1⟩ false 3 false true [w35, w35]).isSome ∧
    (nichtBeachtet87 ⟨2012, 8, 31⟩ true true true true true true).isNone ∧
    (nichtBeachtet87 ⟨2012, 9, 1⟩ true true true true true true).isSome ∧
    (entsendungsrecht88 ⟨2009, 7, 31⟩ true true true).isNone ∧
    (entsendungsrecht88 ⟨2009, 8, 1⟩ true true true).isSome ∧
    (entsandteZulaessig88 ⟨2009, 7, 31⟩ false 1 2).isNone ∧
    (entsandteZulaessig88 ⟨2009, 8, 1⟩ false 1 2).isSome ∧
    (abberufungEntsandter88 ⟨2009, 7, 31⟩ .entsendungsberechtigter false 0 0).isNone ∧
    (abberufungEntsandter88 ⟨2009, 8, 1⟩ .entsendungsberechtigter false 0 0).isSome ∧
    (gerichtlicheAbberufungEntsandter88 ⟨2009, 7, 31⟩ 10 100 .ja).isNone ∧
    (gerichtlicheAbberufungEntsandter88 ⟨2009, 8, 1⟩ 10 100 .ja).isSome ∧
    (ergaenzung89 2 none ⟨2009, 1, 1⟩ ⟨2009, 7, 31⟩ (some .aufsichtsratsmitglied)).isNone ∧
    (ergaenzung89 2 none ⟨2009, 1, 1⟩ ⟨2009, 8, 1⟩ (some .aufsichtsratsmitglied)).isSome ∧
    (antragspflicht89 2 none ⟨2009, 1, 1⟩ ⟨2009, 7, 31⟩).isNone ∧
    (antragspflicht89 2 none ⟨2009, 1, 1⟩ ⟨2009, 8, 1⟩).isSome ∧
    (abberufungGerichtlichBestellter89 ⟨2009, 7, 31⟩ 4 1 none .nein).isNone ∧
    (abberufungGerichtlichBestellter89 ⟨2009, 8, 1⟩ 4 1 none .nein).isSome ∧
    (anmeldepflicht91 ⟨2009, 7, 31⟩ true).isNone ∧
    (anmeldepflicht91 ⟨2009, 8, 1⟩ true).isSome := by decide

/-- Zwei Stellen, alle entsandt, unmögliche Wahlgänge und die einfache Mehrheit beim ersten Aufsichtsrat. -/
theorem grenzfaelle87_88 :
    verbundeneAbstimmung87 heute 2 false false = some .besteht ∧
    entsandteZulaessig88 heute false 2 2 = some false ∧
    entsandteZulaessig88 heute false 3 2 = none ∧
    minderheitsvertreter87 heute false 3 false true [⟨0, 0, false⟩, w35] = none ∧
    minderheitsvertreter87 heute false 3 false true [⟨100, 100, false⟩, w35] ≠ none ∧
    widerrufErsterAufsichtsrat87 heute 51 100 = some .besteht ∧
    widerrufErsterAufsichtsrat87 heute 50 100 = some .ausgeschlossen := by decide

set_option maxRecDepth 40000 in
/-- Die Vorschlagsfrist antwortet nicht für Hauptversammlungen vor dem 1. Juli 2012. -/
theorem vorschlagsfrist87_vor_fassung : (vorschlagsfrist87 ⟨2012, 6, 29⟩).isNone ∧ (vorschlagsfrist87 ⟨2012, 7, 2⟩).isSome := by decide

end AustrianLawLean.AktG.AufsichtsratWahl
