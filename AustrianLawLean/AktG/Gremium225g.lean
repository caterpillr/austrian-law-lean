import AustrianLawLean.AktG.Ueberpruefung225c
import AustrianLawLean.AktG.Inkrafttreten262

/-!
# Aktiengesellschaft: gemeinsamer Vertreter und Gremium (§§ 225f bis 225h und 225m AktG)

Wer selbst keinen Antrag stellt, bekommt einen **gemeinsamen Vertreter**: eine Person (Rechtsanwalt, Notar, Wirtschaftsprüfer), die seine Rechte in dem Verfahren
wahrt. Das **Gremium zur Überprüfung des Umtauschverhältnisses** ist eine Kommission beim Justizressort, die eine Einigung versucht und Berichte erstattet.

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 225f (`NOR40216753`), § 225g (`NOR40216754`), § 225h (`NOR40216755`),
§ 225m (`NOR40248482`). Nach § 262 Abs 42 AktG (BGBl I 63/2019) gelten die geänderten Teile (§ 225f Abs 5, § 225g Abs 1, 4 und 6, § 225h Abs 1, § 225m Abs 2 Z 2 und Abs 6) nur in Verfahren, in denen
das Gericht den Beschluss nach § 225g Abs 1 nach dem 31. Juli 2019 fasst (`regime225`); die neuen Vergütungssätze des § 225m gelten seit 1. Dezember 2022 (BGBl I 186/2022, § 262 Abs 44), davor 160 und 80 Euro (`NOR40119931`, `NOR40216759`).
Zum Betrag für den Bericht: § 262 Abs 21 knüpft den vorletzten Satz des § 225m Abs 6 an den Tag der Erstattung (nach dem 31. Juli 2010), die übrigen Sätze an den Tag des Antrags. Auf Hauptversammlungen, die vor dem 1. August 2009 einberufen
wurden, sind nach § 262 Abs 16 die bisherigen § 225g Abs 2 und § 225m Abs 2 anzuwenden; gelesen (`NOR40091663`, `NOR40091664`) stimmen beide in der Sache mit dem heutigen Text überein (`mitglieder225g`, `besetzungVollstaendig225m` fragen darum nicht nach dem Datum).

Zitate:
* **§ 225f AktG:**
  * § 225f Abs 1: „Zur Wahrung der Rechte der Aktionäre jeder an der Verschmelzung beteiligten Gesellschaft, die keinen Antrag gestellt und auf ihre Ansprüche nicht verzichtet haben, ist von Amts wegen je ein gemeinsamer Vertreter zu bestellen.“
  * § 225f Abs 2 Satz 1: „Ein gemeinsamer Vertreter hat die Stellung eines gesetzlichen Vertreters; bei Wahrnehmung der Interessen der Aktionäre hat er nach eigenem pflichtgemäßen Ermessen vorzugehen; dies gilt insbesondere auch für seine Entscheidung, ob er einem Vergleich zustimmt, das Verfahren nach Rücknahme sämtlicher Anträge antragstellender Aktionäre weiterführt (Abs. 6) oder ein Rechtsmittel einbringt.“
  * § 225f Abs 2 Satz 2: „Für Fehler bei diesen Entscheidungen haftet der gemeinsame Vertreter nur bei Vorsatz oder grober Fahrlässigkeit.“
  * § 225f Abs 3 Satz 1: „Als gemeinsame Vertreter dürfen nur Rechtsanwälte, Notare sowie Wirtschaftsprüfer bestellt werden.“
  * § 225f Abs 3 Satz 2: „§ 270 Abs. 6 erster Satz sowie §§ 271 und 271a UGB sind sinngemäß anzuwenden.“
  * § 225f Abs 4: „Die Bestellung eines gemeinsamen Vertreters für die Aktionäre einer beteiligten Gesellschaft hat zu unterbleiben, wenn alle antragsberechtigten Aktionäre dieser Gesellschaft (§ 225c Abs. 3 Z 1), die keinen Antrag gestellt haben, auf die Bestellung eines gemeinsamen Vertreters schriftlich oder durch Erklärung zur Niederschrift in der Hauptversammlung verzichtet haben.“
  * § 225f Abs 5 Satz 1: „Der gemeinsame Vertreter hat bei Beendigung seiner Tätigkeit Anspruch auf Ersatz der notwendigen Barauslagen sowie auf Belohnung für seine Mühewaltung.“
  * § 225f Abs 5 Satz 2: „Diese Beträge hat das Gericht unter Bedachtnahme auf die jeweils in Betracht kommende Honorarordnung zu bestimmen; sie sind Teil der Verfahrenskosten (§ 225l Abs. 1).“
  * § 225f Abs 5 Satz 3: „Das Gericht kann der übernehmenden Gesellschaft auf Verlangen des gemeinsamen Vertreters die Zahlung von Vorschüssen auftragen.“
  * § 225f Abs 5 Satz 4: „Diese Ansprüche bestehen auch für die Tätigkeit im Schlichtungsverfahren.“
  * § 225f Abs 6: „Der gemeinsame Vertreter hat das Verfahren nach Rücknahme sämtlicher Anträge von Aktionären weiterzuführen, soweit nach seiner pflichtgemäßen Beurteilung ein Erfolg seines Antrags zu erwarten ist.“
* **§ 225g AktG:**
  * § 225g Abs 1 Satz 1: „Das Gericht kann mit dem Verfahren auf unbestimmte Zeit innehalten und das Gremium damit beauftragen, auf eine gütliche Beilegung des Streits durch Herbeiführung eines Vergleichs hinzuwirken.“
  * § 225g Abs 1 Satz 2: „Nach Ablauf eines Jahres ab Zustellung des Beschlusses auf Innehalten kann jede Partei die Fortsetzung des Verfahrens verlangen.“
  * § 225g Abs 1 Satz 3: „In diese Frist ist die Zeit von der Bestellung eines Sachverständigen durch das Gremium (Abs. 6 erster Satz) bis zur Vorlage des Gutachtens nicht einzurechnen.“
  * § 225g Abs 2: „Das Gremium hat sich aus einem Vorsitzenden und zwei Beisitzern gemäß § 225m Abs. 2 Z 2 zusammenzusetzen; wenn an der Verschmelzung eine börsenotierte Gesellschaft beteiligt ist, so haben dem Gremium je ein weiterer Beisitzer gemäß § 225m Abs. 2 Z 3 lit. a und b anzugehören.“
  * § 225g Abs 3: „Die Geschäftsführung für das Gremium und dessen Kanzleigeschäfte obliegen der FMA.“
  * § 225g Abs 4: „Der Vorsitzende leitet die Sitzungen des Gremiums und hat dieses unverzüglich einzuberufen, wenn das Gericht einen Beschluss gemäß Abs. 1 erster Satz übermittelt hat.“
  * § 225g Abs 5 Satz 1: „Das Gremium ist beschlußfähig, wenn alle gemäß Abs. 2 erforderlichen Mitglieder anwesend sind; bei vorhersehbarer Verhinderung eines Mitglieds hat der Vorsitzende oder dessen Stellvertreter für die Ladung eines Ersatzmitglieds zu sorgen.“
  * § 225g Abs 5 Satz 2: „Die Beschlußfassung des Gremiums erfordert mehr als die Hälfte sämtlicher Stimmen; eine Stimmenthaltung ist unzulässig.“
  * § 225g Abs 6 Satz 1: „Das Gremium kann ihm nicht angehörige Sachverständige beauftragen, Befunde aufzunehmen bzw. Gutachten zu erstatten; die Kosten dieser Sachverständigen sind Kosten des Verfahrens (§ 225l Abs. 1).“
  * § 225g Abs 6 Satz 2: „Sobald das Gremium zur Ansicht gelangt, dass eine gütliche Einigung nicht erzielt werden kann, insbesondere weil die Parteien nicht ausreichend mitwirken, hat es dies dem Gericht und den Parteien mitzuteilen.“
  * § 225g Abs 6 Satz 3: „In diesem Fall oder wenn eine Partei nach Fristablauf die Fortsetzung des gerichtlichen Verfahrens verlangt hat das Gremium dem Gericht innerhalb von drei Monaten einen Bericht zu erstatten, in dem die wesentlichen strittigen Fragen dargestellt werden, und ein von ihm eingeholtes Gutachten zu übermitteln.“
  * § 225g Abs 6 Satz 4: „Gelangt das Gericht im fortgesetzten Verfahren zur Ansicht, dass sich die Vergleichsaussichten wesentlich erhöht haben oder sind alle Parteien damit einverstanden, so kann eine neuerliche Beauftragung des Gremiums im Sinn des Abs. 1 erfolgen.“
  * § 225g Abs 7 Satz 1: „Das Gremium ist befugt, von allen an der Verschmelzung beteiligten Gesellschaften Auskünfte zu verlangen; § 272 UGB gilt sinngemäß.“
  * § 225g Abs 7 Satz 2: „Die Auskunftspflicht gilt auch gegenüber einem vom Gremium beauftragten Sachverständigen.“
