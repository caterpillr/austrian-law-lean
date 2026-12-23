import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.AbhandlungUnterbleiben
import AustrianLawLean.AussStrG.Verhandlung
import AustrianLawLean.AussStrG.Einantwortung

/-!
# Verfahren nach der Einantwortung, erblose Verlassenschaft und Kosten (§§ 182 bis 185 AußStrG)

Die Eintragung im Grundbuch nach der Einantwortung, später bekanntes Vermögen, die Übergabe an den Bund, die Anerkennung ausländischer Entscheidungen und der
Kostenersatz im Verlassenschaftsverfahren. Zu §§ 153 ff siehe `AussStrG.AbhandlungUnterbleiben`, zum Kostenersatz im Allgemeinen `AussStrG.Kostenersatz`.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 182 (`NOR40173164`), § 182a (`NOR40173172`), § 183 (`NOR40046811`), § 184 (`NOR40173165`), § 184a (`NOR40173173`), § 185 (`NOR40046813`).

Vorfassungen, mit denen verglichen wurde: § 182 (`NOR40046810`), § 184 (`NOR40046812`).

Gilt ab: §§ 182 bis 185 für Verfahren, die erstmals nach dem 31. Dezember 2004 anhängig wurden (§ 205, `AussStrG.Geltung.anwendbar205`). § 182 Abs 4, § 182a, § 184 Abs 1 Satz 1 in der neuen Fassung und § 184a für Todesfälle ab dem 17. August 2015 (§ 207k Abs 3). Davor war nach § 184 Abs 1 eine erblos verbliebene Verlassenschaft der Republik zu übergeben; das wird gerechnet.

Zitate:
* **§ 182 AußStrG:**
  * § 182 Abs 1: „Über Anträge auf Eintragungen in das Grundbuch, die auf Grund der Einantwortung erforderlich werden, hat das Grundbuchsgericht zu entscheiden.“
  * § 182 Abs 2: „Stellen die Berechtigten innerhalb angemessener, ein Jahr nicht erheblich übersteigender Frist nach Rechtskraft des Einantwortungsbeschlusses keinen Antrag, so hat der Gerichtskommissär an ihrer Stelle die geeigneten Anträge beim Grundbuchsgericht einzubringen.“
  * § 182 Abs 3 Satz 1: „Erwerben Personen Rechte auf bücherlich zu übertragende Sachen nicht auf Grund der Einantwortung, sondern als Vermächtnisnehmer oder rechtsgeschäftlich, so hat das Verlassenschaftsgericht auf deren Antrag und mit Zustimmung aller Erben mit Beschluss zu bestätigen, dass sie in den öffentlichen Büchern als Eigentümer eingetragen werden können.“
  * § 182 Abs 3 Satz 2: „Für Bestätigungen zur Eintragung in das Firmenbuch gilt dies ebenso.“
  * § 182 Abs 4: „Richtet sich der Erwerb von bücherlich zu übertragenden Sachen auf Grund der EuErbVO nach fremdem Recht, so gelten die Abs. 1 und 2 entsprechend.“
* **§ 182a AußStrG:**
  * § 182a: „Über den Antrag einer Person, die in Österreich ein dem österreichischen Recht unbekanntes dingliches Recht geltend machen will, das ihr nach dem auf die Rechtsnachfolge von Todes wegen anzuwendenden Recht zusteht, ist mit Beschluss nach Art. 31 EuErbVO zu entscheiden.“
* **§ 183 AußStrG:**
  * § 183 Abs 1: „Werden Vermögenswerte erst nach Beendigung des Verlassenschaftsverfahrens bekannt, so hat der Gerichtskommissär die Parteien, denen dies noch nicht bekannt ist, davon zu verständigen.“
  * § 183 Abs 2 Satz 1: „Hat das Verfahren mit Einantwortung geendet, so hat der Gerichtskommissär das Inventar zu ergänzen beziehungsweise die Erben aufzufordern ihre Vermögenserklärung zu ergänzen.“
  * § 183 Abs 2 Satz 2: „Einer Ergänzung des Einantwortungsbeschlusses bedarf es in der Regel nicht, doch ist § 178 Abs. 2 anzuwenden.“
  * § 183 Abs 3: „Ist bisher eine Verlassenschaftsabhandlung unterblieben, so ist neuerlich, auf Grundlage der nunmehr ergänzten Gesamtwerte, im Sinne der §§ 153 ff zu entscheiden.“
  * § 183 Abs 4: „Werden Urkunden im Sinne des § 151 nach Beendigung des Verlassenschaftsverfahrens vorgefunden, so ist neuerlich nach § 152 vorzugehen.“
* **§ 184 AußStrG:**
  * § 184 Abs 1 Satz 1: „Nach Ablauf der nach § 157 Abs. 2 gesetzten Frist und Errichtung des Inventars ist die Verlassenschaft, soweit sie sich der Bund aneignet, auf Antrag der Finanzprokuratur zu übergeben.“
  * § 184 Abs 1 Satz 2: „Auf ihren Antrag ist, wenn dies bisher unterblieben ist, eine Schätzung (§ 167) von Vermögensgegenständen vorzunehmen.“
  * § 184 Abs 2: „Der Übergabebeschluss hat sinngemäß die nach § 178 erforderlichen Angaben zu enthalten.“
  * § 184 Abs 3: „Vor Fassung dieses Beschlusses ist das Inventar jenen Personen zuzustellen, die zur Abgabe einer Erbantrittserklärung aufgefordert worden waren, aber nur einen Antrag auf Zustellung des Inventars gestellt hatten.“
