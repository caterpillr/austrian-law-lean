import AustrianLawLean.Grundlagen.Wertung

/-!
# Krankenanstalten: Aufnahme, Entlassung und Wartezeit (§§ 5a, 22, 24 KAKuG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Krankenanstalten- und Kuranstaltengesetz (KAKuG,
Gesetzesnummer 10010285): § 5a (`NOR40203839`), § 22 (`NOR40134463`), § 24 (`NOR40211928`), § 40 (`NOR40211933`). Eine kundgemachte
künftige Fassung gibt es nicht (Abfrage aller drei Paragraphen mit Fassungsdatum 1. Jänner 2027 und
1. Jänner 2030 liefert dieselben Dokumentnummern). Das KAKuG ist ein Grundsatzgesetz des Bundes (Art 12 B-VG); die Länder erlassen die Ausführungsgesetze
(Landeskrankenanstaltengesetze). Hier wird nur der Wortlaut des Bundesgesetzes modelliert; wo er die
Landesgesetzgebung bindet („Durch die Landesgesetzgebung sind die Träger … zu verpflichten“), ist das Ergebnis die
Vorgabe an die Länder, nicht schon das Recht in einem Land.

**Öffentliche und private Spitäler:** §§ 22 und 24 stehen im Hauptstück C, „Besondere Bestimmungen für öffentliche
Krankenanstalten“. Für private gelten sie nur, soweit § 40 Abs 1 sie nennt: § 22 Abs 2 bis 4 allein für Häuser einer
Gebietskörperschaft in Ländern ohne ausreichend viele öffentliche Spitäler (lit a, ein Auftrag an das Land), § 24 Abs 1 Satz 2 und 3, Abs 2 und 4
allgemein (lit c). Gemeinnützig ist ein Haus nach § 16 Abs 1 lit b nur, wenn es jeden aufnimmt, der es braucht, soweit seine
Einrichtungen es erlauben. In privaten Psychiatrien gelten nach § 41 auch §§ 37 bis 40, also § 38f: „Die §§ 22 und 24 finden insoweit Anwendung, als sich
nicht aus dem Unterbringungsgesetz anderes ergibt.“ Ob §§ 22 und 24 dort damit ganz gelten oder nur im Rahmen des § 40, ist unklar.
Das Modell rechnet private Häuser nur nach § 40. Erste ärztliche Hilfe schuldet jedes Spital (§ 23 Abs 1, siehe `KAKuG/Spitalsaufenthalt.lean`).

Zitate:
* **§ 22 Abs 1 Satz 1 KAKuG:** „Pfleglinge können nur durch die Anstaltsleitung auf Grund der Untersuchung durch
  den hiezu bestimmten Anstaltsarzt aufgenommen werden.“
* **§ 22 Abs 2 KAKuG:** „Die Aufnahme von Pfleglingen ist auf anstaltsbedürftige Personen und auf Personen, die
  sich einem operativen Eingriff unterziehen, beschränkt. Bei der Aufnahme ist auf den Zweck der Krankenanstalt
  und auf den Umfang der Anstaltseinrichtungen Bedacht zu nehmen. Unabweisbare Kranke müssen in Anstaltspflege
  genommen werden. Öffentliche Krankenanstalten sind weiters verpflichtet, Personen, für die Leistungsansprüche
  aus der sozialen Krankenversicherung bestehen, als Pfleglinge aufzunehmen.“
* **§ 22 Abs 4 KAKuG:** „Als unabweisbar im Sinne des Abs. 2 sind Personen zu betrachten, deren geistiger oder
  körperlicher Zustand wegen Lebensgefahr oder wegen Gefahr einer sonst nicht vermeidbaren schweren
  Gesundheitsschädigung sofortige Anstaltsbehandlung erfordert, sowie jedenfalls Frauen, wenn die Entbindung
  unmittelbar bevorsteht. Ferner sind Personen, die auf Grund besonderer Vorschriften von einer Behörde
  eingewiesen werden, als unabweisbar anzusehen.“
* **§ 22 Abs 5 KAKuG:** „Ist die Aufnahme eines unabweisbaren Kranken (Abs. 4) in die allgemeine Gebührenklasse wegen
  Platzmangels nicht möglich, hat ihn die Krankenanstalt ohne Verrechnung von Mehrkosten so lange in die
  Sonderklasse aufzunehmen, bis der Platzmangel in der allgemeinen Gebührenklasse behoben ist und der Zustand des
  Kranken die Verlegung zuläßt.“