* **§ 225h AktG:**
  * § 225h Abs 1 Satz 1: „Kommt vor dem Gremium ein Vergleich zustande, so ist er in Vollschrift aufzunehmen und von den Mitgliedern des Gremiums sowie den Parteien oder deren Vertretern zu unterfertigen.“
  * § 225h Abs 1 Satz 2: „Ein Vergleich beendet das Schlichtungsverfahren.“
  * § 225h Abs 2 Satz 1: „Die Urschrift eines Vergleichs gemäß Abs. 1 ist unverzüglich dem Gericht zur Genehmigung zu übermitteln.“
  * § 225h Abs 2 Satz 2: „Die Genehmigung ist zu erteilen, wenn die Voraussetzungen gemäß Abs. 1 zweiter Satz eingehalten worden sind.“
  * § 225h Abs 2 Satz 3: „Ein genehmigter Vergleich ist einem vor Gericht abgeschlossenen Vergleich gleichzuhalten.“
  * § 225h Abs 2 Satz 4: „Das Gericht hat die erforderlichen Vergleichsausfertigungen herzustellen und diese an die Parteien zuzustellen.“
* **§ 225m AktG:**
  * § 225m Abs 1: „Zu Mitgliedern des Gremiums dürfen nur Personen bestellt werden, die das 75. Lebensjahr noch nicht vollendet haben und die Voraussetzungen für das Wahlrecht zum Nationalrat erfüllen.“
  * § 225m Abs 2 Satz 1: „Der Bundesminister für Justiz hat zu bestellen:“
  * § 225m Abs 2 Z 1: „den Vorsitzenden und zumindest einen Stellvertreter, die Richter des Ruhestands sein müssen;“
  * § 225m Abs 2 Z 2: „nach Einholung eines Vorschlags des Präsidiums der Kammer der Wirtschaftstreuhänder zwei Beisitzer und eine ausreichende Anzahl von Ersatzmitgliedern, die die Befugnisse eines Wirtschaftsprüfers und Steuerberaters haben oder diese Befugnisse höchstens zehn Jahre vor ihrer Ernennung durch Verzicht gemäß § 110 WTBG 2017 verloren haben müssen;“
  * § 225m Abs 2 Z 3 Satz 1: „für den Fall der Beteiligung von börsenotierten Gesellschaften an der Verschmelzung:“
  * § 225m Abs 2 Z 3 lit a: „nach Einholung eines Vorschlags der Bundesarbeitskammer einen weiteren Beisitzer und zumindest ein Ersatzmitglied,“
  * § 225m Abs 2 Z 3 lit b: „nach Einholung eines Vorschlags der Wirtschaftskammer Österreich einen weiteren Beisitzer und zumindest ein Ersatzmitglied.“
  * § 225m Abs 3 Satz 1: „Die Mitglieder des Gremiums werden für eine einheitliche Funktionsperiode von fünf Jahren bestellt; ihre Wiederbestellung ist zulässig.“
  * § 225m Abs 3 Satz 2: „Die Funktionsperiode von Mitgliedern, die innerhalb der einheitlichen Funktionsperiode bestellt worden sind, endet mit deren Ablauf.“
  * § 225m Abs 4: „Der Bundesminister für Justiz hat ein Gremiumsmitglied seiner Funktion zu entheben, wenn die Voraussetzungen für seine Bestellung gemäß Abs. 1 nicht mehr gegeben sind; statt des enthobenen Gremiumsmitglieds ist ein anderes Mitglied zu bestellen.“
  * § 225m Abs 5: „Die Mitglieder des Gremiums sind zur Verschwiegenheit verpflichtet und bei Ausübung ihrer Tätigkeit an keine Weisungen gebunden; alle ihnen aus ihrer Tätigkeit im Rahmen des Gremiums bekanntgewordenen Tatsachen dürfen sie nur zur Erfüllung ihrer Aufgaben verwerten.“
  * § 225m Abs 6 Satz 1: „Für jede angefangene halbe Stunde einer Sitzung des Gremiums haben der Vorsitzende und der Berichterstatter einen Anspruch auf eine Vergütung im Betrag von 200 Euro, die übrigen Mitglieder des Gremiums einen solchen im Betrag von 100 Euro.“
  * § 225m Abs 6 Satz 2: „Für die Erstattung eines Berichts gemäß § 225g Abs. 6 steht den Mitgliedern des Gremiums überdies ein Betrag von insgesamt 2500 Euro, im Fall der Beteiligung einer börsenotierten Gesellschaft von insgesamt 4000 Euro zu; der Vorsitzende hat einen Vorschlag für die Verteilung dieses Betrags auf einzelne oder alle Mitglieder entsprechend ihrem individuellen Zeitaufwand für die Vorbereitung des Berichts zu erstatten.“
  * § 225m Abs 6 Satz 3: „Die Vergütungen für das Gremium bilden Verfahrenskosten im Sinn des § 225l Abs. 1.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026), `--gericht Justiz`: ‚AktG §225f‘ 1 Treffer, ‚AktG §225g‘ 2, ‚AktG §225h‘ 1, ‚AktG §225m‘ keiner; dazu Suchen nach ‚gemeinsamer Vertreter Aktionäre Verschmelzung‘ und
‚Gremium zur Überprüfung Umtauschverhältnis‘ in den Entscheidungstexten.

* **OGH RS0130979** (6Ob31/16a, `ECLI:AT:OGH0002:2016:RS0130979`): »Der nach § 225f AktG bestellte gemeinsame Vertreter handelt weisungsfrei und unabhängig.« Ein Antragsteller oder dessen Vertreter kann darum nicht bestellt werden; trägt `bestellbar225f`.
* **OGH RS0118335** (6Ob213/03x, `ECLI:AT:OGH0002:2003:RS0118335`), zum früheren Gremialverfahren (Gutachtensauftrag): »Das Firmenbuchgericht ist nicht zuständig, dem Gremium zur Überprüfung des Umtauschverhältnisses den Auftrag zu erteilen, einem Antragsteller uneingeschränkte Einsicht in den beim Gremium angelegten Akt, insbesondere in die vom Gremium abgeforderten Unterlagen zu gewähren.«
* **OGH 6Ob246/20z** (`ECLI:AT:OGH0002:2021:E132123`), zum Gesellschafterausschluss mit §§ 225c ff: Die 2019 geänderten Vorschriften sind nach § 262 Abs 42 nicht anzuwenden, wenn der Beschluss nach § 225g Abs 1 schon vor dem 31. Juli 2019 gefasst wurde. Trägt `regime225`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 225h Abs 2 Satz 2 verlangt für die Genehmigung die Voraussetzungen ‚gemäß Abs. 1 zweiter Satz‘. In der heutigen Fassung steht dort nur, dass ein Vergleich das Schlichtungsverfahren beendet; die
  Form (Vollschrift, Unterschriften) steht in Satz 1. Bis 31. Juli 2019 war die Form der zweite Satz. Vermutlich ein Redaktionsversehen; bei einem Formmangel ist das Ergebnis `offen`.
