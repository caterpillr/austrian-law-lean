import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StmkStrG.Traeger
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Landes-Straßenverwaltungsgesetz 1964: Lärmschutz, Bewilligung, Enteignung und Betretung (§§ 16a, 47 Abs 3, 48 bis 51)

Fassung: RIS, Landesrecht Steiermark, Stichtag 29. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000068.
Geltende Dokumente: § 16a `LST40000923` und § 48 `LST40000953` (seit 5. 7. 2008), § 50 `LST40015417` (seit 1. 1. 2014), § 47
`LST40028095`, § 49 `LST40028098` und § 51 `LST40028096` (seit 17. 7. 2021), § 58b `LST40015420` (seit 1. 1. 2014).

Fassung: RIS, Bundesrecht, Eisenbahn-Enteignungsentschädigungsgesetz (EisbEG), Gesetzesnummer `10001929`: § 18 (`NOR40046976`),
§ 33 (`NOR40046992`). § 58b Abs 2 LStVG verweist auf das EisbEG in der Fassung BGBl. I Nr. 111/2010; an diesem Stichtag galten beide
Dokumente in derselben Fassung wie heute.

Zitate (RIS, Landesrecht Steiermark, Gesetzesnummer 20000068):
* **§ 16a Abs 1:** „Bei der Planung und beim Bau von Landesstraßen ist vorzusorgen, dass Beeinträchtigungen der Nachbarn durch den zu erwartenden Verkehr auf der Landesstraße so weit herabgesetzt werden, als dies durch einen im Hinblick auf den erzielbaren Zweck wirtschaftlich vertretbaren Aufwand erreicht werden kann, sofern nicht die Beeinträchtigung wegen der Art der Nutzung des der Landesstraße benachbarten Geländes zumutbar ist. Subjektive Rechte werden hiedurch nicht begründet.“
* **§ 16a Abs 3 Satz 1:** „In Fällen, in denen mit wirtschaftlich vertretbarem Aufwand durch Maßnahmen nach Abs. 1 und 2 kein entsprechender Erfolg erzielt werden kann, können mit Zustimmung des Eigentümers Grundstücke oder Grundstücksteile vom Land (Landesstraßenverwaltung) nach den Grundsätzen der §§ 48 bis 50, eingelöst werden, sofern durch den zu erwartenden Verkehr auf der Landesstraße die Benützung eines auf diesem Grundstück oder Grundstücksteil bestehenden Gebäudes unzumutbar beeinträchtigt wird.“
* **§ 47 Abs 3 Satz 1:** „Auf Grund der Ergebnisse dieser mündlichen Verhandlung hat bei Straßen gemäß § 7 Abs. 1 Z 1, 2, 2a, 3 und 4 lit. b die Landesregierung, sonst die Gemeinde mit Bescheid die Bedingungen festzusetzen, welche bei der Ausführung der beabsichtigten Straßenbauten vom Standpunkt des öffentlichen Interesses und der mit diesem nicht in Widerspruch stehenden Interessen der Beteiligten zu erfüllen sind.“
* **§ 48 Abs 1 Satz 1:** „Bei Neuanlage, Verlegung und Umbau von Straßen gemäß § 7 Abs. 1 Z 1 bis 4 sowie für die dazugehörigen baulichen Anlagen und für die Erhaltung solcher Straßen und Anlagen besteht ein Anspruch auf Enteignung auf Grund der nach § 47 vorgenommenen Feststellungen unter der Voraussetzung, dass deren Notwendigkeit für die Herstellung und Benützung der Straße für den öffentlichen Verkehr erwiesen ist.“
* **§ 48 Abs 2:** „Für die Neuanlage, die Verlegung, den Umbau und für Zwecke der Erhaltung öffentlicher Interessentenwege kann die Enteignung von der Gemeinde unter den im Abs. 1 angeführten Bedingungen in Anspruch genommen werden.“
* **§ 49 Abs 1:** „… und zwar bei Straßen gemäß § 7 Abs. 1 Z 1, 2, 2a, 3 und 4 lit. b bei der Landesregierung, bei allen anderen Straßen bei der Bezirksverwaltungsbehörde.“
* **§ 49 Abs 2:** „Die Behörde hat die Einleitung des Verfahrens dem zuständigen Grundbuchgericht im Sinne des § 13 Abs. 1 Eisenbahn-Enteignungsentschädigungsgesetz zur Anmerkung anzuzeigen.“
* **§ 50 Abs 2 Satz 1 und 3:** „Das Enteignungserkenntnis hat zugleich eine Bestimmung über die Höhe der Entschädigung zu enthalten.“ … „Insbesondere hat der Wert der besonderen Vorliebe sowie die Werterhöhung, welche der Gegenstand der Enteignung infolge der Anlage der Straße erfährt, bei der Berechnung der Entschädigung außer Betracht zu bleiben.“
* **§ 51 Satz 1 und 2:** „Über Ansuchen der Straßenverwaltung kann die im § 47 Abs. 3 genannte Behörde, um Vorarbeiten für den Bau einer im § 7 Abs. 1 Z 1 bis 5 genannten Straße oder für deren Umgestaltung zu ermöglichen, die Bewilligung erteilen, fremde Grundstücke zu betreten und auf diesen die nötigen Grunduntersuchungen sowie sonstige technische Arbeiten gegen Ersatz des hiedurch verursachten Schadens auszuführen.“ … „entscheidet die Bezirksverwaltungsbehörde.“
* **§ 50 Abs 1 Satz 1:** „Über die Notwendigkeit, den Gegenstand und Umfang der Enteignung entscheidet die im § 49 genannte Behörde unter sinngemäßer Anwendung der Abschnitte I., II., III. A. mit Ausnahme des § 13 Abs. 2, III. C., IV. und VII. Eisenbahn-Enteignungsentschädigungsgesetz, wobei auch auf die Wirtschaftlichkeit der Bauausführung Rücksicht zu nehmen ist.“
* **§ 18 Abs 1 Satz 2 bis 4 EisbEG:** „Eine Berufung gegen die Entscheidung über die Entschädigung ist aber unzulässig. Dem Enteigneten und dem Eisenbahnunternehmen steht es frei, binnen drei Monaten nach Eintritt der Rechtskraft des Enteignungsbescheides die Festsetzung der Entschädigung bei dem zuständigen Landesgericht (Abs. 2) zu begehren. Mit der Anrufung des Gerichtes tritt die verwaltungsbehördliche Entscheidung über die Entschädigung außer Kraft.“
* **§ 18 Abs 2 EisbEG:** „Für die Entscheidung über die Entschädigung ist in erster Instanz das mit der Ausübung der Gerichtsbarkeit in bürgerlichen Rechtssachen betraute Landesgericht zuständig, in dessen Sprengel der Gegenstand der Enteignung liegt.“
* **§ 33 Satz 1 EisbEG:** „Die Leistungsfrist für die vom Eisenbahnunternehmen zu leistende Entschädigung (§§ 8 und 9) beträgt 14 Tage.“