* **§ 184a AußStrG:**
  * § 184a: „Über einen Antrag auf Feststellung, dass eine Entscheidung im Sinn des Art. 3 Abs. 1 lit. g EuErbVO anzuerkennen ist (Art. 39 Abs. 2 EuErbVO), ist nach den Bestimmungen dieses Bundesgesetzes zu entscheiden, soweit das Verfahren nicht durch die Art. 45 bis 58 EuErbVO geregelt ist.“
* **§ 185 AußStrG:**
  * § 185: „Im Verlassenschaftsverfahren findet - außer im Verfahren über das Erbrecht - kein Ersatz von Vertretungskosten und keine öffentliche Verhandlung statt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zu § 547 ABGB siehe `ABGB.Erbantritt`: Die Aneignung durch den Bund geschieht mit Übergabebeschluss.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (§ 182: 23, § 182a: 2, § 183: 9, § 184: 4, § 184a: 0, § 185: 21 Treffer; Volltextsuche zu § 183 und Überlassung an Zahlungs statt 8, zu § 182a 4 Entscheidungen). VfGH zu §§ 182 bis 185: keine Treffer. VwGH nicht abgefragt.

* § 182, OGH **RS0123307** (`ECLI:AT:OGH0002:2008:RS0123307`, 5Ob21/08m; 5Ob209/22d; 2Ob16/25d (2Ob17/25a); 2025-03-25), Wortlaut nicht zitiert. Einordnung: im Modell: den Antrag stellt der Erwerber, nicht der Erbe (`amtsbestaetigung182`).
* § 182, OGH **RS0125697** (`ECLI:AT:OGH0002:2009:RS0125697`, 5Ob182/09i; 1Ob50/15g; 5Ob199/22h; 5Ob209/22d; 2Ob28/26w; 2026-06-23): »Durch die Amtsbestätigung gemäß § 182 Abs 3 AußStrG wird der Nachweis erbracht, dass dem angestrebten Erwerbsvorgang keine verlassenschaftsgerichtlichen Bedenken entgegenstehen. Bei der Amtsbestätigung handelt es sich um einen gerichtlichen Beschluss, der nicht gegen den Willen des Erben oder bei unklarer Sach- und Rechtslage ausgestellt werden darf, sodass die Bestätigung im Fall des Erwerbs durch Legat auch eine ansonsten notwendige Aufsandungserklärung der Erben sowie eine notarielle Beurkundung der Unterschrift ersetzt.« Einordnung: die Bestätigung nicht gegen den Willen des Erben; im Modell die Zustimmung aller Erben.
* § 182, OGH **RS0126597** (`ECLI:AT:OGH0002:2010:RS0126597`, 1Ob108/10d; 2010-12-15), Wortlaut nicht zitiert. Einordnung: vor der Einantwortung sind „Erben“ der jeweilige Vertreter der Verlassenschaft; im Modell Eingabe `zustimmungAllerErben` in diesem Sinn.
* § 182, OGH **RKL0000104** (`ECLI:AT:LG00729:2011:RKL0000104`, 1R54/11b; 2011-03-18): »1) Für Anträge nach § 182 Abs 2 AußStrG ist der Gerichtskommissär nach dem RATG zu entlohnen. 2) Über den Entlohnungsanspruch hat das Abhandlungsgericht im außerstreitigen Verfahren zu entscheiden. 3) Die Frist des § 182 Abs 2 AußStrG ist verlängerbar. 4) Vor Antragstellung durch den Gerichtskommissär ist dem säumigen Berechtigten Gelegenheit zur Nachholung der versäumten Rechtshandlung zu geben.« Einordnung: die Frist des Abs 2 ist verlängerbar, vor dem Antrag des Gerichtskommissärs ist Gelegenheit zur Nachholung zu geben (LG); nur als Teil der Wertung über die angemessene Frist.
* § 182, OGH **RS0127078** (`ECLI:AT:OGH0002:2011:RS0127078`, 5Ob97/11t; 8Ob22/13p; 2Ob9/16m; 2016-02-25): »Durch die Bestätigung nach § 182 Abs 3 AußStrG wird hinsichtlich § 14 Abs 1 Z 5 WEG bestätigt, dass dem Erwerbsvorgang keine verlassenschaftsgerichtlichen Bedenken entgegenstehen. Für den Anwendungsbereich des § 14 WEG wird mit einer solchen Bestätigung der Nachweis erbracht, dass der überlebende Eigentumspartner durch Anwachsung unmittelbar Eigentum am halben Mindestanteil des verstorbenen Teils erworben hat, sodass ihm eine dem (bücherlichen) Eigentümer vergleichbare Rechtsstellung zukommt. Sucht er vor der bücherlichen Einverleibung seines Eigentums um eine Rangordnung für die beabsichtigte Veräußerung an, kann der Antrag nur bewilligt werden, wenn der überlebende Teil der Eigentümerpartnerschaft diesen urkundlichen Nachweis erbringt.« Einordnung: zum Nachweis für § 14 WEG; nicht modelliert.
* § 183, OGH **RS0135437** (`ECLI:AT:OGH0002:2025:RS0135437`, 2Ob4/25i; 2025-04-29): »Nach Überlassung an Zahlungs statt ist die Abgabe einer Erbantrittserklärung nur bei Fortsetzung des Verfahrens aufgrund des Bekanntwerdens weiterer Vermögenswerte (§ 183 AußStrG) zulässig.« Einordnung: nach Überlassung an Zahlungs statt ist eine Erbantrittserklärung nur bei Fortsetzung wegen weiteren Vermögens zulässig (`ZahlungsStatt.erbantrittNachUeberlassung`); die Fortsetzung richtet sich nach § 183 (`folgen183`, OGH 2 Ob 4/25i Rz 11 bis 15).
* § 183, OGH **RS0008416** (`ECLI:AT:OGH0002:1984:RS0008416`, 3Ob530/84; 1Ob613/94 (1Ob634/94); 5Ob171/04i; 7Ob133/06v; 7Ob135/08s; 2Ob205/14g; 2Ob103/15h; 2Ob161/18t; 2Ob222/19i; 2Ob242/22k; 2Ob4/25i; 2025-04-29): »Beim Antrag auf Durchführung einer Nachtragsabhandlung ist es Sache des Antragstellers zu bescheinigen, dass der strittige Gegenstand (hier: Sparbuch) Nachlassvermögen ist.« Einordnung: gilt fort (OGH 2 Ob 4/25i Rz 15): Wer die Nachtragsabhandlung beantragt, muss das bisher unberücksichtigte Vermögen bescheinigen. `folgen183` setzt das bekannte Vermögen voraus; die Bescheinigung ist nicht modelliert.
* § 183, OGH **RS0115929** (`ECLI:AT:OGH0002:2001:RS0115929`, 4Ob227/01p; 3Ob15/06m; 7Ob135/08s; 4Ob194/08w; 5Ob105/09s; 6Ob18/10f; 5Ob205/11z; 2Ob221/13h; 2Ob12/17d; 4Ob60/18d; 2Ob161/18t; 2Ob222/19i; 2Ob242/22k; 2Ob4/25i; 2025-04-29): »Wird dem Verlassenschaftsgericht bescheinigt, dass ein bisher nicht berücksichtigter Anspruch der Verlassenschaft wahrscheinlich besteht, hat es gemäß § 179 Abs 2 AußStrG die bisher mangels Vermögen unterbliebene Verlassenschaftsabhandlung einzuleiten. Ein von einem nach dem Gesetz zum Erben Berufenen behaupteter Anfechtungsanspruch bildet ein Nachlassvermögen. Das Verlassenschaftsgericht hat in einem solchen Fall für die Verlassenschaft einen Kurator zu bestellen (oder die Besorgung und Verwaltung des Nachlasses an die Erben gemäß § 145 AußStrG zu überlassen), damit dieser den Anspruch geltend mache; bei anderer Vorgangsweise läge eine Rechtsverweigerung vor. Der Kurator (oder der mit Besorgung und Verwaltung des Nachlasses beauftragte Erbe) könnte dann namens der ruhenden Verlassenschaft etwa auf Nichtigerklärung des Übergabsvertrags und Ausfolgung der Liegenschaft klagen.« Einordnung: zum früheren § 179 Abs 2 ergangen, die Prüfung gilt fort (OGH 2 Ob 4/25i Rz 15 mit RS0115929 [T13]): War bisher die Abhandlung unterblieben, auch nach Überlassung an Zahlungs statt, ist nach § 183 Abs 3 zu prüfen, ob die Voraussetzungen für Unterbleiben oder Überlassung weiter vorliegen oder abzuhandeln ist (`folgen183`). Die Kuratorbestellung für den Anspruch ist nicht modelliert.
* § 184, OGH **RS0133192** (`ECLI:AT:OGH0002:2020:RS0133192`, 2Ob46/20h; 2020-05-26): »Bei der in § 157 Abs 4 AußStrG vorgesehenen Bestellung eines Verlassenschaftskurators handelt es sich nicht um eine materielle Voraussetzung für die Übergabe der Verlassenschaft an den Bund.« Einordnung: der Kurator nach § 157 Abs 4 ist keine materielle Voraussetzung der Übergabe; keine Eingabe.
* § 184, OGH **RS0008104** (`ECLI:AT:OGH0002:1985:RS0008104`, 5Ob554/84; 7Ob622/86; 7Ob583/89; 2021-08-05): »Das Heimfallsrecht ist kein Erbrecht, sondern ein Aneignungsrecht spezifischer Art mit der Wirkung der Gesamtrechtsnachfolge, das in Wahrheit den Zweck hat, dass nachgelassenes Vermögen nicht herrenlos wird.« Einordnung: das Heimfallsrecht ist ein Aneignungsrecht (altes Recht); nicht gerechnet.
* § 185, OGH **RS0123203** (`ECLI:AT:OGH0002:2008:RS0123203`, 6Ob212/07f; 6Ob289/07d; 1Ob124/10g; 2021-08-05): »Verfahren nach dem Anerbengesetz sind Teil des Verlassenschaftsverfahrens, wobei nach § 185 AußStrG BGBl I 2003/111 in Verlassenschaftsverfahren außer im Verfahren über das Erbrecht kein Ersatz von Vertretungskosten stattfindet; diese Bestimmung geht § 78 AußStrG vor.« Einordnung: § 185 geht § 78 vor, auch in Verfahren nach dem Anerbengesetz; im Modell `vertretungskostenErsatz185`.