* **§ 24 Abs 1 Satz 1 KAKuG:** „Pfleglinge, die auf Grund des durch anstaltsärztliche Untersuchung festgestellten
  Behandlungserfolges der Anstaltspflege nicht mehr bedürfen, sind aus der Anstaltspflege zu entlassen.“
* **§ 24 Abs 2 Satz 1 KAKuG:** „Bei der Entlassung eines Pfleglings ist neben dem Entlassungsschein unverzüglich
  ein Entlassungsbrief anzufertigen“ […].
* **§ 24 Abs 3 KAKuG:** „Kann der Pflegling nicht sich selbst überlassen werden, so ist der Träger der
  Sozialhilfe vor der Entlassung rechtzeitig zu verständigen.“
* **§ 24 Abs 4 KAKuG:** „Wünschen der Pflegling, seine Angehörigen oder sein gesetzlicher Vertreter die vorzeitige
  Entlassung, so hat der behandelnde Arzt bzw. Zahnarzt auf allfällige für die Gesundheit nachteilige Folgen
  aufmerksam zu machen und darüber eine Niederschrift aufzunehmen. Eine vorzeitige Entlassung ist nicht
  zulässig, wenn der Pflegling auf Grund besonderer Vorschriften von einer Behörde in Krankenanstaltspflege
  eingewiesen worden ist.“
* **§ 5a Abs 2 Satz 1 KAKuG:** „Durch die Landesgesetzgebung sind die nach Anstaltszweck und Leistungsangebot in
  Betracht kommenden Träger von öffentlichen und privaten gemeinnützigen Krankenanstalten gemäß § 16 Abs. 1 zu
  verpflichten, ein transparentes Wartelistenregime in pseudonymisiert“ […] „Form für elektive Operationen sowie
  für Fälle invasiver Diagnostik zumindest für die Sonderfächer Augenheilkunde und Optometrie, Orthopädie und
  orthopädische Chirurgie sowie Neurochirurgie einzurichten, sofern die jeweilige Wartezeit vier Wochen
  überschreitet.“ **Abs 3:** „Die für den Eingriff vorgemerkte Person ist auf ihr Verlangen über die gegebene
  Wartezeit zu informieren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KAKuG §22" --gericht Justiz --text` (1 Treffer), `"KAG §22"` (1 Treffer) und
`"KAKuG §24"` (1 Treffer).
* **OGH RS0119263** (`ECLI:AT:OGH0002:2004:RS0119263`, zu § 22 KAKuG): »Ist das Vertragsspital zur vollen Behandlung des
  verletzten Patienten verpflichtet, kann es aber wegen fehlender apparativer, personeller oder organisatorischer
  Ressourcen diese Behandlung nicht selbst erbringen, bestand die Verpflichtung zur Überstellung in ein anderes
  Spital.« Zur Überstellung siehe `KAKuG/Spitalsaufenthalt.lean`, die Haftung ist nicht modelliert.
* Zur Aufnahmepflicht und zu den Entlassungsregeln im Übrigen (RS0065906 zum Unfallhergang, RS0127805 zur Überstellung
  Untergebrachter) fand sich nichts, was die Auslegung der hier modellierten Sätze trägt. Die Verbindung von
  Abs 2 Satz 4 mit Satz 1 („weiters“) ist daher **Lesart**.

**Issue #128, teilweise (Normgeschichte, Materialien, Landesrecht; keine bindende Entscheidung der Frage):**
* **Normgeschichte:** Abs 2 Satz 4 steht nicht im KAG, BGBl. Nr. 1/1957 (Stammfassung, Abs 2: „Die Aufnahme von
  Pfleglingen ist auf anstaltsbedürftige Personen beschränkt. Bei der Aufnahme ist auf den Zweck der Krankenanstalt
  und auf den Umfang der Anstaltseinrichtungen Bedacht zu nehmen. Unabweisbare Kranke müssen in Anstaltspflege
  genommen werden.“), auch nicht in der Fassung der 2. Novelle, BGBl. Nr. 281/1974. Er wurde durch Art I Z 14
  des BGBl. Nr. 282/1988 angefügt: „§ 22 Abs. 2 wird folgender Satz angefügt: ‚Öffentliche Krankenanstalten sind
  weiters verpflichtet, Personen, für die Leistungsansprüche aus der sozialen Krankenversicherung bestehen, als
  Pfleglinge aufzunehmen.‘“ (Gelesen im Bundesgesetzblatt-PDF des RIS, 102. Stück, 15. Juni 1988, S. 2253.)