Keine Rechtsauskunft. Siehe README.

Annahme aller Funktionen: Die Straße ist keine Bundesstraße (§ 1 Abs 1 nimmt Bundesstraßen aus).

## Geltungsbeginn

`enteignungsbehoerdeAm` nimmt den Stichtag und sagt `none` vor der modellierten Fassung des § 49 (17. 7. 2021; an diesem Tag wurden auch
§§ 47 und 51 neu gefasst). Die übrigen
Funktionen geben den Inhalt der geltenden Fassung wieder.

Die Anrufung des Gerichts wird für Enteignungsbescheide gerechnet, die ab dem 1. Jänner 2014 rechtskräftig werden (§ 50 in der Fassung
LGBl. Nr. 87/2013). Davor stand in § 50 Abs 3 eine eigene Frist von acht Wochen (Fassung 2012 gelesen, `LST40000955`); Übergangsfälle
sind nicht geprüft, darum ist das Ergebnis davor `offen`. Die übrigen früheren Fassungen sind nicht gelesen. Die Verhandlungsfrist des
§ 47 Abs 1 steht in `AustrianLawLean.StmkStrG.Pflichten`. COVID-Fristenregeln 2020: Berührt die Frist die Zeit vom 22. März bis
30. April 2020, ist nach dem rechnerischen Ende `offen` (die Regeln sind nicht geprüft).

## Lesarten

* **§ 48 Abs 1:** Nach dem VwGH muss bei der Antragstellung ein rechtskräftiger Bescheid nach § 47 Abs 3 vorliegen, und bei
  Gemeindestraßen ist die Verordnung nach § 8 Abs 3 Voraussetzung. Der Wortlaut spricht nur von den ‚nach § 47 vorgenommenen
  Feststellungen‘.
* **Übernommene Bundesstraßen (§ 48 Abs 1 Satz 2):** Für Landesstraßen, die aus den Bundesstraßen übernommen wurden und eine
  Verordnung nach § 4 BStG 1971 hatten, ist der Anspruch ohne Bescheid nach § 47 offen.
* **Verordnung bei Erhaltung:** § 8 Abs 3 nennt die Erhaltung nicht; fehlt dafür bei Gemeinde- oder Begleitstraßen die Verordnung,
  ist das Ergebnis offen.
* **Erhaltung:** § 48 Abs 1 gibt den Anspruch auch für die Erhaltung, § 47 kennt aber nur Neuanlage, Verlegung und Umbau. Ohne Bescheid
  ist der Anspruch für die Erhaltung deshalb offen, nicht verneint.
* **Interessentenwege:** § 47 gilt für sie nicht, Abs 2 verweist dennoch auf die Bedingungen des Abs 1. Ohne Bescheid oder Verordnung ist
  das Ergebnis offen. Die Verordnung nach § 8 Abs 3 wäre hier nur eine Analogie zu dem Rechtssatz über Gemeindestraßen.
* **§ 50 Abs 2:** Die Entschädigung ist nach Sachverständigengutachten zu ermitteln; das Modell zieht vom Schätzwert die besondere Vorliebe
  und die durch die Straße verursachte Werterhöhung ab, soweit sie darin enthalten sind. Die übrigen Grundsätze des EisbEG sind nicht
  gerechnet.
* **§ 18 EisbEG für Landesstraßen (§ 50 Abs 1):** § 18 steht im verwiesenen Abschnitt III. A.; ausgenommen ist dort nur § 13 Abs 2.
  Abschnitt III. B. (Verfahren des Gerichts, §§ 22 ff EisbEG) ist nicht verwiesen; Recht, Frist, Gericht und Wirkung der Anrufung
  stehen aber schon in § 18, und § 33 (verwiesen in III. C.) setzt die dreimonatige Frist des § 18 Abs 1 voraus. Wie das Gericht
  verfährt, ist damit nicht beantwortet.
* **Ende der drei Monate:** Die Frist endet mit dem Tag gleicher Zahl drei Monate nach der Rechtskraft. Ob ein freier Tag am Ende sie
  verschiebt, sagt der Text nicht; das Modell rechnet `offen` zwischen rechnerischem und verschobenem Ende. Welcher Tag bei einer
  Eingabe per Post zählt (Aufgabe oder Einlangen), ist nicht geprüft: Die Eingabe `angerufen` ist der Tag, der dafür zählt.
