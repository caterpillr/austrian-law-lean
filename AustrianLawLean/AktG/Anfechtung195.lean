import AustrianLawLean.GmbHG.Beschlussanfechtung41
import AustrianLawLean.AktG.Grundzuege

/-!
# Anfechtung von Hauptversammlungsbeschlüssen (§§ 195, 196, 197, 198 AktG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 195 (`NOR40109316`), § 196 (`NOR40109317`), § 197 (`NOR40109318`), § 198 (`NOR40109319`).

Zitate:
* **§ 195 AktG:**
  * § 195 Abs 1: „Ein Beschluß der Hauptversammlung kann wegen Verletzung des Gesetzes oder der Satzung durch Klage angefochten werden (Anfechtungsklage).“
  * § 195 Abs 1a: „Bei einer Verletzung der Bestimmungen des § 87 Abs. 1 zweiter Satz, Abs. 3, 4 und 6 können alle in derselben Hauptversammlung gefassten Beschlüsse über die Wahl von Aufsichtsratsmitgliedern angefochten werden.“
  * § 195 Abs 2 Satz 1: „Die Anfechtung kann auch darauf gestützt werden, daß ein Aktionär mit der Stimmrechtsausübung vorsätzlich für sich oder einen Dritten gesellschaftsfremde Sondervorteile zum Schaden der Gesellschaft oder ihrer Aktionäre zu erlangen suchte und der Beschluß geeignet ist, diesem Zweck zu dienen.“
  * § 195 Abs 2 Satz 2: „§ 100 Abs. 3 gilt sinngemäß.“
* **§ 100 AktG** (Dokumentnummer `NOR12027345`, hierher verwiesen):
  * § 100 Abs 3: „Die Ersatzpflicht tritt nicht ein, wenn der Einfluß benutzt wird, um einen Vorteil zu erlangen, der schutzwürdigen Interessen dient.“
  * § 195 Abs 3: „Stellt die Hauptversammlung den Jahresabschluß fest, so kann eine Anfechtung auf eine Verletzung der Vorschriften über die Gliederung des Jahresabschlusses nicht gestützt werden, wenn Klarheit und Übersichtlichkeit des Jahresabschlusses nur unwesentlich beeinträchtigt sind.“
  * § 195 Abs 4 Satz 1: „Wegen unrichtiger, unvollständiger oder verweigerter Erteilung von Informationen kann nur angefochten werden, wenn ein objektiv urteilender Aktionär die Erteilung der Information als wesentliche Voraussetzung für die sachgerechte Wahrnehmung seiner Teilnahme- und Mitgliedschaftsrechte angesehen hätte.“
  * § 195 Abs 4 Satz 2: „Auf unrichtige, unvollständige oder unzureichende Informationen in der Hauptversammlung über die Ermittlung, Höhe oder Angemessenheit des Umtauschverhältnisses (einschließlich barer Zuzahlungen), der Barabfindung oder einer sonstigen Kompensation kann eine Anfechtungsklage nicht gestützt werden, wenn für deren Überprüfung ein besonderes gerichtliches Verfahren vorgesehen ist.“
* **§ 196 AktG:**
  * § 196 Abs 1 Satz 1: „Zur Anfechtung ist befugt:“
  * § 196 Abs 1 Z 1: „jeder an der Hauptversammlung teilnehmende Aktionär, der gegen den Beschluss Widerspruch zur Niederschrift erklärt hat;“
  * § 196 Abs 1 Z 1a: „jeder Aktionär, dem die Möglichkeit zur Erklärung eines Widerspruchs rechtswidrig vorenthalten wurde;“
  * § 196 Abs 1 Z 2 Satz 1: „jeder andere gemäß § 111 Abs. 1 oder § 112 Abs. 1 teilnahmeberechtigte Aktionär, wenn“
  * § 196 Abs 1 Z 2 lit a: „er zur Teilnahme an der Hauptversammlung zu Unrecht nicht zugelassen wurde,“
  * § 196 Abs 1 Z 2 lit b: „die Versammlung nicht gehörig einberufen wurde oder“
  * § 196 Abs 1 Z 2 lit c: „der Gegenstand der Beschlussfassung nicht gehörig angekündigt wurde;“
  * § 196 Abs 1 Z 3: „im Fall des § 195 Abs. 2 jeder Aktionär;“
  * § 196 Abs 1 Z 4: „der Vorstand;“
  * § 196 Abs 1 Z 5: „jedes Mitglied des Vorstands und des Aufsichtsrats, wenn sich die Mitglieder des Vorstands und des Aufsichtsrats durch die Ausführung des Beschlusses strafbar oder ersatzpflichtig machen würden.“
  * § 196 Abs 2: „Aktionäre sind zu einer Anfechtung, die darauf gestützt wird, daß durch den Beschluß Abschreibungen, Wertberichtigungen, Rücklagen oder Rückstellungen über das nach Gesetz oder Satzung statthafte Maß hinaus vorgenommen seien, nur befugt, wenn ihre Anteile zusammen fünf vom Hundert des Grundkapitals erreichen.“