* **Materialien (binden Gerichte nicht):** ErläutRV 546 BlgNR XVII. GP, „Zu Art. I Z 14 (§ 22 Abs. 2)“: „Der Klarheit
  halber soll § 22 Abs. 2 KAG, der generell die Aufnahme von Pfleglingen in öffentliche Krankenanstalten regelt, durch
  die Wiederholung der sich aus § 148 Z 1 ASVG ergebenden Pflicht zur Aufnahme krankenversicherter Pfleglinge ergänzt
  werden.“ Satz 4 soll danach nur wiederholen („der Klarheit halber“), was § 148 Z 1 ASVG ohnehin vorsieht; heute
  (`NOR40211072`, Grundsatzbestimmung): „Die Krankenanstalten sind verpflichtet, die nach § 145 eingewiesenen
  Erkrankten in die allgemeine Gebührenklasse aufzunehmen.“ Die Materialien nennen weder eine Ausnahme noch einen
  Vorrang gegenüber Satz 2; dass Abs 2 „generell“ die Aufnahme regelt, passt zur Lesart, entscheidet sie aber nicht.
* **Landesrecht (Ausführungsgesetze, kein Grundsatzgesetz, kein Beleg für die Auslegung des Bundesgesetzes):**
  § 46 Abs 8 Oö. KAG 1997 (`LOO40012496`, Fassung ab 1. 8. 2012): „Fondskrankenanstalten
  sind, soweit die Voraussetzungen nach Abs. 1 bis 7 gegeben sind, verpflichtet, Personen als Patienten aufzunehmen,
  für die Leistungsansprüche aus der Sozialversicherung bestehen.“ (Abs 2 desselben Paragraphen enthält die Bedachtnahme auf Zweck
  und Umfang.) § 36 Abs 1 Satz 2 Wr. KAG 1987 (`LWI40005284`) stellt die Bedachtnahme auf Zweck und Umfang an den
  Anfang, für alle Patienten; die Wiener Fassung hat keinen eigenen Satz zur Aufnahme Sozialversicherter. § 39 Abs 2 Satz 4 NÖ KAG (`LNO40011537`)
  lautet: „Anstaltsbedürftige Personen nur dann, wenn Leistungsansprüche aus der sozialen Krankenversicherung bestehen.“ (Wie
  dieser Satz zu Satz 4 des Bundesgesetzes steht, ist hier nicht ausgelegt.) Ob ein Land mit „soweit“ die Vorgabe des Bundes korrekt umsetzt, ist
  damit nicht gesagt.
* **Bindende Quelle fehlt weiterhin:** Zu Abs 2 Satz 4 und Satz 2 hat die Suche in RIS Justiz und RIS Landesverwaltungsgerichte
  (Stichworte Krankenanstalt, Aufnahmepflicht, Anstaltszweck) nichts ergeben. OGH RS0106690 (`ECLI:AT:OGH0002:1996:RS0106690`, zu § 145 ASVG) sagt nur, § 145 Abs 2 ASVG habe »nicht eine Aufnahmepflicht für öffentliche Krankenanstalten im Auge«; das
  trägt die Frage nicht. Die Lesart bleibt; Materialien und das Oö. Ausführungsgesetz stützen sie, entscheiden sie aber nicht.

## Befunde

* **Unabweisbare nimmt jedes öffentliche Spital auf (`unabweisbar_wird_aufgenommen`):** Wer wegen Lebensgefahr oder schwerer
  Gesundheitsschädigung sofortige Behandlung braucht, eine Frau mit unmittelbar bevorstehender Entbindung oder eine von
  einer Behörde eingewiesene Person, muss aufgenommen werden (nach der Untersuchung durch den Anstaltsarzt); die
  Zweck- und Umfangsprüfung entfällt. Für alle anderen gilt sie (die Pflicht der öffentlichen Anstalt, Sozialversicherte aufzunehmen,
  besteht nur, soweit Zweck und Umfang es zulassen; Lesart). Für private Spitäler ordnet § 22 das nicht allgemein an
  (`privates_spital_nicht_nach_22`).
* **Platzmangel geht nicht zu Lasten der Unabweisbaren (`platzmangel_sonderklasse_ohne_mehrkosten`):** Ist in der
  allgemeinen Gebührenklasse kein Platz, kommt die unabweisbar kranke Person ohne Mehrkosten in die Sonderklasse.