* **§ 51 Satz 2:** Über Einwendungen gegen die Zulässigkeit entscheidet die Bezirksverwaltungsbehörde nur bei Straßen der Z 1, 2, 2a und 3;
  für die anderen Gattungen sagt der Satz dazu nichts.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 29. 12. 2026: § 16a 3 Treffer, § 47 67 Treffer (die 50 neuesten gelesen), § 48 36, § 50 30 Treffer (alle
gesichtet). Am 30. 12. 2026 zusätzlich zur Entschädigung: VwGH zur Norm § 50 des Gesetzes (30 Treffer, die Rechtssätze zu
Verweis und Gerichtszuständigkeit gelesen) und Volltextsuchen bei der Justiz (je 0 Treffer zum Verweis auf § 18 EisbEG). VfGH und LVwG
nicht abgefragt.
* **VwGH 19. 12. 1996, 96/06/0202** (`ECLI:AT:VWGH:1996:1996060202.X02`): § 50 Abs 1 verweist statisch auf das EisbEG, damals in der
  Stammfassung; seit LGBl. Nr. 60/2008 nennt § 58b Abs 2 die Fassung des Bundesgesetzes.
* **VwGH 31. 1. 2008, 2007/06/0283** (`ECLI:AT:VWGH:2008:2007060283.X02`): Die Höhe der Entschädigung gehört vor die Gerichte (zur
  damaligen Regelung des § 50 Abs 3), nicht vor den VwGH.
* **VwGH 16. 10. 2014, Ro 2014/06/0041** (`ECLI:AT:VWGH:2014:RO2014060041.J01`): § 16a begründet keine subjektiven Rechte des Nachbarn.
* **VwGH 12. 10. 1995, 94/06/0248** (`ECLI:AT:VWGH:1995:1994060248.X04`): Bei der Antragstellung auf Enteignung muss ein rechtskräftiger
  Bewilligungsbescheid nach § 47 Abs 3 vorliegen.
* **VwGH 20. 5. 1998, 96/06/0217** (`ECLI:AT:VWGH:1998:1996060217.X09`): Die Verordnung nach § 8 Abs 3 ist Voraussetzung des
  Bewilligungs- und des Enteignungsverfahrens; (`…X08`) beansprucht werden dürfen nur die für die Baumaßnahme selbst erforderlichen
  Grundstücks- oder Gebäudeteile.
* **VwGH 26. 6. 2008, 2006/06/0327** (`ECLI:AT:VWGH:2008:2006060327.X01`): Die Notwendigkeit des Straßenprojekts wird im Verfahren nach
  § 47 Abs 3 geprüft; im Enteignungsverfahren im Allgemeinen nur mehr die Notwendigkeit der beantragten Flächen.
* **VwGH 7. 12. 2011, 2010/06/0217** (`ECLI:AT:VWGH:2011:2010060217.X02`): Die Bewilligung nach § 47 setzt kein Eigentum an den Flächen
  voraus.
* **VwGH 4. 8. 2015, Ro 2014/06/0010** (`ECLI:AT:VWGH:2015:RO2014060010.J03`): Eine Rückübereignung erfüllt Art 5 StGG, indem die
  Enteignungsbehörde den Enteignungsbescheid rückwirkend aufhebt (nicht gerechnet).
* **VwGH 28. 2. 2006, 2004/06/0128** (`ECLI:AT:VWGH:2006:2004060128.X01`): Partei im Bewilligungsverfahren sind von Enteignung oder
  Eingriffen in dingliche Rechte Betroffene und unmittelbar angrenzende Eigentümer, deren Interessen beeinträchtigt werden können.

## Befunde

* **Für die Erhaltung einer Landesstraße schließt ein fehlender Bescheid den Anspruch nicht aus (`erhaltung_nein_nur_ohne_notwendigkeit`).**
* **Vorliebe und Werterhöhung zählen nicht (`vorliebe_unerheblich`).**
* **Die Höhe der Entschädigung kommt binnen drei Monaten vor das Landesgericht (`anrufung_grenze_2026`).**

## Nicht modelliert

* @nicht-modelliert 20000068/p16a@LST40000923/abs4: Die Abs 1 bis 3 gelten auch für bestehende Landesstraßen; das Modell unterscheidet nicht
* @nicht-modelliert 20000068/p16a@LST40000923/abs5: Ersatzmaßnahmen in der Umgebung (‚können‘)
* @nicht-modelliert 20000068/p16a@LST40000923/abs6: Bedachtnahme auf Aktionspläne, ohne Maßstab
* @nicht-modelliert 20000068/p48@LST40000953/abs1/satz3: Aufzählung der Rechte, die durch Enteignung beansprucht werden können (‚kann‘)
* @nicht-modelliert 20000068/p48@LST40000953/abs1/satz4: Aufzählung der Verwendungen der zu erwerbenden Grundstücke
* @nicht-modelliert 20000068/p48@LST40000953/abs1/strich1-3: die einzelnen Verwendungen dieser Aufzählung
* @nicht-modelliert 20000068/p48@LST40000953/abs2/satz2: Novellenvermerk des RIS, kein Normtext
* @nicht-modelliert 20000068/p51@LST40028096/t1/satz3: Novellenvermerk des RIS, kein Normtext
* @nicht-modelliert 20000068/p47@LST40028095/abs3/satz5: Novellenvermerk des RIS (‚Anm‘), kein Normtext
* Das Verfahren nach den verwiesenen Abschnitten des EisbEG außer § 18 Abs 1 und 2 und § 33 Satz 1 (etwa die Kosten nach § 44, die
  Verzugszinsen des § 33 Satz 3, das gerichtliche Verfahren).
* @nicht-modelliert 20000068/p50@LST40015417/abs3: entfallen
* @nicht-modelliert 20000068/p50@LST40015417/abs4: entfallen
* @nicht-modelliert 20000068/p50@LST40015417/abs5: entfallen
* Die Rückübereignung (vgl `AustrianLawLean.StmkStrG.Enteignung`; nach VwGH 96/06/0217 besteht bei Wegfall des Zwecks ein Anspruch
  unmittelbar aus der Verfassung, außer aus dem Enteignungsbescheid ist ein anderer Enteignungszweck ableitbar).