* § 225f Abs 4 knüpft an den Verzicht aller Antragsberechtigten an. Gibt es unter den Nichtantragstellern keinen Antragsberechtigten (nur Erwerber), ist die Bedingung leer erfüllt; das Modell lässt
  die Bestellung dann `offen`.

## Befunde

* **Den Vertreter gibt es von selbst, außer alle Antragsberechtigten verzichten (`vertreter_225f`).**
* **Er haftet für Entscheidungen nur bei Vorsatz oder grober Fahrlässigkeit (`haftung_225f`).**
* **Nach einem Jahr kann jede Seite die Fortsetzung verlangen; die Zeit eines Gutachtens zählt nicht mit (`innehalten_225g`).**
* **Das Gremium hat drei Mitglieder, bei börsenotierter Gesellschaft fünf, und braucht die Mehrheit aller Stimmen (`gremium_225g`).**
* **Vergütet wird je angefangene halbe Stunde (`verguetung_225m`).**

## Nicht modelliert

* Die Höhe von Barauslagen und Belohnung (Gericht, Honorarordnung), die Verschwiegenheit, die Kanzleiführung durch die Finanzmarktaufsicht, die Ausschlussgründe des § 271 UGB im Einzelnen (Wertung),
  das Verfahren zur Bestellung der Mitglieder und das frühere Gutachtenverfahren (bis 31. Juli 2019).
* @nicht-modelliert p225f/abs2/satz1: Stellung als gesetzlicher Vertreter und Handeln nach pflichtgemäßem Ermessen; Wertung ohne eigene Rechtsfolge. Welche Entscheidungen gemeint sind, führt `Fehlerart225f`.
* @nicht-modelliert p225f/abs5/satz2: Bedachtnahme auf die Honorarordnung; Maßstab für die Höhe, die das Gericht festsetzt.
* @nicht-modelliert p225g/abs1/satz1: Ermessen des Gerichts, innezuhalten und das Gremium zu beauftragen; die Folgen rechnet `fortsetzungVerlangbar225g`.
* @nicht-modelliert p225g/abs3: Organisationszuständigkeit der Finanzmarktaufsicht für Geschäftsführung und Kanzlei.
* @nicht-modelliert p225g/abs4: Geschäftsordnung: Leitung und unverzügliche Einberufung durch den Vorsitzenden.
* @nicht-modelliert p225g/abs6/satz1: Ermessen des Gremiums, Sachverständige zu beauftragen; ihre Zeit zählt in `jahresende225g`.
* @nicht-modelliert p225h/abs2/satz1: Verfahrensschritt, die Urschrift unverzüglich dem Gericht vorzulegen.
* @nicht-modelliert p225h/abs2/satz4: Herstellen und Zustellen der Ausfertigungen durch das Gericht.
* @nicht-modelliert p225m/abs5: Verschwiegenheit und Unbefangenheit; keine Rechtsfolge in diesen Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 225f–225h, 225m AktG, OGH RS0130979 | `vertreter_225f`, `haftung_225f`, `innehalten_225g`, `gremium_225g`, `verguetung_225m`

namespace AustrianLawLean.AktG.Gremium225g

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende argKalender)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AktG.EinberufungFristen (seitTag)

/-- Tag, ab dem die Änderungen des Aktienrechts-Änderungsgesetzes 2019 gelten. -/
def ab2019 : Datum := ⟨2019, 8, 1⟩
/-- Beginn der gelesenen Fassung des § 225f Abs 1 bis 4 und 6. -/
def fassung225f : Datum := ⟨2008, 6, 1⟩
/-- Beginn der gelesenen Fassung der unveränderten Teile des § 225g und der Zusammensetzung. -/
def fassung225g : Datum := ⟨2009, 8, 1⟩

/-- Welches Recht in einem Verfahren gilt. -/
inductive Regime225 where
  /-- Die Fassung 2019. -/
  | neu
  /-- Die bisherigen Bestimmungen. -/
  | alt
  /-- Nicht entscheidbar. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 262 Abs 42 AktG:** Fasst das Gericht den Beschluss nach § 225g Abs 1 nach dem 31. Juli 2019 (Innehalten), gilt die neue Fassung; war er früher (Auftrag an das Gremium), die alte. Ohne Beschluss gilt für Anträge ab dem 1. August 2019 die neue Fassung (Lesart: ein späterer Beschluss wäre jedenfalls danach, ein alter Auftrag nicht mehr möglich), sonst `offen`. -/
def regime225 (antragstag : Datum) (beschluss225g1 : Option Datum) : Regime225 :=
  match beschluss225g1 with
  | some b => if Datum.lt b ab2019 then .alt else .neu
  | none => if Datum.lt antragstag ab2019 then .offen else .neu

/-! ## § 225f: gemeinsamer Vertreter -/

/-- Eine Aktionärin oder ein Aktionär ohne eigenen Antrag (je beteiligter Gesellschaft). Nach OGH RS0113264 werden auch jene, deren Antrag zurückgewiesen wurde und die nicht verzichtet haben, vom gemeinsamen Vertreter vertreten; sie gehören mit in die Liste. -/
structure Nichtantragsteller225f where
  /-- Auf die Ausgleichsansprüche verzichtet (§ 225d). -/
  verzichtetAnsprueche : Bool
  /-- Durchgehend Aktionär seit dem Beschluss. -/
  durchgehend : Bool
  /-- Auf die Bestellung eines gemeinsamen Vertreters schriftlich oder zur Niederschrift verzichtet. -/
  verzichtetVertreter : Bool
  deriving DecidableEq, Repr

/-- **§ 225f Abs 1 und 4:** Ist von Amts wegen ein gemeinsamer Vertreter zu bestellen? Vertreten werden die Nichtantragsteller, die nicht auf die Ansprüche verzichtet haben. Die Bestellung unterbleibt, wenn alle Antragsberechtigten (§ 225c Abs 3 Z 1: durchgehend, kein Verzicht) auf die Bestellung verzichtet haben. Gibt es zu Vertretende, aber keinen Antragsberechtigten, `offen`.
    * @key 10002070/p225f/abs1
    * @key 10002070/p225f/abs4 -/
def vertreterBestellen225f (tag : Datum) (l : List Nichtantragsteller225f) : Option Ausgang :=
  seitTag fassung225f tag
    (let vertreten := l.filter (fun a => !a.verzichtetAnsprueche)
     let berechtigt := vertreten.filter (fun a => a.durchgehend)
     if vertreten.isEmpty then .ausgeschlossen
     else if berechtigt.isEmpty then .offen
     else if berechtigt.all (fun a => a.verzichtetVertreter) then .ausgeschlossen
     else .besteht)

/-- Ein Fehler des gemeinsamen Vertreters. -/
inductive Fehlerart225f where
  /-- Bei einer Ermessensentscheidung nach Abs 2 Satz 1 (Vergleich, Weiterführen, Rechtsmittel). -/
  | entscheidung
  /-- Anderer Fehler. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Grad des Verschuldens. -/
inductive Verschulden225f where
  /-- Vorsatz. -/
  | vorsatz
  /-- Grobe Fahrlässigkeit. -/
  | grob
  /-- Leichte Fahrlässigkeit. -/
  | leicht
  deriving DecidableEq, Repr

/-- **§ 225f Abs 2 Satz 2:** Für Fehler bei diesen Entscheidungen Haftung ‚nur bei Vorsatz oder grober Fahrlässigkeit‘; für sonstige Fehler sagt der Satz nichts.
    * @key 10002070/p225f/abs2/satz2 -/
def haftungVertreter225f (tag : Datum) (f : Fehlerart225f) (v : Verschulden225f) : Option Ausgang :=
  seitTag fassung225f tag (match f, v with
    | .sonstiger, _ => .nichtGeregelt
    | .entscheidung, .leicht => .ausgeschlossen
    | .entscheidung, _ => .besteht)