* **Vorzeitige Entlassung (`behoerdlich_eingewiesen_nie_vorzeitig`):** Auf Wunsch kann vorzeitig entlassen werden,
  nach Aufklärung und mit Niederschrift; ist die Person von einer Behörde eingewiesen, ist die vorzeitige Entlassung nicht
  zulässig.
* **Wartezeit über vier Wochen (`wartezeit_28_tage_noch_nicht`):** Die Landesgesetze müssen ein Wartelistenregime für
  die drei genannten Sonderfächer einrichten, wenn die Wartezeit auf eine elektive Operation oder invasive Diagnostik
  vier Wochen übersteigt; bei genau vier Wochen noch nicht.

**Annahmen:** (1) Vier Wochen sind 28 Tage; „überschreitet“ heißt mehr als 28 Tage. (2) „Anstaltsbedürftig“ und „unabweisbar“
sind Wertungen und stehen als Wahrheitswerte im Antrag. (3) Lesart zu Abs 2 Satz 4: Die Pflicht der öffentlichen
Krankenanstalt gilt für Personen, die nach Satz 1 aufgenommen werden dürfen (anstaltsbedürftig oder Operation), und nur
soweit Zweck und Umfang der Anstalt es zulassen (Satz 2 gilt „bei der Aufnahme“ allgemein; Ausnahme ist allein Satz 3,
die Unabweisbaren). Eine öffentliche Fachanstalt muss danach eine sozialversicherte Person, die ihrem Zweck nicht
entspricht, nicht aufnehmen; der Wortlaut sagt es nicht ausdrücklich (keine Rechtsprechung).

## Nicht modelliert

* § 22 Abs 1 Satz 2, Abs 3 und 6, § 23, § 24 Abs 1 Satz 2 und 3 und Abs 2, § 25 (tagesklinische Aufnahme, Gründe der Aufnahme, erste
  Hilfe, Begleitpersonen, Überstellung, Entlassungsbrief, Obduktion) stehen in `KAKuG/Spitalsaufenthalt.lean`, § 24 Abs 5 in
  `KAKuG/Ambulanz.lean`. Hier hat das Modell für § 22 Abs 3 nur den Wahrheitswert.
* Die Kreise der Träger nach § 5a Abs 2 (öffentliche und private gemeinnützige Krankenanstalten nach § 16 Abs 1) und die Kriterien des
  Wartelistenregimes (Abs 2 Satz 2).
* Die Ausführungsgesetze der Länder (Aufnahme im Einzelnen, Wartelistenregime, Wartezeiten je Land), die Aufnahme
  von Personen ohne Wohnsitz im Bundesgebiet (§ 29), Gebührenklassen im Übrigen, die Entlassung bei Unterbringung nach dem Unterbringungsgesetz.
* Die Preisinformation und die Auskunft über die Haftpflichtversicherung (§ 5a Abs 4 und 5), die übrigen Rechte nach
  § 5a Abs 1 (Information, Einsicht, Besuch, Seelsorge).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5a, 22, 24, 40 KAKuG (Aufnahme, Entlassung, Wartezeit), OGH RS0119263 | `unabweisbar_wird_aufgenommen`, `privates_spital_nicht_nach_22`, `land_muss_private_verpflichten`, `platzmangel_sonderklasse_ohne_mehrkosten`, `behoerdlich_eingewiesen_nie_vorzeitig`, `wartezeit_28_tage_noch_nicht`, `laenger_warten_bleibt_vorgeschrieben`

namespace AustrianLawLean.KAKuG.Aufnahme

open Grundlagen.Wertung

/-! ## Aufnahme (§ 22) -/

/-- Das Spital, das aufnehmen soll. -/
inductive Haus where
  | oeffentlich
  /-- Privates Spital einer Gebietskörperschaft in einem Land ohne ausreichend viele öffentliche Spitäler (§ 40 Abs 1 lit a). -/
  | privatStattOeffentlichem
  /-- Jedes andere private Spital. -/
  | privat
  deriving DecidableEq, Repr