-/

-- Modultabelle: §§ 16a, 47 Abs 3, 48 bis 51 Stmk. Landes-Straßenverwaltungsgesetz 1964 (Lärmschutz an Landesstraßen, Straßenbaubewilligung, Enteignung, Entschädigung, Gerichtsweg nach § 18 EisbEG, Betretung) | `erhaltung_nein_nur_ohne_notwendigkeit`, `vorliebe_unerheblich`, `anrufung_grenze_2026`

namespace AustrianLawLean.StmkStrG.Enteignungsverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StmkStrG.Traeger (Gattung giltAb2021)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## § 16a: Beeinträchtigung der Nachbarn an Landesstraßen -/

/-- **§ 16a Abs 1 Satz 1**: Ist bei Planung und Bau einer Landesstraße gegen die Beeinträchtigung vorzusorgen? Nicht, wenn sie wegen der
    Nutzung des benachbarten Geländes zumutbar ist; sonst so weit, wie es mit wirtschaftlich vertretbarem Aufwand geht.
    @key 20000068/p16a@LST40000923/abs1/satz1 -/
def vorsorgePflicht (zumutbarWegenNutzung wirtschaftlichVertretbar : Wertung) : Wertung :=
  und (nicht zumutbarWegenNutzung) wirtschaftlichVertretbar

/-- **§ 16a Abs 1 Satz 2**: Hat ein Nachbar daraus ein subjektives Recht? Ausgewiesen: gibt nur den Satz wieder, keine Rechnung.
    @key 20000068/p16a@LST40000923/abs1/satz2 -/
def nachbarrechtAusVorsorge : Bool := false

/-- **§ 16a Abs 2**: Darf die Vorsorge durch eine Maßnahme auf fremdem Grund erfolgen? Mit Zustimmung des Eigentümers und gesicherter
    Erhaltung.
    @key 20000068/p16a@LST40000923/abs2 -/
def massnahmeAufFremdemGrund (zustimmungEigentuemer erhaltungGesichert : Bool) : Bool := zustimmungEigentuemer && erhaltungGesichert

/-- Voraussetzungen der Einlösung nach § 16a Abs 3. -/
structure Einloesung where
  /-- Mit wirtschaftlich vertretbarem Aufwand ist durch Maßnahmen nach Abs 1 und 2 kein entsprechender Erfolg zu erzielen. -/
  massnahmenOhneErfolg : Wertung
  zustimmungEigentuemer : Bool
  /-- Auf dem Grundstück besteht ein Gebäude. -/
  gebaeudeBesteht : Bool
  /-- Dessen Benützung wird durch den Verkehr oder durch Bauten der Landesstraße unzumutbar beeinträchtigt. -/
  unzumutbarBeeintraechtigt : Wertung

/-- **§ 16a Abs 3**: Darf das Land das Grundstück einlösen? Fehlt eine Voraussetzung, nein; sonst offen (‚können‘).
    @key 20000068/p16a@LST40000923/abs3 -/
def einloesbar (e : Einloesung) : Wertung :=
  und e.massnahmenOhneErfolg
    (und (ofBool (e.zustimmungEigentuemer && e.gebaeudeBesteht)) (und e.unzumutbarBeeintraechtigt offen))

/-- Muster: Lärm lässt sich nicht wirtschaftlich abschirmen, Eigentümer stimmt zu, Haus unzumutbar beeinträchtigt. -/
def musterEinloesung : Einloesung := ⟨ja, true, true, ja⟩

example : vorsorgePflicht nein ja = ja := by decide
example : vorsorgePflicht ja ja = nein := by decide
example : vorsorgePflicht nein offen = offen := by decide
example : massnahmeAufFremdemGrund true true = true := by decide
example : massnahmeAufFremdemGrund true false = false := by decide
example : einloesbar musterEinloesung = offen := by decide
example : einloesbar { musterEinloesung with zustimmungEigentuemer := false } = nein := by decide
example : einloesbar { musterEinloesung with gebaeudeBesteht := false } = nein := by decide
example : einloesbar { musterEinloesung with unzumutbarBeeintraechtigt := nein } = nein := by decide
example : einloesbar { musterEinloesung with massnahmenOhneErfolg := nein } = nein := by decide

/-! ## § 47 Abs 3 und § 49: Behörden -/

/-- Behörden des Verfahrens. -/
inductive Behoerde where
  | landesregierung | gemeinde | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- **§ 47 Abs 3 Satz 1**: Wer setzt die Bedingungen für den Straßenbau mit Bescheid fest? Interessentenwege fallen nicht unter § 47
    (`none`).
    @key 20000068/p47@LST40028095/abs3/satz1 -/
def bewilligungsbehoerde : Gattung → Option Behoerde
  | .landesstrasse | .eisenbahnZufahrt | .zufahrt | .konkurrenz | .begleitstrasse => some .landesregierung
  | .gemeindestrasse => some .gemeinde
  | .interessentenweg => none

/-- **§ 49 Abs 1**: Bei welcher Behörde ist um die Enteignung anzusuchen? Interessentenwege sind ‚alle anderen Straßen‘.
    @key 20000068/p49@LST40028098/abs1 -/
def enteignungsbehoerde : Gattung → Behoerde
  | .landesstrasse | .eisenbahnZufahrt | .zufahrt | .konkurrenz | .begleitstrasse => .landesregierung
  | .gemeindestrasse | .interessentenweg => .bezirksverwaltungsbehoerde