* **§ 197 AktG:**
  * § 197 Abs 1: „Zur Entscheidung über die Anfechtungsklage ist der für den Sitz der Gesellschaft zuständige, zur Ausübung der Gerichtsbarkeit in Handelssachen berufene Gerichtshof erster Instanz ausschließlich zuständig.“
  * § 197 Abs 2 Satz 1: „Die Klage kann nur innerhalb eines Monats nach der Beschlußfassung erhoben werden.“
  * § 197 Abs 2 Satz 2: „Sie ist gegen die Gesellschaft zu richten.“
  * § 197 Abs 2 Satz 3: „Die Gesellschaft wird durch Vorstand und Aufsichtsrat und, wenn der Vorstand klagt, durch den Aufsichtsrat vertreten.“
  * § 197 Abs 3 Satz 1: „Die Klagebeantwortung soll nicht vor Ablauf der Monatsfrist des Abs. 2 aufgetragen werden.“
  * § 197 Abs 3 Satz 2: „Mehrere Anfechtungsprozesse sind zur gemeinsamen Verhandlung und Entscheidung zu verbinden.“
  * § 197 Abs 4 Satz 1: „Macht die Gesellschaft glaubhaft, daß ihr auf Grund des § 198 Abs. 2 oder anderer Vorschriften gegen den klagenden Aktionär ein Ersatzanspruch zusteht oder erwachsen kann, so hat das Prozeßgericht auf ihren Antrag anzuordnen, daß der klagende Aktionär der Gesellschaft angemessene Sicherheit leiste.“
  * § 197 Abs 4 Satz 2: „Die Vorschriften der Zivilprozeßordnung über die Festsetzung einer Frist zur Sicherheitsleistung und über die Folgen der Versäumung der Frist sind sinngemäß anzuwenden.“
  * § 197 Abs 5: „Der Vorstand hat die Erhebung der Klage unverzüglich gemäß § 18 zu veröffentlichen.“
  * § 197 Abs 6 Satz 1: „Das Prozeßgericht hat auf Antrag einer Partei den Wert des Streitgegenstandes nach den gesamten im einzelnen Fall gegebenen Verhältnissen unter Berücksichtigung des Interesses der Gesellschaft an der Aufrechterhaltung des angefochtenen Beschlusses festzusetzen; das Prozeßgericht ist an den vom Kläger in der Klage angegebenen Wert hiebei nicht gebunden.“
  * § 197 Abs 6 Satz 2: „Der Antrag kann bis zum Schluß der Verhandlung (§ 193 Zivilprozeßordnung) gestellt werden; gegen den den Wert des Streitgegenstandes festgesetzten Beschluß ist in jedem Fall der Rekurs zulässig.“
* **§ 198 AktG:**
  * § 198 Abs 1 Satz 1: „Soweit der Beschluß durch Urteil für nichtig erklärt ist, wirkt das Urteil für und gegen alle Aktionäre sowie die Mitglieder des Vorstands und des Aufsichtsrats, auch wenn sie nicht Partei sind.“
  * § 198 Abs 1 Satz 2: „Der Vorstand hat das Urteil unverzüglich zum Firmenbuch einzureichen.“
  * § 198 Abs 1 Satz 3: „War der Beschluß in das Firmenbuch eingetragen, so ist auch das Urteil einzutragen; die Eintragung des Urteils ist in gleicher Weise wie die des Beschlusses zu veröffentlichen.“
  * § 198 Abs 1 Satz 4: „Hatte der Beschluß eine Satzungsänderung zum Inhalt, so ist mit dem Urteil der vollständige Wortlaut der Satzung, wie er sich unter Berücksichtigung des Urteils und aller bisherigen Satzungsänderungen ergibt, mit der Beurkundung eines Notars über diese Tatsache zum Firmenbuch einzureichen.“
  * § 198 Abs 2: „Für einen Schaden aus unbegründeter Anfechtung sind der Gesellschaft die Kläger, denen Vorsatz oder grobe Fahrlässigkeit zur Last fällt, als Gesamtschuldner verantwortlich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, nur Rechtssätze für die Paragrafen: ‚AktG §195‘ (20 Treffer), ‚§196‘ (13), ‚§197‘ (18), ‚§198‘ (5), dazu Suchworte ‚Anfechtungsklage Hauptversammlungsbeschluss Widerspruch zur Niederschrift‘ (Rechtssätze 0, Entscheidungstexte 5) und ‚Monatsfrist Anfechtung Hauptversammlungsbeschluss‘ (0 und 4). Zur Frist in den Entscheidungstexten ‚§ 197 Abs 2 AktG‘ mit ‚Gerichtsferien‘, ‚Werktag‘ oder ‚Postlauf‘ (0) und mit ‚materiellrechtlich‘ (1), ‚§ 41 Abs 4 GmbHG‘ mit ‚Gerichtsferien‘ (0). Nur die hier zitierten Rechtssätze und Entscheidungen sind gelesen, die übrigen Treffer nicht. VwGH und VfGH: nicht abgefragt.