Zu § 185 sind 21 Treffer gemeldet, die überwiegend den Ersatz im Verfahren über das Erbrecht und das alte Recht betreffen; gelesen, ohne weiteren Beitrag.

## Befunde

* **§ 183 und die Überlassung an Zahlungs statt:** Abs 3 nennt nur die unterbliebene Abhandlung. Nach OGH 2 Ob 4/25i (29. April 2025) wird auch nach Überlassung nur unter den Voraussetzungen des § 183 fortgesetzt (Rz 11, 12), und bei bescheinigtem Vermögen ist nach Abs 3 zu prüfen, ob Unterbleiben oder Überlassung weiter vorliegen oder abzuhandeln ist (Rz 15). `folgen183` rechnet das Ende durch Überlassung deshalb wie das Unterbleiben.
* **§ 184 Abs 2 („sinngemäß“):** Sicher gehen die Angaben zur Verlassenschaft selbst in den Übergabebeschluss. Welche Angaben zu den Erben sinngemäß passen, ist offen (`angabeImUebergabebeschluss184`).

## Annahmen

* Ob die angemessene Frist des § 182 Abs 2 abgelaufen ist, ist eine Wertung; „ein Jahr nicht erheblich übersteigend“ wird nicht in Tage übersetzt.
* Die Frist nach § 157 Abs 2 und die Errichtung des Inventars sind Eingaben.