/-- Der Antrag auf Aufnahme mit den Merkmalen, auf die es ankommt. Keine Voreinstellungen. -/
structure Antrag where
  /-- Abs 1: Der Anstaltsarzt hat die Person untersucht. -/
  untersucht : Bool
  /-- Abs 3: Die Person ist anstaltsbedürftig (ihr Zustand erfordert nach ärztlicher Untersuchung die Aufnahme in
      Krankenanstaltspflege; Wertung; Abs 3 nennt weitere Gruppen, siehe „Nicht modelliert“) oder soll sich einem operativen
      Eingriff unterziehen (Abs 2 Satz 1). -/
  anstaltsbeduerftigOderOperation : Bool
  /-- Abs 4 Satz 1: Wegen Lebensgefahr oder Gefahr einer sonst nicht vermeidbaren schweren Gesundheitsschädigung
      ist sofortige Anstaltsbehandlung erforderlich (Wertung). -/
  sofortigeBehandlungErforderlich : Bool
  /-- Abs 4 Satz 1: Die Entbindung steht unmittelbar bevor. -/
  entbindungUnmittelbar : Bool
  /-- Abs 4 Satz 2: Die Person ist von einer Behörde auf Grund besonderer Vorschriften eingewiesen. -/
  behoerdlichEingewiesen : Bool
  /-- Öffentliches oder privates Spital. -/
  haus : Haus
  /-- Abs 2 Satz 4: Für die Person bestehen Leistungsansprüche aus der sozialen Krankenversicherung. -/
  leistungsanspruchSozialversicherung : Bool
  /-- Abs 2 Satz 2: Zweck der Krankenanstalt und Umfang der Anstaltseinrichtungen passen zur Aufnahme (Wertung). -/
  zweckUndUmfangPassen : Bool
  deriving DecidableEq, Repr

/-- Die Entscheidung über die Aufnahme. -/
inductive Entscheidung where
  /-- Die Untersuchung durch den Anstaltsarzt fehlt; eine Aufnahme ist nach Abs 1 noch nicht möglich. -/
  | untersuchungFehlt
  /-- Privates Spital: § 22 ordnet hier nichts an. Erste ärztliche Hilfe schuldet es trotzdem (§ 23 Abs 1). Als gemeinnützig
      gilt es nur, wenn es Aufnahmsbedürftige nach Maßgabe seiner Einrichtungen aufnimmt (§ 16 Abs 1 lit b). -/
  | nichtNach22
  /-- Vorgabe an das Land: Es muss dieses private Spital zur Aufnahme solcher Personen verpflichten (§ 40 Abs 1 lit a). Ob das
      Spital aufnehmen muss, sagt erst das Landesgesetz. -/
  | landMussVerpflichten
  /-- Die Person ist unabweisbar; die Krankenanstalt muss sie aufnehmen (Abs 2 Satz 3, Abs 4). -/
  | muss
  /-- Die öffentliche Krankenanstalt muss die sozialversicherte Person aufnehmen, sofern Zweck und Umfang der Anstalt
      es zulassen (Abs 2 Satz 4, Lesart). -/
  | mussOeffentlichSozialversichert
  /-- Die Aufnahme ist zulässig, aber nicht geboten (Abs 2 Satz 1 und 2). -/
  | darf
  /-- Die Aufnahme ist nicht zulässig (weder anstaltsbedürftig noch Operation, oder Zweck und Umfang
      sprechen dagegen). -/
  | nichtAufnehmbar
  deriving DecidableEq, Repr

/-- § 22 Abs 4: unabweisbar sind Personen, die wegen Lebensgefahr oder Gefahr einer sonst nicht vermeidbaren schweren
    Gesundheitsschädigung sofortige Anstaltsbehandlung erfordern, Frauen bei unmittelbar bevorstehender
    Entbindung, und von einer Behörde Eingewiesene.
    * @key 10010285/p22/abs4/satz1
    * @key 10010285/p22/abs4/satz2 -/
def Antrag.unabweisbar (a : Antrag) : Bool :=
  a.sofortigeBehandlungErforderlich || a.entbindungUnmittelbar || a.behoerdlichEingewiesen

/-- § 22 Abs 1 bis 4: Aufnahme nach Untersuchung; Unabweisbare müssen, öffentliche Anstalten müssen
    sozialversicherte Anstaltsbedürftige (oder zu Operierende) aufnehmen, wenn Zweck und Umfang der Anstalt es zulassen
    (Satz 2 gilt für alle außer die Unabweisbaren; Lesart, siehe Annahmen), sonst darf aufgenommen werden, wenn die Person
    anstaltsbedürftig ist oder operiert wird und Zweck und Umfang der Anstalt es zulassen. Für private Spitäler gilt § 22
    nicht allgemein. § 40 Abs 1 lit a richtet sich an das Land und nennt nur § 22 Abs 2 bis 4.
    * @key 10010285/p22/abs1/satz1
    * @key 10010285/p22/abs2/satz2
    * @key 10010285/p22/abs2/satz3
    * @key 10010285/p22/abs2/satz4
    * @key 10010285/p40/abs1/lita -/