* § 197 Abs 2, OGH **RS0049477** (`ECLI:AT:OGH0002:1989:RS0049477`, zuletzt 6Ob90/14z): »Die Monatsfrist des § 197 Abs 2 AktG ist eine Ausschlußfrist, keine Verjährungsfrist. Auf sie ist von Amts wegen in jeder Lage des Verfahrens Bedacht zu nehmen.« Eingerechnet: `klageRechtzeitig197`.
* § 197 Abs 2, OGH 5 Ob 2124/96f (`ECLI:AT:OGH0002:1997:0050OB02124.96F.0225.000`; zum Wohnungseigentum, die Aktiengesellschaft nur als Vergleich): Die Monatsfristen des § 197 Abs 2 AktG und des § 41 Abs 4 GmbHG sind materiellrechtliche Ausschlussfristen; maßgebend ist das Einlangen bei Gericht. Eingerechnet: Tag des Einlangens, keine Hemmung in der verhandlungsfreien Zeit.
* §§ 197 Abs 2 und 41 GmbHG, OGH **RS0120517** (`ECLI:AT:OGH0002:2006:RS0120517`, 7Ob300/05a): »In der Anfechtungsklage sind sämtliche Anfechtungsgründe samt dem wesentlichen Sachverhalt darzulegen. Das Nachschieben von Anfechtungsgründen nach Ablauf der Ausschlussfrist ist unzulässig.«
* § 197 Abs 2, OGH **RS0120516** (`ECLI:AT:OGH0002:2006:RS0120516`, 7Ob300/05a): »Auch die „positive Beschlussfeststellungsklage" muss innerhalb der Ausschlussfrist des § 197 Abs 2 AktG gegen die Gesellschaft erhoben werden.«
* § 196, OGH **RS0127100** (`ECLI:AT:OGH0002:2011:RS0127100`, 6Ob31/11v): »Ein Widerspruch ist während der gesamten Dauer der Hauptversammlung gegen jeden Beschluss zulässig.« Eingerechnet: `befugt196` fragt nur, ob widersprochen wurde.
* § 196, OGH **RS0131161** (`ECLI:AT:OGH0002:2016:RS0131161`, 6Ob169/16w): »Nach § 196 Abs 1 Z 1 AktG ist jeder einzelne Aktionär anfechtungsbefugt, ganz unabhängig davon, über wie viele Anteile er verfügt.«
* § 196, OGH **RS0118362** (`ECLI:AT:OGH0002:2003:RS0118362`, 4Ob241/03z): Eine Einschränkung des Widerspruchserfordernisses kommt nur für unerkennbare Mängel in Betracht; nicht gerechnet.
* § 196, OGH **RS0119153** (`ECLI:AT:OGH0002:2004:RS0119153`, 4Ob85/04k): »Die Anfechtungsbefugnis ist ein materiell-rechtliches Erfordernis für den Erfolg der Anfechtungsklage«.
* § 195, OGH **RS0059771** (`ECLI:AT:OGH0002:1974:RS0059771`, zuletzt 6Ob13/25t): »Auch der nicht sanierte Formverstoß ist kein Anfechtungsgrund, wenn es am Kausalzusammenhang zwischen diesem und einem Rechtsnachteil fehlt« und **RS0049471** (`ECLI:AT:OGH0002:1989:RS0049471`): »War eine Gesetzesverletzung oder Satzungsverletzung offensichtlich oder nachweisbar ohne Einfluss auf den Hauptversammlungsbeschluss, so muss der geklagten Gesellschaft der Beweis der Einflusslosigkeit des Verstoßes gestattet werden.« Eingerechnet: `anfechtungsgrund195` beim Verfahrensfehler.
* § 195 Abs 4, OGH **RS0121481** (`ECLI:AT:OGH0002:2006:RS0121481`): Beim beeinträchtigten Rede- und Auskunftsrecht steht der Gesellschaft der Beweis nicht offen, der Beschluss wäre auch sonst zustande gekommen. Eingerechnet: kein Kausalitätseinwand beim Informationsmangel.
* §§ 195 bis 199, OGH **RS0080297** (`ECLI:AT:OGH0002:1995:RS0080297`): »Die Anfechtungsgründe rechtfertigen die Nichtigerklärung und damit die Beseitigung der bisherigen Geltung von Aktionärsbeschlüssen ex tunc«. Ein anfechtbarer Beschluss wirkt bis zum Urteil (RS0114611, siehe `AktG/Nichtigkeit199`).

## Spannungen

**Wortlautfragen (§§ 195 bis 197):**

* **Freies Ende der Monatsfrist:** § 197 Abs 2 sagt nicht, wie zu rechnen ist. Wie beim GmbH-Recht gilt zwischen § 903 Satz 3 ABGB (Samstag ist Werktag) und Art 5 EuFrÜb (Samstag ist frei) `offen` (`klageRechtzeitig197`).
* **Relevanz oder Kausalität:** Für Verfahrensfehler nennt die Rechtsprechung den Einflussbeweis, für Informationsmängel nicht; § 195 Abs 4 spricht selbst nur vom objektiv urteilenden Aktionär.
* **‚Jeder andere‘ (§ 196 Abs 1 Z 2):** Wer teilgenommen, aber nicht widersprochen hat, hat nach Z 2 keine Befugnis; die Fälle der Z 2 sind für die nicht teilnehmenden Aktionäre gedacht. Ob eine zu Unrecht nicht zugelassene Person mit teilweiser Teilnahme darunter fällt, sagt der Text nicht.

## Befunde

Die Anfechtungsklage beseitigt einen Beschluss der Hauptversammlung, der gegen Gesetz oder Satzung verstößt. Ein solcher Beschluss gilt, bis ein Gericht ihn für nichtig erklärt.

* **Ein Monat ab Beschluss (`anfechtung_monatsfrist197`):** Die Klage muss binnen eines Monats nach der Beschlussfassung bei Gericht einlangen. Es zählt das Einlangen, nicht die Aufgabe zur Post, und die verhandlungsfreie Zeit verlängert die Frist nicht. Fällt das Ende auf einen freien Tag, ist offen, ob der nächste Werktag genügt. Die Frist ist von Amts wegen zu beachten.
* **Wer darf (`nichtteilnehmer_nur_drei_faelle196`):** Wer teilgenommen hat, braucht einen Widerspruch zur Niederschrift. Wer nicht teilgenommen hat, darf nur in bestimmten Fällen, etwa wenn er zu Unrecht nicht zugelassen wurde oder die Einberufung oder Ankündigung fehlerhaft war. Wird ein Sondervorteil gerügt, darf jeder Aktionär.
* **Fünf Prozent (`ueberreservierung_quorum196`):** Rügt ein Aktionär zu hohe Abschreibungen oder Rücklagen, müssen die Kläger zusammen fünf Prozent des Grundkapitals halten.
* **Informationsmängel (`information_nur_wesentlich195`):** Fehlende Auskünfte zählen nur, wenn ein objektiv urteilender Aktionär sie für wesentlich gehalten hätte.
* **Urteil für alle (`urteil_wirkt_gegen_alle198`):** Soweit ein Urteil den Beschluss für nichtig erklärt, wirkt es für und gegen alle Aktionäre und die Organmitglieder, auch wenn sie nicht am Prozess teilgenommen haben.
* **Unbegründete Klage kann teuer werden:** Wer vorsätzlich oder grob fahrlässig unbegründet anficht, haftet für den Schaden der Gesellschaft, mehrere Kläger gemeinsam.