## Nicht modelliert

* Die Eintragung selbst (GBG), die Anerkennung nach Art 45 bis 58 EuErbVO, die Aneignung nach § 750 ABGB.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 182 bis 185 AußStrG, OGH RS0123307, RS0123203 (Grundbuch, Nachtrag, Übergabe an den Bund, Kostenersatz) | `ausstr_grundbuch182`, `ausstr_nachtrag183`, `ausstr_kosten185`

namespace AustrianLawLean.AussStrG.NachEinantwortung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Einantwortung (Inhalt178 Beschlusslage178 inhalt178)

/-! ## § 182: Grundbuch -/

/-- Das zuständige Gericht. -/
inductive Gericht182 where
  | grundbuchsgericht
  deriving DecidableEq, Repr

/-- **§ 182 Abs 1:** Wer über Anträge auf Grundbuchseintragungen entscheidet, die auf Grund der Einantwortung erforderlich werden.
    * @key 20003047/p182/abs1 -/
def entscheidet182 (antragAufEintragung erforderlichAufGrundEinantwortung : Bool) : Option Gericht182 :=
  if antragAufEintragung && erforderlichAufGrundEinantwortung then some .grundbuchsgericht else none

/-- **§ 182 Abs 2:** Muss der Gerichtskommissär an Stelle der Berechtigten den Antrag stellen? Wenn sie ihn nicht in angemessener, ein Jahr nicht erheblich übersteigender
    Frist nach Rechtskraft stellen; vor oder am Tag der Rechtskraft nicht. Ob die Frist abgelaufen ist, ist eine Wertung.
    * @key 20003047/p182/abs2 -/
def gerichtskommissaerStelltAntrag182 (rechtskraft : Option Datum) (tag : Datum) (antragGestellt : Bool) (fristAbgelaufen : Wertung) : Ausgang :=
  match rechtskraft with
  | none => .nichtGeregelt
  | some r => if antragGestellt || !r.lt tag then .nichtGeregelt else Ausgang.ausWertung fristAbgelaufen

/-- Woraus das Recht erworben wird. -/
inductive Erwerb182 where
  | einantwortung
  | vermaechtnis
  | rechtsgeschaeft
  deriving DecidableEq, Repr

/-- Der Antrag auf die Bestätigung nach § 182 Abs 3. -/
structure Bestaetigungsantrag182 where
  /-- Es geht um Rechte auf bücherlich zu übertragende Sachen (beim Firmenbuch: die Eintragung). -/
  buecherlichZuUebertragen : Bool
  erwerb : Erwerb182
  /-- Den Antrag stellt der Erwerber selbst (RS0123307). -/
  antragDesErwerbers : Bool
  /-- Zustimmung aller Erben (vor der Einantwortung: des Vertreters, RS0126597). -/
  zustimmungAllerErben : Bool
  deriving DecidableEq, Repr

/-- **§ 182 Abs 3:** Hat das Verlassenschaftsgericht zu bestätigen, dass der Erwerber eingetragen werden kann? Nur für Erwerber, die nicht auf Grund der Einantwortung
    erwerben; fehlt Antrag oder Zustimmung, ist die Bestätigung ausgeschlossen. Für Bestätigungen zur Eintragung in das Firmenbuch gilt dies ebenso (Satz 2),
    deshalb ist das Buch keine Eingabe; beim Firmenbuch meint `buecherlichZuUebertragen` die Eintragung.
    * @key 20003047/p182/abs3/satz1
    * @key 20003047/p182/abs3/satz2 -/