/-- Berufe, die in Betracht kommen. -/
inductive Beruf225f where
  /-- Rechtsanwalt. -/
  | rechtsanwalt
  /-- Notar. -/
  | notar
  /-- Wirtschaftsprüfer. -/
  | wirtschaftspruefer
  /-- Anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 225f Abs 3 mit OGH RS0130979:** ‚nur‘ Rechtsanwälte, Notare und Wirtschaftsprüfer; kein Antragsteller und kein Vertreter eines Antragstellers; die Ausschlussgründe des § 270 Abs 6 Satz 1 und der §§ 271, 271a UGB sinngemäß (Wertung; siehe `UGB.AbschlusspruefungUnabhaengigkeit`).
    * @key 10002070/p225f/abs3/satz1
    * @key 10002070/p225f/abs3/satz2 -/
def bestellbar225f (tag : Datum) (beruf : Beruf225f) (antragstellerOderDessenVertreter : Bool) (ausschlussgrundUGB : Wertung) : Option Ausgang :=
  seitTag fassung225f tag (if beruf = .anderer ∨ antragstellerOderDessenVertreter then .ausgeschlossen else
    match ausschlussgrundUGB with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen)

/-- **§ 225f Abs 5 Satz 1 und 4:** Bei Beendigung der Tätigkeit Ersatz der notwendigen Barauslagen und Belohnung; diese Ansprüche bestehen auch für die Tätigkeit im Schlichtungsverfahren (Satz 4, neue Fassung; alt: nichts dazu).
    * @key 10002070/p225f/abs5/satz1
    * @key 10002070/p225f/abs5/satz4 -/
def entlohnungVertreter225f (r : Regime225) (taetigkeitBeendet imSchlichtungsverfahren : Bool) : Ausgang :=
  if !taetigkeitBeendet then .nichtGeregelt
  else if !imSchlichtungsverfahren then .besteht
  else match r with
    | .neu => .besteht
    | .alt => .nichtGeregelt
    | .offen => .offen

/-- **§ 225f Abs 5 Satz 3:** Vorschüsse ‚kann‘ das Gericht der Gesellschaft ‚auf Verlangen‘ des Vertreters auftragen: ohne Verlangen ausgeschlossen, mit Verlangen zulässig.
    * @key 10002070/p225f/abs5/satz3 -/
def vorschussZulaessig225f (tag : Datum) (verlangt : Bool) : Option Ausgang :=
  seitTag fassung225f tag (if verlangt then .besteht else .ausgeschlossen)

/-- **§ 225f Abs 6:** Nach Rücknahme sämtlicher Anträge hat er das Verfahren weiterzuführen, ‚soweit‘ nach seiner pflichtgemäßen Beurteilung ein Erfolg zu erwarten ist. Ohne vollständige Rücknahme sagt Abs 6 nichts.
    * @key 10002070/p225f/abs6 -/
def weiterfuehren225f (tag : Datum) (alleAntraegeZurueckgenommen : Bool) (erfolgErwartet : Wertung) : Option Ausgang :=
  seitTag fassung225f tag (if !alleAntraegeZurueckgenommen then .nichtGeregelt else
    match erfolgErwartet with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen)

/-! ## § 225g: Gremium -/

/-- Zeit von der Bestellung eines Sachverständigen durch das Gremium bis zur Vorlage des Gutachtens. -/
structure Gutachtenzeit225g where
  /-- Bestellung. -/
  bestellt : Datum
  /-- Vorlage; `none`, solange das Gutachten aussteht. -/
  vorgelegt : Option Datum

/-- **§ 225g Abs 1 Satz 3:** Das Ende des nicht gehemmten Jahres ab Zustellung, um die Gutachtenzeiten verlängert, die vor dem jeweiligen Ende beginnen (Zeiten überschneidungsfrei und nach Beginn geordnet; Tage = Vorlage minus Bestellung). Steht ein Gutachten aus, `none`. -/
def jahresende225g (zustellung : Datum) : List Gutachtenzeit225g → Tag → Option Tag
  | [], ende => some ende
  | g :: rest, ende =>
    let von := max g.bestellt.toTag zustellung.toTag
    if ende < von then some ende
    else match g.vorgelegt with
      | none => none
      | some v => jahresende225g zustellung rest (ende + (v.toTag - von))

/-- **§ 225g Abs 1 Satz 1 bis 3:** Darf eine Partei am Tag `tag` die Fortsetzung verlangen? Erst nach Ablauf eines Jahres ab Zustellung des Innehaltensbeschlusses, ohne die Gutachtenzeiten. Ein bloßer Zeitablauf, ohne Verschiebung an freien Tagen. Die alte Fassung kennt kein Innehalten.
    * @key 10002070/p225g/abs1/satz2
    * @key 10002070/p225g/abs1/satz3 -/
def fortsetzungVerlangbar225g (r : Regime225) (zustellung : Datum) (zeiten : List Gutachtenzeit225g) (tag : Datum) : Option Wertung :=
  match r with
  | .alt => none
  | .offen => some .offen
  | .neu =>
    match jahresende225g zustellung zeiten (Datum.plusJahre zustellung 1).toTag with
    | none => some .nein
    | some e => some (Wertung.ofBool (decide (e < tag.toTag)))

/-- **§ 225g Abs 2:** Vorsitzender und zwei Beisitzer (Wirtschaftsprüfer), bei Beteiligung einer börsenotierten Gesellschaft zwei weitere. Vor dem 1. August 2009 (§ 262 Abs 16) in der Sache gleich.
    * @key 10002070/p225g/abs2 -/
def mitglieder225g (boersenotiert : Bool) : Nat := if boersenotiert then 5 else 3

/-- Die anwesenden Mitglieder. -/
structure Sitzung225g where
  /-- Vorsitzender oder Stellvertreter anwesend. -/
  vorsitz : Bool
  /-- Anwesende Beisitzer nach § 225m Abs 2 Z 2 (oder Ersatzmitglieder). -/
  wirtschaftspruefer : Nat
  /-- Beisitzer nach Z 3 lit a. -/
  arbeiterkammer : Bool
  /-- Beisitzer nach Z 3 lit b. -/
  wirtschaftskammer : Bool
  deriving DecidableEq, Repr

/-- **§ 225g Abs 5 Satz 1:** beschlussfähig, wenn ‚alle‘ nach Abs 2 erforderlichen Mitglieder anwesend sind.
    * @key 10002070/p225g/abs5/satz1 -/
def beschlussfaehig225g (tag : Datum) (boersenotiert : Bool) (s : Sitzung225g) : Option Bool :=
  seitTag fassung225g tag (s.vorsitz && decide (2 ≤ s.wirtschaftspruefer) &&
    (!boersenotiert || (s.arbeiterkammer && s.wirtschaftskammer)))

/-- **§ 225g Abs 5 Satz 2:** mehr als die Hälfte sämtlicher Stimmen; eine Stimmenthaltung ist unzulässig (bei Enthaltung kein Ergebnis).
    * @key 10002070/p225g/abs5/satz2 -/
def beschlossen225g (tag : Datum) (boersenotiert : Bool) (ja enthaltungen : Nat) : Option Ausgang :=
  (seitTag fassung225g tag (if enthaltungen ≠ 0 then none
    else some (if mitglieder225g boersenotiert < 2 * ja then Ausgang.besteht else .ausgeschlossen))).join

/-- Was den Bericht auslöst. -/
inductive Berichtsanlass225g where
  /-- Das Gremium hält eine Einigung für nicht erzielbar (Abs 6 Satz 2). -/
  | einigungUnmoeglich
  /-- Eine Partei verlangt nach Fristablauf die Fortsetzung. -/
  | fortsetzungVerlangt
  /-- Nichts davon. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 225g Abs 6 Satz 2 und 3:** Ende der drei Monate ab dem Anlass (Lesart: Beginn ist das auslösende Ereignis). Ob das Ende an freien Tagen rückt, sagt der Text nicht: zwischen rechnerischem und verschobenem Tag. Ohne Anlass oder alte Fassung `none`.
    * @key 10002070/p225g/abs6/satz2
    * @key 10002070/p225g/abs6/satz3 -/