* **Sondervorteil (`sondervorteil_schutzwuerdig195`):** Dient der erlangte Vorteil schutzwürdigen Interessen, lässt sich die Anfechtung nicht auf ihn stützen.

**Annahmen:** (0) Die Änderungen des Aktienrechts-Änderungsgesetzes 2009 an § 195 Abs 1a und 4 und § 196 Abs 1 und 2 gelten nicht für Hauptversammlungen, die vor dem 1. August 2009 einberufen wurden (§ 262 Abs 16); den Tag der Einberufung kennt das Modul nicht, es stellt auf den Beschlusstag ab. (1) Der Beschlusstag ist der Tag der Hauptversammlung. (2) Die Frist wird wie in `GmbHG/Beschlussanfechtung41` gerechnet. (3) Maßgebend ist das Einlangen bei Gericht (5 Ob 2124/96f, zu einem anderen Gesetz). (4) Gelesen ist nur die Fassung ab 1. August 2009.

## Nicht modelliert

* @nicht-modelliert p197/abs1: Ausschließliche Zuständigkeit des Gerichtshofs erster Instanz in Handelssachen am Sitz; Gerichtsorganisation.
* @nicht-modelliert p197/abs3/satz1: Gerichtliche Anordnung zum Zeitpunkt der Klagebeantwortung.
* @nicht-modelliert p197/abs3/satz2: Verbindung mehrerer Anfechtungsprozesse durch das Gericht.
* @nicht-modelliert p197/abs4/satz2: Verweisung auf die ZPO für die Frist zur Sicherheitsleistung.
* @nicht-modelliert p197/abs5: Veröffentlichungspflicht des Vorstands bei Klageerhebung, keine Rechenregel.
* @nicht-modelliert p197/abs6/satz1: Festsetzung des Streitwerts durch das Gericht nach seinem Ermessen.
* @nicht-modelliert p198/abs1/satz2: Pflicht des Vorstands, das Urteil beim Firmenbuch einzureichen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 195–198 AktG, OGH RS0049477, RS0120517, RS0127100, RS0059771 | `anfechtung_monatsfrist197`, `nichtteilnehmer_nur_drei_faelle196`, `ueberreservierung_quorum196`, `information_nur_wesentlich195`, `urteil_wirkt_gegen_alle198`

namespace AustrianLawLean.AktG.Anfechtung195

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn)

/-- Erster Tag der gelesenen Fassungen der §§ 195 bis 198. -/
def ab195 : Datum := ⟨2009, 8, 1⟩

private def gelesen {α : Type} (tag : Datum) (x : α) : Option α := if Datum.lt tag ab195 then none else some x

/-! ## Anfechtungsgründe (§ 195) -/

/-- Die Art des gerügten Mangels. -/
inductive Mangel195 where
  /-- Der Inhalt des Beschlusses verstößt gegen Gesetz oder Satzung. -/
  | inhalt (verstoss : Wertung)
  /-- Ein Verfahrensfehler; `einflussAusgeschlossen`: offensichtlich oder nachweisbar ohne Einfluss. -/
  | verfahren (verstoss einflussAusgeschlossen : Wertung)
  /-- Unrichtige, unvollständige oder verweigerte Information; `wesentlich`: aus der Sicht eines objektiv urteilenden Aktionärs. -/
  | information (wesentlich : Wertung)
  /-- Sondervorteil nach Abs 2: gesucht und der Beschluss geeignet, dem Zweck zu dienen; `schutzwuerdigesInteresse`: Der Einfluss
      wird benutzt, um einen Vorteil zu erlangen, der schutzwürdigen Interessen dient (§ 100 Abs 3, sinngemäß). -/
  | sondervorteil (vorsaetzlichGesucht beschlussGeeignet schutzwuerdigesInteresse : Wertung)
  deriving DecidableEq

/-- **§ 195 Abs 1, Abs 2 und Abs 4 Satz 1:** Liegt ein Anfechtungsgrund vor? Beim Sondervorteil gilt § 100 Abs 3 sinngemäß: Dient
    der Vorteil schutzwürdigen Interessen, ist darauf die Anfechtung nicht zu stützen.
    @key 10002070/p195/abs1
    @key 10002070/p195/abs2/satz1
    @key 10002070/p195/abs2/satz2
    @key 10002070/p195/abs4/satz1 -/
def anfechtungsgrund195 (tag : Datum) (m : Mangel195) : Option Wertung :=
  gelesen tag
    (match m with
      | .inhalt v => v
      | .verfahren v e => v.und e.nicht
      | .information w => w
      | .sondervorteil s g i => (s.und g).und i.nicht)

/-- **§ 195 Abs 1a:** Verletzt die Wahl § 87 Abs 1 Satz 2 oder Abs 3, 4 oder 6, können alle in derselben Hauptversammlung gefassten
    Wahlen in den Aufsichtsrat angefochten werden.
    @key 10002070/p195/abs1a -/
def alleWahlenAnfechtbar195 (tag : Datum) (verletztParagraf87 : Bool) : Option Ausgang :=
  gelesen tag (if verletztParagraf87 then .besteht else .nichtGeregelt)

/-- **§ 195 Abs 3:** Stellt die Hauptversammlung den Jahresabschluss fest, ist eine Anfechtung wegen der Gliederung ausgeschlossen,
    wenn Klarheit und Übersichtlichkeit nur unwesentlich beeinträchtigt sind.
    @key 10002070/p195/abs3 -/
def gliederungsruegeAusgeschlossen195 (tag : Datum) (hauptversammlungStelltFest : Bool) (nurUnwesentlich : Wertung) : Option Ausgang :=
  gelesen tag (ausschlussWenn ((Wertung.ofBool hauptversammlungStelltFest).und nurUnwesentlich))