def amtsbestaetigung182 (a : Bestaetigungsantrag182) : Ausgang :=
  if a.erwerb = .einantwortung || !a.buecherlichZuUebertragen then .nichtGeregelt
  else if a.antragDesErwerbers && a.zustimmungAllerErben then .besteht
  else .ausgeschlossen

/-- **§ 182 Abs 4:** Gelten Abs 1 und 2 entsprechend? Wenn sich der Erwerb auf Grund der EuErbVO nach fremdem Recht richtet; vor dem 17. August 2015 `none`.
    * @key 20003047/p182/abs4 -/
def entsprechend182 (todestag : Datum) (erwerbNachFremdemRecht : Bool) : Option Ausgang :=
  if Geltung.standAb Geltung.fassungAbEuErbVO todestag = .geltendeFassung then some (if erwerbNachFremdemRecht then .besteht else .nichtGeregelt) else none

/-- **§ 182a:** Ist nach Art 31 EuErbVO mit Beschluss zu entscheiden? Über den Antrag einer Person, die ein dem österreichischen Recht unbekanntes dingliches Recht in
    Österreich geltend machen will. „das ihr … zusteht“ beschreibt das behauptete Recht; ob es zusteht, entscheidet erst der Beschluss (auch die Abweisung ergeht mit
    Beschluss), deshalb ist es keine Eingabe.
    * @key 20003047/p182a/t1 -/
def beschlussArt31_182a (todestag : Datum) (antrag unbekanntesDinglichesRecht : Bool) : Option Ausgang :=
  if Geltung.standAb Geltung.fassungAbEuErbVO todestag = .geltendeFassung then
    some (if antrag && unbekanntesDinglichesRecht then .besteht else .nichtGeregelt)
  else none

/-! ## § 183: Nachträglich bekanntes Vermögen -/

/-- **§ 183 Abs 1:** Muss der Gerichtskommissär diese Partei verständigen? Bei Vermögen, das erst nach Beendigung bekannt wird, wenn die Partei es noch nicht weiß.
    * @key 20003047/p183/abs1 -/
def verstaendigen183 (erstNachBeendigungBekannt parteiWeissDavon : Bool) : Ausgang :=
  if erstNachBeendigungBekannt && !parteiWeissDavon then .besteht else .nichtGeregelt

/-- Womit das Verlassenschaftsverfahren geendet hat. -/
inductive Beendigung183 where
  | einantwortung
  /-- Die Abhandlung ist unterblieben. -/
  | abhandlungUnterblieben
  | ueberlassungAnZahlungsStatt
  deriving DecidableEq, Repr

/-- Was zu tun ist. -/
inductive Schritt183 where
  | inventarErgaenzen
  | erbenZurErgaenzungDerVermoegenserklaerungAuffordern
  | paragraph178Abs2Anwenden
  | neuEntscheidenNachParagraph153ff
  deriving DecidableEq, Repr

/-- **§ 183 Abs 2 und 3:** Die Folgen von nachträglich bekanntem Vermögen je nach Ende. `inventarErrichtet`: ob ein Inventar oder nur die Vermögenserklärung vorliegt.
    Eine Ergänzung des Einantwortungsbeschlusses ist in der Regel nicht nötig, § 178 Abs 2 aber anzuwenden. Nach Überlassung an Zahlungs statt wird wie nach unterbliebener
    Abhandlung nach Abs 3 neu entschieden (OGH 2 Ob 4/25i Rz 11 bis 15).
    * @key 20003047/p183/abs2/satz1
    * @key 20003047/p183/abs2/satz2
    * @key 20003047/p183/abs3 -/
def folgen183 (ende : Beendigung183) (inventarErrichtet : Bool) : Option (List Schritt183) :=
  match ende with
  | .einantwortung =>
    some [if inventarErrichtet then .inventarErgaenzen else .erbenZurErgaenzungDerVermoegenserklaerungAuffordern, .paragraph178Abs2Anwenden]
  | .abhandlungUnterblieben => some [.neuEntscheidenNachParagraph153ff]
  | .ueberlassungAnZahlungsStatt => some [.neuEntscheidenNachParagraph153ff]

/-- **§ 183 Abs 3:** Nach unterbliebener Abhandlung ist auf Grundlage der ergänzten Gesamtwerte neu nach §§ 153 ff zu entscheiden: Die bisherigen Aktiven und das neu
    bekannte Vermögen zählen zusammen (`AbhandlungUnterbleiben.unterbleiben153`, in Cent).
    * @key 20003047/p183/abs3 -/
def neuUeberGesamtwerte183 (todestag : Datum) (bisherAktivenCent neuCent : Nat) (vonGesetzesWegen eintragungNoetig fortsetzungsantrag : Bool) : Option Wertung :=
  AbhandlungUnterbleiben.unterbleiben153 todestag (bisherAktivenCent + neuCent) vonGesetzesWegen eintragungNoetig fortsetzungsantrag

