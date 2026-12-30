import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Landes-Volksabstimmungsgesetz: Volksbegehren, Volksabstimmung nach der Landesverfassung, Stimmkarte und Ergebnis

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landes-Volksabstimmungsgesetz Vorarlberg (Gesetzesnummer 20000076), Gesamtfassung in Kraft am 29. Dezember 2026, abgerufen am
28. Dezember 2026, CC BY 4.0. Fassung je Bestimmung: § 2 `LVB40035772`, § 6 `LVB40001042`, § 7 `LVB40042143`, § 9 `LVB40001045`, § 10 `LVB40035773`,
§ 11 `LVB40001047`, § 13 `LVB40001049`, § 15 `LVB40042145`, § 32 `LVB40042148`, § 34 `LVB40001067`, § 35 `LVB40001022`, § 36 `LVB40001023`,
§ 37 `LVB40035776`, § 39 `LVB40001069`, § 41 `LVB40042149`, § 49 `LVB40044178`, § 51 `LVB40001027`, § 52 `LVB40044180`, § 57 `LVB40001082`.

Wortlaut (Auszug):

* § 2 Abs 1: „… spätestens am letzten Tag der Eintragungsfrist für das Volksbegehren, am Tag der Volksabstimmung oder am Abstimmungstag der
  Volksbefragung das 16. Lebensjahr vollendet haben.“
* § 6 Abs 1: „Für die Berechnung von Fristen sind die Bestimmungen des Allgemeinen Verwaltungsverfahrensgesetzes 1991 anzuwenden.“
* § 6 Abs 2: „Wenn das Ende einer Rechtsmittelfrist auf einen Sonntag oder einen anderen bei der zuständigen Behörde dienstfreien Tag fällt, ist der
  nächste Werktag als letzter Tag der Rechtsmittelfrist anzusehen.“
* § 7: „Wenn andere als Rechtsmittelfristen an Sonntagen oder anderen bei der zuständigen Behörde dienstfreien Tagen ablaufen, sind auch an solchen
  Tagen Amtsstunden festzusetzen.“
* § 9 Abs 1: „Gleichzeitig mit der Überreichung des Antrages nach § 8 ist ein Betrag von 720 Euro zu hinterlegen, widrigenfalls der Antrag als
  nicht eingebracht gilt.“
* § 9 Abs 2: „Die Hälfte der Kaution ist zurückzuerstatten, wenn die Landeswahlbehörde den Antrag auf Einleitung des Volksbegehrens abweist oder
  wenn im Eintragungsverfahren wenigstens die Hälfte der erforderlichen Eintragungen erreicht wird.“
* § 10 Abs 1: „… spätestens innerhalb von vier Wochen nach Überreichung zu entscheiden.“
* § 11 Abs 1 und 2: „… eine Frist von acht Wochen festzusetzen …“; „Die Frist ist so festzusetzen, dass sie frühestens eine Woche nach der
  Zustellung des Bescheides beginnt und spätestens vier Monate nach der Zustellung des Bescheides endet.“
* § 15 Abs 1: „… ob das Volksbegehren von wenigstens 10 % der Stimmberechtigten gestellt wurde.“
* § 32 Abs 2: „… wenn eine solche binnen acht Wochen nach der Beschlussfassung in dritter Lesung unterschriftlich von wenigstens 10.000
  Antragsberechtigten (§ 2 Abs. 2) oder von wenigstens zehn Gemeinden … oder von der Mehrheit der Landtagsmitglieder unterschriftlich verlangt
  wird.“
* § 34 Abs 1: „Eine Volksabstimmung ist durchzuführen, wenn der Antrag von mindestens 10.000 Antragsberechtigten unterstützt wird.“
* § 35 Abs 1: „Eine Volksabstimmung ist durchzuführen, wenn der Antrag von wenigstens zehn Gemeinden auf Grund ordnungsgemäßer
  Gemeindevertretungsbeschlüsse gestellt wird.“
* § 37 Abs 1: „Die Landeswahlbehörde hat über den Antrag auf Durchführung einer Volksabstimmung spätestens innerhalb von drei Wochen nach Ablauf der
  Antragsfrist zu entscheiden.“
* § 39 Abs 4: „Der Abstimmungstag ist auf einen Sonntag festzusetzen. Zwischen dem Tag, an dem die Landesregierung vom Vorliegen der Voraussetzungen …
  in Kenntnis gesetzt wurde, und dem Abstimmungstag darf kein längerer Zeitraum als 16 Wochen liegen.“ Bei außerordentlichen Verhältnissen: „… innerhalb
  von zwölf Wochen nach Beendigung der außerordentlichen Verhältnisse …“ (nicht modelliert, siehe unten).
* § 39 Abs 5: „… darf aber nicht auf einen Tag festgelegt werden, an dem eine Wahl in einen allgemeinen Vertretungskörper oder in das Europäische
  Parlament stattfindet.“
* § 41: „… spätestens sechs Wochen vor dem Abstimmungstag bis zum Ende des Abstimmungstages auf dem Veröffentlichungsportal im Internet zu
  veröffentlichen …“
* § 49 Abs 3: „Die Ausstellung einer Stimmkarte ist persönlich durch den Stimmberechtigten unter Angabe des Grundes ab dem Tag der Anordnung der
  Volksabstimmung bis spätestens am Mittwoch vor dem Abstimmungstag schriftlich oder spätestens am Freitag vor dem Abstimmungstag, 12.00 Uhr,
  mündlich zu beantragen …“ „Ebenfalls bis zum letztgenannten Zeitpunkt kann ein schriftlicher Antrag gestellt werden, wenn eine persönliche Übergabe
  der Stimmkarte an eine vom Antragsteller bevollmächtigte Person möglich ist.“
* § 57 Abs 2: „… und die Mehrheit diese Frage mit „ja“ beantwortet hat, hat der Landeshauptmann den Gesetzesbeschluss im Landesgesetzblatt auch
  unter Berufung auf das Ergebnis der Volksabstimmung kundzumachen.“

## Geltungsbeginn

