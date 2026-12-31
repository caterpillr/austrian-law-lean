import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.JN.Zustaendigkeit

/-!
# Anwaltspflicht, Mahnverfahren und Rechtsmittelfristen (§§ 27, 244, 248, 464, 501, 502 ZPO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Zivilprozessordnung (Gesetzesnummer 10001699).
§ 27 (`NOR40106053`), § 244 (`NOR40106062`), § 248 (`NOR40030230`), § 464 (`NOR12039811`), § 501
(`NOR40106070`, gilt bis 31. Dezember 2026), § 502 (`NOR40243637`). Aktualisierung vom 7. Dezember 2026
(AP 108): § 501 in der Fassung ab 1. Jänner 2027 (`NOR40279836`, Budgetbegleitgesetz 2027-2028, BGBl. I
Nr. 62/2026) samt Übergangsbestimmung § 636 Abs 7 (`NOR40283030`); zur Kenntnis genommen (nicht
modelliert) § 517 Abs 1 und § 518 Abs 3 (`NOR40124573`, `NOR40106075`, ab 1. Jänner 2027 `NOR40279837`,
`NOR40279838`) und § 502 ab 1. Jänner 2031 (`NOR40243677`).

Zitate:
* **§ 27 Abs 1 ZPO:** „Vor den Bezirksgerichten in Sachen, deren Streitwert an Geld oder Geldeswert
  5 000 Euro übersteigt, in Rechtsstreitigkeiten nach § 502 Abs. 5 Z 3 und vor allen höheren Gerichten
  müssen sich die Parteien durch Rechtsanwälte vertreten lassen (absolute Anwaltspflicht).“
* **§ 27 Abs 2 und 3 ZPO** (Auszug): „(2) Der Abs. 1 findet – vorbehaltlich des § 29 Abs. 1 – keine
  Anwendung auf die Angelegenheiten, die von Gesetzes wegen ohne Rücksicht auf den Wert des
  Streitgegenstandes vor die Bezirksgerichte gehören, und […] der Abs. 1 gilt auch nicht für die in der
  Gerichtskanzlei vorzunehmenden Erklärungen und Handlungen. (3) Der Abs. 1 findet ferner keine Anwendung
  auf eine Tagsatzung, in der ein Klagebegehren mit einem Streitwert bis 5 000 Euro auf einen solchen
  über 5 000 Euro erweitert wird, und schließlich auch nicht auf Vergleiche vor einem Bezirksgericht,
  selbst wenn deren Betrag oder Geldeswert 5 000 Euro übersteigt.“
* **§ 244 Abs 1 und 2 ZPO:** „(1) In Rechtsstreitigkeiten über Klagen, mit denen ausschließlich die
  Zahlung eines 75 000 Euro nicht übersteigenden Geldbetrags begehrt wird, hat das Gericht ohne
  vorhergehende mündliche Verhandlung und ohne Vernehmung des Beklagten einen durch die Unterlassung des
  Einspruchs bedingten Zahlungsbefehl zu erlassen, sofern nicht ein Zahlungsauftrag zu erlassen ist (§§
  555 bis 559). (2) Ein Zahlungsbefehl darf nicht erlassen werden, wenn 1. die Klage zurückzuweisen ist;
  2. die Forderung nach den Angaben in der Klage oder offenkundig (§ 269) nicht klagbar, noch nicht
  fällig, von einer Gegenleistung abhängig oder der Beklagte unbekannten Aufenthalts ist; 3. der Beklagte
  seinen Wohnsitz, gewöhnlichen Aufenthalt oder Sitz im Ausland hat; 4. die Klage unschlüssig ist.“
* **§ 248 Abs 1 und 2 ZPO:** „(1) Gegen den Zahlungsbefehl steht dem Beklagten der Einspruch zu. Dieser
  hat den Inhalt einer Klagebeantwortung zu haben. (2) Die Einspruchsfrist beträgt vier Wochen; sie kann
  nicht verlängert werden. Sie beginnt mit der Zustellung der schriftlichen Ausfertigung des
  Zahlungsbefehls an den Beklagten.“
* **§ 464 Abs 1 bis 3 ZPO:** „(1) Die Berufungsfrist beträgt vier Wochen, sie kann nicht verlängert
  werden. (2) Sie beginnt für jede Partei mit der an sie erfolgten Zustellung der schriftlichen
  Ausfertigung des Urteils; § 416 Abs. 3 bleibt jedoch unberührt. (3) Hat eine die Verfahrenshilfe
  genießende oder beantragende Partei innerhalb dieser Frist die Beigebung eines Rechtsanwalts
  beantragt, so beginnt für sie die Berufungsfrist mit der Zustellung des Bescheides über die Bestellung
  des Rechtsanwalts und einer schriftlichen Urteilsausfertigung an ihn; der Bescheid ist durch das
  Gericht zuzustellen. Wird der rechtzeitig gestellte Antrag auf Beigebung eines Rechtsanwalts
  abgewiesen, so beginnt die Berufungsfrist mit dem Eintritt der Rechtskraft des abweisenden
  Beschlusses.“