def berichtFaelligBis225g (k : Fristkalender) (r : Regime225) (a : Berichtsanlass225g) (ereignis : Datum) : Option Ende :=
  match r, a with
  | .neu, .einigungUnmoeglich | .neu, .fortsetzungVerlangt =>
    let t := (Datum.plusMonate ereignis 3).toTag
    some (Ende.aus t (Regel.zpo126.verschiebe k false t))
  | _, _ => none

/-- **§ 225g Abs 6 Satz 4:** Neuer Auftrag an das Gremium ‚kann‘ erfolgen, wenn sich die Vergleichsaussichten wesentlich erhöht haben oder alle Parteien einverstanden sind; sonst sagt der Satz nichts.
    * @key 10002070/p225g/abs6/satz4 -/
def neuerlicheBeauftragung225g (r : Regime225) (aussichtenWesentlichErhoeht : Wertung) (alleEinverstanden : Bool) : Option Ausgang :=
  match r with
  | .alt => none
  | .offen => some .offen
  | .neu => some (if alleEinverstanden then .besteht else
      match aussichtenWesentlichErhoeht with
      | .ja => .besteht
      | .nein => .nichtGeregelt
      | .offen => .offen)

/-- Wer Auskunft verlangt. -/
inductive Verlangende225g where
  /-- Das Gremium. -/
  | gremium
  /-- Ein vom Gremium beauftragter Sachverständiger. -/
  | sachverstaendiger
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 225g Abs 7:** Auskunftspflicht aller beteiligten Gesellschaften gegenüber dem Gremium und dessen Sachverständigen.
    * @key 10002070/p225g/abs7/satz1
    * @key 10002070/p225g/abs7/satz2 -/
def auskunftspflicht225g (tag : Datum) (v : Verlangende225g) (beteiligteGesellschaft : Bool) : Option Ausgang :=
  seitTag fassung225g tag (if !beteiligteGesellschaft then .nichtGeregelt else
    match v with
    | .gremium | .sachverstaendiger => .besteht
    | .andere => .nichtGeregelt)

/-! ## § 225h: Vergleich vor dem Gremium -/

/-- **§ 225h Abs 1 Satz 1:** Vollschrift und Unterschriften der Mitglieder und der Parteien (oder Vertreter). Die alte Fassung (`NOR12038739`, dort Satz 2) verlangt dasselbe; darum kein Datum.
    * @key 10002070/p225h/abs1/satz1 -/
def vergleichFormgerecht225h (vollschrift mitgliederUnterschrieben parteienOderVertreterUnterschrieben : Bool) : Bool :=
  vollschrift && mitgliederUnterschrieben && parteienOderVertreterUnterschrieben

/-- **§ 225h Abs 2 Satz 2:** Ist der Vergleich zu genehmigen? Bei eingehaltener Form ja. Fehlt sie: alte Fassung nicht geregelt (die ‚Voraussetzungen‘ verweisen dort auf die Form, ‚wenn‘ ist nicht ‚nur wenn‘); neue Fassung `offen`, weil der Verweis auf Abs 1 zweiter Satz seit 2019 auf den Satz zur Beendigung trifft.
    * @key 10002070/p225h/abs2/satz2 -/
def genehmigungZuErteilen225h (r : Regime225) (formEingehalten : Bool) : Ausgang :=
  if formEingehalten then .besteht else
    match r with
    | .alt => .nichtGeregelt
    | .neu => .offen
    | .offen => .offen

/-- **§ 225h Abs 1 Satz 2 und Abs 2 Satz 3:** Ein Vergleich beendet das Schlichtungsverfahren (neue Fassung, § 262 Abs 42; die alte, `NOR12038739`, kennt den Satz nicht); ein genehmigter gilt wie ein gerichtlicher (in beiden Fassungen). Paar: Verfahren beendet, gerichtlichem Vergleich gleich.
    * @key 10002070/p225h/abs1/satz2
    * @key 10002070/p225h/abs2/satz3 -/
def vergleichWirkung225h (tag : Datum) (r : Regime225) (vergleich genehmigt : Bool) : Option (Ausgang × Ausgang) :=
  seitTag fassung225g tag (if vergleich then
      ((match r with | .neu => .besteht | .alt => .nichtGeregelt | .offen => .offen), if genehmigt then .besteht else .nichtGeregelt)
    else (.nichtGeregelt, .nichtGeregelt))

/-! ## § 225m: Mitglieder und Vergütung -/

/-- **§ 225m Abs 1 und 4:** bestellbar ist, wer das 75. Lebensjahr noch nicht vollendet hat und zum Nationalrat wahlberechtigt ist (Wertung); fallen die Voraussetzungen weg, ist zu entheben. Am 75. Geburtstag ist das Jahr vollendet.
    * @key 10002070/p225m/abs1
    * @key 10002070/p225m/abs4 -/
def bestellbar225m (tag geburt stichtag : Datum) (wahlberechtigtNationalrat : Wertung) : Option Wertung :=
  seitTag fassung225g tag (Wertung.und (Wertung.ofBool (Datum.lt stichtag (Datum.plusJahre geburt 75))) wahlberechtigtNationalrat)

/-- **§ 225m Abs 2 Z 2:** Beisitzer haben die Befugnisse eines Wirtschaftsprüfers und Steuerberaters oder haben sie höchstens zehn Jahre vor der Ernennung durch Verzicht verloren (Fassung 2019).
    * @key 10002070/p225m/abs2/z2 -/
def beisitzerGeeignet225m (ernennung : Datum) (befugnisseAktuell : Bool) (verzichtAm : Option Datum) : Option Bool :=
  seitTag ab2019 ernennung (befugnisseAktuell ||
    match verzichtAm with
    | some v => Datum.le ernennung (Datum.plusJahre v 10)
    | none => false)

/-- Die vom Bundesministerium für Justiz bestellten Funktionen (Anzahlen). -/
structure Besetzung225m where
  /-- Vorsitzende, Richter des Ruhestands. -/
  vorsitzende : Nat
  /-- Stellvertreter des Vorsitzenden, Richter des Ruhestands. -/
  stellvertreter : Nat
  /-- Beisitzer nach Z 2 (Wirtschaftsprüfer und Steuerberater). -/
  beisitzerWirtschaft : Nat
  /-- Sind genug Ersatzmitglieder nach Z 2 bestellt (‚eine ausreichende Anzahl‘)? -/
  ersatzWirtschaftAusreichend : Wertung
  /-- Beisitzer nach Z 3 lit a (Arbeiterkammer). -/
  beisitzerArbeiterkammer : Nat
  /-- Ersatzmitglieder dazu. -/
  ersatzArbeiterkammer : Nat
  /-- Beisitzer nach Z 3 lit b (Wirtschaftskammer). -/
  beisitzerWirtschaftskammer : Nat
  /-- Ersatzmitglieder dazu. -/
  ersatzWirtschaftskammer : Nat
  deriving DecidableEq, Repr

/-- **§ 225m Abs 2:** Sind alle Funktionen bestellt? Vorsitzender, mindestens ein Stellvertreter, zwei Beisitzer samt ausreichend Ersatzmitgliedern und, bei börsenotierter Gesellschaft, je ein weiterer Beisitzer samt mindestens einem Ersatzmitglied aus Arbeiter- und Wirtschaftskammer. Galt vor dem 1. August 2009 in der Sache gleich (§ 262 Abs 16).
    * @key 10002070/p225m/abs2/satz1
    * @key 10002070/p225m/abs2/z3/satz1
    * @key 10002070/p225m/abs2/z1
    * @key 10002070/p225m/abs2/z3/lita
    * @key 10002070/p225m/abs2/z3/litb -/
def besetzungVollstaendig225m (b : Besetzung225m) (boersenotiert : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (1 ≤ b.vorsitzende) && decide (1 ≤ b.stellvertreter) && decide (2 ≤ b.beisitzerWirtschaft) &&
    (!boersenotiert || (decide (1 ≤ b.beisitzerArbeiterkammer) && decide (1 ≤ b.ersatzArbeiterkammer) &&
      decide (1 ≤ b.beisitzerWirtschaftskammer) && decide (1 ≤ b.ersatzWirtschaftskammer))))) b.ersatzWirtschaftAusreichend