Modelliert ist die Fassung vom 29. Dezember 2026. Die Daten je Bestimmung (RIS, Gesamtfassung): § 2 seit 1. Jänner 2019; § 6 seit 21. Mai 2008;
§ 7, § 15 und § 32 seit 1. Juli 2022; § 9 seit 1. Jänner 2002; § 10 seit 1. Jänner 2019; § 11, § 13 und § 34 seit 14. Mai 2014; § 35 und § 36 seit 31. Dezember 1987;
§ 37 seit 1. Jänner 2019; § 39 seit 17. August 2012; § 41 seit 1. Juli 2022; § 49 und § 52 seit 1. Jänner 2025; § 51 seit 31. Dezember 1987;
§ 57 seit 20. Jänner 2012. Die Fassungen davor sind nicht verglichen. Die Funktionen ohne Zusatz `…Ab` rechnen für jedes Datum, ihr Ergebnis gilt aber nur
für Verfahren ab den Fassungsdaten; die `…Ab`-Funktionen geben davor `none`.

Übergangsrecht: Nach § 97 Abs 2 (Novelle LGBl. Nr. 4/2022) sind Kundmachungen, Verlautbarungen bzw. Auflagen zur öffentlichen Einsicht nach § 41 in der Fassung vor dem 1. Juli 2022, die
vor diesem Tag begonnen wurden, nach altem Recht zu beenden; `veroeffentlichungRechtzeitigAb` gibt daher erst ab diesem Tag eine Antwort. § 96 Abs 1
(Inkrafttreten 1. Jänner 2014, ohne § 40), § 98 Abs 3 (§ 60 Gemeindeebene) und § 99 Abs 2 (Verweise §§ 43 und 44) betreffen das Modell nicht.

## Lesarten

* **Fristberechnung (§ 6 Abs 1, § 6 Abs 2, § 7):** Nach § 6 Abs 1 gelten für Fristen die Regeln des AVG; „Die Tage des Postenlaufes sind jedoch in die Frist einzurechnen.“ (Satz 2) ist nicht modelliert: Eine Einbringung mit Post am letzten Tag ist im Modell nicht gesondert geprüft. § 6 Abs 2 verschiebt das Ende einer
  Rechtsmittelfrist vom Sonntag oder dienstfreien Tag auf den nächsten Werktag; die hier modellierten Fristen (Entscheidung, Eintragung, Antrag,
  Stimmkarte) sind keine Rechtsmittelfristen. § 7 sagt für sie das Gegenteil nahe: Fallen andere Fristen auf einen Sonntag oder dienstfreien Tag,
  sind dafür Amtsstunden festzusetzen, was für ein Ende an diesem Tag spricht. Ob dann verschoben wird, sagt der Text nicht eindeutig. Das Modell
  rechnet deshalb mit `rechtzeitigMitOderOhneVerschiebung`: Fällt das rechnerische Ende auf einen Tag, an dem die Verschiebung das Ergebnis
  ändert, gibt es `offen`. Der Tag des Ereignisses (Überreichung, Zustellung, Beschluss, Anordnung) zählt nicht mit (Lesart). Für die
  Eintragungsfrist (§ 11) und die Stimmkarte (§ 49) rechnet das Modell ohne Verschiebung.
* **Frist der Eintragung (§ 11 Abs 1):** Acht Wochen sind 56 Tage; der erste Tag der Eintragungsfrist zählt mit, das Ende ist der 56. Tag ab Beginn
  (Lesart). Die Vier-Monats-Grenze wird nach `Datum.plusMonate` vom Zustellungstag gerechnet.
* **Veröffentlichung der Anordnung (§ 41):** Rückwärtsfrist von sechs Wochen; ob sie vom Sonntag auf den Freitag davor oder den Montag danach rückt,
  ist nicht geregelt, deshalb dazwischen `offen`. Dass die Kundmachung bis zum Ende des Abstimmungstages stehen muss, ist nicht geprüft.
* **Mehrheit der Landtagsmitglieder (§ 36):** absolute Mehrheit der Mitglieder (mehr als die Hälfte der Gesamtzahl), Lesart.
* **„Mehrheit“ bei der Volksabstimmung (§ 57 Abs 2):** Der Wortlaut sagt nicht, auf welche Stimmen sich die Mehrheit bezieht. Das Modell führt
  beide Lesarten, die Mehrheit der gültigen Stimmen und die der Stimmberechtigten; `kundmachungVbg` gibt `offen`, wenn sie verschieden ausgehen.
  Die Landesverfassung (Art 35) ist für diese Frage nicht gelesen.
* **Stimmkarte (§ 49 Abs 3):** Schriftlich bis zum Mittwoch (ganzer Tag gilt, Lesart). Ist eine persönliche Übergabe an eine bevollmächtigte Person
  möglich (Eingabe `uebergabeMoeglich`), ist der schriftliche Antrag bis Freitag 12.00 Uhr zulässig: Der Donnerstag gilt dann ganz, der Freitag
  selbst ist `offen`, weil die Uhrzeit nicht modelliert ist. Mündlich bis Freitag 12.00 Uhr: der Freitag selbst ist ebenfalls `offen`.
* **Stimmberechtigung (§ 2 Abs 1):** Vollendung des 16. Lebensjahres am Tag, der den Abschluss bestimmt (`vollendetBisAblauf`), und die
  Auslandsfrist von zehn Jahren ab Verlegung des Hauptwohnsitzes.

## Rechtsprechung

Abgefragt am 28. Dezember 2026: Norm ‚Landes-Volksabstimmungsgesetz‘ bei Vwgh (Rechtssätze): null Treffer; Suchworte
‚Landes-Volksabstimmungsgesetz Volksbegehren‘ bei Vfgh (Rechtssätze): ein Treffer, G166/2020 ua (ECLI:AT:VFGH:2020:G166.2020, 6. Oktober 2020). Dieser
betrifft die Gemeindeebene (§§ 58 bis 64 des Gesetzes) und nicht die hier modellierten Bestimmungen. Aus der Fundstellenliste des Gesetzes stammen
ferner LVwG-375-1/2020-R11 (ECLI:AT:LVWGVO:2020:LVwG.375.1.2020.R11, zu § 60 Abs 1), VfGH V5/2016 ua (ECLI:AT:VFGH:2017:V5.2016) und VfGH V17/05
(ECLI:AT:VFGH:2006:V17.2005) zu § 60 Abs 2: alle Gemeindeebene (siehe `Gemeinde`).
Für die modellierten Landesbestimmungen wurde damit keine Entscheidung gefunden, die eine Lesart beantwortet. Eine Abfrage beim Justiz entfällt.