/-- **§ 183 Abs 4:** Ist neuerlich nach § 152 vorzugehen? Wenn nach Beendigung Urkunden im Sinne des § 151 vorgefunden werden.
    * @key 20003047/p183/abs4 -/
def urkundeNachBeendigung183 (urkundeNach151 nachBeendigungVorgefunden : Bool) : Ausgang :=
  if urkundeNach151 && nachBeendigungVorgefunden then .besteht else .nichtGeregelt

/-! ## §§ 184 und 184a: Erblose Verlassenschaft und Anerkennung -/

/-- Wer die erblose Verlassenschaft erhält. -/
inductive Empfaenger184 where
  | republikOesterreich
  | bund
  deriving DecidableEq, Repr

/-- Die Voraussetzungen der Übergabe. -/
structure Uebergabelage184 where
  /-- Die nach § 157 Abs 2 gesetzte Frist ist abgelaufen. -/
  fristNach157Abgelaufen : Bool
  inventarErrichtet : Bool
  antragDerFinanzprokuratur : Bool
  /-- Alte Fassung: Die Verlassenschaft ist erblos (§ 760 ABGB). -/
  erblos : Bool
  /-- Neue Fassung: Der Bund eignet sich an (Umfang: „soweit“). -/
  bundEignetSichAn : Bool
  deriving DecidableEq, Repr

/-- **§ 184 Abs 1 Satz 1:** Ist die Verlassenschaft zu übergeben, und an wen? Nach Ablauf der Frist, mit Inventar und Antrag der Finanzprokuratur; vor dem 17. August
    2015 eine erblos verbliebene an die Republik, seither an den Bund, soweit er sie sich aneignet. Fehlt eine Voraussetzung, ist die Übergabe ausgeschlossen.
    * @key 20003047/p184/abs1/satz1 -/
def uebergabe184 (todestag : Datum) (l : Uebergabelage184) : Option (Ausgang × Empfaenger184) :=
  if todestag.lt Geltung.inkrafttreten then none
  else
    let gemeinsam := l.fristNach157Abgelaufen && l.inventarErrichtet && l.antragDerFinanzprokuratur
    some (if Geltung.standAb Geltung.fassungAbEuErbVO todestag = .geltendeFassung
      then (if gemeinsam && l.bundEignetSichAn then .besteht else .ausgeschlossen, .bund)
      else (if gemeinsam && l.erblos then .besteht else .ausgeschlossen, .republikOesterreich))

/-- **§ 184 Abs 1 Satz 2:** Ist eine unterbliebene Schätzung vorzunehmen? Auf Antrag der Finanzprokuratur.
    * @key 20003047/p184/abs1/satz2 -/
def schaetzung184 (antragDerFinanzprokuratur bisherUnterblieben : Bool) : Ausgang :=
  if antragDerFinanzprokuratur && bisherUnterblieben then .besteht else .nichtGeregelt

/-- **§ 184 Abs 2:** Gehört die Angabe nach § 178 in den Übergabebeschluss? Der Beschluss hat „sinngemäß die nach § 178 erforderlichen Angaben zu enthalten“. Sicher passen die
    Angaben zur Verlassenschaft selbst; die übrigen (an die Erben anknüpfenden und die Grundbuchsangaben) sind sinngemäß offen. Was § 178 nicht verlangt, verlangt auch § 184 nicht.
    * @key 20003047/p184/abs2 -/
def angabeImUebergabebeschluss184 (l : Beschlusslage178) (a : Inhalt178) : Wertung :=
  if (inhalt178 l).contains a then
    match a with
    | .verlassenschaftName | .geburtstag | .todestag | .letzterWohnsitz => .ja
    | _ => .offen
  else .nein

/-- **§ 184 Abs 3:** Ist das Inventar vor der Übergabe zuzustellen? An Personen, die zur Erbantrittserklärung aufgefordert worden waren, aber nur die Zustellung
    beantragt hatten.
    * @key 20003047/p184/abs3 -/
def inventarZustellen184 (aufgefordertGewesen nurZustellungsantragGestellt : Bool) : Ausgang :=
  if aufgefordertGewesen && nurZustellungsantragGestellt then .besteht else .nichtGeregelt

/-- **§ 184a:** Ist über die Feststellung, dass eine Entscheidung (Art 3 Abs 1 lit g, Art 39 Abs 2 EuErbVO) anzuerkennen ist, nach dem AußStrG zu entscheiden? Soweit
    nicht die Art 45 bis 58 EuErbVO das Verfahren regeln.
    * @key 20003047/p184a/t1 -/
def anerkennungNachAussStrG184a (todestag : Datum) (antragAufFeststellung geregeltDurchArt45bis58 : Bool) : Option Ausgang :=
  if Geltung.standAb Geltung.fassungAbEuErbVO todestag = .geltendeFassung then
    some (if antragAufFeststellung && !geregeltDurchArt45bis58 then .besteht else .nichtGeregelt)
  else none

/-! ## § 185: Kosten und Öffentlichkeit -/