* **§ 501 Abs 1 und 2 ZPO** (Fassung bis 31. Dezember 2026, `NOR40106070`): „(1) Hat das Erstgericht über
  einen Streitgegenstand entschieden, der an Geld oder Geldeswert 2 700 Euro nicht übersteigt, so kann das
  Urteil nur wegen Nichtigkeit und wegen einer ihm zugrunde liegenden unrichtigen rechtlichen Beurteilung
  der Sache angefochten werden; der § 473a ist nicht anzuwenden. (2) Der Abs. 1 gilt nicht für die im §
  502 Abs. 4 und 5 bezeichneten Streitigkeiten.“
* **§ 501 Abs 1 ZPO** (Fassung ab 1. Jänner 2027, `NOR40279836`, Abfrage mit `--datum 2027-01-01`): „Hat das
  Erstgericht über einen Streitgegenstand entschieden, der an Geld oder Geldeswert 3 500 Euro nicht
  übersteigt, so kann das Urteil nur wegen Nichtigkeit und wegen einer ihm zugrunde liegenden unrichtigen
  rechtlichen Beurteilung der Sache angefochten werden; der § 473a ist nicht anzuwenden.“ Abs 2 ist
  wörtlich gleich.
* **§ 636 Abs 7 ZPO** (`NOR40283030`): „§ 501 Abs. 1, § 517 Abs. 1 und § 518 Abs. 3 in der Fassung des
  Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, treten mit 1. Jänner 2027 in Kraft und sind
  anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2026 liegt.“
* **§ 502 Abs 2 und 3 ZPO:** „(2) Die Revision ist jedoch jedenfalls unzulässig, wenn der
  Streitgegenstand, über den das Berufungsgericht entschieden hat, (Entscheidungsgegenstand) an Geld oder
  Geldeswert insgesamt 5 000 Euro nicht übersteigt. (3) Weiters ist die Revision – außer im Fall des §
  508 Abs. 3 – jedenfalls unzulässig, wenn der Entscheidungsgegenstand an Geld oder Geldeswert zwar
  5 000 Euro, nicht aber insgesamt 30 000 Euro übersteigt und das Berufungsgericht die ordentliche
  Revision nach § 500 Abs. 2 Z 3 für nicht zulässig erklärt hat.“

* **§ 125 Abs 2 ZPO** (`NOR12020258`): „Nach Wochen, Monaten oder Jahren bestimmte Fristen enden mit
  dem Ablaufe desjenigen Tages der letzten Woche oder des letzten Monates, welcher durch seine Benennung
  oder Zahl dem Tage entspricht, an welchem die Frist begonnen hat.“
* **§ 126 Abs 2 ZPO** (`NOR40138482`): „Fällt das Ende einer Frist auf einen Samstag, Sonntag, Feiertag
  oder Karfreitag, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der
  Frist anzusehen.“