Nachabfrage (Leser, 29. Dezember 2026, Stichwortsuche nach Norm und Begriff, Vfgh, Vwgh, Lvwg): Zu § 9 (Kaution) äußert sich nur VfGH WI-11/04
(29. September 2005; keine Bedenken gegen § 9 Abs 3 in Verbindung mit Abs 2; »Gesamtzahl der Eintragungen nicht wenigstens die Hälfte der für ein
Volksbegehren erforderlichen Eintragungen«, Kaution nicht zurückzuerstatten). Die weiteren Treffer (VfGH B1262/01, B1304/98, B482/09) entscheiden
nichts zur Kaution nach den modellierten Bestimmungen. Zu § 39 Abs 4 und § 49 Abs 3 (Stimmkarte) gibt es keinen einschlägigen Treffer. Zu § 39 Abs 5
(Wahltag) keine Entscheidung. ECLI fehlt auf der Seite.

## Befunde

* **Verweis ins Leere (§ 9 Abs 2):** § 9 Abs 2 verweist auf die Entscheidung „gemäß § 18 Abs. 1“. Im Volltext der Gesamtfassung gibt es keinen § 18
  (die Paragrafen 16 bis 18 fehlen in der Liste der RIS-Gesamtfassung). Die Entscheidung, dass ein Volksbegehren vorliegt, steht heute in § 15 Abs 1.
  In der Fassung, die VfGH WI-11/04 wiedergibt (Verfahren 2004), war § 18 Abs 1 die Ergebnisbestimmung; der Verweis ist offenbar bei einer
  späteren Neufassung stehen geblieben. Die Novellen sind nicht einzeln verglichen. Das Modell setzt die Kaution nach
  dem Ergebnis des § 15 an (`kautionErstattung`, Eingabe `vorliegt`).
* **Zehn Prozent (§ 15 Abs 1):** Die Feststellung, ob das Volksbegehren von wenigstens 10 % der Stimmberechtigten gestellt wurde, ist eine eigene
  Prüfung, die zum Volksbegehren hinzutritt. Die Zahl, ab der ein Volksbegehren vorliegt, steht in der Landesverfassung (nicht gelesen); sie ist
  deshalb keine Festlegung des Modells, sondern `erforderlich` in `halbeErreicht` als Eingabe.
* **Kaution (§ 9):** 720 Euro. Ganz zurück bei Volksbegehren oder Rückzug, halb bei Abweisung oder wenigstens der Hälfte der erforderlichen
  Eintragungen (`halbeErreicht`, mit der Zahl der erforderlichen Eintragungen als Eingabe), sonst verfallen.
* **Sechzehn Wochen (§ 39 Abs 4):** Zwischen Kenntnis und Abstimmungstag sind höchstens 16 Wochen; der Abstimmungstag ist ein Sonntag. Die Grenze
  liegt bei 112 Tagen: der letzte Sonntag darin ist zulässig, der nächste Sonntag (119 Tage) nicht (`abstimmungstag_16_wochen`); der 113. Tag ist `offen`. Bei außerordentlichen
  Verhältnissen gilt die Grenze nicht; das Modell gibt dann `offen`, weil die Zwölf-Wochen-Regel nicht modelliert ist.
* **Schwelle der Volksabstimmung (§ 34 Abs 1):** 10.000 Antragsberechtigte oder zehn Gemeinden oder die Mehrheit der Landtagsmitglieder (§§ 34
  bis 36), Grenzen beidseitig (`antragQuorumErreicht`). Ob der Gesetzesbeschluss nicht dringlicher Natur ist (§ 32 Abs 1) und ob die Volksabstimmung
  zulässig ist (§ 37 Abs 1), ist nicht geprüft; die Funktion sagt nur über das Quorum.
* **Stimmkarte (§ 49 Abs 3):** Ein Antrag am Mittwoch vor dem Abstimmungstag ist schriftlich zulässig, am Donnerstag nicht, außer bei persönlicher
  Übergabe (`stimmkarte_schriftlich_grenze`). Die Untergrenze „ab dem Tag der Anordnung“ und die Angabe des Grundes sind nicht geprüft.
* **Eintragungsfrist (§ 11 Abs 2):** Beginn frühestens eine Woche nach der Zustellung, Ende spätestens vier Monate nach ihr (`eintragungsfrist_spaet`).
* **Entscheidungsfristen (§ 10 Abs 1, § 37 Abs 1):** vier Wochen für das Volksbegehren, drei Wochen für die Volksabstimmung nach Ablauf der Antragsfrist,
  jeweils mit der Verschiebungslesart.
* **Ergebnis (§ 57 Abs 2):** Die Mehrheit bei der Kundmachung ist als Wortlautfrage offen, wenn die Lesarten verschieden ausgehen
  (`kundmachung_spannung`).

## Nicht modelliert

* § 1 (Geltungsbereich), § 3 bis § 5 (Behörden, Vertrauenspersonen), § 7a (Anbringen), § 8 (Antrag, Bevollmächtigte) und § 12 bis § 14 (Veröffentlichung,
  Eintragung, Abschluss; Bestätigung der Eintragung: Form).
* § 16 bis § 18 (im Volltext nicht enthalten, siehe Befunde); § 19 bis § 23 (Volksbegehren auf Antrag von Gemeinden nach der Landesverfassung mit eigener
  Schwelle in § 21 Abs 1, Vorlage an Landesregierung und Landtag); § 24 bis § 29 (Gemeindeebene, siehe `Gemeinde`); § 30 und § 31 (Volksabstimmung ohne Antrag).
* § 15 Abs 1 Satz 1: die Landeswahlbehörde entscheidet innerhalb von zwei Wochen nach Einlangen aller Niederschriften (Verfahrensfrist, nicht modelliert).
* § 39 Abs 1 bis 3 und 6, § 39 Abs 4 letzter Satz (Stichtag = Tag der Anordnung); § 57 Abs 1 und 3 (Amtsblatt, Mitteilung an den Landtag).
* § 2 Abs 2 (Antragsberechtigung: Wählerkartei, 16 Jahre) und § 49 Abs 1 (Anspruch nur bei voraussichtlicher Verhinderung).
* § 37 Abs 2: innerhalb eines Monats nach Verständigung können neue Unterstützungserklärungen derselben Personen vorgelegt werden; das Modell
  kennt diese Nachreichung nicht und gibt für neue Erklärungen nach der Antragsfrist `nein`.