/-- `enteignungsbehoerde` zum Stichtag; `none` vor dem 17. 7. 2021. -/
def enteignungsbehoerdeAm (tag : Datum) (g : Gattung) : Option Behoerde :=
  if Datum.lt tag giltAb2021 then none else some (enteignungsbehoerde g)

/-- Bei Gemeindestraßen (nicht Begleitstraßen) setzt die Gemeinde die Bedingungen fest, die Enteignung läuft aber bei der
    Bezirksverwaltungsbehörde. Ausgewiesen: folgt unmittelbar aus den Definitionen. -/
theorem gemeindestrasse_zwei_behoerden :
    bewilligungsbehoerde .gemeindestrasse = some .gemeinde ∧ enteignungsbehoerde .gemeindestrasse = .bezirksverwaltungsbehoerde :=
  ⟨rfl, rfl⟩

example : bewilligungsbehoerde .begleitstrasse = some .landesregierung := by decide
example : bewilligungsbehoerde .interessentenweg = none := by decide
example : enteignungsbehoerde .interessentenweg = .bezirksverwaltungsbehoerde := by decide
example : enteignungsbehoerdeAm ⟨2021, 7, 16⟩ .zufahrt = none := by decide
example : enteignungsbehoerdeAm ⟨2021, 7, 17⟩ .zufahrt = some .landesregierung := by decide

/-- **§ 47 Abs 3**: Parteistellung im Bewilligungsverfahren (VwGH 2004/06/0128): von Enteignung oder Eingriff in dingliche Rechte
    betroffen, oder unmittelbar angrenzend mit beeinträchtigbaren Interessen. `none`: der Rechtssatz sagt nichts.
    @key 20000068/p47@LST40028095/abs3/satz1 -/
def parteistellung (vonEnteignungOderDinglichemEingriffBetroffen unmittelbarAngrenzend : Bool) (interessenBeeintraechtigbar : Wertung) :
    Option Wertung :=
  if vonEnteignungOderDinglichemEingriffBetroffen then some ja
  else if unmittelbarAngrenzend then some interessenBeeintraechtigbar else none

example : parteistellung true false nein = some ja := by decide
example : parteistellung false true ja = some ja := by decide
example : parteistellung false true nein = some nein := by decide
example : parteistellung false false ja = none := by decide

/-! ## § 48: Enteignungsanspruch -/

/-- Wofür nach § 48 enteignet werden soll: Neuanlage, Verlegung oder Umbau (`bau`) oder Erhaltung. -/
inductive Anlass where
  | bau | erhaltung
  deriving DecidableEq, Repr

/-- Lage bei der Antragstellung auf Enteignung. -/
structure Antrag where
  gattung : Gattung
  anlass : Anlass
  /-- Ein rechtskräftiger Bescheid nach § 47 Abs 3 liegt vor. -/
  bewilligungRechtskraeftig : Bool
  /-- Die Verordnung nach § 8 Abs 3 liegt vor (nur für Gemeindestraßen und Interessentenwege bedeutsam). -/
  verordnung : Bool
  /-- Die Notwendigkeit der Enteignung für die Herstellung und Benützung der Straße ist erwiesen. -/
  notwendigkeitErwiesen : Wertung
  /-- Als Landesstraße aus den Bundesstraßen übernommen, mit früherer Verordnung nach § 4 BStG 1971 (§ 48 Abs 1 Satz 2). -/
  uebernommeneBundesstrasse : Bool

/-- Ist die Verordnung nach § 8 Abs 3 Voraussetzung (VwGH 96/06/0217, zu Gemeindestraßen)? -/
def brauchtVerordnung : Gattung → Bool
  | .gemeindestrasse | .begleitstrasse => true
  | .landesstrasse | .eisenbahnZufahrt | .zufahrt | .konkurrenz | .interessentenweg => false

/-- Steht schon fest, dass eine Voraussetzung fehlt: der Bescheid beim Straßenbau (außer bei Interessentenwegen) oder die nötige
    Verordnung? -/
def voraussetzungFehltFeststehend (a : Antrag) : Bool :=
  (a.anlass == .bau && a.gattung != .interessentenweg && !a.bewilligungRechtskraeftig &&
      !(a.gattung == .landesstrasse && a.uebernommeneBundesstrasse)) ||
    (a.anlass == .bau && brauchtVerordnung a.gattung && !a.verordnung)

/-- Lässt das Gesetz offen, ob das Fehlende nötig ist: Bescheid bei Erhaltung oder Interessentenweg, Verordnung beim
    Interessentenweg? -/
def voraussetzungUngeklaert (a : Antrag) : Bool :=
  (!a.bewilligungRechtskraeftig && (a.anlass == .erhaltung || a.gattung == .interessentenweg)) ||
    (a.gattung == .interessentenweg && !a.verordnung) ||
    (a.anlass == .erhaltung && brauchtVerordnung a.gattung && !a.verordnung) ||
    (!a.bewilligungRechtskraeftig && a.gattung == .landesstrasse && a.uebernommeneBundesstrasse)

/-- **§ 48 Abs 1 Satz 1 und 2 und Abs 2**: Besteht Anspruch auf Enteignung (bei Interessentenwegen: kann die Gemeinde sie beanspruchen)?
    Fehlt eine feststehende Voraussetzung, nein; sonst hängt es an der erwiesenen Notwendigkeit, in den ungeklärten Fällen höchstens offen.
    @key 20000068/p48@LST40000953/abs1/satz1
    @key 20000068/p48@LST40000953/abs1/satz2
    @key 20000068/p48@LST40000953/abs2 -/
def enteignungsanspruch (a : Antrag) : Wertung :=
  und (ofBool (!voraussetzungFehltFeststehend a))
    (und a.notwendigkeitErwiesen (if voraussetzungUngeklaert a then offen else ja))