/-- **§ 185:** Findet ein Ersatz von Vertretungskosten statt? Außer im Verfahren über das Erbrecht nicht (§ 185 geht § 78 vor, RS0123203). Für das Verfahren über
    das Erbrecht sagt § 185 nichts.
    * @key 20003047/p185/t1 -/
def vertretungskostenErsatz185 (imVerfahrenUeberDasErbrecht : Bool) : Ausgang :=
  if imVerfahrenUeberDasErbrecht then .nichtGeregelt else .ausgeschlossen

/-- **§ 185:** Findet eine öffentliche Verhandlung statt? Außer im Verfahren über das Erbrecht nicht; dort gilt § 19 Abs 1 (`Verhandlung.oeffentlich`).
    * @key 20003047/p185/t1 -/
def oeffentlicheVerhandlung185 (imVerfahrenUeberDasErbrecht : Bool) (tag : Datum) : Option Ausgang :=
  if imVerfahrenUeberDasErbrecht then Verhandlung.oeffentlich tag else Geltung.nurAb Geltung.inkrafttreten tag .ausgeschlossen

/-! ## Sätze -/

/-- **§ 182 Abs 1 und 2:** Zuständig; Antrag des Gerichtskommissärs erst nach Rechtskraft und Fristablauf; Randtag. -/
theorem ausstr_grundbuch182 :
    entscheidet182 true true = some .grundbuchsgericht ∧ entscheidet182 false true = none ∧ entscheidet182 true false = none ∧
    gerichtskommissaerStelltAntrag182 (some ⟨2026, 1, 10⟩) ⟨2027, 3, 1⟩ false .ja = .besteht ∧
    gerichtskommissaerStelltAntrag182 (some ⟨2026, 1, 10⟩) ⟨2027, 3, 1⟩ false .nein = .nichtGeregelt ∧
    gerichtskommissaerStelltAntrag182 (some ⟨2026, 1, 10⟩) ⟨2027, 3, 1⟩ false .offen = .offen ∧
    gerichtskommissaerStelltAntrag182 (some ⟨2026, 1, 10⟩) ⟨2027, 3, 1⟩ true .ja = .nichtGeregelt ∧
    gerichtskommissaerStelltAntrag182 (some ⟨2026, 1, 10⟩) ⟨2026, 1, 10⟩ false .ja = .nichtGeregelt ∧
    gerichtskommissaerStelltAntrag182 (some ⟨2026, 1, 10⟩) ⟨2026, 1, 11⟩ false .ja = .besteht ∧
    gerichtskommissaerStelltAntrag182 none ⟨2027, 3, 1⟩ false .ja = .nichtGeregelt := by decide

/-- **§ 182 Abs 3:** Jede Voraussetzung einzeln. -/
theorem ausstr_amtsbestaetigung182 :
    amtsbestaetigung182 ⟨true, .vermaechtnis, true, true⟩ = .besteht ∧ amtsbestaetigung182 ⟨true, .rechtsgeschaeft, true, true⟩ = .besteht ∧
    amtsbestaetigung182 ⟨true, .einantwortung, true, true⟩ = .nichtGeregelt ∧
    amtsbestaetigung182 ⟨false, .vermaechtnis, true, true⟩ = .nichtGeregelt ∧ amtsbestaetigung182 ⟨true, .vermaechtnis, false, true⟩ = .ausgeschlossen ∧
    amtsbestaetigung182 ⟨true, .vermaechtnis, true, false⟩ = .ausgeschlossen := by decide

/-- **§§ 182 Abs 4 und 182a:** Randtag 17. August 2015; je Bedingung. -/
theorem ausstr_euerbvo182 :
    entsprechend182 ⟨2015, 8, 17⟩ true = some .besteht ∧ entsprechend182 ⟨2015, 8, 17⟩ false = some .nichtGeregelt ∧ entsprechend182 ⟨2015, 8, 16⟩ true = none ∧
    beschlussArt31_182a ⟨2015, 8, 17⟩ true true = some .besteht ∧ beschlussArt31_182a ⟨2015, 8, 17⟩ false true = some .nichtGeregelt ∧
    beschlussArt31_182a ⟨2015, 8, 17⟩ true false = some .nichtGeregelt ∧
    beschlussArt31_182a ⟨2015, 8, 16⟩ true true = none := by decide

/-- **§ 183:** Verständigung; je Ende die Folgen (nach Überlassung wie nach Unterbleiben); Gesamtwerte über der Wertgrenze führen zur Abhandlung; Urkunden. -/
theorem ausstr_nachtrag183 :
    verstaendigen183 true false = .besteht ∧ verstaendigen183 true true = .nichtGeregelt ∧ verstaendigen183 false false = .nichtGeregelt ∧
    folgen183 .einantwortung true = some [.inventarErgaenzen, .paragraph178Abs2Anwenden] ∧
    folgen183 .einantwortung false = some [.erbenZurErgaenzungDerVermoegenserklaerungAuffordern, .paragraph178Abs2Anwenden] ∧
    folgen183 .abhandlungUnterblieben false = some [.neuEntscheidenNachParagraph153ff] ∧ folgen183 .ueberlassungAnZahlungsStatt false = some [.neuEntscheidenNachParagraph153ff] ∧
    folgen183 .ueberlassungAnZahlungsStatt true = some [.neuEntscheidenNachParagraph153ff] ∧
    neuUeberGesamtwerte183 ⟨2026, 1, 1⟩ 100000 100000 false false false = some .ja ∧
    neuUeberGesamtwerte183 ⟨2026, 1, 1⟩ 400000 200000 false false false = some .nein ∧
    urkundeNachBeendigung183 true true = .besteht ∧ urkundeNachBeendigung183 false true = .nichtGeregelt ∧
    urkundeNachBeendigung183 true false = .nichtGeregelt := by decide