/-- **§ 225m Abs 3:** Letzter Tag der einheitlichen Funktionsperiode von fünf Jahren (Vortag des fünften Jahrestags); auch wer innerhalb der Periode bestellt wird, hört mit ihr auf. Bestellung vor Periodenbeginn: `none`.
    * @key 10002070/p225m/abs3/satz1
    * @key 10002070/p225m/abs3/satz2 -/
def funktionsende225m (periodenbeginn ernennung : Datum) : Option Datum :=
  if Datum.lt ernennung periodenbeginn then none
  else if Datum.lt ernennung (Datum.plusJahre periodenbeginn 5) then some (Datum.plusJahre periodenbeginn 5).vortag
  else none

/-- Rolle in der Sitzung. -/
inductive Rolle225m where
  /-- Vorsitzender oder Berichterstatter. -/
  | vorsitzOderBerichterstatter
  /-- Ein übriges Mitglied. -/
  | uebriges
  deriving DecidableEq, Repr

/-- Die Sätze je angefangene halbe Stunde in Cent: ab 1. Dezember 2022 200 und 100 Euro; davor, für Anträge nach dem 31. Juli 2010, 160 und 80 Euro. Sonst `none`. -/
def satz225m (sitzungstag antragstag : Datum) (rolle : Rolle225m) : Option Nat :=
  if Datum.le ⟨2022, 12, 1⟩ sitzungstag then
    some (match rolle with | .vorsitzOderBerichterstatter => 20000 | .uebriges => 10000)
  else if Inkrafttreten262.anwendbarNach262 .abs21Satz3 antragstag = .besteht ∧ Datum.le ⟨2010, 8, 1⟩ sitzungstag then
    some (match rolle with | .vorsitzOderBerichterstatter => 16000 | .uebriges => 8000)
  else none

/-- **§ 225m Abs 6 Satz 1:** Vergütung einer Sitzung: Satz mal angefangene halbe Stunden.
    * @key 10002070/p225m/abs6/satz1 -/
def sitzungsverguetung225m (sitzungstag antragstag : Datum) (rolle : Rolle225m) (minuten : Nat) : Option Nat :=
  (satz225m sitzungstag antragstag rolle).map (· * ((minuten + 29) / 30))

/-- **§ 225m Abs 6 Satz 2:** Für den Bericht (alt: Gutachten) insgesamt 2500 Euro, bei börsenotierter Gesellschaft 4000 Euro, wenn er nach dem 31. Juli 2010 erstattet wurde (§ 262 Abs 21; anders als bei den Sitzungssätzen zählt nicht der Tag des Antrags). Der Verteilungsvorschlag des Vorsitzenden darf den Gesamtbetrag nicht übersteigen; schöpft er ihn aus, ist er in Ordnung, ein kleinerer Teil ist nicht geregelt.
    * @key 10002070/p225m/abs6/satz2 -/
def berichtsverguetung225m (erstattet : Datum) (boersenotiert : Bool) (vorschlag : List Nat) : Option (Nat × Ausgang) :=
  if Inkrafttreten262.anwendbarNach262 .abs21Satz4 erstattet ≠ .besteht then none else
    let gesamt := if boersenotiert then 400000 else 250000
    some (gesamt, if gesamt < vorschlag.foldl (· + ·) 0 then .ausgeschlossen
      else if vorschlag.foldl (· + ·) 0 = gesamt then .besteht else .nichtGeregelt)

/-! ## Sätze -/

/-- **§ 262 Abs 42:** Ein Beschluss vom 23. Juni 2016 führt ins alte Recht (wie in OGH 6Ob246/20z), einer vom 1. August 2019 ins neue; ohne Beschluss entscheidet der Antragstag. -/
theorem regime_225 :
    regime225 ⟨2016, 2, 10⟩ (some ⟨2016, 6, 23⟩) = .alt ∧
    regime225 ⟨2018, 1, 1⟩ (some ⟨2019, 7, 31⟩) = .alt ∧
    regime225 ⟨2018, 1, 1⟩ (some ⟨2019, 8, 1⟩) = .neu ∧
    regime225 ⟨2019, 7, 31⟩ none = .offen ∧
    regime225 ⟨2019, 8, 1⟩ none = .neu := by decide

/-- **§ 225f Abs 1 und 4:** Ein Nichtantragsteller ohne Verzicht: Bestellung. Haben alle Antragsberechtigten verzichtet, unterbleibt sie; verzichtet nur ein Teil, nicht. Nur Verzichtende auf die Ansprüche: keine. Nur Erwerber: `offen`. -/
theorem vertreter_225f :
    vertreterBestellen225f ⟨2026, 12, 25⟩ [⟨false, true, false⟩] = some .besteht ∧
    vertreterBestellen225f ⟨2026, 12, 25⟩ [⟨false, true, true⟩, ⟨false, true, true⟩] = some .ausgeschlossen ∧
    vertreterBestellen225f ⟨2026, 12, 25⟩ [⟨false, true, true⟩, ⟨false, true, false⟩] = some .besteht ∧
    vertreterBestellen225f ⟨2026, 12, 25⟩ [⟨true, true, false⟩] = some .ausgeschlossen ∧
    vertreterBestellen225f ⟨2026, 12, 25⟩ [⟨false, false, false⟩] = some .offen ∧
    vertreterBestellen225f ⟨2026, 12, 25⟩ [] = some .ausgeschlossen ∧
    vertreterBestellen225f ⟨2008, 5, 31⟩ [⟨false, true, false⟩] = none := by decide

/-- **§ 225f Abs 2 und 3:** Haftung nur bei Vorsatz oder grober Fahrlässigkeit bei den Entscheidungen; bestellbar nur die drei Berufe, kein Antragsteller, kein Ausschlussgrund. -/
theorem haftung_225f :
    haftungVertreter225f ⟨2026, 12, 25⟩ .entscheidung .vorsatz = some .besteht ∧
    haftungVertreter225f ⟨2026, 12, 25⟩ .entscheidung .grob = some .besteht ∧
    haftungVertreter225f ⟨2026, 12, 25⟩ .entscheidung .leicht = some .ausgeschlossen ∧
    haftungVertreter225f ⟨2026, 12, 25⟩ .sonstiger .leicht = some .nichtGeregelt ∧
    bestellbar225f ⟨2026, 12, 25⟩ .rechtsanwalt false .nein = some .besteht ∧
    bestellbar225f ⟨2026, 12, 25⟩ .notar false .nein = some .besteht ∧
    bestellbar225f ⟨2026, 12, 25⟩ .wirtschaftspruefer false .offen = some .offen ∧
    bestellbar225f ⟨2026, 12, 25⟩ .wirtschaftspruefer false .ja = some .ausgeschlossen ∧
    bestellbar225f ⟨2026, 12, 25⟩ .anderer false .nein = some .ausgeschlossen ∧
    bestellbar225f ⟨2026, 12, 25⟩ .rechtsanwalt true .nein = some .ausgeschlossen := by decide

/-- **§ 225f Abs 5 und 6:** Entlohnung am Ende, im Schlichtungsverfahren erst seit 2019 ausdrücklich; Vorschuss nur auf Verlangen; Weiterführung bei Erfolgsaussicht. -/
theorem entlohnung_225f :
    entlohnungVertreter225f .neu true true = .besteht ∧ entlohnungVertreter225f .alt true true = .nichtGeregelt ∧
    entlohnungVertreter225f .offen true true = .offen ∧ entlohnungVertreter225f .alt true false = .besteht ∧
    entlohnungVertreter225f .neu false true = .nichtGeregelt ∧
    vorschussZulaessig225f ⟨2026, 12, 25⟩ true = some .besteht ∧ vorschussZulaessig225f ⟨2026, 12, 25⟩ false = some .ausgeschlossen ∧
    weiterfuehren225f ⟨2026, 12, 25⟩ true .ja = some .besteht ∧ weiterfuehren225f ⟨2026, 12, 25⟩ true .nein = some .ausgeschlossen ∧
    weiterfuehren225f ⟨2026, 12, 25⟩ false .ja = some .nichtGeregelt ∧ weiterfuehren225f ⟨2026, 12, 25⟩ true .offen = some .offen := by decide