/-- **§ 195 Abs 4 Satz 2:** Auf Informationen über Umtauschverhältnis, Barabfindung oder Kompensation kann eine Anfechtung nicht
    gestützt werden, wenn für deren Überprüfung ein besonderes gerichtliches Verfahren vorgesehen ist.
    @key 10002070/p195/abs4/satz2 -/
def bewertungsruegeAusgeschlossen195 (tag : Datum) (besonderesVerfahrenVorgesehen : Bool) : Option Ausgang :=
  gelesen tag (if besonderesVerfahrenVorgesehen then .ausgeschlossen else .nichtGeregelt)

/-! ## Anfechtungsbefugnis (§ 196) -/

/-- Wer klagt. -/
inductive Klaeger196 where
  /-- Ein Aktionär. `teilnahmeberechtigt` nach § 111 Abs 1 oder § 112 Abs 1. -/
  | aktionaer (teilgenommen widerspruchZurNiederschrift widerspruchVorenthalten teilnahmeberechtigt nichtZugelassen
      nichtGehoerigEinberufen nichtGehoerigAngekuendigt : Bool)
  | vorstand
  /-- Ein einzelnes Mitglied des Vorstands oder Aufsichtsrats. -/
  | organmitglied (mitgliederStrafbarOderErsatzpflichtig : Wertung)
  /-- Jemand anderer, auch der Aufsichtsrat als Organ. -/
  | anderer

/-- **§ 196 Abs 1:** Ist `k` befugt? `sondervorteilsruege`: die Klage stützt sich auf § 195 Abs 2.
    @key 10002070/p196/abs1/satz1
    @key 10002070/p196/abs1/z1
    @key 10002070/p196/abs1/z1a
    @key 10002070/p196/abs1/z2
    @key 10002070/p196/abs1/z3
    @key 10002070/p196/abs1/z4
    @key 10002070/p196/abs1/z5 -/
def befugt196 (tag : Datum) (k : Klaeger196) (sondervorteilsruege : Bool) : Option Wertung :=
  gelesen tag
    (match k with
      | .aktionaer teil wider vorenthalten berechtigt nichtZu nichtEin nichtAng =>
        Wertung.ofBool ((teil && wider) || vorenthalten || (!teil && berechtigt && (nichtZu || nichtEin || nichtAng))
          || sondervorteilsruege)
      | .vorstand => .ja
      | .organmitglied s => s
      | .anderer => .nein)

/-- **§ 196 Abs 2:** Rügt ein Aktionär zu hohe Abschreibungen, Wertberichtigungen, Rücklagen oder Rückstellungen, müssen die Anteile
    der Kläger zusammen fünf Prozent des Grundkapitals erreichen (Nennbeträge oder anteilige Beträge in Cent). Ein Grundkapital von
    null gibt es nicht: `none`.
    @key 10002070/p196/abs2 -/
def quorum196 (tag : Datum) (ueberreservierungsruege : Bool) (anteileDerKlaeger grundkapital : Nat) : Option Bool :=
  if grundkapital = 0 then none
  else gelesen tag (!ueberreservierungsruege || Grundzuege.fuenfVomHundert anteileDerKlaeger grundkapital)

/-! ## Klage (§ 197) -/

/-- **§ 197 Abs 2 Satz 1:** Ist die Klage, die am Tag `einlangen` bei Gericht einlangt, rechtzeitig? Frist wie beim GmbH-Recht
    (`Beschlussanfechtung41`), ein Monat ab dem Beschlusstag, offen bei freiem Ende. Ein Einlangen vor dem Beschluss: `none`.
    @key 10002070/p197/abs2/satz1 -/
def klageRechtzeitig197 (k : Fristkalender) (beschluss einlangen : Datum) : Option Wertung :=
  if Datum.lt beschluss ab195 then none
  else GmbHG.Beschlussanfechtung41.klageRechtzeitig41 k (some beschluss) einlangen

/-- Wer die beklagte Gesellschaft vertritt. -/
inductive Vertretung197 where
  | vorstandUndAufsichtsrat
  | aufsichtsrat
  deriving DecidableEq

/-- **§ 197 Abs 2 Satz 2 und 3:** Die Klage ist gegen die Gesellschaft zu richten; sie wird durch Vorstand und Aufsichtsrat
    vertreten, klagt der Vorstand, durch den Aufsichtsrat.
    @key 10002070/p197/abs2/satz2
    @key 10002070/p197/abs2/satz3 -/
def klageGegenGesellschaft197 (tag : Datum) (gegenDieGesellschaft vorstandKlagt : Bool) : Option (Ausgang × Vertretung197) :=
  gelesen tag
    (if gegenDieGesellschaft then .nichtGeregelt else .ausgeschlossen,
     if vorstandKlagt then .aufsichtsrat else .vorstandUndAufsichtsrat)

/-- **§ 197 Abs 4 Satz 1:** Macht die Gesellschaft einen Ersatzanspruch gegen den klagenden Aktionär glaubhaft und beantragt sie es,
    ist Sicherheit anzuordnen.
    @key 10002070/p197/abs4/satz1 -/
def sicherheitAnzuordnen197 (tag : Datum) (ersatzanspruchGlaubhaft : Wertung) (antragDerGesellschaft : Bool) : Option Ausgang :=
  gelesen tag (folgeWenn (ersatzanspruchGlaubhaft.und (Wertung.ofBool antragDerGesellschaft)))

/-- Was zum Antrag auf Festsetzung des Streitwerts und zum Beschluss darüber gilt. -/
structure Streitwert197 where
  /-- Ist der Antrag noch zulässig? -/
  antrag : Ausgang
  /-- Steht der Rekurs gegen den Beschluss offen, der den Wert festsetzt? -/
  rekurs : Ausgang
  deriving DecidableEq