* § 49 Abs 3: telefonische Beantragung ist unzulässig; die Funktion `stimmkarteMuendlich` setzt einen persönlichen Antrag voraus.
* § 50 Abs 4: die Frist für die Wähler endet mit dem Schließen des letzten Abstimmungslokals (nicht Freitag 12.00 Uhr, der nur für die Auswertung gilt).
* § 2 Abs 1 mit der Staatsbürgerschaft und dem Wahlausschluss: `auslandsfristLandesbuerger` prüft nur die Landesbürger-, Wohnsitz- und Zehn-Jahre-Teilbedingung.
* § 32 Abs 1 (Dringlichkeit des Gesetzesbeschlusses) und § 37 Abs 1 (Zulässigkeit der Volksabstimmung) als Voraussetzungen der Antragsfrist.
* § 33 (Anträge allgemein), § 38, § 40 (Bundesregierung: Zuwarten), § 42 (Abstimmungsbroschüre), § 43 und § 44 (Wählerverzeichnis,
  Abstimmungssprengel), § 45 (Zulassung), § 46 bis § 48 (Stimmzettel, Ausfüllen: Form), § 50 (Abgabe mit Stimmkarte, Briefwahl),
  § 52 (ungültige Stimmzettel, nur vereinfacht als `gueltig`), § 53 (Verlängerung der Abstimmungshandlung), § 54 bis § 56 (Ermittlung, Niederschrift, Feststellung).
* § 39 Abs 4 Satz 3 (außerordentliche Verhältnisse, Zwölf-Wochen-Regel) nur als Eingabe `ausserordentlich`; § 39 Abs 5 (Wahltag) nur als Eingabe `wahltag`
  mit dem Wortlaut ‚allgemeiner Vertretungskörper oder Europäisches Parlament‘.
* § 49 Abs 4 bis 12 (Ausfolgung, Zentrales Wählerregister, Auslandsverständigung, Zustellung der Stimmkarte an Anstalten), die Uhrzeit des Freitags.
* § 58 bis § 99: Gemeindeebene siehe `Gemeinde`, Volksbefragung, Anhörung und Kostenpauschale siehe `Befragung`; hier nicht modelliert.
* Landesverfassung (Art 33 Abs 5, Art 35): nicht gelesen; die Zahlen der Volksbegehren-Schwelle und der Mehrheit bei der Volksabstimmung sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 9, 10, 11, 15, 32, 34 bis 37, 39, 41, 49, 57 Vbg LVolksabstG (§§ 6, 7 als Lesart), keine Rechtssätze zu den modellierten §§ | `kaution_halb_grenze`, `abstimmungstag_16_wochen`, `stimmkarte_schriftlich_grenze`

namespace AustrianLawLean.VbgVolksabstG

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 9 Abs 1: Kaution in Euro. -/
def kaution : Nat := 720

/-- § 15 Abs 1, Feststellung (nur bei Volksbegehren in Angelegenheiten der Gesetzgebung): wenigstens 10 % der Stimmberechtigten (Eingabe: Stimmberechtigte und gültige Eintragungen). Die Schwelle, ab der ein
    Volksbegehren vorliegt, steht in der Landesverfassung und ist hier nicht geführt. -/
def zehnProzentErreicht (stimmberechtigte eintragungen : Nat) : Bool := decide (stimmberechtigte ≤ 10 * eintragungen)

/-- § 9 Abs 2 zweiter Halbsatz: wenigstens die Hälfte der erforderlichen Eintragungen. `erforderlich` ist die nach der Landesverfassung
    erforderliche Zahl von Eintragungen (Eingabe, nicht gelesen), nicht 10 % der Stimmberechtigten. -/
def halbeErreicht (erforderlich eintragungen : Nat) : Bool := decide (erforderlich ≤ 2 * eintragungen)

/-- § 9 Abs 2: Rückerstattung der Kaution in Euro. Ganz zurück bei Volksbegehren oder Rückzug (`vorliegt`, `zurueckgezogen`), halb bei
    Abweisung oder wenigstens der Hälfte der erforderlichen Eintragungen (`halbe`), sonst verfällt sie (§ 9 Abs 3). -/
def kautionErstattung (vorliegt zurueckgezogen abgewiesen halbe : Bool) : Nat :=
  if vorliegt || zurueckgezogen then kaution
  else if abgewiesen || halbe then kaution / 2
  else 0

/-- § 10 Abs 1 und § 37 Abs 1 (vier Wochen nach Überreichung; drei Wochen nach Ablauf der Antragsfrist): Entscheidung der Behörde innerhalb einer
    Frist, Lesart: der Tag des Ereignisses zählt nicht mit; Verschiebung nach § 6 Abs 1 offen, wo sie das Ergebnis ändert. Die Hemmung durch die
    COVID-19-Gesetze (22. März bis 30. April 2020) rechnet `behoerdenfrist` mit; nur wenn die Frist in diesen Zeitraum fällt, wird das Ergebnis `offen`
    (eine Entscheidung innerhalb der Regelfrist bleibt `ja`). -/
def entscheidungInnerhalb (ereignis entscheid : AustrianLawLean.Grundlagen.Datum) (tage : Nat) : Wertung :=
  AustrianLawLean.Grundlagen.GrundverkehrFrist.behoerdenfrist ereignis (AustrianLawLean.Grundlagen.Datum.plusTage ereignis tage) entscheid

/-- § 11 Abs 2: Die Eintragungsfrist beginnt frühestens eine Woche nach der Zustellung des Bescheids und endet spätestens vier Monate nach der
    Zustellung. Die Frist von acht Wochen umfasst 56 Tage, der Beginntag zählt mit (Lesart), das Ende ist der 55. Tag nach dem Beginn. -/