/-- **§ 225g Abs 1:** Zustellung am 10. März 2025, Gutachten vom 1. Juli bis 1. Oktober 2025 (92 Tage): Das Jahr endet am 10. Juni 2026; verlangen darf man ab dem 11. Juni. Ohne Gutachten ab dem 11. März 2026. Solange ein Gutachten aussteht, nicht. -/
theorem innehalten_225g :
    fortsetzungVerlangbar225g .neu ⟨2025, 3, 10⟩ [⟨⟨2025, 7, 1⟩, some ⟨2025, 10, 1⟩⟩] ⟨2026, 6, 10⟩ = some .nein ∧
    fortsetzungVerlangbar225g .neu ⟨2025, 3, 10⟩ [⟨⟨2025, 7, 1⟩, some ⟨2025, 10, 1⟩⟩] ⟨2026, 6, 11⟩ = some .ja ∧
    fortsetzungVerlangbar225g .neu ⟨2025, 3, 10⟩ [] ⟨2026, 3, 10⟩ = some .nein ∧
    fortsetzungVerlangbar225g .neu ⟨2025, 3, 10⟩ [] ⟨2026, 3, 11⟩ = some .ja ∧
    fortsetzungVerlangbar225g .neu ⟨2025, 3, 10⟩ [⟨⟨2025, 7, 1⟩, none⟩] ⟨2028, 1, 1⟩ = some .nein ∧
    fortsetzungVerlangbar225g .neu ⟨2025, 3, 10⟩ [⟨⟨2027, 1, 1⟩, some ⟨2027, 3, 1⟩⟩] ⟨2026, 3, 11⟩ = some .ja ∧
    fortsetzungVerlangbar225g .alt ⟨2025, 3, 10⟩ [] ⟨2026, 3, 11⟩ = none ∧
    fortsetzungVerlangbar225g .offen ⟨2025, 3, 10⟩ [] ⟨2026, 3, 11⟩ = some .offen := by decide +kernel

/-- **§ 225g Abs 2 und 5:** Drei oder fünf Mitglieder; alle anwesend; mehr als die Hälfte aller Stimmen, keine Enthaltung. -/
theorem gremium_225g :
    mitglieder225g false = 3 ∧ mitglieder225g true = 5 ∧
    beschlussfaehig225g ⟨2026, 12, 25⟩ false ⟨true, 2, false, false⟩ = some true ∧
    beschlussfaehig225g ⟨2026, 12, 25⟩ false ⟨true, 1, false, false⟩ = some false ∧
    beschlussfaehig225g ⟨2026, 12, 25⟩ false ⟨false, 2, false, false⟩ = some false ∧
    beschlussfaehig225g ⟨2026, 12, 25⟩ true ⟨true, 2, true, false⟩ = some false ∧
    beschlussfaehig225g ⟨2026, 12, 25⟩ true ⟨true, 2, true, true⟩ = some true ∧
    beschlossen225g ⟨2026, 12, 25⟩ false 2 0 = some .besteht ∧
    beschlossen225g ⟨2026, 12, 25⟩ false 1 0 = some .ausgeschlossen ∧
    beschlossen225g ⟨2026, 12, 25⟩ true 2 0 = some .ausgeschlossen ∧
    beschlossen225g ⟨2026, 12, 25⟩ true 3 0 = some .besteht ∧
    beschlossen225g ⟨2026, 12, 25⟩ true 3 1 = none := by decide

/-- **§ 225g Abs 6 und 7:** Bericht drei Monate nach dem Anlass, neuer Auftrag bei erhöhten Aussichten oder Einverständnis, Auskunft von allen beteiligten Gesellschaften. -/
theorem bericht_225g :
    berichtFaelligBis225g (argKalender .offen) .neu .einigungUnmoeglich ⟨2026, 3, 10⟩ = some (.am (tagNr 2026 6 10)) ∧
    berichtFaelligBis225g (argKalender .offen) .neu .fortsetzungVerlangt ⟨2026, 3, 6⟩ = some (.offen (tagNr 2026 6 6) (tagNr 2026 6 8)) ∧
    berichtFaelligBis225g (argKalender .offen) .neu .keiner ⟨2026, 3, 10⟩ = none ∧
    berichtFaelligBis225g (argKalender .offen) .alt .einigungUnmoeglich ⟨2026, 3, 10⟩ = none ∧
    neuerlicheBeauftragung225g .neu .nein true = some .besteht ∧ neuerlicheBeauftragung225g .neu .ja false = some .besteht ∧
    neuerlicheBeauftragung225g .neu .nein false = some .nichtGeregelt ∧ neuerlicheBeauftragung225g .neu .offen false = some .offen ∧
    neuerlicheBeauftragung225g .alt .ja true = none ∧
    auskunftspflicht225g ⟨2026, 12, 25⟩ .gremium true = some .besteht ∧
    auskunftspflicht225g ⟨2026, 12, 25⟩ .sachverstaendiger true = some .besteht ∧
    auskunftspflicht225g ⟨2026, 12, 25⟩ .andere true = some .nichtGeregelt ∧
    auskunftspflicht225g ⟨2026, 12, 25⟩ .gremium false = some .nichtGeregelt := by decide +kernel

/-- **§ 225h:** Alle drei Formerfordernisse; bei Formmangel im neuen Recht `offen`, im alten nicht geregelt; das Ende des Schlichtungsverfahrens steht erst seit 2019 im Text. -/
theorem vergleich_225h :
    vergleichFormgerecht225h true true true = true ∧ vergleichFormgerecht225h false true true = false ∧
    vergleichFormgerecht225h true false true = false ∧ vergleichFormgerecht225h true true false = false ∧
    genehmigungZuErteilen225h .neu true = .besteht ∧ genehmigungZuErteilen225h .alt true = .besteht ∧
    genehmigungZuErteilen225h .neu false = .offen ∧ genehmigungZuErteilen225h .alt false = .nichtGeregelt ∧
    genehmigungZuErteilen225h .offen false = .offen ∧
    vergleichWirkung225h ⟨2026, 12, 25⟩ .neu true true = some (.besteht, .besteht) ∧
    vergleichWirkung225h ⟨2026, 12, 25⟩ .neu true false = some (.besteht, .nichtGeregelt) ∧
    vergleichWirkung225h ⟨2018, 1, 1⟩ .alt true true = some (.nichtGeregelt, .besteht) ∧
    vergleichWirkung225h ⟨2026, 12, 25⟩ .offen true true = some (.offen, .besteht) ∧
    vergleichWirkung225h ⟨2026, 12, 25⟩ .neu false true = some (.nichtGeregelt, .nichtGeregelt) := by decide