/-- **§ 197 Abs 6 Satz 2:** Der Antrag auf Festsetzung des Streitwerts kann bis zum Schluss der Verhandlung gestellt werden
    (`vorSchlussDerVerhandlung`), danach nicht mehr; gegen den Beschluss, der den Wert festsetzt (`beschlussErgangen`), ist der
    Rekurs in jedem Fall zulässig. Die Festsetzung selbst (Satz 1) ist Ermessen des Gerichts.
    @key 10002070/p197/abs6/satz2 -/
def streitwert197 (tag : Datum) (vorSchlussDerVerhandlung beschlussErgangen : Bool) : Option Streitwert197 :=
  gelesen tag
    { antrag := if vorSchlussDerVerhandlung then .besteht else .ausgeschlossen,
      rekurs := if beschlussErgangen then .besteht else .nichtGeregelt }

/-! ## Urteil (§ 198) -/

/-- Gegen wen das Urteil wirken soll. -/
inductive Person198 where
  | aktionaer
  | vorstandsmitglied
  | aufsichtsratsmitglied
  | dritter

/-- **§ 198 Abs 1 Satz 1:** Soweit der Beschluss durch Urteil für nichtig erklärt ist (`fuerNichtigErklaert`), wirkt das Urteil für
    und gegen alle Aktionäre und die Mitglieder des Vorstands und des Aufsichtsrats, auch wenn sie nicht Partei sind. Für andere sagt
    der Satz nichts, ebenso wenig für ein Urteil, das die Klage abweist.
    @key 10002070/p198/abs1/satz1 -/
def urteilWirkt198 (tag : Datum) (fuerNichtigErklaert : Bool) (p : Person198) : Option Ausgang :=
  gelesen tag
    (if !fuerNichtigErklaert then .nichtGeregelt else match p with
      | .aktionaer | .vorstandsmitglied | .aufsichtsratsmitglied => .besteht
      | .dritter => .nichtGeregelt)

/-- Was mit dem Urteil zu geschehen hat. -/
structure Urteilsfolgen198 where
  /-- Das Urteil ist einzutragen. -/
  eintragen : Bool
  /-- Die Eintragung des Urteils ist wie die des Beschlusses zu veröffentlichen. -/
  veroeffentlichen : Bool
  /-- Mit dem Urteil ist der vollständige Satzungswortlaut samt Beurkundung eines Notars einzureichen. -/
  satzungswortlautEinreichen : Bool
  deriving DecidableEq

/-- **§ 198 Abs 1 Satz 3 und 4:** War der Beschluss eingetragen, ist auch das Urteil einzutragen und die Eintragung wie die des
    Beschlusses zu veröffentlichen. Hatte der Beschluss eine Satzungsänderung zum Inhalt, ist mit dem Urteil der vollständige
    Wortlaut der Satzung mit der Beurkundung eines Notars zum Firmenbuch einzureichen.
    @key 10002070/p198/abs1/satz3
    @key 10002070/p198/abs1/satz4 -/
def urteilsfolgen198 (tag : Datum) (beschlussEingetragen satzungsaenderung : Bool) : Option Urteilsfolgen198 :=
  gelesen tag
    { eintragen := beschlussEingetragen, veroeffentlichen := beschlussEingetragen,
      satzungswortlautEinreichen := satzungsaenderung }

/-- **§ 198 Abs 2:** Haftet, wer unbegründet angefochten hat? Nur bei Vorsatz oder grober Fahrlässigkeit; mehrere haften als
    Gesamtschuldner (`gesamtschuldnerisch`).
    @key 10002070/p198/abs2 -/
def schadenersatz198 (tag : Datum) (anfechtungUnbegruendet : Bool) (vorsatzOderGrobeFahrlaessigkeit : Wertung) (klaeger : Nat) :
    Option (Wertung × Bool) :=
  gelesen tag
    (let w := (Wertung.ofBool anfechtungUnbegruendet).und vorsatzOderGrobeFahrlaessigkeit
     (w, decide (w ≠ .nein ∧ 1 < klaeger)))

/-! ## Befunde als Sätze -/

/-- Beschluss am Mittwoch, 4. März 2026: Die Frist endet rechnerisch am Samstag, 4. April. Bis dahin ist die Klage rechtzeitig, am
    Ostersonntag, Ostermontag und Dienstag offen, ab Mittwoch nicht mehr. -/
theorem anfechtung_monatsfrist197 :
    klageRechtzeitig197 kalender2026 ⟨2026, 3, 4⟩ ⟨2026, 4, 4⟩ = some .ja ∧
      klageRechtzeitig197 kalender2026 ⟨2026, 3, 4⟩ ⟨2026, 4, 5⟩ = some .offen ∧
      klageRechtzeitig197 kalender2026 ⟨2026, 3, 4⟩ ⟨2026, 4, 6⟩ = some .offen ∧
      klageRechtzeitig197 kalender2026 ⟨2026, 3, 4⟩ ⟨2026, 4, 7⟩ = some .offen ∧
      klageRechtzeitig197 kalender2026 ⟨2026, 3, 4⟩ ⟨2026, 4, 8⟩ = some .nein ∧
      klageRechtzeitig197 kalender2026 ⟨2026, 3, 4⟩ ⟨2026, 3, 3⟩ = none := by decide

/-- Wer nicht teilgenommen hat, ist nur in den Fällen der Z 2 befugt (oder bei Sondervorteilsrüge). -/
theorem nichtteilnehmer_nur_drei_faelle196 (w : Bool) :
    befugt196 ⟨2026, 1, 2⟩ (.aktionaer false w false true false false false) false = some .nein ∧
      befugt196 ⟨2026, 1, 2⟩ (.aktionaer false w false true true false false) false = some .ja ∧
      befugt196 ⟨2026, 1, 2⟩ (.aktionaer false w false true false false false) true = some .ja ∧
      befugt196 ⟨2026, 1, 2⟩ (.aktionaer false w false false true true true) false = some .nein := by
  cases w <;> decide