/-- Bei der Erhaltung einer Landesstraße ist der Anspruch nur dann verneint, wenn die Notwendigkeit verneint ist, mit oder ohne
    Bescheid. -/
theorem erhaltung_nein_nur_ohne_notwendigkeit (a : Antrag) (h : a.anlass = .erhaltung) (hg : a.gattung = .landesstrasse) :
    enteignungsanspruch a = nein ↔ a.notwendigkeitErwiesen = nein := by
  obtain ⟨g, z, b, v, n, u⟩ := a
  subst h hg
  cases b <;> cases v <;> cases n <;> cases u <;> decide

/-- Muster: Neubau einer Landesstraße mit rechtskräftiger Bewilligung, Notwendigkeit erwiesen. -/
def musterAntrag : Antrag := ⟨.landesstrasse, .bau, true, false, ja, false⟩

example : enteignungsanspruch musterAntrag = ja := by decide
example : enteignungsanspruch { musterAntrag with bewilligungRechtskraeftig := false } = nein := by decide
example : enteignungsanspruch { musterAntrag with notwendigkeitErwiesen := nein } = nein := by decide
example : enteignungsanspruch { musterAntrag with notwendigkeitErwiesen := offen } = offen := by decide
example : enteignungsanspruch { musterAntrag with gattung := .gemeindestrasse } = nein := by decide
example : enteignungsanspruch { musterAntrag with gattung := .gemeindestrasse, verordnung := true } = ja := by decide
example : enteignungsanspruch { musterAntrag with anlass := .erhaltung, bewilligungRechtskraeftig := false } = offen := by decide
example : enteignungsanspruch { musterAntrag with anlass := .erhaltung } = ja := by decide
example : enteignungsanspruch { musterAntrag with gattung := .gemeindestrasse, anlass := .erhaltung } = offen := by decide
example : enteignungsanspruch { musterAntrag with bewilligungRechtskraeftig := false, uebernommeneBundesstrasse := true } = offen := by
  decide
example : enteignungsanspruch { musterAntrag with gattung := .interessentenweg, verordnung := true } = ja := by decide
example : enteignungsanspruch { musterAntrag with gattung := .interessentenweg } = offen := by decide
example : enteignungsanspruch { musterAntrag with gattung := .interessentenweg, verordnung := true, bewilligungRechtskraeftig := false } =
    offen := by decide

/-! ## §§ 49 und 50: Antrag, Umfang und Entschädigung -/

/-- Beilagen des Enteignungsantrags. -/
structure Beilagen where
  plaene : Bool
  verzeichnisBetroffene : Bool
  dinglicheRechte : Bool
  flaechenausmass : Bool
  grundbuchauszuege : Bool

/-- **§ 49 Abs 1**: Ist der Antrag mit allen genannten Unterlagen belegt? (‚sonstige Behelfe‘ sind nicht weiter geprüft.)
    @key 20000068/p49@LST40028098/abs1 -/
def antragBelegt (b : Beilagen) : Bool :=
  b.plaene && b.verzeichnisBetroffene && b.dinglicheRechte && b.flaechenausmass && b.grundbuchauszuege

/-- **§ 49 Abs 2**: Ist die Anzeigepflicht erfüllt? Ist das Verfahren eingeleitet, muss die Behörde es dem Grundbuchgericht angezeigt haben.
    @key 20000068/p49@LST40028098/abs2 -/
def anzeigePflichtErfuellt (verfahrenEingeleitet angezeigt : Bool) : Bool := !verfahrenEingeleitet || angezeigt

/-- **§ 50 Abs 1 Satz 2**: Wurde richtig vorgegangen? Dient das Grundstück öffentlichen Zwecken, braucht es das Einvernehmen mit der
    zuständigen Behörde.
    @key 20000068/p50@LST40015417/abs1/satz5 -/
def einvernehmenGewahrt (grundstueckDientOeffentlichenZwecken einvernehmenHergestellt : Bool) : Bool :=
  !grundstueckDientOeffentlichenZwecken || einvernehmenHergestellt

/-- **§ 50 Abs 2 Satz 1 und 2**: Bestimmt das Enteignungserkenntnis die Entschädigung wie verlangt: zugleich die Höhe der Entschädigung, auf Grund der Schätzung
    beeideter, unparteiischer Sachverständiger.
    @key 20000068/p50@LST40015417/abs2/satz1
    @key 20000068/p50@LST40015417/abs2/satz2 -/
def erkenntnisBestimmtEntschaedigung (bestimmtEntschaedigung sachverstaendigeBeeidet sachverstaendigeUnparteiisch : Bool) : Bool :=
  bestimmtEntschaedigung && sachverstaendigeBeeidet && sachverstaendigeUnparteiisch

/-- **§ 50 Abs 1** (VwGH 96/06/0217): Hält sich die beantragte Fläche (Quadratmeter) im Rahmen der für die Baumaßnahme
    erforderlichen? Nur diese eine Schranke (Rechtsprechung, kein eigener Satz), nicht die übrige Zulässigkeit. -/
def flaecheImErforderlichen (beantragt erforderlich : Nat) : Bool := decide (beantragt ≤ erforderlich)

/-- **§ 50 Abs 2 Satz 3**: Der für die Entschädigung maßgebliche Wert in Cent: der Schätzwert ohne die darin enthaltene besondere Vorliebe
    und ohne die Werterhöhung durch die Straße. Sind beide zusammen größer als der Schätzwert (unmögliche Eingabe), `none`.
    @key 20000068/p50@LST40015417/abs2/satz3 -/
def massgeblicherWert (schaetzwert vorliebe werterhoehungDurchStrasse : Nat) : Option Nat :=
  if vorliebe + werterhoehungDurchStrasse ≤ schaetzwert then some (schaetzwert - vorliebe - werterhoehungDurchStrasse) else none