def eintragungsfristZulaessig (zustellung beginn : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  let ende := AustrianLawLean.Grundlagen.Datum.plusTage beginn 55
  Wertung.ofBool
    (AustrianLawLean.Grundlagen.Datum.le (AustrianLawLean.Grundlagen.Datum.plusTage zustellung 7) beginn &&
      AustrianLawLean.Grundlagen.Datum.le ende (AustrianLawLean.Grundlagen.Datum.plusMonate zustellung 4))

/-- § 32 Abs 2: Unterschriften binnen acht Wochen nach der Beschlussfassung in dritter Lesung (56 Tage danach, Lesart). Vor dem Tag der
    Beschlussfassung eingebrachte Unterschriften sind nicht „nach“ ihr (`nein`). `einreichung` ist der Tag des Einlangens. -/
def antragsfristRechtzeitig (beschluss einreichung : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.lt einreichung beschluss then .nein
  else rechtzeitigMitOderOhneVerschiebung (AustrianLawLean.Grundlagen.Datum.plusTage beschluss 56) einreichung

/-- § 34 Abs 1, § 35 Abs 1, § 36: das Quorum für eine Volksabstimmung ist erreicht, wenn 10.000 Antragsberechtigte, zehn Gemeinden oder die
    Mehrheit der Landtagsmitglieder (mehr als die Hälfte der Gesamtzahl) den Antrag stellen. Zahlen und Mehrheit sind Eingaben. Ob die Volksabstimmung
    zulässig ist (§ 32 Abs 1, § 37 Abs 1), ist nicht geprüft. -/
def antragQuorumErreicht (antragsberechtigte gemeinden landtagsmitglieder gesamtzahl : Nat) : Bool :=
  decide (10000 ≤ antragsberechtigte) || decide (10 ≤ gemeinden) || decide (gesamtzahl < 2 * landtagsmitglieder)

/-- § 39 Abs 4 und 5: Der Abstimmungstag ist ein Sonntag, er liegt nicht vor der Kenntnis (der Kenntnistag selbst ist kein Ausschluss; Kenntnis durch Beschluss
    nach § 31 Abs 2, Verordnung, Entscheidung nach § 37, § 30 oder § 38 als Eingabe) und höchstens 112 Tage (16 Wochen) danach; am 113. Tag ist `offen`, weil „zwischen“ beiden Tagen dann genau 112 volle Tage liegen. Mit einer
    außerordentlichen Lage (`ausserordentlich` nicht `.nein`) ist auch ein Sonntag vor der Kenntnis `offen`.
    Ein Wahltag (§ 39 Abs 5, Eingabe `wahltag`) ist ausgeschlossen. Ist eine außerordentliche Lage möglich (Eingabe `ausserordentlich`, Satz 3 nicht
    modelliert), gibt es `offen`, sofern die Grenze nicht eingehalten ist. -/
def abstimmungstagVbg (kenntnis tag : AustrianLawLean.Grundlagen.Datum) (wahltag ausserordentlich : Wertung) : Wertung :=
  let sonntag := Wertung.ofBool (decide (tag.wochentag = 6))
  let imRahmen : Wertung :=
    if !AustrianLawLean.Grundlagen.Datum.le kenntnis tag then .nein
    else if AustrianLawLean.Grundlagen.Datum.le tag (AustrianLawLean.Grundlagen.Datum.plusTage kenntnis 112) then .ja
    else if decide (tag = AustrianLawLean.Grundlagen.Datum.plusTage kenntnis 113) then .offen
    else .nein
  match ausserordentlich with
  | .nein => Wertung.und sonntag (Wertung.und imRahmen (Wertung.nicht wahltag))
  | _ => Wertung.und (Wertung.und sonntag (Wertung.nicht wahltag)) (Wertung.oder imRahmen .offen)

/-- § 41 Satz 1: Die Verordnung ist spätestens sechs Wochen (42 Tage) vor dem Abstimmungstag auf dem Veröffentlichungsportal zu veröffentlichen
    Rechnung vorwärts vom Tag der Veröffentlichung. Weil der Abstimmungstag ein Sonntag ist, ist der letzte rechnerische Tag (42 Tage davor) auch einer;
    ob eine Rückwärtsfrist dann auf den Freitag davor oder den Montag danach rückt, sagt der Text nicht: 41 bis 43 Tage vorher ist `offen`, ab 44 Tagen
    `ja`, ab 40 Tagen `nein`. -/
def veroeffentlichungRechtzeitig (abstimmung veroeffentlichung : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.le (AustrianLawLean.Grundlagen.Datum.plusTage veroeffentlichung 44) abstimmung then .ja
  else if AustrianLawLean.Grundlagen.Datum.le (AustrianLawLean.Grundlagen.Datum.plusTage veroeffentlichung 41) abstimmung then .offen
  else .nein

/-- § 49 Abs 3: Die schriftliche Beantragung einer Stimmkarte ist bis spätestens am Mittwoch vor dem Abstimmungstag zulässig (Lesart: der ganze
    Mittwoch zählt; `antrag` ist der Tag des Einlangens, § 6 Abs 1 Satz 2), und bei persönlicher Übergabe an eine bevollmächtigte Person (Eingabe `uebergabeMoeglich`) bis Freitag 12.00 Uhr: der
    Donnerstag gilt dann ganz, der Freitag selbst ist `offen`. Rechnung vorwärts vom Antrag. -/
def stimmkarteSchriftlich (abstimmung antrag : AustrianLawLean.Grundlagen.Datum) (uebergabeMoeglich : Bool) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.le (AustrianLawLean.Grundlagen.Datum.plusTage antrag 4) abstimmung then .ja
  else if uebergabeMoeglich then
    if AustrianLawLean.Grundlagen.Datum.le (AustrianLawLean.Grundlagen.Datum.plusTage antrag 3) abstimmung then .ja
    else if decide (AustrianLawLean.Grundlagen.Datum.plusTage antrag 2 = abstimmung) then .offen
    else .nein
  else .nein

/-- § 49 Abs 3: mündlich bis spätestens am Freitag vor dem Abstimmungstag, 12.00 Uhr. Die Uhrzeit ist nicht modelliert: am Freitag selbst `offen`,
    davor `ja`, danach `nein` (Rechnung vorwärts: Antrag + 2 Tage ist der Freitag). -/
def stimmkarteMuendlich (abstimmung antrag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.le (AustrianLawLean.Grundlagen.Datum.plusTage antrag 3) abstimmung then .ja
  else if decide (AustrianLawLean.Grundlagen.Datum.plusTage antrag 2 = abstimmung) then .offen
  else .nein

/-- § 2 Abs 1: Vollendung des 16. Lebensjahres am letzten Tag der Frist (`vollendetBisAblauf`, Lesart: der Tag des Abschlusses bestimmt). -/
def sechzehnJahreAm (geburt tag : AustrianLawLean.Grundlagen.Datum) : Bool :=
  AustrianLawLean.Grundlagen.Datum.vollendetBisAblauf geburt tag 16

/-- § 2 Abs 1 Satz 2 (Auslandsfrist ehemaliger Landesbürger): Landesbürger vor der Verlegung des Hauptwohnsitzes ins Ausland, der Hauptwohnsitz liegt
    noch dort und die Verlegung liegt nicht mehr als zehn Jahre zurück. Ein `ja` heißt nur, dass diese Teilbedingungen erfüllt sind; Staatsbürgerschaft
    und Wahlausschluss sind nicht geprüft. -/
def auslandsfristLandesbuerger (vorVerlegungLandesbuerger hauptwohnsitzAusland : Wertung)
    (verlegung stichtag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  Wertung.und vorVerlegungLandesbuerger
    (Wertung.und hauptwohnsitzAusland
      (Wertung.ofBool (AustrianLawLean.Grundlagen.Datum.le stichtag (AustrianLawLean.Grundlagen.Datum.plusJahre verlegung 10))))

/-- § 57 Abs 2: Die Kundmachung im Landesgesetzblatt nach einer Volksabstimmung über ein Gesetz (das Ergebnis selbst ist nach Abs 1 immer im
    Amtsblatt kundzumachen). Lesart A: Mehrheit der gültigen Stimmen, Lesart B: Mehrheit der
    Stimmberechtigten. Gehen beide gleich aus, ist das Ergebnis gleich; sonst `offen`. -/
def kundmachungVbg (stimmberechtigte ja nein : Nat) : Wertung :=
  let mehrheitA := decide (nein < ja)
  let mehrheitB := decide (stimmberechtigte < 2 * ja)
  match mehrheitA, mehrheitB with
  | true, true => .ja
  | false, false => .nein
  | _, _ => .offen

/-- Die Kategorien eines Stimmzettels (§ 51 Abs 1, § 52 Abs 1 lit b, vereinfacht). -/
inductive Stimmzettel where
  | ja
  | nein
  | beides
  | unklar
  | fremd
  deriving DecidableEq, Repr

/-- § 51 Abs 1 und § 52 Abs 1 (vereinfacht): nur eindeutige Zettel sind gültig. -/
def gueltig : Stimmzettel → Bool
  | .ja => true
  | .nein => true
  | _ => false

/-! ## Fassungsgrenzen: Stichtag des Verfahrens -/

/-- Die modellierte Fassung gilt für Verfahren ab dem Datum `fassung`. Vor diesem Datum gibt es keine Antwort (`none`). -/
def mitFassung {α : Type} (fassung stichtag : AustrianLawLean.Grundlagen.Datum) (x : α) : Option α :=
  if AustrianLawLean.Grundlagen.Datum.le fassung stichtag then some x else none

/-- § 9 Abs 2 (Fassung seit 1. Jänner 2002): Rückerstattung der Kaution. -/
def kautionErstattungAb (stichtag : AustrianLawLean.Grundlagen.Datum) (vorliegt zurueckgezogen abgewiesen halbe : Bool) : Option Nat :=
  mitFassung ⟨2002, 1, 1⟩ stichtag (kautionErstattung vorliegt zurueckgezogen abgewiesen halbe)

/-- § 41 Satz 1 in der Fassung seit 1. Juli 2022 (§ 97 Abs 2: Auflagen vor diesem Tag nach altem Recht zu beenden): keine Antwort für Verfahren
    davor (`none`). -/
def veroeffentlichungRechtzeitigAb (stichtag abstimmung veroeffentlichung : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  mitFassung ⟨2022, 7, 1⟩ stichtag (veroeffentlichungRechtzeitig abstimmung veroeffentlichung)

/-- § 15 Abs 1 (Fassung seit 1. Juli 2022): 10 %. -/
def zehnProzentErreichtAb (stichtag : AustrianLawLean.Grundlagen.Datum) (stimmberechtigte eintragungen : Nat) : Option Bool :=
  mitFassung ⟨2022, 7, 1⟩ stichtag (zehnProzentErreicht stimmberechtigte eintragungen)

/-- § 11 Abs 1 und 2 (Fassung seit 14. Mai 2014). -/
def eintragungsfristZulaessigAb (stichtag zustellung beginn : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  mitFassung ⟨2014, 5, 14⟩ stichtag (eintragungsfristZulaessig zustellung beginn)

/-- § 34 Abs 1, § 35, § 36 (Fassung seit 14. Mai 2014 für § 34). -/
def antragQuorumErreichtAb (stichtag : AustrianLawLean.Grundlagen.Datum) (antragsberechtigte gemeinden landtagsmitglieder gesamtzahl : Nat) :
    Option Bool :=
  mitFassung ⟨2014, 5, 14⟩ stichtag (antragQuorumErreicht antragsberechtigte gemeinden landtagsmitglieder gesamtzahl)

/-- § 32 Abs 2 (Fassung seit 1. Juli 2022): acht Wochen. -/
def antragsfristRechtzeitigAb (stichtag beschluss einreichung : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  mitFassung ⟨2022, 7, 1⟩ stichtag (antragsfristRechtzeitig beschluss einreichung)

/-- § 39 Abs 4 (Fassung seit 17. August 2012): 16 Wochen. -/
def abstimmungstagVbgAb (stichtag kenntnis tag : AustrianLawLean.Grundlagen.Datum) (wahltag ausserordentlich : Wertung) : Option Wertung :=
  mitFassung ⟨2012, 8, 17⟩ stichtag (abstimmungstagVbg kenntnis tag wahltag ausserordentlich)

/-- § 49 Abs 3 (Fassung seit 1. Jänner 2025): Stimmkarte schriftlich bis Mittwoch, bei Übergabe bis Freitag. -/
def stimmkarteSchriftlichAb (stichtag abstimmung antrag : AustrianLawLean.Grundlagen.Datum) (uebergabeMoeglich : Bool) : Option Wertung :=
  mitFassung ⟨2025, 1, 1⟩ stichtag (stimmkarteSchriftlich abstimmung antrag uebergabeMoeglich)

/-- § 49 Abs 3 (Fassung seit 1. Jänner 2025): Stimmkarte mündlich bis Freitag. -/
def stimmkarteMuendlichAb (stichtag abstimmung antrag : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  mitFassung ⟨2025, 1, 1⟩ stichtag (stimmkarteMuendlich abstimmung antrag)

/-- § 57 Abs 2 (Fassung seit 20. Jänner 2012). -/
def kundmachungVbgAb (stichtag : AustrianLawLean.Grundlagen.Datum) (stimmberechtigte ja nein : Nat) : Option Wertung :=
  mitFassung ⟨2012, 1, 20⟩ stichtag (kundmachungVbg stimmberechtigte ja nein)

/-- Beispiele der Fassungsgrenze: die Stimmkarte nach der Fassung 2025 gilt für ein Verfahren vom 1. Dezember 2024 nicht. -/
theorem vbg_fassung_grenze :
    stimmkarteSchriftlichAb ⟨2024, 12, 1⟩ ⟨2027, 2, 7⟩ ⟨2027, 2, 3⟩ false = none ∧
      stimmkarteSchriftlichAb ⟨2025, 1, 1⟩ ⟨2027, 2, 7⟩ ⟨2027, 2, 3⟩ false = some .ja := by
  decide +kernel

/-! ## Beispiele und Sätze -/

/-- Beispiel der Übergangsregel (§ 97 Abs 2): eine Veröffentlichung für eine Abstimmung am 7. Februar 2027, deren Verfahren am 30. Juni 2022 begann,
    hat keine Antwort (`none`); eine Veröffentlichung am 14. Dezember 2026 ist für dieselbe Abstimmung zulässig (`some .ja`). -/
theorem veroeffentlichung_uebergang :
    veroeffentlichungRechtzeitigAb ⟨2022, 6, 30⟩ ⟨2027, 2, 7⟩ ⟨2026, 12, 14⟩ = none ∧
      veroeffentlichungRechtzeitigAb ⟨2026, 12, 1⟩ ⟨2027, 2, 7⟩ ⟨2026, 12, 14⟩ = some .ja := by
  decide +kernel

/-- § 9 Abs 2: Kaution 720 Euro bei Volksbegehren; halb (360) bei Abweisung. -/
theorem kaution_beispiel : kautionErstattung true false false false = 720 ∧ kautionErstattung false false true false = 360 := by decide

/-- Grenze der Hälfte: bei 100 erforderlichen Eintragungen reichen 50, 49 reichen nicht. -/
theorem kaution_halb_grenze : halbeErreicht 100 50 = true ∧ halbeErreicht 100 49 = false := by decide

/-- Grenze des Feststellung nach § 15 Abs 1: bei 1.000 Stimmberechtigten reichen 100 Eintragungen (10 %), 99 nicht. -/
theorem vbg_zehnProzent_grenze : zehnProzentErreicht 1000 100 = true ∧ zehnProzentErreicht 1000 99 = false := by decide

/-- Die Volksabstimmung auf Antrag (§ 34, § 35, § 36): 10.000 Antragsberechtigte, zehn Gemeinden oder die Mehrheit von 36 Landtagsmitgliedern (19). -/
theorem antragQuorum_grenze :
    antragQuorumErreicht 10000 0 0 36 = true ∧ antragQuorumErreicht 9999 9 18 36 = false ∧ antragQuorumErreicht 0 10 0 36 = true ∧
      antragQuorumErreicht 0 0 19 36 = true ∧ antragQuorumErreicht 0 0 18 36 = false := by decide

/-- § 39 Abs 4: Kenntnis am Sonntag 3. Jänner 2027. Der Sonntag 25. April 2027 (112. Tag danach) ist zulässig, der Sonntag 2. Mai 2027 (119. Tag)
    nicht. Kommt eine außerordentliche Lage in Betracht (`offen`), ist der Sonntag 2. Mai 2027 `offen`. Ein Tag vor der Kenntnis ist nicht zulässig. -/
theorem abstimmungstag_16_wochen :
    abstimmungstagVbg ⟨2027, 1, 3⟩ ⟨2027, 4, 25⟩ .nein .nein = .ja ∧ abstimmungstagVbg ⟨2027, 1, 3⟩ ⟨2027, 5, 2⟩ .nein .nein = .nein ∧
      abstimmungstagVbg ⟨2027, 1, 3⟩ ⟨2027, 5, 2⟩ .nein .ja = .offen ∧ abstimmungstagVbg ⟨2027, 1, 3⟩ ⟨2026, 12, 27⟩ .nein .nein = .nein := by
  decide +kernel

/-- § 41 Satz 1: Abstimmungstag Sonntag 7. Februar 2027: Veröffentlichung bis Freitag 25. Dezember (44 Tage) `ja`, 26. bis 28. Dezember `offen`
    (Verschiebung einer Rückwärtsfrist nicht geregelt), ab 29. Dezember `nein`. -/
theorem vbg_veroeffentlichung_grenze :
    veroeffentlichungRechtzeitig ⟨2027, 2, 7⟩ ⟨2026, 12, 25⟩ = .ja ∧ veroeffentlichungRechtzeitig ⟨2027, 2, 7⟩ ⟨2026, 12, 26⟩ = .offen ∧
      veroeffentlichungRechtzeitig ⟨2027, 2, 7⟩ ⟨2026, 12, 28⟩ = .offen ∧ veroeffentlichungRechtzeitig ⟨2027, 2, 7⟩ ⟨2026, 12, 29⟩ = .nein := by
  decide +kernel

/-- § 49 Abs 3: Abstimmungstag Sonntag 7. Februar 2027. Ohne Übergabe: schriftlich bis Mittwoch 3. Februar, nicht mehr am Donnerstag. Mit
    Übergabe: bis Donnerstag 4. Februar ja, Freitag 5. Februar (12.00 Uhr) offen, Samstag nein. -/
theorem stimmkarte_schriftlich_grenze :
    stimmkarteSchriftlich ⟨2027, 2, 7⟩ ⟨2027, 2, 3⟩ false = .ja ∧ stimmkarteSchriftlich ⟨2027, 2, 7⟩ ⟨2027, 2, 4⟩ false = .nein ∧
      stimmkarteSchriftlich ⟨2027, 2, 7⟩ ⟨2027, 2, 4⟩ true = .ja ∧ stimmkarteSchriftlich ⟨2027, 2, 7⟩ ⟨2027, 2, 5⟩ true = .offen ∧
      stimmkarteSchriftlich ⟨2027, 2, 7⟩ ⟨2027, 2, 6⟩ true = .nein := by
  decide +kernel

/-- Mündlich: am Donnerstag 4. Februar 2027 ja, am Freitag 5. Februar offen, am Samstag 6. Februar nein. -/
theorem stimmkarte_muendlich_grenze :
    stimmkarteMuendlich ⟨2027, 2, 7⟩ ⟨2027, 2, 4⟩ = .ja ∧ stimmkarteMuendlich ⟨2027, 2, 7⟩ ⟨2027, 2, 5⟩ = .offen ∧
      stimmkarteMuendlich ⟨2027, 2, 7⟩ ⟨2027, 2, 6⟩ = .nein := by
  decide +kernel

/-- § 57 Abs 2: Gleich ausgehende Lesarten ergeben ein eindeutiges Ergebnis: bei 100 Stimmberechtigten 60 „ja“ und 10 „nein“ sind eindeutig ja. -/
theorem kundmachung_eindeutig : kundmachungVbg 100 60 10 = .ja := by decide

/-- § 57 Abs 2 (Wortlautfrage): 10 Stimmberechtigte, 3 „ja“, 2 „nein“: die Mehrheit der gültigen Stimmen ist erreicht, die der Stimmberechtigten nicht. -/
theorem kundmachung_spannung : kundmachungVbg 10 3 2 = .offen := by decide

/-- § 2 Abs 1: Vollendung des 16. Lebensjahres bis zum Tag der Frist. Die Bibliotheksregel `vollendetBisAblauf` (VwGH 95/08/0240) setzt die
    Vollendung mit dem Ablauf des Tages vor dem Geburtstag an: Geboren am 10. Februar 2011 gilt am 9. Februar 2027 als vollendet, am 8. Februar nicht. -/
theorem vbg_sechzehn_grenze :
    sechzehnJahreAm ⟨2011, 2, 10⟩ ⟨2027, 2, 8⟩ = false ∧ sechzehnJahreAm ⟨2011, 2, 10⟩ ⟨2027, 2, 9⟩ = true := by
  decide +kernel

/-- § 2 Abs 1 Satz 2: Verlegung am 1. März 2016, Stichtag 1. März 2026 (zehn Jahre) zulässig, 2. März 2026 nicht mehr. -/
theorem auslandsfrist_grenze :
    auslandsfristLandesbuerger .ja .ja ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
      auslandsfristLandesbuerger .ja .ja ⟨2016, 3, 1⟩ ⟨2026, 3, 2⟩ = .nein := by
  decide +kernel

/-- § 11 Abs 2: Zustellung am 4. Jänner 2027: Beginn frühestens am 11. Jänner 2027 (eine Woche danach), das Ende liegt innerhalb von vier
    Monaten. Ein Beginn am 10. Jänner ist zu früh. -/
theorem eintragungsfrist_frueh :
    eintragungsfristZulaessig ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ = .ja ∧ eintragungsfristZulaessig ⟨2027, 1, 4⟩ ⟨2027, 1, 10⟩ = .nein := by
  decide +kernel

/-- § 11 Abs 2, vier Monate: Zustellung am 4. Jänner 2027, die Frist endet spätestens am 4. Mai 2027. Ein Beginn am 10. März 2027 (Ende 4. Mai) ist
    zulässig, ein Beginn am 11. März 2027 (Ende 5. Mai) nicht. -/
theorem eintragungsfrist_spaet :
    eintragungsfristZulaessig ⟨2027, 1, 4⟩ ⟨2027, 3, 10⟩ = .ja ∧ eintragungsfristZulaessig ⟨2027, 1, 4⟩ ⟨2027, 3, 11⟩ = .nein := by
  decide +kernel

/-- § 32 Abs 2: Unterschriften, die am Tag vor der Beschlussfassung eingelangt sind, zählen nicht. -/
theorem vbg_antrag_vor_beschluss : antragsfristRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = .nein := by decide +kernel

/-- § 39 Abs 4: Kenntnis am Samstag 2. Jänner 2027, der 113. Tag (Sonntag 25. April) ist `offen`. -/
example : abstimmungstagVbg ⟨2027, 1, 2⟩ ⟨2027, 4, 25⟩ .nein .nein = .offen := by decide +kernel

/-- § 49 Abs 3: ist der Mittwoch ein Feiertag (6. Jänner 2027, Abstimmung 10. Jänner), verschiebt der Text nichts: am Donnerstag ohne Übergabe `nein`. -/
example : stimmkarteSchriftlich ⟨2027, 1, 10⟩ ⟨2027, 1, 7⟩ false = .nein := by decide +kernel

/-- § 10 Abs 1: Entscheidung innerhalb von vier Wochen nach dem Eingang am Montag 4. Jänner 2027: am 1. Februar 2027 noch rechtzeitig, am 2. Februar
    nicht mehr. -/
theorem entscheidung_vier_wochen :
    entscheidungInnerhalb ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ 28 = .ja ∧ entscheidungInnerhalb ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ 28 = .nein := by
  decide +kernel

/-- § 37 Abs 1: drei Wochen nach dem Ende der Antragsfrist (hier als Ereignis am Montag 4. Jänner 2027 angenommen): am 25. Jänner 2027 rechtzeitig,
    am 26. Jänner nicht mehr. -/
theorem entscheidung_drei_wochen :
    entscheidungInnerhalb ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ 21 = .ja ∧ entscheidungInnerhalb ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ 21 = .nein := by
  decide +kernel

/-- § 9 Abs 2 erster Satz: Bei Rückzug des Antrags wird die Kaution ganz zurückerstattet. -/
theorem kaution_rueckzug : kautionErstattung false true false false = 720 := by decide

/-- § 51 Abs 1: nur eindeutig beantwortete Zettel sind gültig. -/
theorem vbg_gueltig_grenze : gueltig .ja = true ∧ gueltig .beides = false := by decide

end AustrianLawLean.VbgVolksabstG