/-- Fünf Prozent genau genügen, ein Cent weniger nicht. -/
theorem ueberreservierung_quorum196 :
    quorum196 ⟨2026, 1, 2⟩ true 500000 10000000 = some true ∧ quorum196 ⟨2026, 1, 2⟩ true 499999 10000000 = some false ∧
      quorum196 ⟨2026, 1, 2⟩ false 1 10000000 = some true := by decide

/-- Eine unwesentliche Information ist kein Grund. -/
theorem information_nur_wesentlich195 :
    anfechtungsgrund195 ⟨2026, 1, 2⟩ (.information .nein) = some .nein ∧
      anfechtungsgrund195 ⟨2026, 1, 2⟩ (.information .ja) = some .ja := by decide

/-- Ein eingetragener Beschluss verlangt Eintragung und Veröffentlichung des Urteils, eine Satzungsänderung den vollständigen
    Wortlaut. -/
theorem urteil_eintragen198 :
    urteilsfolgen198 ⟨2026, 1, 2⟩ true false
        = some { eintragen := true, veroeffentlichen := true, satzungswortlautEinreichen := false } ∧
      urteilsfolgen198 ⟨2026, 1, 2⟩ false true
        = some { eintragen := false, veroeffentlichen := false, satzungswortlautEinreichen := true } := by decide

/-- Aktionäre und Organmitglieder sind gebunden, auch ohne Partei zu sein. -/
theorem urteil_wirkt_gegen_alle198 :
    urteilWirkt198 ⟨2026, 1, 2⟩ true .aktionaer = some .besteht ∧ urteilWirkt198 ⟨2026, 1, 2⟩ true .dritter = some .nichtGeregelt ∧
      urteilWirkt198 ⟨2026, 1, 2⟩ false .aktionaer = some .nichtGeregelt := by decide

/-- Beide Grenztage der gelesenen Fassung. -/
theorem fassung_grenztage195 :
    (anfechtungsgrund195 ⟨2009, 8, 1⟩ (.inhalt .ja)).isSome ∧ (anfechtungsgrund195 ⟨2009, 7, 31⟩ (.inhalt .ja)).isNone ∧
    (alleWahlenAnfechtbar195 ⟨2009, 8, 1⟩ true).isSome ∧ (alleWahlenAnfechtbar195 ⟨2009, 7, 31⟩ true).isNone ∧
    (gliederungsruegeAusgeschlossen195 ⟨2009, 8, 1⟩ true .ja).isSome ∧
    (gliederungsruegeAusgeschlossen195 ⟨2009, 7, 31⟩ true .ja).isNone ∧
    (bewertungsruegeAusgeschlossen195 ⟨2009, 8, 1⟩ true).isSome ∧ (bewertungsruegeAusgeschlossen195 ⟨2009, 7, 31⟩ true).isNone ∧
    (befugt196 ⟨2009, 8, 1⟩ .vorstand false).isSome ∧ (befugt196 ⟨2009, 7, 31⟩ .vorstand false).isNone ∧
    (quorum196 ⟨2009, 8, 1⟩ false 0 1).isSome ∧ (quorum196 ⟨2009, 7, 31⟩ false 0 1).isNone ∧
    (klageRechtzeitig197 kalender2026 ⟨2009, 8, 1⟩ ⟨2009, 8, 3⟩).isSome ∧
    (klageRechtzeitig197 kalender2026 ⟨2009, 7, 31⟩ ⟨2009, 8, 3⟩).isNone ∧
    (klageGegenGesellschaft197 ⟨2009, 8, 1⟩ true true).isSome ∧ (klageGegenGesellschaft197 ⟨2009, 7, 31⟩ true true).isNone ∧
    (sicherheitAnzuordnen197 ⟨2009, 8, 1⟩ .ja true).isSome ∧ (sicherheitAnzuordnen197 ⟨2009, 7, 31⟩ .ja true).isNone ∧
    (urteilWirkt198 ⟨2009, 8, 1⟩ true .dritter).isSome ∧ (urteilWirkt198 ⟨2009, 7, 31⟩ true .dritter).isNone ∧
    (streitwert197 ⟨2009, 8, 1⟩ true true).isSome ∧ (streitwert197 ⟨2009, 7, 31⟩ true true).isNone ∧
    (urteilsfolgen198 ⟨2009, 8, 1⟩ true true).isSome ∧ (urteilsfolgen198 ⟨2009, 7, 31⟩ true true).isNone ∧
    (schadenersatz198 ⟨2009, 8, 1⟩ true .ja 2).isSome ∧ (schadenersatz198 ⟨2009, 7, 31⟩ true .ja 2).isNone := by decide