def aufnahme (a : Antrag) : Entscheidung :=
  if a.haus = .privat then .nichtNach22
  else if a.haus = .privatStattOeffentlichem then
    (if a.unabweisbar || (a.anstaltsbeduerftigOderOperation && a.zweckUndUmfangPassen) then .landMussVerpflichten else .nichtNach22)
  else if !a.untersucht then .untersuchungFehlt
  else if a.unabweisbar then .muss
  else if a.anstaltsbeduerftigOderOperation && a.leistungsanspruchSozialversicherung &&
      a.zweckUndUmfangPassen then
    .mussOeffentlichSozialversichert
  else if a.anstaltsbeduerftigOderOperation && a.zweckUndUmfangPassen then .darf
  else .nichtAufnehmbar

/-- Das Ergebnis für die Gebührenklasse (Abs 5). -/
inductive Klasse where
  /-- Keine Besonderheit nach Abs 5. -/
  | keineBesonderheit
  /-- Die unabweisbare Person kommt wegen Platzmangels in der allgemeinen Gebührenklasse ohne Verrechnung von
      Mehrkosten in die Sonderklasse. -/
  | sonderklasseOhneMehrkosten
  deriving DecidableEq, Repr

/-- § 22 Abs 5: Ist die Aufnahme einer unabweisbaren Person in die allgemeine Gebührenklasse wegen Platzmangels
    nicht möglich, wird sie im öffentlichen Spital ohne Mehrkosten in die Sonderklasse aufgenommen, bis Platz ist und ihr Zustand
    die Verlegung zulässt. § 40 nennt Abs 5 für private Spitäler nicht.
    * @key 10010285/p22/abs5 -/
def klasse (oeffentlich unabweisbar platzInAllgemeinerKlasse : Bool) : Klasse :=
  if oeffentlich && unabweisbar && !platzInAllgemeinerKlasse then .sonderklasseOhneMehrkosten else .keineBesonderheit

/-- Eine Person ohne besonderen Umstand: untersucht, anstaltsbedürftig, nicht sozialversichert, öffentliches Spital, Zweck passt. -/
def alltag : Antrag :=
  { untersucht := true, anstaltsbeduerftigOderOperation := true, sofortigeBehandlungErforderlich := false,
    entbindungUnmittelbar := false, behoerdlichEingewiesen := false, haus := .oeffentlich,
    leistungsanspruchSozialversicherung := false, zweckUndUmfangPassen := true }

/-- Befund (§ 22 Abs 2 Satz 3, Abs 4): Wer untersucht und unabweisbar ist, wird im öffentlichen Spital
    aufgenommen, auch wenn Zweck und Umfang der Anstalt nicht passen. -/
theorem unabweisbar_wird_aufgenommen (a : Antrag) (ho : a.haus = .oeffentlich) (hu : a.untersucht = true) (h : a.unabweisbar = true) :
    aufnahme a = .muss := by
  simp [aufnahme, ho, hu, h]

/-- Befund (§ 40 Abs 1): § 22 verpflichtet private Spitäler nicht allgemein, auch nicht gegenüber Unabweisbaren. -/
theorem privates_spital_nicht_nach_22 (a : Antrag) (h : a.haus = .privat) : aufnahme a = .nichtNach22 := by
  simp [aufnahme, h]

/-- Befund (§ 40 Abs 1 lit a): Fehlen öffentliche Spitäler, muss das Land die privaten Häuser der Gebietskörperschaften zur Aufnahme
    verpflichten, für Unabweisbare und für andere, die Spitalspflege brauchen. Unmittelbar verpflichtet das KAKuG diese Häuser nicht. -/
theorem land_muss_private_verpflichten :
    aufnahme { alltag with haus := .privatStattOeffentlichem } = .landMussVerpflichten ∧
    aufnahme { alltag with haus := .privatStattOeffentlichem, sofortigeBehandlungErforderlich := true, zweckUndUmfangPassen := false } = .landMussVerpflichten ∧
    aufnahme { alltag with haus := .privatStattOeffentlichem, zweckUndUmfangPassen := false } = .nichtNach22 ∧
    aufnahme { alltag with haus := .privatStattOeffentlichem, anstaltsbeduerftigOderOperation := false } = .nichtNach22 := by
  decide