def musterUebergabe : Uebergabelage184 :=
  { fristNach157Abgelaufen := true, inventarErrichtet := true, antragDerFinanzprokuratur := true, erblos := true, bundEignetSichAn := true }

/-- **§ 184:** Jede Voraussetzung; altes und neues Recht, Randtag; Schätzung, Inventar. -/
theorem ausstr_uebergabe184 :
    uebergabe184 ⟨2015, 8, 17⟩ musterUebergabe = some (.besteht, .bund) ∧ uebergabe184 ⟨2015, 8, 16⟩ musterUebergabe = some (.besteht, .republikOesterreich) ∧
    uebergabe184 ⟨2026, 1, 1⟩ { musterUebergabe with fristNach157Abgelaufen := false } = some (.ausgeschlossen, .bund) ∧
    uebergabe184 ⟨2026, 1, 1⟩ { musterUebergabe with inventarErrichtet := false } = some (.ausgeschlossen, .bund) ∧
    uebergabe184 ⟨2026, 1, 1⟩ { musterUebergabe with antragDerFinanzprokuratur := false } = some (.ausgeschlossen, .bund) ∧
    uebergabe184 ⟨2026, 1, 1⟩ { musterUebergabe with bundEignetSichAn := false } = some (.ausgeschlossen, .bund) ∧
    uebergabe184 ⟨2026, 1, 1⟩ { musterUebergabe with erblos := false } = some (.besteht, .bund) ∧
    uebergabe184 ⟨2014, 1, 1⟩ { musterUebergabe with erblos := false } = some (.ausgeschlossen, .republikOesterreich) ∧
    uebergabe184 ⟨2004, 12, 31⟩ musterUebergabe = none ∧ schaetzung184 true true = .besteht ∧ schaetzung184 false true = .nichtGeregelt ∧
    schaetzung184 true false = .nichtGeregelt ∧ inventarZustellen184 true true = .besteht ∧ inventarZustellen184 false true = .nichtGeregelt ∧ inventarZustellen184 true false = .nichtGeregelt := by decide

/-- **§ 184 Abs 2:** Die Verlassenschaft ist sicher zu bezeichnen, die Angaben zu den Erben sind offen, und was § 178 nicht verlangt, verlangt auch der Übergabebeschluss nicht. -/
theorem ausstr_uebergabebeschluss184 :
    angabeImUebergabebeschluss184 ⟨false, false, false⟩ .verlassenschaftName = .ja ∧ angabeImUebergabebeschluss184 ⟨false, false, false⟩ .geburtstag = .ja ∧
    angabeImUebergabebeschluss184 ⟨false, false, false⟩ .todestag = .ja ∧ angabeImUebergabebeschluss184 ⟨false, false, false⟩ .letzterWohnsitz = .ja ∧
    angabeImUebergabebeschluss184 ⟨false, false, false⟩ .erbenName = .offen ∧ angabeImUebergabebeschluss184 ⟨false, false, true⟩ .grundbuchskoerper = .offen ∧
    angabeImUebergabebeschluss184 ⟨false, false, false⟩ .grundbuchskoerper = .nein ∧
    angabeImUebergabebeschluss184 ⟨false, false, false⟩ .hinweisErbteilungsuebereinkommen = .nein := by decide

/-- **§ 184a:** Nur die nicht durch die EuErbVO geregelten Teile. -/
theorem ausstr_anerkennung184a :
    anerkennungNachAussStrG184a ⟨2026, 1, 1⟩ true false = some .besteht ∧ anerkennungNachAussStrG184a ⟨2026, 1, 1⟩ true true = some .nichtGeregelt ∧
    anerkennungNachAussStrG184a ⟨2026, 1, 1⟩ false false = some .nichtGeregelt ∧ anerkennungNachAussStrG184a ⟨2015, 8, 16⟩ true false = none := by decide

/-- **§ 185:** Außer im Verfahren über das Erbrecht weder Kostenersatz noch Öffentlichkeit; dort gilt für die Öffentlichkeit § 19. -/
theorem ausstr_kosten185 :
    vertretungskostenErsatz185 false = .ausgeschlossen ∧ vertretungskostenErsatz185 true = .nichtGeregelt ∧
    oeffentlicheVerhandlung185 false ⟨2026, 1, 1⟩ = some .ausgeschlossen ∧ oeffentlicheVerhandlung185 true ⟨2026, 1, 1⟩ = some .besteht ∧
    oeffentlicheVerhandlung185 false ⟨2004, 12, 31⟩ = none ∧ oeffentlicheVerhandlung185 true ⟨2004, 12, 31⟩ = none := by decide

end AustrianLawLean.AussStrG.NachEinantwortung