* **§ 222 Abs 1 Satz 1 ZPO** (`NOR40124564`): „Zwischen dem 15. Juli und dem 17. August sowie dem
  24. Dezember und dem 6. Jänner werden die Notfristen im Berufungs- und Revisionsverfahren sowie im
  Rekurs- und Revisionsrekursverfahren gehemmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 27 Abs 2 (Issue #21): **OGH 16. 2. 2005, 7 Ob 10/05d** (RS0119921) (`ECLI:AT:OGH0002:2005:0070OB00010.05D.0216.000`): »Gemäß § 27 Abs 2 ZPO sind streitige Ehescheidungssachen nach § 49 Abs 2 Z 2a JN […] vor den Bezirksgerichten von der (absoluten) Anwaltspflicht nach § 27 Abs 1 ZPO nur für das Verfahren erster Instanz ausgenommen; im Rechtsmittelverfahren herrscht indes volle Anwaltspflicht« (mit Hinweis auf Zib in Fasching/Konecny); ebenso für einstweilige Verfügungen im Zusammenhang damit: Ausnahmen (`ECLI:AT:OGH0002:2005:0070OB00010.05D.0216.000`) »nur vor den Bezirksgerichten und den Gerichtshöfen erster Instanz (§ 52 Satz 2 EO), nicht also auch vor dem Obersten Gerichtshof«, und Rechtsmittel „unterliegen auch der absoluten Anwaltspflicht“ (RS0119921). Die Entscheidung betrifft
Ehescheidungssachen; dass dasselbe für die übrigen wertunabhängigen Bezirksgerichtssachen des § 49 Abs 2
JN (etwa Besitzstörung) gilt, ist eine **Analogie** aus demselben Text des Abs 2 (Issue #21, teilweise:
keine Entscheidung zu § 27 Abs 2 ZPO gefunden; **OGH 18. 9. 2009, 6 Ob 146/09b**
(`ECLI:AT:OGH0002:2009:0060OB00146.09B.0918.000`, `JJT_20090918_OGH0002_0060OB00146_09B0000_000`) betrifft
aber eine Besitzstörungssache: Den „von einem Rechtsanwalt nicht unterfertigten Rekurs“ der
Klägerin wies der OGH nach erfolglosem Verbesserungsauftrag zurück: „Gemäß § 520 Abs 1 letzter Halbsatz ZPO
müssen schriftliche Rekurse mit der Unterschrift eines Rechtsanwalts versehen sein.“ Der Fall war ein
Rekurs gegen die Abweisung eines Delegierungsantrags nach § 31 JN, für den das Gericht die Formvorschriften
des zu delegierenden Verfahrens anwendet (RS0043970); § 27 Abs 2 ZPO wird nicht genannt. Das stützt die
Analogie für den Rechtsmittelweg in Besitzstörungssachen über § 520 Abs 1 ZPO, entscheidet die Frage
nach Abs 2 aber nicht ausdrücklich.) Abgefragt (Issue #21, Stand 9. 12. 2026): Justiz, Norm ZPO § 27 (46
Rechtssätze durchgesehen, darunter RS0111573, RS0109486, RS0129753), Volltext Besitzstörung mit
Anwaltspflicht, Rekurs, Berufung, Unterschrift; keine Entscheidung zu anderen Sachen des § 49 Abs 2 JN
(Ehescheidung ausgenommen). RS0120327 (OGH): Eine Rechtssache, die in die Zuständigkeit des Landesgerichts fällt, ist
nicht befreit, wenn sie fälschlich vor dem Bezirksgericht verhandelt wird.

Abfrage `ris.py judikatur "ZPO §501" --gericht Justiz` (für § 244, 248, 464 nicht gesondert
abgefragt). Ergebnis zu § 501:
* **OGH RS0111425:** »Es kommt nicht darauf an, wie die geltend gemachten Berufungsgründe bezeichnet
  werden, sondern darauf, welchem Berufungsgrund die Ausführungen im Rechtsmittel zu zuzählen sind.«
  Das Modell fragt deshalb nach dem Berufungsgrund selbst (`Berufungsgrund`), nicht nach der Bezeichnung.
* Die übrigen gezeigten Rechtssätze betreffen Zusammenrechnung (§ 55 JN), Rekurse und die Bewertung des
  Streitgegenstands; sie sind nicht modelliert. Zu § 54 Abs 2 JN siehe `JN/Zustaendigkeit.lean`
  (RS0046466).

## Befunde

* **5 000 Euro sind die Schwelle der absoluten Anwaltspflicht vor dem Bezirksgericht
  (`anwaltspflicht_grenze`):** Bei 5 000,00 Euro Streitwert besteht sie nicht, bei 5 000,01 Euro besteht
  sie. Vor allen höheren Gerichten besteht sie, auch in wertunabhängigen Bezirksgerichtssachen (Abs 2:
  nur das Verfahren vor dem Bezirksgericht ist ausgenommen, OGH 7 Ob 10/05d; im Rechtsmittelverfahren
  volle Anwaltspflicht), außer für Erklärungen in der Gerichtskanzlei
  (`hoehere_gerichte_nur_kanzlei_ausgenommen`);
  Vergleiche vor einem Bezirksgericht sind nach Abs 3 ausgenommen, vor höheren Gerichten nicht
  (`vergleich_hoeheres_gericht_anwalt`). Erweiterung des Klagebegehrens über 5 000 Euro in der
  Tagsatzung löst sie nicht aus (`erweiterung_ohne_anwalt`); das gilt nur für diese Tagsatzung, für
  das weitere Verfahren über 5 000 Euro gilt wieder Abs 1.
* **Mahnverfahren bis 75 000 Euro (`mahnverfahren_grenze`):** Der Zahlungsbefehl ergeht nur, wenn
  ausschließlich Zahlung begehrt wird; Auslandswohnsitz des Beklagten oder unschlüssige Klage
  verhindern ihn (`ausland_kein_zahlungsbefehl`).
* **Vier Wochen für Einspruch und Berufung (`einspruch_und_berufung_gleich_lang`):** Beide Fristen
  dauern nach § 125 Abs 2 28 Tage und sind nicht verlängerbar; das ist die Grundregel ohne § 126
  Abs 2 (Ende an Samstag, Sonntag, Feiertag, Karfreitag) und ohne die Hemmung der Notfristen im
  Berufungsverfahren nach § 222 Abs 1 (15. Juli bis 17. August, 24. Dezember bis 6. Jänner), die für
  die Einspruchsfrist nicht gilt. Eine Berufungsfrist, die in diesen Zeitraum fällt, endet daher
  nicht nach 28 Tagen. Mit Verfahrenshilfe-Antrag auf Beigebung eines
  Anwalts beginnt die Berufungsfrist später (`berufungsfrist_mit_beigabe`).
* **Bagatellberufung bis 2 700 Euro, ab Entscheidungen 2027 bis 3 500 Euro
  (`bagatelle_nur_nichtigkeit_und_recht`):** Bei höchstens 2 700,00 Euro Streitgegenstand (Entscheidung
  erster Instanz bis 31. Dezember 2026) bzw. höchstens 3 500,00 Euro (Entscheidung erster Instanz nach
  dem 31. Dezember 2026, § 636 Abs 7) ist die Berufung auf Nichtigkeit und unrichtige rechtliche
  Beurteilung beschränkt; die Tatsachenrüge entfällt, außer in den Fällen des § 502 Abs 4 und 5. Maßgebend
  ist das Datum der Entscheidung erster Instanz, nicht das der Klage oder der Berufung: Bei einem
  Streitgegenstand von mehr als 2 700 und höchstens 3 500 Euro ist die Tatsachenrüge genau dann zulässig,
  wenn die Entscheidung erster Instanz am 31. Dezember 2026 oder davor liegt
  (`tatsachenruege_im_zwischenbereich`).
* **Revision (`revision_unter_5000_nie`):** Bis 5 000 Euro Entscheidungsgegenstand ist die Revision
  jedenfalls unzulässig, sofern keine Ausnahme nach § 502 Abs 4 oder 5 vorliegt.

**Annahmen:** Wertgrenzen wörtlich aus der RIS-Fassung vom 4. Dezember 2026, für § 501 zusätzlich aus der
Fassung ab 1. Jänner 2027 (kein Text zur Valorisierung in diesen Absätzen). Das „Datum der Entscheidung
erster Instanz“ ist das Datum des Urteils (Annahme: nicht seine Zustellung). Zeitpunkte sind Tage seit einem beliebigen Bezugstag; die Frist von
vier Wochen endet am 28. Tag nach der Zustellung (§ 125 Abs 2: Ablauf des Tages gleicher Benennung in
der letzten Woche; der Beginntag zählt nach Abs 1 nicht mit). § 126 Abs 2 und § 222 sind nicht eingerechnet.

## Nicht modelliert

* Relative Anwaltspflicht und die Vorbehalte des § 29 Abs 1 ZPO; die Fristhemmung durch Samstag,
  Sonntag, Feiertag und Karfreitag (§ 126 Abs 2 ZPO), die Hemmung der Notfristen nach § 222 ZPO
  (ob die Berufungsfrist darunter fällt, ist nicht geprüft) und Postlauf; Wiedereinsetzung.
* Zahlungsauftrag (§§ 555 bis 559, Bestandsachen); Mutwillensstrafe bei Erschleichen des
  Zahlungsbefehls (§ 245); der Inhalt des Einspruchs (§ 248 Abs 1 Satz 2).
* Abs 4 des § 502 und die Zulassungsrevision (§ 502 Abs 1, § 508 Abs 3), § 473a (Neuerungen); der
  Streitwert der Berufung, wenn nur ein Teil angefochten wird.
* Die gleichzeitig auf 3 500 Euro angehobenen Grenzen des Rekurses (§ 517 Abs 1) und der Anfechtung des
  Endbeschlusses im Besitzstörungsverfahren (§ 518 Abs 3), beide ab Entscheidungen erster Instanz nach
  dem 31. Dezember 2026 (§ 636 Abs 7).
* § 502 ab 1. Jänner 2031 (`NOR40243677`): Abs 2 und 3 (5 000 und 30 000 Euro) wörtlich gleich; geändert ist
  nur Abs 5: Z 5 (Streitigkeiten nach § 549) entfällt für Klagen nach dem 31. Dezember 2030 (§ 636 Abs 1).
  Die Ausnahmen des Abs 5 sind im Modell Parameter (`ausnahme`), das Modell bleibt gleich.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 125, 126, 222, 244, 248, 464, 501, 502 ZPO, OGH RS0111425 | `anwaltspflicht_grenze`, `anwaltspflicht_monoton`, `vergleich_hoeheres_gericht_anwalt`, `mahnverfahren_grenze`, `berufungsfrist_mit_beigabe`, `bagatelle_nur_nichtigkeit_und_recht`

namespace AustrianLawLean.ZPO.Verfahrensgang

open AustrianLawLean.JN.Zustaendigkeit

/-- Grenze der absoluten Anwaltspflicht vor dem Bezirksgericht: 5 000 Euro in Cent (§ 27 Abs 1). -/
def grenzeAnwaltspflicht : Nat := 500000

/-- Wertgrenze des Mahnverfahrens: 75 000 Euro in Cent (§ 244 Abs 1). -/
def grenzeMahnverfahren : Nat := 7500000

/-- Kalendertag (`Grundlagen.Datum`). -/
abbrev Datum := Grundlagen.Datum

/-- Wertgrenze der Bagatellberufung bei Entscheidungen erster Instanz bis 31. Dezember 2026: 2 700 Euro
    in Cent (§ 501 Abs 1, `NOR40106070`). -/
def grenzeBagatelleBis2026 : Nat := 270000

/-- Wertgrenze der Bagatellberufung bei Entscheidungen erster Instanz nach dem 31. Dezember 2026:
    3 500 Euro in Cent (§ 501 Abs 1, `NOR40279836`, BGBl. I Nr. 62/2026). -/
def grenzeBagatelleAb2027 : Nat := 350000

/-- Letzter Tag der Entscheidung erster Instanz, für den noch die alte Grenze gilt: 31. Dezember 2026
    (§ 636 Abs 7: anzuwenden, „wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2026
    liegt“). -/
def letzterTagAlteBagatellgrenze : Datum := ⟨2026, 12, 31⟩

/-- Wertgrenze der Bagatellberufung (§ 501 Abs 1 mit § 636 Abs 7): je nach dem Datum der Entscheidung
    erster Instanz 2 700 oder 3 500 Euro in Cent. -/
def grenzeBagatelle (entscheidungErsteInstanz : Datum) : Nat :=
  if Grundlagen.Datum.le entscheidungErsteInstanz letzterTagAlteBagatellgrenze then grenzeBagatelleBis2026
  else grenzeBagatelleAb2027

/-- Grenze der absolut unzulässigen Revision: 5 000 Euro in Cent (§ 502 Abs 2). -/
def grenzeRevision : Nat := 500000

/-- Die Gerichtsebene, vor der die Prozesshandlung stattfindet (§ 27 Abs 1). -/
inductive Ebene where
  | bezirksgericht
  | hoehereGerichte
  deriving DecidableEq, Repr

/-- Die Prozesshandlung und ihre Ausnahmen von der Anwaltspflicht. -/
structure Handlung where
  /-- Streitwert in Cent. -/
  streitwert : Nat
  /-- Die Sache gehört von Gesetzes wegen ohne Rücksicht auf den Wert vor die Bezirksgerichte
      (§ 27 Abs 2, etwa die Fälle des § 49 Abs 2 JN). Wirkt nur vor dem Bezirksgericht
      (`Ebene.bezirksgericht`); im Rechtsmittelverfahren vor höheren Gerichten besteht die absolute
      Anwaltspflicht (OGH 7 Ob 10/05d). -/
  wertunabhaengigBezirksgericht : Bool := false
  /-- Rechtsstreitigkeit nach § 502 Abs 5 Z 3 ZPO (Verbandsklage mit abgetretenem Anspruch). -/
  verbandsklage : Bool := false
  /-- Erklärung oder Handlung in der Gerichtskanzlei (§ 27 Abs 2). -/
  inGerichtskanzlei : Bool := false
  /-- Tagsatzung, in der ein Begehren bis 5 000 Euro auf mehr als 5 000 Euro erweitert wird, oder
      Vergleich „vor einem Bezirksgericht“ (§ 27 Abs 3). Wirkt nur vor dem Bezirksgericht
      (`Ebene.bezirksgericht`); vor höheren Gerichten bleibt die absolute Anwaltspflicht. -/
  erweiterungOderVergleich : Bool := false
  deriving DecidableEq, Repr

/-- § 27 ZPO: Besteht absolute Anwaltspflicht? `false` heißt nur: keine absolute Anwaltspflicht (eine
    relative nach § 29 ZPO ist nicht modelliert). Die Ausnahme des Abs 2 für Erklärungen in der
    Gerichtskanzlei gilt auf jeder Ebene; die Ausnahmen für wertunabhängige Bezirksgerichtssachen
    (Abs 2) und für Erweiterung und Vergleich (Abs 3) nur vor dem Bezirksgericht, nicht im
    Rechtsmittelverfahren (OGH 7 Ob 10/05d, siehe Rechtsprechung). -/
def absoluteAnwaltspflicht (e : Ebene) (h : Handlung) : Bool :=
  if h.inGerichtskanzlei then false
  else match e with
    | .hoehereGerichte => true
    | .bezirksgericht =>
      if h.wertunabhaengigBezirksgericht || h.erweiterungOderVergleich then false
      else decide (grenzeAnwaltspflicht < h.streitwert) || h.verbandsklage

/-- Hindernisse gegen den Zahlungsbefehl (§ 244 Abs 1 und 2). -/
inductive Hindernis where
  /-- Nicht ausschließlich Zahlung eines Geldbetrags begehrt (Abs 1). -/
  | nichtNurZahlung
  /-- Geldbetrag über 75 000 Euro (Abs 1). -/
  | ueberGrenze
  /-- Klage zurückzuweisen (Abs 2 Z 1). -/
  | klageZurueckzuweisen
  /-- Nicht klagbar, nicht fällig, von Gegenleistung abhängig oder unbekannten Aufenthalts
      (Abs 2 Z 2). -/
  | forderungNichtZahlbar
  /-- Wohnsitz, gewöhnlicher Aufenthalt oder Sitz im Ausland (Abs 2 Z 3). -/
  | ausland
  /-- Klage unschlüssig (Abs 2 Z 4). -/
  | unschluessig
  deriving DecidableEq, Repr

/-- Ausgang des Mahnverfahrens. -/
inductive Mahnausgang where
  /-- Bedingter Zahlungsbefehl (§ 244 Abs 1). -/
  | zahlungsbefehl
  /-- Statt dessen Zahlungsauftrag (§§ 555 bis 559, hier nur als Parameter). -/
  | zahlungsauftrag
  /-- Kein Zahlungsbefehl aus dem genannten Grund. -/
  | keinZahlungsbefehl (grund : Hindernis)
  deriving DecidableEq, Repr

/-- Die Klage und ihre für § 244 maßgebenden Eigenschaften. -/
structure Mahnklage where
  /-- Geforderter Geldbetrag in Cent. -/
  betrag : Nat
  nurZahlung : Bool := true
  zurueckzuweisen : Bool := false
  nichtZahlbar : Bool := false
  ausland : Bool := false
  unschluessig : Bool := false
  /-- Ein Zahlungsauftrag ist zu erlassen (§§ 555 bis 559). -/
  zahlungsauftragVorrang : Bool := false
  deriving DecidableEq, Repr

/-- § 244 ZPO: Ausgang des Mahnverfahrens. Die Hindernisse werden in der Reihenfolge des Gesetzes
    geprüft; ein Zahlungsauftrag verdrängt den Zahlungsbefehl („sofern nicht“), hier aber nur, wenn die Voraussetzungen
    des Abs 1 (nur Zahlung, höchstens 75 000 Euro) erfüllt sind; ob ein Zahlungsauftrag auch darüber
    zu erlassen wäre, ist nicht modelliert (die §§ 555 bis 559 sind es nicht). -/
def mahnverfahren (k : Mahnklage) : Mahnausgang :=
  if !k.nurZahlung then .keinZahlungsbefehl .nichtNurZahlung
  else if grenzeMahnverfahren < k.betrag then .keinZahlungsbefehl .ueberGrenze
  else if k.zahlungsauftragVorrang then .zahlungsauftrag
  else if k.zurueckzuweisen then .keinZahlungsbefehl .klageZurueckzuweisen
  else if k.nichtZahlbar then .keinZahlungsbefehl .forderungNichtZahlbar
  else if k.ausland then .keinZahlungsbefehl .ausland
  else if k.unschluessig then .keinZahlungsbefehl .unschluessig
  else .zahlungsbefehl

/-- Dauer der Einspruchs- und der Berufungsfrist in Tagen: vier Wochen (§ 248 Abs 2, § 464 Abs 1). -/
def fristTage : Nat := 28

/-- Letzter Tag einer Frist von vier Wochen ab Beginn (Tag der Zustellung); Annahme: der Tag der
    Zustellung zählt nicht mit. -/
def fristEnde (beginn : Nat) : Nat := beginn + fristTage

/-- Ist ein Schriftsatz, der am Tag `eingang` einlangt, innerhalb der Frist ab `beginn`? -/
def rechtzeitig (beginn eingang : Nat) : Bool :=
  decide (beginn ≤ eingang ∧ eingang ≤ fristEnde beginn)

/-- Antrag der Partei auf Beigebung eines Rechtsanwalts (§ 464 Abs 3), rechtzeitig innerhalb der
    Berufungsfrist gestellt. -/
inductive Beigabe where
  /-- Kein Antrag auf Beigebung. -/
  | keine
  /-- Rechtsanwalt bestellt; Tag der Zustellung des Bescheids über die Bestellung samt Urteilsausfertigung
      an ihn (§ 464 Abs 3 Satz 1). -/
  | bestellt (zustellungAnAnwalt : Nat)
  /-- Antrag abgewiesen; Tag des Eintritts der Rechtskraft des abweisenden Beschlusses (Satz 2). -/
  | abgewiesen (rechtskraft : Nat)
  deriving DecidableEq, Repr

/-- § 464 Abs 2 und 3: Beginn der Berufungsfrist. -/
def berufungsfristBeginn (urteilZugestellt : Nat) : Beigabe → Nat
  | .keine => urteilZugestellt
  | .bestellt z => z
  | .abgewiesen r => r

/-- § 501 Abs 1: Anfechtungsgründe der Berufung. -/
inductive Berufungsgrund where
  | nichtigkeit
  | unrichtigeRechtlicheBeurteilung
  /-- Alle übrigen Berufungsgründe (etwa Tatsachenfeststellung, Verfahrensmängel). -/
  | uebrige
  deriving DecidableEq, Repr

/-- § 501 ZPO mit § 636 Abs 7: Ist der Berufungsgrund zulässig? `entscheidung` ist das Datum der
    Entscheidung erster Instanz (bestimmt die Wertgrenze), `ausnahme502` die Zuordnung zu den
    Streitigkeiten des § 502 Abs 4 und 5 (§ 501 Abs 2). -/
def berufungsgrundZulaessig (entscheidung : Datum) (streitgegenstand : Nat) (ausnahme502 : Bool) :
    Berufungsgrund → Bool
  | .nichtigkeit => true
  | .unrichtigeRechtlicheBeurteilung => true
  | .uebrige => ausnahme502 || decide (grenzeBagatelle entscheidung < streitgegenstand)

/-- § 502 Abs 2 und 3: Die Revision ist jedenfalls unzulässig. `ausnahme` bedeutet, dass die Abs 2 und 3
    nicht gelten (§ 502 Abs 4 und 5, Parameter); `nichtZugelassen` heißt, dass das Berufungsgericht die
    ordentliche Revision nicht für zulässig erklärt hat; die Zulassungsrevision (§ 508 Abs 3) ist
    nicht modelliert. -/
def revisionJedenfallsUnzulaessig (entscheidungsgegenstand : Nat) (nichtZugelassen ausnahme : Bool) :
    Bool :=
  !ausnahme &&
    (decide (entscheidungsgegenstand ≤ grenzeRevision) ||
      (nichtZugelassen && decide (entscheidungsgegenstand ≤ 3000000)))

/-! ## Sätze -/

theorem anwaltspflicht_grenze :
    absoluteAnwaltspflicht .bezirksgericht { streitwert := 500000 } = false ∧
    absoluteAnwaltspflicht .bezirksgericht { streitwert := 500001 } = true := by
  decide

/-- Vor höheren Gerichten besteht die absolute Anwaltspflicht immer, auch in wertunabhängigen
    Bezirksgerichtssachen; ausgenommen sind nur Erklärungen in der Gerichtskanzlei (§ 27 Abs 2). -/
theorem hoehere_gerichte_nur_kanzlei_ausgenommen (h : Handlung)
    (b : h.inGerichtskanzlei = false) :
    absoluteAnwaltspflicht .hoehereGerichte h = true := by
  simp [absoluteAnwaltspflicht, b]

/-- § 27 Abs 3: Der Vergleich ist nur „vor einem Bezirksgericht“ ausgenommen; ein Vergleich vor dem
    Landesgericht (Ebene `hoehereGerichte`) unterliegt der absoluten Anwaltspflicht. -/
theorem vergleich_hoeheres_gericht_anwalt :
    absoluteAnwaltspflicht .hoehereGerichte
      { streitwert := 2000000, erweiterungOderVergleich := true } = true := by
  decide

/-- § 27 Abs 3: Erweiterung von 4 800 auf 6 000 Euro in der Tagsatzung ohne Anwalt (Beispielwert). -/
theorem erweiterung_ohne_anwalt :
    absoluteAnwaltspflicht .bezirksgericht
      { streitwert := 600000, erweiterungOderVergleich := true } = false := by
  decide

/-- Je höher der Streitwert vor dem Bezirksgericht, desto eher Anwaltspflicht (Monotonie). -/
theorem anwaltspflicht_monoton (h : Handlung) (w : Nat) (hw : h.streitwert ≤ w)
    (ha : absoluteAnwaltspflicht .bezirksgericht h = true) :
    absoluteAnwaltspflicht .bezirksgericht { h with streitwert := w } = true := by
  unfold absoluteAnwaltspflicht at *
  cases h1 : h.wertunabhaengigBezirksgericht <;> cases h2 : h.inGerichtskanzlei <;>
    cases h3 : h.erweiterungOderVergleich <;> simp [h1, h2, h3] at * <;>
    cases hv : h.verbandsklage <;> simp [hv] at * <;> omega

theorem mahnverfahren_grenze :
    mahnverfahren { betrag := 7500000 } = .zahlungsbefehl ∧
    mahnverfahren { betrag := 7500001 } = .keinZahlungsbefehl .ueberGrenze := by
  decide

theorem ausland_kein_zahlungsbefehl (k : Mahnklage) (h : k.ausland = true) :
    mahnverfahren k ≠ .zahlungsbefehl := by
  unfold mahnverfahren
  repeat' split
  all_goals simp_all

/-- Grundregel des § 125 Abs 2 (28 Tage); ohne § 126 Abs 2 und § 222. -/
theorem einspruch_und_berufung_gleich_lang (z : Nat) :
    fristEnde z = z + 28 ∧ berufungsfristBeginn z .keine = z := by
  simp [fristEnde, fristTage, berufungsfristBeginn]

/-- Ohne Antrag endet die Berufungsfrist 28 Tage nach Zustellung; wird ein Anwalt bestellt, beginnt sie
    erst mit der Zustellung an ihn. -/
theorem berufungsfrist_mit_beigabe (z a : Nat) :
    fristEnde (berufungsfristBeginn z (.bestellt a)) = a + 28 := by
  simp [fristEnde, fristTage, berufungsfristBeginn]

/-- Wer rechtzeitig ist, war auch an jedem früheren Tag ab Fristbeginn rechtzeitig. -/
theorem rechtzeitig_frueher (b e e' : Nat) (h : e' ≤ e) (hb : b ≤ e') (r : rechtzeitig b e = true) :
    rechtzeitig b e' = true := by
  unfold rechtzeitig fristEnde fristTage at *
  have r' := of_decide_eq_true r
  exact decide_eq_true (by omega)

/-- Bis zur jeweiligen Grenze (2 700 Euro bei Entscheidung bis 31. Dezember 2026, 3 500 Euro danach) sind
    nur Nichtigkeit und unrichtige rechtliche Beurteilung zulässig. -/
theorem bagatelle_nur_nichtigkeit_und_recht (d : Datum) (g : Nat) (hg : g ≤ grenzeBagatelle d)
    (b : Berufungsgrund) :
    berufungsgrundZulaessig d g false b = true ↔
      (b = .nichtigkeit ∨ b = .unrichtigeRechtlicheBeurteilung) := by
  cases b <;> simp [berufungsgrundZulaessig, Nat.not_lt.mpr hg]

/-- Zwischen 2 700,01 und 3 500,00 Euro Streitgegenstand entscheidet allein das Datum der Entscheidung
    erster Instanz: Die Tatsachenrüge (übrige Berufungsgründe) ist zulässig genau dann, wenn es nicht
    nach dem 31. Dezember 2026 liegt (§ 501 Abs 1, § 636 Abs 7). -/
theorem tatsachenruege_im_zwischenbereich (d : Datum) (g : Nat) (h1 : 270000 < g) (h2 : g ≤ 350000) :
    berufungsgrundZulaessig d g false .uebrige = Grundlagen.Datum.le d letzterTagAlteBagatellgrenze := by
  unfold berufungsgrundZulaessig grenzeBagatelle
  cases h : Grundlagen.Datum.le d letzterTagAlteBagatellgrenze
  · simp [grenzeBagatelleAb2027]
    omega
  · simp [grenzeBagatelleBis2026]
    omega

/-- Die Grenze steigt nie: Wer nach dem Stichtag entschieden wurde, hat eine mindestens so hohe Grenze
    wie davor (hier für zwei Tage auf je einer Seite des Stichtags). -/
theorem grenze_steigt_2027 (a b : Datum) (ha : Grundlagen.Datum.le a letzterTagAlteBagatellgrenze = true)
    (hb : Grundlagen.Datum.le b letzterTagAlteBagatellgrenze = false) :
    grenzeBagatelle a = 270000 ∧ grenzeBagatelle b = 350000 ∧ grenzeBagatelle a < grenzeBagatelle b := by
  simp [grenzeBagatelle, ha, hb, grenzeBagatelleBis2026, grenzeBagatelleAb2027]

theorem revision_unter_5000_nie (g : Nat) (hg : g ≤ 500000) (z : Bool) :
    revisionJedenfallsUnzulaessig g z false = true := by
  simp [revisionJedenfallsUnzulaessig, grenzeRevision]
  exact Or.inl (decide_eq_true hg)

/-! ## Beispiele (jeder Ausgang) -/

example : absoluteAnwaltspflicht .bezirksgericht { streitwert := 480000 } = false := by decide
example : absoluteAnwaltspflicht .bezirksgericht { streitwert := 520000 } = true := by decide
example : absoluteAnwaltspflicht .bezirksgericht { streitwert := 90000000, wertunabhaengigBezirksgericht := true }
    = false := by decide
example : absoluteAnwaltspflicht .hoehereGerichte { streitwert := 100 } = true := by decide
/-- Berufung in einer Besitzstörungssache (wertunabhängige Bezirksgerichtssache) vor dem Landesgericht:
    Anwaltspflicht; erste Instanz vor dem Bezirksgericht: keine. -/
example : absoluteAnwaltspflicht .hoehereGerichte { streitwert := 100, wertunabhaengigBezirksgericht := true }
    = true := by decide
example : absoluteAnwaltspflicht .hoehereGerichte { streitwert := 100, inGerichtskanzlei := true } = false := by
  decide
example : absoluteAnwaltspflicht .bezirksgericht { streitwert := 100, verbandsklage := true } = true := by
  decide

example : mahnverfahren { betrag := 480000 } = .zahlungsbefehl := by decide
example : mahnverfahren { betrag := 480000, zahlungsauftragVorrang := true } = .zahlungsauftrag := by decide
example : mahnverfahren { betrag := 480000, nurZahlung := false } = .keinZahlungsbefehl .nichtNurZahlung := by
  decide
example : mahnverfahren { betrag := 480000, zurueckzuweisen := true }
    = .keinZahlungsbefehl .klageZurueckzuweisen := by decide
example : mahnverfahren { betrag := 480000, nichtZahlbar := true }
    = .keinZahlungsbefehl .forderungNichtZahlbar := by decide
example : mahnverfahren { betrag := 480000, ausland := true } = .keinZahlungsbefehl .ausland := by decide
example : mahnverfahren { betrag := 480000, unschluessig := true } = .keinZahlungsbefehl .unschluessig := by
  decide

/-- Zustellung am Tag 100: Einspruch am Tag 128 rechtzeitig, am Tag 129 verspätet. -/
example : rechtzeitig 100 128 = true := by decide
example : rechtzeitig 100 129 = false := by decide

example : berufungsfristBeginn 200 .keine = 200 := by decide
example : berufungsfristBeginn 200 (.bestellt 215) = 215 := by decide
example : berufungsfristBeginn 200 (.abgewiesen 230) = 230 := by decide

example : berufungsgrundZulaessig ⟨2026, 10, 15⟩ 480000 false .uebrige = true := by decide
example : berufungsgrundZulaessig ⟨2026, 10, 15⟩ 250000 false .uebrige = false := by decide
example : berufungsgrundZulaessig ⟨2026, 10, 15⟩ 250000 true .uebrige = true := by decide
example : berufungsgrundZulaessig ⟨2026, 10, 15⟩ 250000 false .nichtigkeit = true := by decide
/-- Streitgegenstand 3 000 Euro: Entscheidung am 31. Dezember 2026 noch mit Tatsachenrüge, am 1. Jänner 2027
    nicht mehr; bei 3 600 Euro auch 2027 mit Tatsachenrüge. -/
example : berufungsgrundZulaessig ⟨2026, 12, 31⟩ 300000 false .uebrige = true := by decide
example : berufungsgrundZulaessig ⟨2027, 1, 1⟩ 300000 false .uebrige = false := by decide
example : berufungsgrundZulaessig ⟨2027, 1, 1⟩ 360000 false .uebrige = true := by decide

example : revisionJedenfallsUnzulaessig 400000 false false = true := by decide
example : revisionJedenfallsUnzulaessig 1000000 true false = true := by decide
example : revisionJedenfallsUnzulaessig 1000000 false false = false := by decide
example : revisionJedenfallsUnzulaessig 400000 false true = false := by decide

end AustrianLawLean.ZPO.Verfahrensgang