/-- Befund (§ 22 Abs 5): Ohne Platz in der allgemeinen Gebührenklasse kommt die unabweisbare Person ohne
    Mehrkosten in die Sonderklasse. -/
theorem platzmangel_sonderklasse_ohne_mehrkosten :
    klasse true true false = .sonderklasseOhneMehrkosten ∧ klasse true true true = .keineBesonderheit ∧
    klasse true false false = .keineBesonderheit ∧ klasse false true false = .keineBesonderheit := by
  decide

/-- Beispiel (§ 22 Abs 4): Jeder der drei Gründe genügt für sich allein. -/
example :
    aufnahme { alltag with sofortigeBehandlungErforderlich := true } = .muss ∧
    aufnahme { alltag with entbindungUnmittelbar := true } = .muss ∧
    aufnahme { alltag with behoerdlichEingewiesen := true } = .muss := by
  decide

/-- Beispiele für alle Ausgänge von `aufnahme`. -/
example :
    aufnahme { alltag with untersucht := false } = .untersuchungFehlt ∧
    aufnahme { alltag with sofortigeBehandlungErforderlich := true, zweckUndUmfangPassen := false } = .muss ∧
    aufnahme { alltag with leistungsanspruchSozialversicherung := true } =
      .mussOeffentlichSozialversichert ∧
    aufnahme alltag = .darf ∧
    aufnahme { alltag with zweckUndUmfangPassen := false } = .nichtAufnehmbar := by
  decide

/-- Beispiel (§ 22 Abs 2 Satz 2 und 4, Lesart): Auch eine öffentliche Krankenanstalt muss eine sozialversicherte, nicht
    unabweisbare Person nicht aufnehmen, wenn Zweck und Umfang der Anstalt nicht passen. -/
example :
    aufnahme { alltag with leistungsanspruchSozialversicherung := true, zweckUndUmfangPassen := false } = .nichtAufnehmbar := by
  decide

/-! ## Entlassung (§ 24) -/

/-- Die Entscheidung über die Entlassung. -/
inductive Entlassung where
  /-- Die Person ist zu entlassen: Der Behandlungserfolg lässt die Anstaltspflege entbehrlich werden (Abs 1). -/
  | mussEntlassenWerden
  /-- Vorzeitige Entlassung auf Wunsch: nach Hinweis auf nachteilige Folgen und mit Niederschrift (Abs 4 Satz 1). -/
  | vorzeitigMitNiederschrift
  /-- Vorzeitige Entlassung nicht zulässig: Die Person ist von einer Behörde eingewiesen (Abs 4 Satz 2). -/
  | vorzeitigNichtZulaessig
  /-- Keine Entlassung: Anstaltspflege nötig, kein Wunsch. -/
  | bleibt
  /-- Privates Spital, Spitalspflege nicht mehr nötig: § 40 nennt Abs 1 Satz 1 nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 24 Abs 1 und 4: Entlassung, wenn die Anstaltspflege nicht mehr nötig ist; sonst auf Wunsch der Person, ihrer
    Angehörigen oder ihres gesetzlichen Vertreters vorzeitig (nicht bei Einweisung durch eine Behörde). Abs 4 gilt auch für private
    Spitäler, Abs 1 Satz 1 nicht (§ 40 Abs 1 lit c).
    * @key 10010285/p24/abs1/satz1
    * @key 10010285/p24/abs4/satz1
    * @key 10010285/p24/abs4/satz2 -/
def entlassung (oeffentlich anstaltspflegeNochNoetig wunschVorzeitig behoerdlichEingewiesen : Bool) : Entlassung :=
  if !anstaltspflegeNochNoetig then (if oeffentlich then .mussEntlassenWerden else .nichtGeregelt)
  else if wunschVorzeitig then (if behoerdlichEingewiesen then .vorzeitigNichtZulaessig else .vorzeitigMitNiederschrift)
  else .bleibt

/-- § 24 Abs 3: Der Träger der Sozialhilfe ist vor der Entlassung rechtzeitig zu verständigen, wenn die Person nicht sich selbst
    überlassen werden kann. § 40 nennt Abs 3 für private Spitäler nicht, dort ist es `offen`.
    * @key 10010285/p24/abs3 -/