/-- Vorliebe und Werterhöhung ändern den maßgeblichen Wert nicht, gleich wie hoch sie sind. -/
theorem vorliebe_unerheblich (wert v e : Nat) : massgeblicherWert (wert + v + e) v e = some wert := by
  unfold massgeblicherWert
  split
  · congr 1; omega
  · omega

example : massgeblicherWert (10000000 + 500000 + 300000) 500000 300000 = some 10000000 := vorliebe_unerheblich _ _ _
example : massgeblicherWert 10800000 500000 300000 = some 10000000 := by decide
example : massgeblicherWert 800000 500000 300000 = some 0 := by decide
example : massgeblicherWert 799999 500000 300000 = none := by decide
example : antragBelegt ⟨true, true, true, true, true⟩ = true := by decide
example : antragBelegt ⟨true, true, true, true, false⟩ = false := by decide
example : anzeigePflichtErfuellt true false = false := by decide
example : anzeigePflichtErfuellt true true = true := by decide
example : anzeigePflichtErfuellt false false = true := by decide
example : einvernehmenGewahrt true false = false := by decide
example : einvernehmenGewahrt false false = true := by decide
example : einvernehmenGewahrt true true = true := by decide
example : erkenntnisBestimmtEntschaedigung true true true = true := by decide
example : erkenntnisBestimmtEntschaedigung false true true = false := by decide
example : erkenntnisBestimmtEntschaedigung true false true = false := by decide
example : erkenntnisBestimmtEntschaedigung true true false = false := by decide
example : flaecheImErforderlichen 200 200 = true := by decide
example : flaecheImErforderlichen 201 200 = false := by decide

/-! ## § 50 Abs 1 mit §§ 18 und 33 EisbEG: Entschädigung vor Gericht und Leistungsfrist -/

/-- Seit diesem Tag verweist § 50 Abs 1 auf § 18 EisbEG (LGBl. Nr. 87/2013). -/
def anrufungAb : Datum := ⟨2014, 1, 1⟩

/-- Rechnerisches Ende der drei Monate ab der Rechtskraft des Enteignungsbescheides. -/
def anrufungsfristEnde (rechtskraft : Datum) : Datum := Datum.plusMonate rechtskraft 3

/-- Berührt die Frist die Zeit der COVID-Fristenregeln vom 22. März bis 30. April 2020? -/
def covidBeruehrt (beginn ende : Datum) : Bool := Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- **§ 50 Abs 1 Satz 1 mit § 18 Abs 1 Satz 3 EisbEG**: Wird die Festsetzung der Entschädigung beim Landesgericht rechtzeitig begehrt?
    `ja` bis zum Ende der drei Monate, `nein` nach dem auf den Werktag verschobenen Ende, dazwischen `offen`. Vor dem 1. Jänner 2014,
    vor der Rechtskraft und bei berührten COVID-Regeln nach dem Ende `offen`.
    @key 20000068/p50@LST40015417/abs1/satz1
    @key 20000068/p50@LST40015417/abs1/satz2
    @key 20000068/p50@LST40015417/abs1/satz3
    @key 20000068/p50@LST40015417/abs1/satz4 -/
def anrufungRechtzeitig (rechtskraft angerufen : Datum) : Wertung :=
  if Datum.lt rechtskraft anrufungAb || Datum.lt angerufen rechtskraft then offen
  else if covidBeruehrt rechtskraft (anrufungsfristEnde rechtskraft) && Datum.lt (anrufungsfristEnde rechtskraft) angerufen then offen
  else rechtzeitigMitOderOhneVerschiebung (anrufungsfristEnde rechtskraft) angerufen

/-- **§ 18 Abs 1 Satz 4 EisbEG**: Gilt die Entschädigung aus dem Bescheid noch? Mit der Anrufung des Gerichts tritt sie außer Kraft,
    ohne Anrufung nennt der Satz nichts Gegenteiliges (`offen`). -/
def bescheidEntschaedigungGilt (gerichtAngerufen : Bool) : Wertung := if gerichtAngerufen then nein else offen

/-- **§ 33 Satz 1 und 2 EisbEG**: Leistet der Zahlungspflichtige rechtzeitig? 14 Tage ab dem Beginn der Leistungsfrist (ungenützter
    Ablauf der Anrufungsfrist, Rechtskraft der Gerichtsentscheidung oder Vergleich; der Tag ist Eingabe). -/
def leistungRechtzeitig (beginn geleistet : Datum) : Wertung :=
  if Datum.lt beginn anrufungAb then offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusTage beginn 14) geleistet

/-- Beispiel: Rechtskraft Montag, 2. März 2026; drei Monate bis Dienstag, 2. Juni 2026. -/
theorem anrufung_grenze_2026 :
    anrufungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = ja ∧ anrufungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = nein := by
  decide +kernel

/-- Ende am Sonntag, 14. Juni 2026: am Montag danach `offen`, am Dienstag `nein`. -/
example : anrufungRechtzeitig ⟨2026, 3, 14⟩ ⟨2026, 6, 14⟩ = ja ∧ anrufungRechtzeitig ⟨2026, 3, 14⟩ ⟨2026, 6, 15⟩ = offen ∧
    anrufungRechtzeitig ⟨2026, 3, 14⟩ ⟨2026, 6, 16⟩ = nein := by decide +kernel
/-- Vor 2014 und vor der Rechtskraft nichts entschieden. -/
example : anrufungRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = offen ∧ anrufungRechtzeitig ⟨2014, 1, 1⟩ ⟨2014, 1, 2⟩ = ja ∧
    anrufungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = offen ∧ anrufungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = ja := by decide +kernel