/-- Die vier Arten von Mängeln. -/
theorem maengel195 :
    anfechtungsgrund195 ⟨2026, 1, 2⟩ (.inhalt .ja) = some .ja ∧ anfechtungsgrund195 ⟨2026, 1, 2⟩ (.inhalt .nein) = some .nein ∧
    anfechtungsgrund195 ⟨2026, 1, 2⟩ (.verfahren .ja .nein) = some .ja ∧
    anfechtungsgrund195 ⟨2026, 1, 2⟩ (.verfahren .ja .ja) = some .nein ∧
    anfechtungsgrund195 ⟨2026, 1, 2⟩ (.verfahren .nein .nein) = some .nein ∧
    anfechtungsgrund195 ⟨2026, 1, 2⟩ (.sondervorteil .ja .ja .nein) = some .ja ∧
    anfechtungsgrund195 ⟨2026, 1, 2⟩ (.sondervorteil .ja .nein .nein) = some .nein ∧
    anfechtungsgrund195 ⟨2026, 1, 2⟩ (.sondervorteil .nein .ja .nein) = some .nein ∧
    anfechtungsgrund195 ⟨2026, 1, 2⟩ (.sondervorteil .ja .ja .ja) = some .nein ∧
    anfechtungsgrund195 ⟨2026, 1, 2⟩ (.sondervorteil .ja .ja .offen) = some .offen ∧
    alleWahlenAnfechtbar195 ⟨2026, 1, 2⟩ true = some .besteht ∧ alleWahlenAnfechtbar195 ⟨2026, 1, 2⟩ false = some .nichtGeregelt ∧
    gliederungsruegeAusgeschlossen195 ⟨2026, 1, 2⟩ true .ja = some .ausgeschlossen ∧
    gliederungsruegeAusgeschlossen195 ⟨2026, 1, 2⟩ true .nein = some .nichtGeregelt ∧
    gliederungsruegeAusgeschlossen195 ⟨2026, 1, 2⟩ false .ja = some .nichtGeregelt ∧
    bewertungsruegeAusgeschlossen195 ⟨2026, 1, 2⟩ true = some .ausgeschlossen ∧
    bewertungsruegeAusgeschlossen195 ⟨2026, 1, 2⟩ false = some .nichtGeregelt := by decide

/-- Wer befugt ist: jede Ziffer für sich. -/
theorem befugnis196 :
    befugt196 ⟨2026, 1, 2⟩ (.aktionaer true true false false false false false) false = some .ja ∧
    befugt196 ⟨2026, 1, 2⟩ (.aktionaer true false false true true false false) false = some .nein ∧
    befugt196 ⟨2026, 1, 2⟩ (.aktionaer false true false true false false false) false = some .nein ∧
    befugt196 ⟨2026, 1, 2⟩ (.aktionaer false false true false false false false) false = some .ja ∧
    befugt196 ⟨2026, 1, 2⟩ (.aktionaer false false false true false true false) false = some .ja ∧
    befugt196 ⟨2026, 1, 2⟩ (.aktionaer false false false true false false true) false = some .ja ∧
    befugt196 ⟨2026, 1, 2⟩ .vorstand false = some .ja ∧ befugt196 ⟨2026, 1, 2⟩ (.organmitglied .offen) false = some .offen ∧
    befugt196 ⟨2026, 1, 2⟩ (.organmitglied .ja) false = some .ja ∧ befugt196 ⟨2026, 1, 2⟩ .anderer true = some .nein := by
  decide

/-- Vertretung, Sicherheit und Ersatzpflicht der Kläger. -/
theorem vertretung_sicherheit_ersatz197 :
    klageGegenGesellschaft197 ⟨2026, 1, 2⟩ true true = some (.nichtGeregelt, .aufsichtsrat) ∧
    klageGegenGesellschaft197 ⟨2026, 1, 2⟩ false false = some (.ausgeschlossen, .vorstandUndAufsichtsrat) ∧
    sicherheitAnzuordnen197 ⟨2026, 1, 2⟩ .ja true = some .besteht ∧
    sicherheitAnzuordnen197 ⟨2026, 1, 2⟩ .ja false = some .nichtGeregelt ∧
    sicherheitAnzuordnen197 ⟨2026, 1, 2⟩ .nein true = some .nichtGeregelt ∧
    schadenersatz198 ⟨2026, 1, 2⟩ true .ja 2 = some (.ja, true) ∧ schadenersatz198 ⟨2026, 1, 2⟩ true .ja 1 = some (.ja, false) ∧
    schadenersatz198 ⟨2026, 1, 2⟩ false .ja 2 = some (.nein, false) ∧
    schadenersatz198 ⟨2026, 1, 2⟩ true .offen 2 = some (.offen, true) := by decide

/-- Das Urteil wirkt auch für die Organmitglieder. -/
theorem urteil_wirkt_fuer_organmitglieder198 :
    urteilWirkt198 ⟨2026, 1, 2⟩ true .vorstandsmitglied = some .besteht ∧
    urteilWirkt198 ⟨2026, 1, 2⟩ true .aufsichtsratsmitglied = some .besteht := by decide

/-- Der Antrag auf Festsetzung des Streitwerts geht nur bis zum Schluss der Verhandlung; der Rekurs steht gegen jeden Beschluss
    offen. -/
theorem streitwert_frist_und_rekurs197 :
    streitwert197 ⟨2026, 1, 2⟩ true false = some { antrag := .besteht, rekurs := .nichtGeregelt } ∧
      streitwert197 ⟨2026, 1, 2⟩ false true = some { antrag := .ausgeschlossen, rekurs := .besteht } := by decide

/-- Dient der Vorteil schutzwürdigen Interessen, ist der Sondervorteil kein Anfechtungsgrund; steht das nicht fest, bleibt es offen. -/
theorem sondervorteil_schutzwuerdig195 :
    anfechtungsgrund195 ⟨2026, 1, 2⟩ (.sondervorteil .ja .ja .ja) = some .nein ∧
      anfechtungsgrund195 ⟨2026, 1, 2⟩ (.sondervorteil .ja .ja .offen) = some .offen := by decide

/-- Ohne Grundkapital rechnet das Quorum nichts. -/
theorem quorum_ohne_grundkapital196 : quorum196 ⟨2026, 1, 2⟩ true 1 0 = none ∧ quorum196 ⟨2026, 1, 2⟩ false 0 0 = none := by decide

/-- Frühjahr 2020 (§ 2 1. COVID-19-JuBG), beide Grenztage. -/
example :
    klageRechtzeitig197 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 3, 2⟩ ⟨2020, 5, 12⟩ = some .ja ∧
    klageRechtzeitig197 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 3, 2⟩ ⟨2020, 5, 13⟩ = some .nein := by decide +kernel

end AustrianLawLean.AktG.Anfechtung195