/-- **§ 225m Abs 1 bis 3:** Alter 75, Zehnjahresgrenze beim Verzicht, Besetzung, Funktionsperiode. -/
theorem mitglieder_225m :
    bestellbar225m ⟨2026, 12, 25⟩ ⟨1950, 5, 10⟩ ⟨2025, 5, 9⟩ .ja = some .ja ∧
    bestellbar225m ⟨2026, 12, 25⟩ ⟨1950, 5, 10⟩ ⟨2025, 5, 10⟩ .ja = some .nein ∧
    bestellbar225m ⟨2026, 12, 25⟩ ⟨1960, 5, 10⟩ ⟨2026, 1, 1⟩ .offen = some .offen ∧
    beisitzerGeeignet225m ⟨2026, 6, 1⟩ false (some ⟨2016, 6, 1⟩) = some true ∧
    beisitzerGeeignet225m ⟨2026, 6, 2⟩ false (some ⟨2016, 6, 1⟩) = some false ∧
    beisitzerGeeignet225m ⟨2026, 6, 1⟩ true none = some true ∧
    beisitzerGeeignet225m ⟨2026, 6, 1⟩ false none = some false ∧
    besetzungVollstaendig225m ⟨1, 1, 2, .ja, 0, 0, 0, 0⟩ false = .ja ∧ besetzungVollstaendig225m ⟨0, 1, 2, .ja, 0, 0, 0, 0⟩ false = .nein ∧
    besetzungVollstaendig225m ⟨1, 0, 2, .ja, 0, 0, 0, 0⟩ false = .nein ∧ besetzungVollstaendig225m ⟨1, 1, 1, .ja, 0, 0, 0, 0⟩ false = .nein ∧
    besetzungVollstaendig225m ⟨1, 1, 2, .offen, 0, 0, 0, 0⟩ false = .offen ∧ besetzungVollstaendig225m ⟨1, 1, 2, .nein, 0, 0, 0, 0⟩ false = .nein ∧
    besetzungVollstaendig225m ⟨1, 1, 2, .ja, 1, 1, 1, 1⟩ true = .ja ∧ besetzungVollstaendig225m ⟨1, 1, 2, .ja, 0, 1, 1, 1⟩ true = .nein ∧
    besetzungVollstaendig225m ⟨1, 1, 2, .ja, 1, 0, 1, 1⟩ true = .nein ∧ besetzungVollstaendig225m ⟨1, 1, 2, .ja, 1, 1, 0, 1⟩ true = .nein ∧
    besetzungVollstaendig225m ⟨1, 1, 2, .ja, 1, 1, 1, 0⟩ true = .nein ∧
    funktionsende225m ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ = some ⟨2028, 12, 31⟩ ∧
    funktionsende225m ⟨2024, 1, 1⟩ ⟨2028, 6, 1⟩ = some ⟨2028, 12, 31⟩ ∧
    funktionsende225m ⟨2024, 1, 1⟩ ⟨2029, 1, 1⟩ = none ∧
    funktionsende225m ⟨2024, 1, 1⟩ ⟨2023, 12, 31⟩ = none := by decide

/-- **§ 225m Abs 6:** 61 Minuten sind drei halbe Stunden: Vorsitz 600 Euro, übriges Mitglied 300; vor Dezember 2022 die alten Sätze; Bericht 2500 oder 4000 Euro, gemessen am Tag der Erstattung (§ 262 Abs 21): Antrag bis 31. Juli 2010 und Gutachten danach ergibt den Betrag, aber keine neuen Sitzungssätze; umgekehrt Sitzungssätze, aber kein Betrag. -/
theorem verguetung_225m :
    sitzungsverguetung225m ⟨2026, 3, 1⟩ ⟨2025, 1, 1⟩ .vorsitzOderBerichterstatter 61 = some 60000 ∧
    sitzungsverguetung225m ⟨2026, 3, 1⟩ ⟨2025, 1, 1⟩ .uebriges 60 = some 20000 ∧
    sitzungsverguetung225m ⟨2022, 11, 30⟩ ⟨2020, 1, 1⟩ .vorsitzOderBerichterstatter 30 = some 16000 ∧
    sitzungsverguetung225m ⟨2022, 12, 1⟩ ⟨2020, 1, 1⟩ .vorsitzOderBerichterstatter 30 = some 20000 ∧
    sitzungsverguetung225m ⟨2022, 11, 30⟩ ⟨2010, 7, 31⟩ .uebriges 30 = none ∧
    berichtsverguetung225m ⟨2026, 1, 1⟩ false [100000, 150000] = some (250000, .besteht) ∧
    berichtsverguetung225m ⟨2026, 1, 1⟩ false [250001] = some (250000, .ausgeschlossen) ∧
    berichtsverguetung225m ⟨2026, 1, 1⟩ true [100000] = some (400000, .nichtGeregelt) ∧
    berichtsverguetung225m ⟨2010, 7, 31⟩ true [] = none ∧
    sitzungsverguetung225m ⟨2010, 9, 1⟩ ⟨2010, 7, 30⟩ .uebriges 30 = none ∧
    berichtsverguetung225m ⟨2010, 9, 1⟩ false [] = some (250000, .nichtGeregelt) ∧
    sitzungsverguetung225m ⟨2010, 9, 1⟩ ⟨2010, 8, 1⟩ .uebriges 30 = some 8000 ∧
    berichtsverguetung225m ⟨2010, 7, 31⟩ false [] = none := by decide +kernel

/-- **Geltung der Fassungen:** § 225f ab 1. Juni 2008, die unveränderten Teile der §§ 225g bis 225m ab 1. August 2009, der Beisitzer-Satz ab 1. August 2019. -/
theorem geltung_225g :
    (vertreterBestellen225f ⟨2008, 6, 1⟩ []).isSome = true ∧ (vertreterBestellen225f ⟨2008, 5, 31⟩ []).isNone = true ∧
    (haftungVertreter225f ⟨2008, 5, 31⟩ .entscheidung .grob).isNone = true ∧ (haftungVertreter225f ⟨2008, 6, 1⟩ .entscheidung .grob).isSome = true ∧
    (bestellbar225f ⟨2008, 5, 31⟩ .notar false .nein).isNone = true ∧ (bestellbar225f ⟨2008, 6, 1⟩ .notar false .nein).isSome = true ∧
    (vorschussZulaessig225f ⟨2008, 5, 31⟩ true).isNone = true ∧ (vorschussZulaessig225f ⟨2008, 6, 1⟩ true).isSome = true ∧
    (weiterfuehren225f ⟨2008, 5, 31⟩ true .ja).isNone = true ∧ (weiterfuehren225f ⟨2008, 6, 1⟩ true .ja).isSome = true ∧
    (beschlussfaehig225g ⟨2009, 7, 31⟩ false ⟨true, 2, false, false⟩).isNone = true ∧
    (beschlussfaehig225g ⟨2009, 8, 1⟩ false ⟨true, 2, false, false⟩).isSome = true ∧
    (beschlossen225g ⟨2009, 7, 31⟩ false 2 0).isNone = true ∧ (beschlossen225g ⟨2009, 8, 1⟩ false 2 0).isSome = true ∧
    (auskunftspflicht225g ⟨2009, 7, 31⟩ .gremium true).isNone = true ∧ (auskunftspflicht225g ⟨2009, 8, 1⟩ .gremium true).isSome = true ∧
    (vergleichWirkung225h ⟨2009, 7, 31⟩ .alt true true).isNone = true ∧ (vergleichWirkung225h ⟨2009, 8, 1⟩ .alt true true).isSome = true ∧
    (bestellbar225m ⟨2009, 7, 31⟩ ⟨1960, 1, 1⟩ ⟨2009, 8, 1⟩ .ja).isNone = true ∧
    (bestellbar225m ⟨2009, 8, 1⟩ ⟨1960, 1, 1⟩ ⟨2009, 8, 1⟩ .ja).isSome = true ∧
    (beisitzerGeeignet225m ⟨2019, 7, 31⟩ true none).isNone = true ∧ (beisitzerGeeignet225m ⟨2019, 8, 1⟩ true none).isSome = true := by decide

/-- **Ränder:** Ein am letzten Tag des Jahres bestellter Sachverständiger verlängert es noch. Ohne neue Regelung bleibt ein neuer Auftrag `offen`. Mehr Beisitzer als gefordert schaden nicht. Die alten Sätze gelten ab dem 1. August 2010, die Berichtsvergütung für Gutachten ab diesem Tag. -/
theorem raender_225g :
    fortsetzungVerlangbar225g .neu ⟨2025, 3, 10⟩ [⟨⟨2026, 3, 10⟩, some ⟨2026, 3, 20⟩⟩] ⟨2026, 3, 11⟩ = some .nein ∧
    neuerlicheBeauftragung225g .offen .ja true = some .offen ∧
    besetzungVollstaendig225m ⟨1, 1, 3, .ja, 2, 1, 1, 1⟩ true = .ja ∧
    sitzungsverguetung225m ⟨2010, 8, 1⟩ ⟨2010, 8, 1⟩ .uebriges 30 = some 8000 ∧
    sitzungsverguetung225m ⟨2010, 7, 31⟩ ⟨2010, 8, 1⟩ .uebriges 30 = none ∧
    (berichtsverguetung225m ⟨2010, 8, 1⟩ false []).isSome = true := by decide +kernel

end AustrianLawLean.AktG.Gremium225g