/-- COVID 2020: Rechtskraft 3. Februar 2020, Ende 3. Mai 2020; danach `offen`. Rechtskraft 1. Mai 2020 ist nicht berührt. -/
example : anrufungRechtzeitig ⟨2020, 2, 3⟩ ⟨2020, 6, 1⟩ = offen ∧ anrufungRechtzeitig ⟨2020, 5, 1⟩ ⟨2020, 8, 4⟩ = nein := by
  decide +kernel
/-- Beginn 22. Dezember 2019 (Ende 22. März 2020) ist berührt, 21. Dezember 2019 nicht. -/
example : anrufungRechtzeitig ⟨2019, 12, 22⟩ ⟨2020, 6, 1⟩ = offen ∧ anrufungRechtzeitig ⟨2019, 12, 20⟩ ⟨2020, 6, 1⟩ = nein := by
  decide +kernel
example : bescheidEntschaedigungGilt true = nein ∧ bescheidEntschaedigungGilt false = offen := by decide
example : leistungRechtzeitig ⟨2026, 6, 3⟩ ⟨2026, 6, 17⟩ = ja ∧ leistungRechtzeitig ⟨2026, 6, 3⟩ ⟨2026, 6, 18⟩ = nein ∧
    leistungRechtzeitig ⟨2013, 12, 1⟩ ⟨2013, 12, 2⟩ = offen := by decide +kernel

/-! ## § 51: Betretungsbewilligung -/

/-- **§ 51 Satz 1**: Die Bewilligung, fremde Grundstücke für Vorarbeiten zu betreten, kann nur auf Ansuchen der Straßenverwaltung erteilt
    werden.
    @key 20000068/p51@LST40028096/t1/satz1 -/
def betretungErteilbar (ansuchenStrassenverwaltung : Bool) (fuerVorarbeiten : Bool) : Wertung :=
  und (ofBool (ansuchenStrassenverwaltung && fuerVorarbeiten)) offen

/-- **§ 51 Satz 1**: Zuständig ist die in § 47 Abs 3 genannte Behörde, für alle Gattungen der Z 1 bis 5 (‚sonst die Gemeinde‘). -/
def betretungsbehoerde : Gattung → Behoerde
  | .landesstrasse | .eisenbahnZufahrt | .zufahrt | .konkurrenz | .begleitstrasse => .landesregierung
  | .gemeindestrasse | .interessentenweg => .gemeinde

/-- **§ 51 Satz 2**: Wer entscheidet über Einwendungen gegen die Zulässigkeit einer Handlung?
    @key 20000068/p51@LST40028096/t1/satz2 -/
def zulaessigkeitEinwendung : Gattung → Option Behoerde
  | .landesstrasse | .eisenbahnZufahrt | .zufahrt | .konkurrenz => some .bezirksverwaltungsbehoerde
  | _ => none

/-- **§ 51 Satz 2**: Über die Höhe der Schadloshaltung entscheidet die Bezirksverwaltungsbehörde. Ausgewiesen: gibt nur den Satz wieder.
    @key 20000068/p51@LST40028096/t1/satz2 -/
def schadenshoeheBehoerde : Behoerde := .bezirksverwaltungsbehoerde

/-- **§ 51 Satz 1**: Ist der verursachte Schaden zu ersetzen? Ausgewiesen: gibt nur den Satz wieder. -/
def schadenErsatzpflicht (schadenVerursacht : Bool) : Bool := schadenVerursacht

/-- **§ 51 Satz 3**: Wurde richtig vorgegangen? Dient das Grundstück dem Eisenbahn- oder Luftverkehr oder militärischen Zwecken, braucht es
    das Einvernehmen mit der jeweiligen Behörde.
    Im RIS-Text steht dieser Satz ohne Leerzeichen am zweiten und zählt dort mit ihm.
    @key 20000068/p51@LST40028096/t1/satz2 -/
def betretungEinvernehmenGewahrt (dientEisenbahnLuftfahrtOderMilitaer einvernehmenHergestellt : Bool) : Bool :=
  !dientEisenbahnLuftfahrtOderMilitaer || einvernehmenHergestellt

example : betretungErteilbar true true = offen := by decide
example : betretungErteilbar false true = nein := by decide
example : betretungErteilbar true false = nein := by decide
example : betretungsbehoerde .interessentenweg = .gemeinde := by decide
example : betretungsbehoerde .zufahrt = .landesregierung := by decide
example : zulaessigkeitEinwendung .konkurrenz = some .bezirksverwaltungsbehoerde := by decide
example : zulaessigkeitEinwendung .gemeindestrasse = none := by decide
example : schadenshoeheBehoerde = .bezirksverwaltungsbehoerde := by decide
example : schadenErsatzpflicht true = true := by decide
example : schadenErsatzpflicht false = false := by decide
example : betretungEinvernehmenGewahrt true false = false := by decide
example : betretungEinvernehmenGewahrt true true = true := by decide
example : betretungEinvernehmenGewahrt false false = true := by decide
example : nachbarrechtAusVorsorge = false := by decide

/-- Ränder der COVID-Regeln (30. April und 22. März), Ende der Frist am Ende selbst und Beginn der Leistungsfrist am 1. Jänner 2014. -/
example : anrufungRechtzeitig ⟨2020, 4, 30⟩ ⟨2020, 8, 4⟩ = offen ∧ anrufungRechtzeitig ⟨2020, 2, 3⟩ ⟨2020, 5, 3⟩ = ja ∧
    leistungRechtzeitig ⟨2014, 1, 1⟩ ⟨2014, 1, 2⟩ = ja ∧ covidBeruehrt ⟨2020, 1, 1⟩ ⟨2020, 3, 22⟩ = true ∧
    covidBeruehrt ⟨2020, 1, 1⟩ ⟨2020, 3, 21⟩ = false := by decide +kernel

end AustrianLawLean.StmkStrG.Enteignungsverfahren