def sozialhilfetraegerVerstaendigen (oeffentlich kannSichSelbstUeberlassenWerden : Bool) : Wertung :=
  if oeffentlich then .ofBool (!kannSichSelbstUeberlassenWerden) else .offen

/-- Befund (§ 24 Abs 4 Satz 2): Eine von einer Behörde eingewiesene Person wird nie auf Wunsch vorzeitig entlassen. -/
theorem behoerdlich_eingewiesen_nie_vorzeitig (o n w : Bool) :
    entlassung o n w true ≠ .vorzeitigMitNiederschrift := by
  cases o <;> cases n <;> cases w <;> simp [entlassung]

/-- Beispiele für alle Ausgänge von `entlassung` und für die Verständigung des Trägers der Sozialhilfe. -/
example :
    entlassung true false false false = .mussEntlassenWerden ∧ entlassung false false false false = .nichtGeregelt ∧
    entlassung true true true false = .vorzeitigMitNiederschrift ∧ entlassung false true true false = .vorzeitigMitNiederschrift ∧
    entlassung true true true true = .vorzeitigNichtZulaessig ∧
    entlassung true true false false = .bleibt ∧
    sozialhilfetraegerVerstaendigen true false = .ja ∧ sozialhilfetraegerVerstaendigen true true = .nein ∧ sozialhilfetraegerVerstaendigen false false = .offen := by
  decide

/-! ## Wartezeit (§ 5a Abs 2) -/

/-- Das Sonderfach einer Leistung. -/
inductive Sonderfach where
  /-- Augenheilkunde und Optometrie. -/
  | augenheilkunde
  /-- Orthopädie und orthopädische Chirurgie. -/
  | orthopaedie
  /-- Neurochirurgie. -/
  | neurochirurgie
  /-- Jedes andere Sonderfach (die Länder können Weiteres vorsehen). -/
  | anderes
  deriving DecidableEq, Repr

/-- Was § 5a Abs 2 den Ländern vorschreibt. -/
inductive Wartelistenregime where
  /-- Die Länder müssen ein transparentes Wartelistenregime einrichten. -/
  | vorgeschrieben
  /-- Der Bund schreibt es für diesen Fall nicht vor (die Länder dürfen es dennoch vorsehen). -/
  | vomGrundsatzgesetzNichtVorgeschrieben
  deriving DecidableEq, Repr

/-- § 5a Abs 2 Satz 1: elektive Operationen und invasive Diagnostik, „zumindest“ in den drei genannten
    Sonderfächern, wenn die Wartezeit vier Wochen (28 Tage) überschreitet. -/
def wartelistenregime (fach : Sonderfach) (elektivOderInvasiveDiagnostik : Bool) (wartezeitTage : Nat) :
    Wartelistenregime :=
  if fach ≠ .anderes && elektivOderInvasiveDiagnostik && 28 < wartezeitTage then .vorgeschrieben
  else .vomGrundsatzgesetzNichtVorgeschrieben

/-- Befund (§ 5a Abs 2): Bei genau 28 Tagen Wartezeit ist das Regime nicht vorgeschrieben, bei 29 Tagen schon
    (für die drei Sonderfächer), und für andere Sonderfächer nie nach dem Grundsatzgesetz. -/
theorem wartezeit_28_tage_noch_nicht :
    wartelistenregime .orthopaedie true 28 = .vomGrundsatzgesetzNichtVorgeschrieben ∧
    wartelistenregime .orthopaedie true 29 = .vorgeschrieben ∧
    wartelistenregime .anderes true 100 = .vomGrundsatzgesetzNichtVorgeschrieben := by
  decide

/-- Befund (§ 5a Abs 2): Je länger die Wartezeit, desto eher ist das Regime vorgeschrieben: Ist es bei `t` Tagen
    vorgeschrieben, dann auch bei jeder längeren Wartezeit. -/
theorem laenger_warten_bleibt_vorgeschrieben (f : Sonderfach) (e : Bool) (t t' : Nat) (h : t ≤ t')
    (hv : wartelistenregime f e t = .vorgeschrieben) : wartelistenregime f e t' = .vorgeschrieben := by
  unfold wartelistenregime at hv ⊢
  split at hv
  · rename_i hc
    have h2 : (decide (f ≠ .anderes) && e && decide (28 < t')) = true := by
      simp at hc ⊢
      exact ⟨hc.1, by omega⟩
    simp only [h2, ↓reduceIte]
  · simp at hv

end AustrianLawLean.KAKuG.Aufnahme
